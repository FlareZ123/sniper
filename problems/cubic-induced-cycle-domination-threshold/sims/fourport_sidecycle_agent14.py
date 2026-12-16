#!/usr/bin/env python3
"""Exact local witnesses and constructive side-cycle gluing for arbitrary T14 assemblies.
Standard library only. Types 0=aligned,1=skew; ports 0,2 rail and 1,3 hub.
"""
from collections import deque
from itertools import permutations, product, combinations
from random import Random

def tile(t):
    j=6+t;edges=[(i,i+3) for i in range(6)]
    for i in range(3):edges.extend([(i,9),(i,13),(i+3,10),(i+6,11),(i+6,12)])
    edges.remove((0,9));edges.remove((j,11));ports=(0,9,j,11)
    adj=[0]*14
    for a,b in edges:adj[a]|=1<<b;adj[b]|=1<<a
    C={};D={}
    for s in range(1<<14):
        w=s.bit_count();p=sum((s>>v&1)<<i for i,v in enumerate(ports));d=[(s&a).bit_count() for a in adj]
        cc=all(not(s>>v&1) or d[v]==2 for v in range(14) if v not in ports)
        dd=all(d[v]>=1+(s>>v&1) for v in range(14) if v not in ports)
        if not (cc or dd):continue
        for e in range(16):
            if cc and all(not(p>>i&1) or d[v]+(e>>i&1)==2 for i,v in enumerate(ports)):
                if (p,e) not in C or w>C[p,e].bit_count():C[p,e]=s
            if dd and all(d[v]+(e>>i&1)>=1+(p>>i&1) for i,v in enumerate(ports)):
                if (p,e) not in D or w<D[p,e].bit_count():D[p,e]=s
    best={q:min((D[p,q] for p in range(16) if p&q==q and (p,q) in D),key=int.bit_count) for q in range(16)}
    for q,s in best.items():
        assert s.bit_count()<=9
        good=q.bit_count()%2==1 and ((q&5).bit_count()<=1 if not t else (q&10)!=0)
        if good:assert s.bit_count()<=8
    for p in (5,10):assert C[p,0].bit_count()==8
    assert C[15,15].bit_count()==8
    for q in (6,9):assert C[q,q].bit_count()==8
    for q in (3,12):
        for z in (1,2,4,8):
            if not(q&z):assert C[q|z,q].bit_count()==8
    assert sum(C[p,e].bit_count() for p,e in [(5,5),(15,5),(10,10),(15,10)])==36
    return edges,ports,C,best

def make_wires(m,E,flips,orders):
    O=[[] for _ in range(m)];I=[[] for _ in range(m)]
    for e,(v,w) in enumerate(E):
        assert v!=w;O[v].append(e);I[w].append(e)
    at={}
    for v in range(m):
        for c,L in enumerate((O[v],I[v])):
            assert len(L)==2;p=[c^flips[v],(c^flips[v])+2]
            if orders[v]>>c&1:p.reverse()
            for e,i in zip(L,p):at[v,e]=i
    return [(v,at[v,e],w,at[w,e]) for e,(v,w) in enumerate(E)]

def side_cycles(m,wires,flips):
    adj=[[] for _ in range(2*m)];ends=[]
    for e,(v,p,w,q) in enumerate(wires):
        a=2*v+p%2;b=2*w+q%2;assert a!=b and (p%2^flips[v])!=(q%2^flips[w])
        ends.append((a,b));adj[a].append(e);adj[b].append(e)
    assert all(len(L)==2 for L in adj)
    comps=[];cid=[-1]*(2*m)
    for start in range(2*m):
        if cid[start]>=0:continue
        V=[];F=[];v=start;prev=-1
        while True:
            assert cid[v]<0;cid[v]=len(comps);V.append(v)
            e=next(e for e in adj[v] if e!=prev);F.append(e)
            a,b=ends[e];w=b if a==v else a
            if w==start:break
            prev=e;v=w
        assert len(V)%2==0;comps.append((V,F))
    return comps,cid

def reachable(adj,start):
    seen={start};todo=[start]
    for v in todo:
        for w,e in adj[v]:
            if w not in seen:seen.add(w);todo.append(w)
    return seen

