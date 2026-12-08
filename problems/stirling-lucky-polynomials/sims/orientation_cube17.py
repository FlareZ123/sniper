#!/usr/bin/env python3
"""Stack cube and static endpoint graph diagnostics; no finite premise."""
from itertools import product, permutations
from collections import Counter
import argparse, random
from parity_impact17 import histories, moves, initial_q

def decode(c, known, bits=None):
    """One event per initial two is in known; arbitrary singleton subset."""
    bits={} if bits is None else bits
    n=len(c); size=sum(c); rem=list(range(size)); labels=[None]*size
    rec={j:k for k,j in known.items()}
    for k,j in known.items():labels[k]=j
    assert len(rec)==len(known)
    orient={};free=[];hidden=[]
    for j in range(n-1,-1,-1):
        if c[j]==0:continue
        if c[j]==1:
            h=rem.pop(0)
            if j in rec:
                if h!=rec[j]:return None
            else:
                if h in known:return None
                labels[h]=j;hidden.append(j)
            continue
        t=rec[j];k=rem.index(t)
        opts={s:rem[i] for s,i in ((1,k-1),(0,k+1)) if 0<=i<len(rem) and rem[i] not in known}
        if not opts:return None
        if len(opts)==2:free.append(j)
        s=bits.get(j,max(opts))
        if s not in opts:return None
        h=opts[s];labels[h]=j;orient[j]=s;hidden.append(j)
        rem.remove(h);rem.remove(t)
    assert not rem and all(x is not None for x in labels)
    return tuple(labels),orient,tuple(free),tuple(hidden)

def legal(c,p):
    a=list(c)
    for j in p:
        top=max((i for i,x in enumerate(a) if x==1),default=-1)
        if not (j==top and a[j]==1 or j>top and a[j]==2):return False
        a[j]-=1
    return not any(a)

def occupied(c):
    out=set();q=0;n=len(c)
    for j,x in enumerate(c):
        if q+x:out.add(j)
        q=max(0,q+x-1)
    out.update(range(n,n+q));return out

def endpoint_graph(c,w,known,base):
    """Necessary graph, with exact local carry and side tests; SCC edges."""
    rec={j:t for t,j in known.items()};twos=[j for j,x in enumerate(c) if x==2]
    q0=initial_q(c);n=len(c);obs_ends={j+w[t] for t,j in known.items()}
    assert len(obs_ends)==len(known)
    B=occupied(c)-obs_ends;_,orient,free,hidden=base
    hiddenpos=[t for t in range(len(w)) if t not in known]
    Q={j:w[rec[j]]-2*sum(j<k<j+w[rec[j]] and rec[k]>rec[j] for k in twos) for j in twos}
    def disp(j,t,q):
        if q<0:return None
        b=j
        while q:
            b+=1;q+=1 if b<n and c[b]==2 and rec[b]>t else -1
        return b-j
    graph={j:set() for j in hidden}
    for j in hidden:
        for t in hiddenpos:
            d=w[t];b=j+d
            if b not in B:continue
            if c[j]==2:
                s=int(t<rec[j])
                if j not in free and s!=orient[j]:continue
                if d%2==w[rec[j]]%2:continue
                q=Q[j]+(1 if s else -1)
                if s and q<=0:continue
            else:q=q0[j]
            if disp(j,t,q)==d:graph[j].add(b)
    M={}
    def augment(j,seen):
        for b in sorted(graph[j]):
            if b in seen:continue
            seen.add(b)
            if b not in M or augment(M[b],seen):M[b]=j;return True
        return False
    assert all(augment(j,set()) for j in hidden),(c,w,known,graph)
    arcs={j:{M[b] for b in graph[j]} for j in hidden}
    def reach(j):
        seen={j};todo=[j]
        while todo:
            for k in arcs[todo.pop()]-seen:seen.add(k);todo.append(k)
        return seen
    R={j:reach(j) for j in hidden}
    possible={j:{b for b in graph[j] if j in R[M[b]]} for j in hidden}
    amb=tuple(j for j in twos if len({int(b-j>w[rec[j]]) for b in possible[j]})>1)
    return possible,amb

