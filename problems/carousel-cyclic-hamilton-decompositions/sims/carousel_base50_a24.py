"""Executable rendering of Agent 50's two-repeated-primes construction.
Only the regular regime p>=7, q>p, exponents>=2 is used by Agent 24's lift.
Requires networkx for an exact integral max flow.
"""
from collections import Counter,defaultdict
from math import gcd
from carousel_a24 import pat, check, fillpat, ceildiv

def patterns(m,v,c0):
    scales=[c for c in range(1,(m+1)//2) if gcd(c,m)==1]
    return [pat(m,c) for i in range(v//2) for c in (scales[i%len(scales)],-scales[i%len(scales)])]+([pat(m,c0)] if v%2 else [])

def base50(p,e,q,f):
    import networkx as nx
    assert p>=7 and q>p and e>=2 and f>=2
    a=p**e;b=q**f;n=a*b;ha=(a-1)//2;hb=(b-1)//2
    s=(a//p+1)//2;u=(b//q+1)//2;t=ceildiv(s,b-b//q-2);R=s+t
    A=patterns(a,u,q);B=patterns(b,R,p)
    AS=[Counter(P) for P in A];BS=[Counter(P) for P in B]
    aq=Counter();bq=Counter()
    for C in AS:aq+=C
    for C in BS:bq+=C
    cols=defaultdict(list);rows=defaultdict(list)
    for d in range(1,(n+1)//2):rows[d%a].append(d);cols[d%b].append(d)
    # Designate one unit column in each B block.
    dc=Counter();bd=[];br=[];load=Counter();reserved=set()
    for C in BS:
        y=next(y for y in C if gcd(y,b)==1 and dc[y]<t)
        bd.append(y);dc[y]+=1
        opts=[]
        for z in (1,2):
            d=min((d for d in cols[y] if d%p==z and d not in reserved),key=lambda d:(load[d%a],d))
            load[d%a]+=1;reserved.add(d);opts.append(d)
        br.append(opts)
    assert max(load.values(),default=0)<=2
    av=[[] for P in A];bv=[[] for P in B];used=set()
    # All p-multiples in q-nonunit columns go to B.
    for y in range(q,b,q):
        slots=[i for i,C in enumerate(BS) for _ in range(C[y])]
        v=sorted(cols[y],key=lambda d:(d%p!=0,d))
        assert sum(d%p==0 for d in v)<=len(slots)<=len(v)
        for i,d in zip(slots,v):bv[i].append(d);used.add(d)
    # Force remaining q-multiples into A, with special-row forced entries
    # in separate blocks so neither blocks its own adjustment slot.
    special=(p,2*p);free={};demand={};special_forced={}
    for x in range(1,a):
        slots=[i for i,C in enumerate(AS) for _ in range(C[x])]
        forced=[d for d in rows[x] if d%q==0 and d not in used]
        if x in special and forced:
            assert len(forced)==1
            i=special.index(x);slots.remove(i);av[i].append(forced[0]);used.add(forced[0]);special_forced[x]=i
        else:
            assert len(forced)<=len(slots)
            for i,d in zip(slots,forced):av[i].append(d);used.add(d)
            slots=slots[len(forced):]
        free[x]=slots
    # Assign alternating A blocks to the special rows; swap first two to
    # avoid the possible forced slot in each row.
    ad={i:special[(i+1)%2] for i in range(u)};ar={};tent=set()
    for x in special:
        L=[d for d in rows[x] if d not in used and d%q and d not in reserved]
        for i in [i for i,y in ad.items() if y==x]:
            assert i in free[x];free[x].remove(i)
            d=L.pop();j=next(j for j,z in enumerate(L) if (z-d)%q);z=L.pop(j)
            ar[i]=[d,z];tent.update([d,z])
        for i in free[x]:
            d=L.pop();av[i].append(d);used.add(d);tent.add(d)
    # Integral row-to-column flow. Uniform fractional allocation proves
    # feasibility of this exact integral network (A50 proof §3.3).
    F=sum(len(free[x]) for x in range(1,a) if x not in special)
    K=hb-u-2;cap=ceildiv(F,K)
    G=nx.DiGraph();S=('s',0);T=('t',0);G.add_nodes_from([S,T]);cell={}
    for x in range(1,a):
        if x in special or not free[x]:continue
        L=[d for d in rows[x] if d%q and d not in used and d not in reserved]
        assert len(L)>=K and len(free[x])<=K
        X=('x',x);G.add_edge(S,X,capacity=len(free[x]))
        for d in L:
            y=d%b;Y=('y',y);G.add_edge(X,Y,capacity=1);cell[x,y]=d
            if not G.has_edge(Y,T):G.add_edge(Y,T,capacity=cap)
    v,flow=nx.maximum_flow(G,S,T);assert v==F
    for x in range(1,a):
        if x in special or not free[x]:continue
        L=[cell[x,Y[1]] for Y,z in flow[('x',x)].items() if z]
        assert len(L)==len(free[x])
        for i,d in zip(free[x],L):av[i].append(d);used.add(d)
    AA=[]
    for i,V in enumerate(av):
        d=next(d for d in ar[i] if (sum(V)+d)%q);V.append(d);used.add(d)
        T0=fillpat(A[i],V,a);assert gcd(sum(T0),n)==a;AA.append(T0)
    # Fill remaining B slots with mandatory p-multiples and other available
    # differences, then select the reserved sum-adjustment.
    for y in range(1,b):
        if y%q==0:continue
        slots=[i for i,C in enumerate(BS) for _ in range(C[y]-(bd[i]==y))]
        L=sorted((d for d in cols[y] if d not in used and d not in reserved),key=lambda d:(d%p!=0,d))
        assert sum(d%p==0 for d in L)<=len(slots)<=len(L)
        for i,d in zip(slots,L):bv[i].append(d);used.add(d)
    BB=[]
    for i,V in enumerate(bv):
        d=next(d for d in br[i] if (sum(V)+d)%p);V.append(d)
        T0=fillpat(B[i],V,b);assert gcd(sum(T0),n)==b;BB.append(T0)
    check(n,AA+BB)
    return n,AA+BB

if __name__=='__main__':
    from carousel_lift_a24 import build
    for p,q,r in [(7,11,13),(7,13,17),(11,13,17),(7,17,19)]:
        m,B=base50(p,2,q,2)
        n,C=build([(r,2)],(m,B));print('PASS',n,len(C),flush=True)
