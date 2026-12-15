#!/usr/bin/env python3
"""Exact finite corroboration of representative-direction and mixed-flat charges."""
from collections import Counter
from itertools import combinations
from random import Random

def all_flats(m):
    n=1<<m
    dirs=set()
    for a,b,c in combinations(range(1,n),3):
        s=frozenset((0,a,b,a^b,c,a^c,b^c,a^b^c))
        if len(s)==8:
            dirs.add(s)
    flats=set()
    for s in dirs:
        for x in range(n):
            flats.add(sum(1<<(x^v) for v in s))
    return sorted(flats)

def span_flat(e,f):
    x,y=e
    z,w=f
    a,b,c=x^y,x^z,x^w
    vals={x,x^a,x^b,x^c,x^a^b,x^a^c,x^b^c,x^a^b^c}
    assert len(vals)==8
    return sum(1<<v for v in vals)

def check(edges,m,flats,all_hyperplanes=False):
    K=1<<(m-1)
    assert sorted(x for e in edges for x in e)==list(range(2*K))
    dirs=[x^y for x,y in edges]
    mult=Counter(dirs)
    rep={}
    for i,d in enumerate(dirs):
        rep.setdefault(d,i)
    q=K-len(rep)
    D=sum(k*(k-1)//2 for k in mult.values())
    assert q<=D
    masks=[(1<<x)|(1<<y) for x,y in edges]
    occupied={}
    hist=Counter()
    for flat in flats:
        ids=tuple(i for i,mask in enumerate(masks) if flat&mask==mask)
        hist[len(ids)]+=1
        if len(ids)>=2:
            occupied[flat]=ids
    F=(K//2-2)*D+hist[2]+hist[3]
    assert 2*hist[0]==2*len(flats)-2*sum(r*n for r,n in hist.items())+K*(K-1)//2+F
    y=hist[2]+hist[3]
    triples=[]
    exceptional=0
    for d,e in combinations(sorted(rep),2):
        f=d^e
        if f<=e or f not in rep:
            continue
        ids=[rep[d],rep[e],rep[f]]
        defect=sum(len(occupied[span_flat(edges[i],edges[j])])<4
                   for i,j in combinations(ids,2))
        if defect<2:
            assert min(mult[d],mult[e],mult[f])>=2
            exceptional+=1
        triples.append((d,e,f,defect))
    assert 6*exceptional<=q*q
    assert 6*len(triples)<=3*(hist[2]+3*hist[3])+q*q

    def inside(d,h): return (d&h).bit_count()%2==0
    hs=sorted(range(1,2*K),key=lambda h:sum(inside(d,h) for d in rep))
    best=hs[0]
    b=K-sum(not inside(d,best) for d in rep)
    assert b*(K*K-q*q)<=K*(2*q*K-q*q+9*y)
    for h in hs if all_hyperplanes else hs[:3]+hs[-2:]:
        good={i for d,i in rep.items() if not inside(d,h)}
        g=len(good); b=K-g; z=b-q
        T={}
        ix={}
        for i in good:
            x,w=edges[i]
            if not inside(x,h):
                x,w=w,x
            T[x]=w
            ix[i]=x
        assert len(set(T.values()))==g
        assert len({x^w for x,w in T.items()})==g
        def success(i,j):
            x,u=ix[i],ix[j]
            return T.get(x^T[x]^T[u])==x^u^T[u]
        direct=sum(success(i,j) for i in good for j in good)
        assert 8*direct<=5*K*K if m%2==0 else True
        failures=0; gb_def=0; gb_full=0; gb_cross_full=0
        for ids in occupied.values():
            r=len(ids)
            G=[i for i in ids if i in good]
            B=[j for j in ids if j not in good]
            f=sum(not success(i,j) for i in G for j in G if i!=j)
            pairs=[(i,j) for i in G for j in B if dirs[i]!=dirs[j]]
            gb=len(pairs)
            gbc=sum(not inside(dirs[j],h) for i,j in pairs)
            failures+=f
            if r<4:
                assert 2*f+gb<=6
                gb_def+=gb
            else:
                assert 2*f<=gb+gbc
                gb_full+=gb
                gb_cross_full+=gbc
        assert failures==g*g-direct
        parallel=sum(mult[dirs[i]]-1 for i in good)
        assert gb_def+gb_full==g*b-parallel
        assert gb_cross_full<=g*q
        cross=[t for t in triples if sum(inside(v,h) for v in t[:3])==1]
        assert 2*len(cross)>=z*(K-2*b)
        assert gb_def>=len(cross)-exceptional
        if b<K/2:
            assert z*(K-2*b)*3<=9*y+q*q
        assert 6*direct>=6*K*K-12*b*K+3*b*b-6*q*K+9*b*q-18*y-q*q
    if m>=6 and m%2==0:
        assert (150*F+27*K*K)**2>=1029*K**4
    return exceptional

def main():
    rng=Random(15020261215)
    f4=all_flats(4)
    f6=all_flats(6)
    assert len(f4)==30 and len(f6)==11160
    exceptional_edges=[(0,1),(2,3),(4,6),(5,7),(8,11),(9,10),(12,13),(14,15)]
    assert check(exceptional_edges,4,f4,True)>0
    total=1
    for m,flats,ncases in ((4,f4,64),(6,f6,64)):
        n=1<<m
        check([(x,x+1) for x in range(0,n,2)],m,flats,m==4)
        total+=1
        for _ in range(ncases):
            points=list(range(n)); rng.shuffle(points)
            check(list(zip(points[::2],points[1::2])),m,flats,m==4)
            total+=1
        if m==6:
            T=[12,22,6,19,27,11,30,1,3,20,9,17,25,4,28,14,
               26,5,29,8,10,16,7,23,31,0,24,13,15,21,2,18]
            check([(x,32+t) for x,t in enumerate(T)],m,flats,True)
            total+=1
    from fractions import Fraction as Q
    d=Q(9,64)
    assert d*(1-2*d)/3>Q(1,30)
    assert Q(1,8)-2*d/3+d*d/6>Q(1,30)
    assert Q(1,3)*(1-Q(2,3))/3>Q(1,30)
    print(f"PASS: {total} full matching cases; exceptional triple control; exact charges and lower-bound arithmetic")

if __name__=="__main__":
    main()
