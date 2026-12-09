#!/usr/bin/env python3
"""Exact stack-routing forest DP; static displacement constraints are necessary."""
from dataclasses import dataclass
from collections import Counter
from itertools import product
import random,argparse
from parity_impact17 import histories,moves,initial_q
from orientation_cube17 import decode,occupied

@dataclass(frozen=True)
class Node:
    time:int|None=None
    j:int|None=None
    left:object=None
    right:object=None

def forest(c,known):
    """Independent of orientation; observed positions are int, hidden wires Node."""
    rem=[t if t in known else Node(time=t) for t in range(sum(c))]
    rec={j:t for t,j in known.items()}; roots=[]
    for j in range(len(c)-1,-1,-1):
        if c[j]==0:continue
        if c[j]==1:
            h=rem.pop(0)
            if j in rec:
                if h!=rec[j]:return None
            else:
                if not isinstance(h,Node):return None
                roots.append((j,h))
            continue
        t=rec[j]; k=rem.index(t)
        opts=[i for i in [k-1,k+1] if 0<=i<len(rem) and isinstance(rem[i],Node)]
        if not opts:return None
        if len(opts)==1:
            roots.append((j,rem[opts[0]]));rem.pop(max(k,opts[0]));rem.pop(min(k,opts[0]))
        else:
            rem[k-1:k+2]=[Node(j=j,left=rem[k-1],right=rem[k+1])]
    assert not rem
    return roots

def local_edges(c,w,known):
    """Allowed time assignment based on exact observed carry and static upper tail."""
    n=len(c); rec={j:t for t,j in known.items()}; q0=initial_q(c)
    twos=[j for j,x in enumerate(c) if x==2]; T=[t for t in range(len(w)) if t not in known]
    O=occupied(c); obs=[j+w[t] for t,j in known.items()]
    if len(set(obs))!=len(obs) or any(b not in O for b in obs):return None
    B=O-set(obs); Q={j:w[rec[j]]-2*sum(j<k<j+w[rec[j]] and rec[k]>rec[j] for k in twos) for j in twos}
    def disp(j,t,q):
        if q<0:return None
        b=j
        while q:
            b+=1;q+=1 if b<n and c[b]==2 and rec[b]>t else -1
        return b-j
    for t,j in known.items():
        if disp(j,t,Q[j] if c[j]==2 else q0[j])!=w[t]:return None
    edges={}
    for j,x in enumerate(c):
        if x==0 or (x==1 and j in rec):continue
        a=set()
        for t in T:
            d=w[t];b=j+d
            if b not in B:continue
            if x==2:
                first=t<rec[j];q=Q[j]+(1 if first else -1)
                if first and q<=0:continue
            else:q=q0[j]
            if disp(j,t,q)==d:a.add(t)
        edges[j]=a
    return edges

def count_forest(roots,allowed,forced=None):
    """Count exactly the tree assignments respecting label-time allowed edges."""
    from functools import lru_cache
    @lru_cache(None)
    def dp(v):
        if v.time is not None:return {v.time:1}
        L,R=dp(v.left),dp(v.right);A=allowed[v.j]
        l=sum(x for t,x in L.items() if t in A);r=sum(x for t,x in R.items() if t in A)
        if forced and forced[0]==v.j:
            if forced[1]:r=0
            else:l=0
        return {**{t:x*r for t,x in L.items() if x*r},**{t:x*l for t,x in R.items() if x*l}}
    total=1
    for j,v in roots:
        total*=sum(x for t,x in dp(v).items() if t in allowed[j])
    return total

def support_forest(roots,allowed):
    """Exact supported label-time edges via inside/outside survivor tables."""
    from functools import lru_cache
    @lru_cache(None)
    def dp(v):
        if v.time is not None:return {v.time:1}
        L,R=dp(v.left),dp(v.right);A=allowed[v.j]
        l=sum(x for t,x in L.items() if t in A);r=sum(x for t,x in R.items() if t in A)
        return {**{t:x*r for t,x in L.items() if x*r},**{t:x*l for t,x in R.items() if x*l}}
    support={j:set() for j in allowed};total=1
    def outside(v,S):
        if v.time is not None:return
        L,R=dp(v.left),dp(v.right);A=allowed[v.j]
        sL=S&L.keys();sR=S&R.keys();pL=set(L)&A;pR=set(R)&A
        oL=set();oR=set()
        if sR and pL:
            support[v.j]|=pL;oL|=pL;oR|=sR
        if sL and pR:
            support[v.j]|=pR;oL|=sL;oR|=pR
        outside(v.left,oL);outside(v.right,oR)
    for j,v in roots:
        D=dp(v);S=set(D)&allowed[j];num=sum(D[t] for t in S)
        if not num:return 0,{j:set() for j in allowed}
        total*=num;support[j]|=S;outside(v,S)
    return total,support