def source_forest(Q,N):
    adj=[[] for _ in range(N)];rev=[[] for _ in range(N)]
    for e,(a,b) in enumerate(Q):adj[a].append((b,e));rev[b].append((a,e))
    ids=[-1]*N;components=[]
    for v in range(N):
        if ids[v]>=0:continue
        S=reachable(adj,v)&reachable(rev,v);i=len(components);components.append(S)
        for w in S:ids[w]=i
    source=[True]*len(components)
    for a,b in Q:
        if ids[a]!=ids[b]:source[ids[b]]=False
    roots=[min(S) for i,S in enumerate(components) if source[i]]
    P={r:None for r in roots};order=roots[:]
    for v in order:
        for w,e in adj[v]:
            if w not in P:P[w]=(v,e);order.append(w)
    assert len(order)==N
    return P,order,roots,ids,source

def activity(comp,marks,fixed=None):
    V,E=comp;previous=0;bits={}
    for h,e in zip(V,E):
        if not marks[h]:previous^=1
        bits[e]=previous
    assert previous==0
    if fixed is not None:
        h,b=fixed;idx=V.index(h);assert marks[h]
        if bits[E[idx]]!=b:bits={e:1-x for e,x in bits.items()}
    return bits

def domination_activity(m,types,comps,cid):
    a=[2*v+types[v] for v in range(m)];b=[h^1 for h in a]
    Q=[(cid[b[v]],cid[a[v]]) for v in range(m)];N=len(comps)
    P,order,roots,ids,source=source_forest(Q,N)
    marks=[0]*(2*m);parity=[0]*N
    for h in b:marks[h]=1;parity[cid[h]]^=1
    chosen=[]
    for v in reversed(order):
        if parity[v] and P[v] is not None:
            w,e=P[v];chosen.append(e);parity[v]^=1;parity[w]^=1
    fixed={}
    for v in chosen:
        marks[a[v]]=1;marks[b[v]]=0;c=cid[a[v]]
        assert c not in fixed;fixed[c]=(a[v],types[v])
    defect=set();r=0
    for v in roots:
        if parity[v]:
            assert v not in fixed;h=comps[v][0][0];marks[h]^=1;defect.add(h//2);r+=1
    selected={}
    for i,C in enumerate(comps):selected.update(activity(C,marks,fixed.get(i)))
    assert len(selected)==2*m
    return selected,defect,r,Q,roots,ids,source

def masks(m,wires,selected):
    q=[0]*m
    for e,(v,p,w,z) in enumerate(wires):
        if selected[e]:q[v]|=1<<p;q[w]|=1<<z
    return q

def verify(m,types,wires,T,local,objective):
    A=[set() for _ in range(14*m)]
    for v,t in enumerate(types):
        for i,j in T[t][0]:a=14*v+i;b=14*v+j;A[a].add(b);A[b].add(a)
    for v,p,w,q in wires:
        a=14*v+T[types[v]][1][p];b=14*w+T[types[w]][1][q];A[a].add(b);A[b].add(a)
    assert all(len(N)==3 for N in A)
    S={14*v+i for v,s in enumerate(local) for i in range(14) if s>>i&1}
    if objective=='D':assert all(len(N&S)>=1+(v in S) for v,N in enumerate(A))
    else:assert all(len(A[v]&S)==2 for v in S)
    return len(S)

def c_witness(m,types,flips,wires,T,selected):
    best=0;weights=[]
    for inv,c in product((0,1),repeat=2):
        q=masks(m,wires,{e:x^inv for e,x in selected.items()});local=[]
        for v,z in enumerate(q):
            p=z;side=5 if c==flips[v] else 10
            if z==0:p=side
            elif z in (3,5,10,12):p=z|(side&~z)
            local.append(T[types[v]][2][p,z])
        w=verify(m,types,wires,T,local,'C');best=max(best,w);weights.append(w)
    return best,weights

def lower_activity(m,comps,Q,roots,ids,source,cid):
    N=len(comps)
    if N>=2:
        S={v for v in range(N) if source[ids[v]]}
        if len(S)==N:S={0}
        cut=sum((a in S)!=(b in S) for a,b in Q)
        assert cut>=2*len(roots)
        selected={e:int(i in S) for i,(_,E) in enumerate(comps) for e in E}
        return selected,cut
    V,E=comps[0];pos={h:i for i,h in enumerate(V)}
    intervals=[sorted((pos[2*v],pos[2*v+1])) for v in range(m)]
    pair=None
    for u,v in combinations(range(m),2):
        a,b=intervals[u];c,d=intervals[v]
        if a<c<b<d or c<a<d<b:pair=(u,v);break
    assert pair is not None
    marks=[int(h//2 in pair) for h in range(2*m)]
    selected=activity(comps[0],marks)
    return selected,2

def check(m,E,types,flips,orders,T):
    wires=make_wires(m,E,flips,orders);comps,cid=side_cycles(m,wires,flips)
    sel,defect,r,Q,roots,ids,source=domination_activity(m,types,comps,cid)
    q=masks(m,wires,sel);local=[T[t][3][z] for t,z in zip(types,q)]
    for v,(t,z) in enumerate(zip(types,q)):
        if v not in defect:assert z.bit_count()%2==1 and ((z&5).bit_count()<=1 if not t else z&10)
    d=verify(m,types,wires,T,local,'D');assert d<=8*m+r
    csel,b=lower_activity(m,comps,Q,roots,ids,source,cid)
    if len(comps)==1:
        cq=masks(m,wires,csel);assert all(z.bit_count()==2 for z in cq);assert sum(z in (5,10) for z in cq)==2
    c,ws=c_witness(m,types,flips,wires,T,csel);assert sum(ws)==4*(8*m+b) and c>=8*m+b
    assert d<c,(m,E,types,flips,orders,d,c,r,b)
    return len(comps),len(roots),r,c-d

def connected(m,E):
    A=[[] for _ in range(m)]
    for a,b in E:
        if a==b:return False
        A[a].append((b,0));A[b].append((a,0))
    return len(reachable(A,0))==m

def main():
    T=[tile(t) for t in (0,1)];rng=Random(141208);cases=0;single=0;multi_source=0;defects=0;gapmin=10**9;maxroots=0
    def run(m,E,t,f,p):
        nonlocal cases,single,multi_source,defects,gapmin,maxroots
        q,s,r,g=check(m,E,t,f,p,T);cases+=1;single+=q==1;multi_source+=s>1;defects+=r>0;gapmin=min(gapmin,g);maxroots=max(maxroots,s)
    for t in product((0,1),repeat=2):
        for f in product((0,1),repeat=2):
            for p in product(range(4),repeat=2):run(2,[(0,1),(0,1),(1,0),(1,0)],t,f,p)
    for m in range(3,6):
        P=[p for p in permutations(range(m)) if all(v!=w for v,w in enumerate(p))]
        for a,b in product(P,repeat=2):
            E=list(enumerate(a))+list(enumerate(b))
            if connected(m,E):run(m,E,[rng.randrange(2) for _ in range(m)],[rng.randrange(2) for _ in range(m)],[rng.randrange(4) for _ in range(m)])
    for m in range(6,61):
        f=[(v+1)%m for v in range(m)]
        for k in range(100):
            if k%4==0:E=list(enumerate(f))*2
            elif k%4==1:
                g=f[:];ii=rng.sample(range(m),3)
                for i,j in zip(ii,ii[1:]+ii[:1]):g[i]=f[j]
                E=list(enumerate(f))+list(enumerate(g))
            else:
                a=list(range(m));b=a[:];rng.shuffle(a);rng.shuffle(b);E=list(enumerate(a))+list(enumerate(b))
            if connected(m,E):run(m,E,[rng.randrange(2) for _ in range(m)],[rng.randrange(2) for _ in range(m)],[rng.randrange(4) for _ in range(m)])
    print('PASS:',cases,'assemblies;',single,'single side-cycle;',multi_source,'multiple sources;',defects,'root-defect cases; max sources',maxroots,'minimum certified c-D gap',gapmin)
if __name__=='__main__':main()
