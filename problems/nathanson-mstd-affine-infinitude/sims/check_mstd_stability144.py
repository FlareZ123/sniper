#!/usr/bin/env python3
"""Exact diagnostics for A144's translated-simplex stability and mixed-rank lemmas."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import comb
from random import Random
from check_affine_half144 import add,sub,neg,canon,half_integral_universe


def rank(rows):
    piv={}
    for row in rows:
        row=list(map(Fraction,row))
        for i,v in sorted(piv.items()):
            c=row[i]
            if c: row=[x-c*y for x,y in zip(row,v)]
        i=next((i for i,x in enumerate(row) if x),None)
        if i is not None:
            c=row[i]; piv[i]=[x/c for x in row]
    return len(piv)


def check_partition(b,scale,C,t):
    B=[tuple(scale*(i==j) for j in range(b)) for i in range(b)]
    C=sorted(set(C)-set(B)); A=B+C; m=len(C); k=len(A)
    assert all(sum(x)==scale for x in A)
    roots={sub(x,y) for x,y in product(B,repeat=2) if x!=y}
    bs={add(x,y) for x,y in combinations_with_replacement(B,2)}
    R={frozenset((x,y)) for x,y in combinations(C,2) if sub(x,y) in roots}
    Q={frozenset((x,y)) for x,y in combinations(C,2) if add(x,y) in bs}
    U=set(C); blocks=[]; Ns=[]; negcenters=[]; Ps=[]; centers=[]
    while U:
        P=defaultdict(set); N=defaultdict(set)
        for x,y in product(sorted(U),B):
            P[sub(x,y)].add(x); N[add(x,y)].add(x)
        bigN=next(((w,N[w]) for w in sorted(N) if len(N[w])>=t),None)
        bigP=next(((v,P[v]) for v in sorted(P) if len(P[v])>=t),None)
        if bigN is not None:
            w,S=bigN; assert len(S)>=t
            Ns.append(S); negcenters.append(w); block=S
            U-=S
            for y in U:
                assert sum(frozenset((x,y)) in R for x in S)<=2
                assert sum(frozenset((x,y)) in Q for x in S)<=3
        elif bigP is not None:
            v,S=bigP; T=P.get(neg(v),set())-S
            assert v!=tuple(0 for _ in v)
            Ps.append((S,T)); centers.append((v,S))
            if T: centers.append((neg(v),T))
            block=S|T; U-=block
            for y in U:
                assert sum(frozenset((x,y)) in R for x in block)<=4
                assert sum(frozenset((x,y)) in Q for x in block)<=2
            assert sum(frozenset((x,y)) in R for x in S for y in T)<=2*len(T)
            assert all(frozenset((x,y)) in Q for x in S for y in T)
            assert sum(frozenset((x,y)) in Q for x,y in combinations(S,2))<=2*len(S)
            assert sum(frozenset((x,y)) in Q for x,y in combinations(T,2))<=2*len(T)
        else: break
        blocks.append(block)
    assert sum(map(len,blocks))+len(U)==m
    assert len(blocks)*t<=m
    assert len({v for v,S in centers})==len(centers)
    for S in Ns+[S for S,T in Ps]+[T for S,T in Ps]:
        assert all(frozenset((x,y)) in R for x,y in combinations(S,2))
    R_good=set().union(*(set(frozenset(e) for e in combinations(S,2)) for S in Ns+[S for S,T in Ps]+[T for S,T in Ps]))
    Q_good=set().union(*(set(frozenset((x,y)) for x in S for y in T) for S,T in Ps))
    R_bad=len(R-R_good); Q_bad=len(Q-Q_good)
    ru={e for e in R if e<=U}; qu={e for e in Q if e<=U}
    for x,y in combinations(U,2):
        cr=sum(frozenset((x,z)) in ru and frozenset((y,z)) in ru for z in U-{x,y})
        cq=sum(frozenset((x,z)) in qu and frozenset((y,z)) in qu for z in U-{x,y})
        assert cr<=(2*t if frozenset((x,y)) in ru else 4)
        if frozenset((x,y)) not in ru: assert cq<=1
    assert R_bad<=len(ru)+4*m*len(blocks)+2*m
    assert Q_bad<=len(qu)+3*m*len(blocks)+3*m
    n=len(U); er=len(ru); eq=len(qu)
    assert 2*er*er<=n*((2*t+1)*er+2*n*n)
    assert 2*eq*eq<=n*(n*er+comb(n,2)+eq)
    nv=Counter(sub(x,y) for x,y in product(C,B)); tw=Counter(add(x,y) for x,y in product(C,B))
    Ldir=sum(z-1 for z in nv.values()); Lopp=sum(nv[neg(v)]>0 for v in nv)//2
    Lsum=sum(z-1 for z in tw.values()); sqN=sum(comb(len(S),2) for S in Ns)
    pq=sum(len(S)*len(T) for S,T in Ps); hp=len(centers)
    assert Ldir<=sqN+R_bad+hp*m
    assert Lopp<=pq+2*Q_bad+m+len(Ps)
    specials=[]
    for v,S in centers:
        I=[sub(x,v) for x in S]
        vals={add(v,add(x,y)) for x,y in combinations(I,2)}
        assert len(vals)==comb(len(S),2)
        assert all(tw[w]>=2 for w in vals)
        specials.append(vals)
    assert all(len(s&u)<=b for s,u in combinations(specials,2))
    assert Lsum>=sum(map(len,specials))-b*comb(hp,2)
    delta=len({sub(x,y) for x,y in product(A,repeat=2)})-len({add(x,y) for x,y in combinations_with_replacement(A,2)})
    u=sum(c for v,c in nv.items() if v in roots)
    lower=(k-1)*(k-2)//2-m*m+m-2*(sqN+R_bad+hp*m+pq+2*Q_bad+m+len(Ps))-2*u+pq+sum(map(len,specials))-b*comb(hp,2)
    assert delta>=lower
    # New C-C differences between the largest two negative groups.
    if len(Ns)>=2:
        idx=sorted(range(len(Ns)),key=lambda i:-len(Ns[i]))
        i,j=idx[:2]; S,T=Ns[i],Ns[j]; s2,t2=len(S),len(T)
        v=sub(negcenters[i],negcenters[j]); assert any(v)
        I={sub(negcenters[i],x) for x in S}; J={sub(negcenters[j],x) for x in T}
        posfull={sub(x,v) for x in C if sub(x,v) in B}
        negfull={add(x,v) for x in C if add(x,v) in B}
        p=len(posfull); q=len(negfull)
        psel=next((len(U) for w,U in centers if w==v),0)
        qsel=next((len(U) for w,U in centers if w==neg(v)),0)
        # Full center intersections differ from selected positive sides
        # by at most two per earlier group and a small residual.
        assert p>=psel and q>=qsel
        assert p-psel<=4*len(blocks)+t and q-qsel<=4*len(blocks)+t
        cand={add(v,sub(y,x)) for x in I-negfull for y in J-posfull if x!=y}
        assert len(cand)==len(I-negfull)*len(J-posfull)-len((I-negfull)&(J-posfull))
        assert len(cand & {neg(x) for x in cand})<=2*b+2
        olds={canon(sub(x,y)) for x,y in product(B,repeat=2) if x!=y}|{canon(x) for x in nv}
        new={canon(x) for x in cand}-olds
        assert len(new)>=len(cand)-4*m-4*b-4
        assert new<={canon(sub(x,y)) for x,y in product(S,T)}
        assert delta>=lower+2*len(new)
        if 3*s2>=m+sum(len(S)+len(T) for S,T in Ps):
            nneg=sum(map(len,Ns))-s2; leftover=m-s2
            assert 2*(s2-qsel)>=nneg
            eff=sum(len(Ns[l])**2 for l in idx[1:])-2*(s2-qsel)*max(0,t2-psel)
            # The positive block imbalance cancels more of the residual benefit.
            assert 6*(2*eff-(psel-qsel)**2)<=2*leftover**2


def check_mixed(A):
    A=set(A); dim=len(next(iter(A))); zero=(0,)*dim
    F={x for x in A if neg(x) in A}; E=sorted(A-F); V=sorted({canon(x) for x in F if x!=zero})
    s=len(V); e=len(E); z=int(zero in F); k=len(A); assert k==2*s+e+z
    X=V+E; d=rank(X)
    # All mixed rows of l1 <=4.  Enumerate signed coordinate occurrences,
    # coalesce repeated indices, and keep precisely nontrivial mixed relations.
    affected=set(); rows=set(); signed=[(i,a) for i in range(len(X)) for a in [-1,1]]
    for n in range(1,5):
        for ss in combinations_with_replacement(signed,n):
            r=[0]*len(X)
            for i,a in ss: r[i]+=a
            if not any(r[s:]): continue
            if any(sum(r[i]*X[i][j] for i in range(len(X))) for j in range(dim)): continue
            rows.add(tuple(r)); affected.update(i for i in range(s) if r[i])
    t=rank(rows); assert t+d<=s+e; assert len(affected)<=3*t
    r=s-len(affected)
    sums={add(x,y) for x,y in combinations_with_replacement(A,2)}
    diffs={sub(x,y) for x,y in product(A,repeat=2)}
    clean=[x for i,x in enumerate(V) if i not in affected]
    bad=[sub(v,x) for u in clean for v in [u,neg(u)] for x in E]
    assert len(set(bad))==len(bad)==2*e*r
    assert set(bad)<=diffs-sums
    assert sums-diffs<={add(x,y) for x,y in combinations_with_replacement(E,2)}
    if len(sums)>len(diffs):
        assert e>0 and 4*r<e+1
        assert 12*d<4*k+9*e+1
    # Build connected components of a basis of mixed rows, not of all rows.
    basis=[]; h=0
    for row in sorted(rows):
        j=rank(basis+[row])
        if j>h: basis.append(row); h=j
    assert h==t
    par=list(range(s+e))
    def root(i):
        while par[i]!=i: par[i]=par[par[i]]; i=par[i]
        return i
    for row in basis:
        I=[i for i,a in enumerate(row) if a]
        for i in I[1:]: par[root(i)]=root(I[0])
    for row in rows:
        assert len({root(i) for i,a in enumerate(row) if a})==1
    sc=Counter(root(i) for i in range(s)); ec=Counter(root(i) for i in range(s,s+e))
    hc=Counter(root(next(i for i,a in enumerate(row) if a)) for row in basis)
    for c in set(sc)|set(ec): assert sc[c]+ec[c]-1<=3*hc[c]
    bad=[sub(v,x) for i,u in enumerate(V) for v in [u,neg(u)] for j,x in enumerate(E) if root(i)!=root(s+j)]
    assert len(bad)==2*sum(sc[c]*(e-ec[c]) for c in sc)
    assert len(set(bad))==len(bad) and set(bad)<=diffs-sums
    if len(sums)>len(diffs) and 2*s>=3*e+1:
        assert 12*d<4*k+5*e+5


def main():
    rng=Random(1441819); n=0
    # Deliberately plant multiple positive companion groups and negative groups.
    for _ in range(2500):
        b=rng.randrange(2,9); scale=rng.choice([1,2,3]); B=[tuple(scale*(i==j) for j in range(b)) for i in range(b)]
        C=[]
        for j in range(rng.randrange(1,5)):
            v=[rng.randrange(-scale,scale+1) for i in range(b-1)]; v.append(-sum(v)); v=tuple(v)
            if rng.randrange(2):
                for w in [v,neg(v)]: C.extend(add(w,x) for x in B if rng.random()<0.65)
            else:
                w=add(v,add(B[0],B[-1])); C.extend(sub(w,x) for x in B if rng.random()<0.8)
        for j in range(rng.randrange(4)):
            v=[rng.randrange(-2*scale,2*scale+1) for i in range(b-1)]; v.append(scale-sum(v)); C.append(tuple(v))
        check_partition(b,scale,C,rng.randrange(2,6)); n+=1
    for C in combinations(half_integral_universe(3),4):
        check_partition(3,2,C,2); n+=1
    mixed=0
    for _ in range(180):
        dim=rng.randrange(1,5); zero=(0,)*dim
        A={zero} if rng.randrange(2) else set()
        for j in range(rng.randrange(1,5)):
            v=tuple(rng.randrange(-2,3) for i in range(dim)); A.update([v,neg(v)])
        for j in range(rng.randrange(1,5)):
            A.add(tuple(rng.randrange(-3,4) for i in range(dim)))
        check_mixed(A); mixed+=1
    check_mixed({(x-7,) for x in [0,2,3,4,7,11,12,14]}); mixed+=1
    print(f'PASS {n} translated-simplex partitions and {mixed} exact mixed-rank configurations')

if __name__=='__main__': main()