def matching_support(graph):
    """Supported edges of a balanced bipartite graph, or None."""
    M={}
    def aug(j,seen):
        for b in graph[j]:
            if b in seen:continue
            seen.add(b)
            if b not in M or aug(M[b],seen):M[b]=j;return True
        return False
    if not all(aug(j,set()) for j in graph):return None
    arcs={j:{M[b] for b in graph[j]} for j in graph}
    def reach(j):
        S={j};todo=[j]
        while todo:
            for k in arcs[todo.pop()]-S:S.add(k);todo.append(k)
        return S
    R={j:reach(j) for j in graph}
    return {j:{b for b in graph[j] if j in R[M[b]]} for j in graph}

def prune(c,w,known,roots,A,precedence=True):
    """Alternate tree support, endpoint matching, time-endpoint matching, interval order."""
    N=len(w);T=set(range(N))-set(known);rounds=0
    while True:
        old=sum(map(len,A.values()));rounds+=1
        cnt,A=support_forest(roots,A)
        if not cnt:return 0,A,rounds
        E={j:{j+w[t] for t in ts} for j,ts in A.items()}
        P=matching_support(E)
        if P is None:return 0,A,rounds
        A={j:{t for t in ts if j+w[t] in P[j]} for j,ts in A.items()}
        G={t:set() for t in T}
        for j,ts in A.items():
            for t in ts:G[t].add(j+w[t])
        P=matching_support(G)
        if P is None:return 0,A,rounds
        A={j:{t for t in ts if j+w[t] in P[t]} for j,ts in A.items()}
        if precedence:
            latest={b:-1 for b in occupied(c)}
            for t,j in known.items():latest[j+w[t]]=t
            for j,ts in A.items():
                for t in ts:latest[j+w[t]]=max(latest[j+w[t]],t)
            A={j:{t for t in ts if all(latest.get(b,-1)>t for b in range(j,j+w[t]))} for j,ts in A.items()}
            if any(not all(latest.get(b,-1)>t for b in range(j,j+w[t])) for t,j in known.items()):return 0,A,rounds
        if sum(map(len,A.values()))==old:return cnt,A,rounds

def audit(c,path,known,brute=False):
    p=tuple(j for j,_,_,_ in path);w=tuple(d for _,d,_,_ in path);rec={j:t for t,j in known.items()}
    roots=forest(c,known);A=local_edges(c,w,known);assert roots is not None and A is not None
    for t,j in enumerate(p):
        if t not in known:assert t in A[j]
    cnt0=count_forest(roots,A);cnt,S=support_forest(roots,A);assert cnt==cnt0 and cnt>0
    if brute:
        base=decode(c,known);_,ori,free,_=base
        valid=[]
        for bs in product((0,1),repeat=len(free)):
            pp=decode(c,known,ori|dict(zip(free,bs)))[0]
            if all(t in A[j] for t,j in enumerate(pp) if t not in known):valid.append(pp)
        assert len(valid)==cnt
        for j,ts in S.items():assert ts=={t for pp in valid for t,k in enumerate(pp) if k==j and t not in known}
    cnt1,P,rounds=prune(c,w,known,roots,A)
    assert 0<cnt1<=cnt
    for t,j in enumerate(p):
        if t not in known:assert t in P[j]
    amb=sum(len({int(t<rec[j]) for t in ts})>1 for j,ts in P.items() if c[j]==2)
    return cnt,cnt1,amb,rounds

def main():
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=5);p.add_argument('--random',type=int,default=1000);p.add_argument('--seed',type=int,default=17);args=p.parse_args();rng=random.Random(args.seed)
    def upd(s,v):
        a,b,c,d=v;s['instances']+=1;s['local_unique']+=a==1;s['pruned_unique']+=b==1;s['distance_certificate']+=c<=2;s['max_local']=max(s['max_local'],a);s['max_pruned']=max(s['max_pruned'],b);s['max_amb']=max(s['max_amb'],c);s['max_rounds']=max(s['max_rounds'],d)
    for n in range(1,args.max+1):
        S=Counter()
        for c in product(range(3),repeat=n):
            for path in histories(c):
                for pi in range(2):
                    K={t:j for t,(j,d,_,_) in enumerate(path) if d%2==pi};upd(S,audit(c,path,K,True))
        print(n,dict(S),flush=True)
    S=Counter();M=Counter();witness=None
    for _ in range(args.random):
        n=rng.randrange(1,81);c=tuple(rng.randrange(3) for _ in range(n));a=c;path=[]
        while any(a):
            j,d,q,T,a=rng.choice(moves(a));path.append((j,d,q,T))
        for pi in range(2):
            K={t:j for t,(j,d,_,_) in enumerate(path) if d%2==pi};v=audit(c,path,K);upd(S,v)
            if v[2]>2 and witness is None:witness=(c,tuple((j,d) for j,d,_,_ in path),pi,v)
        pos={j:[t for t,(k,_,_,_) in enumerate(path) if k==j] for j,x in enumerate(c) if x}
        K={rng.choice(ts):j for j,ts in pos.items() if c[j]==2 or rng.randrange(2)};upd(M,audit(c,path,K))
    print('random parity',dict(S),'mixed',dict(M),'witness',witness,flush=True)
if __name__=='__main__':main()