def audit(c,path,pi,full=True,mixed=False,rng=None):
    w=tuple(d for _,d,_,_ in path);p=tuple(j for j,_,_,_ in path)
    if mixed:
        positions={j:[t for t,k in enumerate(p) if k==j] for j,x in enumerate(c) if x}
        known={rng.choice(ts):j for j,ts in positions.items() if c[j]==2 or rng.randrange(2)}
    else:known={t:j for t,(j,d,_,_) in enumerate(path) if d%2==pi}
    base=decode(c,known);assert base is not None
    _,ori,free,hidden=base;actual={j:int(p.index(j) not in known) for j,x in enumerate(c) if x==2}
    a=decode(c,known,actual);assert a[0]==p and a[2]==free
    possible,amb=endpoint_graph(c,w,known,base)
    for t,j in enumerate(p):
        if t not in known:assert j+w[t] in possible[j]
    vertices=0;edges=0;valid=[]
    if full:
        cubes={}
        for x in product((0,1),repeat=len(free)):
            bits=ori|dict(zip(free,x));b=decode(c,known,bits)
            assert b is not None and b[2]==free and legal(c,b[0])
            pp=b[0];cubes[x]=pp;vertices+=1
            cc=c;ok=True
            for j,d in zip(pp,w):
                m=next((m for m in moves(cc) if m[0]==j and m[1]==d),None)
                if m is None:ok=False;break
                cc=m[-1]
            if ok:valid.append(x)
        assert len(set(cubes.values()))==2**len(free)
        for x,pp in cubes.items():
            for i,j in enumerate(free):
                if x[i]:continue
                y=x[:i]+(1,)+x[i+1:];qq=cubes[y];dif=[k for k in range(len(w)) if pp[k]!=qq[k]]
                assert len(dif)==2 and all(k not in known for k in dif)
                k,l=dif;assert pp[k]==qq[l] and pp[l]==qq[k] and max(pp[k],pp[l])==j
                edges+=1
        for i,x in enumerate(valid):
            for y in valid[:i]:assert sum(a!=b for a,b in zip(x,y))>=3
        assert len(valid)*(len(free)+1)<=2**len(free)
        hw=[d for t,d in enumerate(w) if t not in known]
        if len(set(hw))<=2 or hw==sorted(hw) or len(amb)<=2:assert len(valid)==1
        if len(c)<=4:
            hs=[t for t in range(len(w)) if t not in known];alllegal=set()
            for perm in permutations(hidden):
                z=[None]*len(w)
                for t,j in known.items():z[t]=j
                for t,j in zip(hs,perm):z[t]=j
                if legal(c,z):alllegal.add(tuple(z))
            assert alllegal==set(cubes.values())
    return len(free),len(amb),vertices,edges,len(valid)

def main():
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=5);p.add_argument('--random',type=int,default=1500);p.add_argument('--seed',type=int,default=17);args=p.parse_args()
    total=Counter();rng=random.Random(args.seed);maxamb=(0,None)
    for n in range(1,args.max+1):
        stats=Counter()
        for c in product(range(3),repeat=n):
            for path in histories(c):
                for pi in range(2):
                    f,a,v,e,z=audit(c,path,pi);stats.update(histories=1,vertices=v,edges=e,valid=z,graph_unique=int(a<=2),ambiguous=int(a>0))
                    if a>maxamb[0]:maxamb=(a,(c,tuple((j,d) for j,d,_,_ in path),pi,f))
        total.update(stats);print(n,dict(stats),'PASS',flush=True)
    rs=Counter()
    for _ in range(args.random):
        n=rng.randrange(1,61);c=tuple(rng.randrange(3) for _ in range(n));a=c;path=[]
        while any(a):
            j,d,q,T,a=rng.choice(moves(a));path.append((j,d,q,T))
        for pi in range(2):
            f,a,v,e,z=audit(c,path,pi,False);rs.update(histories=1,graph_unique=int(a<=2),ambiguous=int(a>0))
            if a>maxamb[0]:maxamb=(a,(c,tuple((j,d) for j,d,_,_ in path),pi,f))
        f,a,v,e,z=audit(c,path,0,False,True,rng);rs.update(mixed=1,mixed_graph_unique=int(a<=2))
    print('TOTAL',dict(total),'RANDOM',dict(rs),'MAXAMB',maxamb,'PASS',flush=True)
if __name__=='__main__':main()
