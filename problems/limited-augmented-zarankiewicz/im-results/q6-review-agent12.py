"""Solver-free independent replay; run with Python 3 standard library.
The JSON data are independently generated prices in size-lex support order.
"""
from itertools import combinations, permutations
from fractions import Fraction as Q
from pathlib import Path
import json
C=tuple(range(5)); triples=tuple(map(frozenset,combinations(C,3)))
supports=tuple(frozenset(s) for k in range(1,6) for s in combinations(C,k))
tid={t:i for i,t in enumerate(triples)}

def check_prices():
    seen=set(); rc=ec=0; rowtight=[]; edgetight=[]
    certs=json.loads(Path(__file__).with_name('q6-prices-agent12.json').read_text())
    for h,D,a,y in certs:
        H={t for i,t in enumerate(triples) if h>>i&1}
        allowed=[s for s in supports if all(frozenset(t) in H for t in combinations(s,3))]
        rows=[(s,b) for s in allowed for b in sorted(s)]
        ports=[(s,c) for s in allowed if len(s)>1 for c in sorted(s)]
        assert D>0 and len(a)==5 and len(y)==len(ports) and min(a+y)>=0
        assert (D==8 and a==[9,9,9,9,8]) if h==235 else all(z<=D for z in a)
        price=dict(zip(ports,y))
        for s,b in rows:
            val=sum(price[s,c] for c in s-{b})
            assert val<=a[b]; rc+=1
            if h==235 and val==a[b]:rowtight.append((s,b))
        for (s,c),(t,d) in combinations(ports,2):
            if s==t:continue
            # Literal local forbidden pattern on two support rows, plus all
            # possible shadow triples (the witness row may be chosen separately).
            if c!=d and c in t and d in s:continue
            if any(c==d or frozenset((c,d,l)) in H for l in (s&t)-{c,d}):continue
            val=price[s,c]+price[t,d]; assert val>=D;ec+=1
            if h==235 and val==D:edgetight.append(((s,c),(t,d)))
        orb={sum(1<<tid[frozenset(p[c] for c in t)] for t in H) for p in permutations(C)}
        assert not (seen&orb);seen|=orb
    assert len(certs)==34 and seen==set(range(1024))
    A=frozenset([0,3]);B=frozenset([1,2]);Z=frozenset([4]);AB=A|B;AZ=A|Z;BZ=B|Z
    assert set(rowtight)=={(s,b) for s in [AB,AZ,BZ] for b in s}
    got={frozenset([u,v]) for u,v in edgetight if u[0] in [AB,AZ,BZ] and v[0] in [AB,AZ,BZ]}
    want={frozenset([u,v]) for S,T,X,Y in [(AB,AZ,B,Z),(AB,BZ,A,Z),(AZ,BZ,A,B)] for u in [(S,x) for x in X] for v in [(T,y) for y in Y]}
    assert got==want
    print(f'{len(certs)} disjoint orbits; {len(seen)} shadows; {rc} row and {ec} edge inequalities; {len(rowtight)} tight rows, {len(got)} tight full edges: PASS')

def module(counts, scale=1):
    # The independent full-block construction; columns A={0,3}, B={1,2}, Z={4}.
    from math import lcm
    A={0,3};B={1,2};Z={4};AB=A|B;AZ=A|Z;BZ=B|Z
    p=list(map(Q,counts));assert sum(p)==1
    a=sum(p[i] for i in A);b=sum(p[i] for i in B);c=p[4]
    x=(3*a-b)/8;y=(3*b-a)/8;u=a-x;w=b-y;v=(4*c+b-a)/8;z=c-v
    assert min(x,y,u,w,v,z)>=0
    specs=[]
    for block,amount,first,second in [(sorted(A),x,AB,AZ),(sorted(B),y,AB,BZ)]:
        rem=amount
        for i in block:
            k=min(rem,p[i]);rem-=k
            specs.extend([(first,i,k),(second,i,p[i]-k)])
        assert rem==0
    specs.extend([(AZ,4,v),(BZ,4,z)])
    D=lcm(*(k.denominator for _,_,k in specs))*scale
    occ=[set(t) for t in combinations(C,2)];base=[set(s) for s in occ]
    pools={}
    for S,i,k in specs:
        for _ in range(int(k*D)):
            r=len(occ);occ.append(set(S));base.append({i})
            for j in S-{i}:pools.setdefault((frozenset(S),j),[]).append((r,j))
    pairs=[]
    for S,T,X,Y in [(AB,AZ,B,Z),(AB,BZ,A,Z),(AZ,BZ,A,B)]:
        l=[cell for i in sorted(X) for cell in pools.pop((frozenset(S),i),[])]
        r=[cell for j in sorted(Y) for cell in pools.pop((frozenset(T),j),[])]
        assert len(l)==len(r);pairs.extend(zip(l,r))
    assert not pools
    endpoints=[p for pair in pairs for p in pair];assert len(endpoints)==len(set(endpoints))
    assert set(endpoints)=={(i,j) for i in range(len(occ)) for j in occ[i]-base[i]}
    assert all(len(s&t)<=1 for s,t in combinations(base,2))
    assert sum(map(len,base))==len(base)+10
    for (r,c1),(s,c2) in pairs:
        assert r==s or c1==c2 or c2 not in occ[r] or c1 not in occ[s]
        for k,T in enumerate(occ):
            if k in [r,s] or c1 not in T or c2 not in T:continue
            assert not ((T&occ[r]&occ[s])-{c1,c2})
    assert [sum(t=={i} for t in base[10:]) for i in C]==[int(x*D) for x in p]
    assert Q(len(pairs),D)==(9-c)/8
    return D,len(pairs)

if __name__=='__main__':
    check_prices()
    for p in [[Q(1,5)]*5,[Q(1,2),Q(1,2),0,0,0],[Q(2,5),Q(3,10),Q(1,5),Q(1,10),0]]:
        for k in (1,2,7): print('literal module',p,k,module(p,k))
