#!/usr/bin/env python3
"""Exact scalar/coupled profile certificate for the weighted F17 mass187 empty-plane theorem.
Run: python3 seventeen_187_empty48.py profiles48.txt
Input is exhaustive output of seventeen_187_profiles48.cpp.
"""
from itertools import combinations, product
from collections import Counter
import sys
P=17; INV=[0]+[pow(i,-1,P) for i in range(1,P)]

def representatives(t):
    sets={sum(1<<a for a in c) for c in combinations(range(P),P-t)}
    reps=[]
    while sets:
        x=min(sets); reps.append(x)
        xs=[i for i in range(P) if x>>i&1]
        for a in range(1,P):
            for b in range(P):
                sets.discard(sum(1<<((a*i+b)%P) for i in xs))
    return reps

def calc(mask):
    zs=[i for i in range(P) if not(mask>>i&1)]
    w=[]
    for z in zs:
        a=1
        for x in zs:
            if x!=z: a=a*(z-x)%P
        w.append(INV[a])
    return zs,w

def patterns(zs,w,d,light):
    allowed={0:0,1:2,16:2,8:9,9:9}; vs=set()
    for cs in product(range(P),repeat=d+1):
        a=[]
        for i in light:
            val=0
            for c in reversed(cs): val=(val*zs[i]+c)%P
            r=w[i]*val%P
            if r not in allowed: break
            a.append(allowed[r])
        else: vs.add(tuple(a))
    return sorted(vs)

def in_span(vs,v,p=101):
    d={}
    def reduce(x,insert):
        x=list(x)
        for i in range(len(x)):
            if x[i]%p:
                if i not in d:
                    if insert:
                        f=pow(x[i]%p,-1,p);d[i]=[(a*f)%p for a in x]
                    return False
                f=x[i]%p;x=[(a-f*b)%p for a,b in zip(x,d[i])]
        return True
    for x in vs: reduce(x,True)
    return reduce(v,False),len(d)

def polycoef(v,d):
    return (-sum(v[s]*pow(s,16-d,17) for s in range(P)))%P

def read_profiles(path):
    byc={i:set() for i in range(1,P)}; seen=set(); hist=Counter();classic=set()
    for l in open(path):
        d,pa,lg,txt=l.split();d,pa,lg=map(int,(d,pa,lg))
        v=tuple(int(x,16) for x in txt)
        assert len(v)==P and sum(v)==P and v not in seen;seen.add(v)
        assert pa==sum(x*(x-1)//2 for x in v) and lg==max(v)
        assert max((i for i in range(1,17) if polycoef(v,i)),default=0)==d
        hist[d,pa,lg]+=1
        if d<=9: classic.add(v)
        else:
            assert d==10 and pa>=8
            if polycoef(v,9)==0: byc[polycoef(v,10)].add(polycoef(v,8))
    expected={(1,)*P}
    for c,sg,k in product(range(P),(1,-1),(1,9)):
        expected.add(tuple(k*(1+sg*pow((s-c)%P,8,P))%P for s in range(P)))
    assert classic==expected and len(classic)==69 and len(seen)==885
    assert hist==Counter({(0,0,1):1,(8,8,2):34,(8,36,9):34,
                         (10,8,3):136,(10,9,3):136,(10,10,3):272,
                         (10,14,5):136,(10,23,5):136})
    assert sum(map(len,byc.values()))>0 and all(byc.values())
    return byc

def lagrange(zs,k):
    M=[]
    for z in zs[k:]:
        row=[]
        for i in range(k):
            x=1
            for j in range(k):
                if i!=j:x=x*(z-zs[j])*INV[(zs[i]-zs[j])%P]%P
            row.append(x)
        M.append(row)
    return M

def degree10(zs,w,byc):
    mat=lagrange(zs,3)
    for c in (1,3):
        # After centering all degree-9 coefficients, the degree-8 numerator
        # must be quadratic. Test all first-three values and interpolate.
        vals=[{a*INV[wi]%P for a in byc[c*wi%P]} for wi in w]
        for p in product(*vals[:3]):
            rr=[sum(a*b for a,b in zip(row,p))%P for row in mat]
            assert any(r not in v for r,v in zip(rr,vals[3:]))

def heavy_tables():
    expected={1:{(0,1,17),(0,2,34)},2:{(0,2,34)},3:set(),4:set(),5:set(),6:set(),
              7:{(0,10,34)},8:{(0,9,17),(0,10,34)}}
    for c in range(1,9):
        results=set()
        for L,D in product(range(P),repeat=2):
            mass=sum((D+L*s+c*pow(s,8,P))%P for s in range(P))
            if mass<=34: results.add((L,D,mass))
        assert results==expected[c]
    for c in (8,9):
        got={D:sum((D+c*pow(s,8,P))%P for s in range(P)) for D in range(P)}
        assert {D:m for D,m in got.items() if m<=51}=={9:17,10:34,11:51}
    # For degree at most four, normalize nonzero quartic leading coefficient
    # by input scaling, and eliminate the cubic term by input translation.
    for a,b,c,d in product((1,2,3,6),range(P),range(P),range(P)):
        assert sum((a*s**4+b*s*s+c*s+d)%P for s in range(P))>34

def main():
    byc=read_profiles(sys.argv[1]);heavy_tables()
    for t in (10,11):
        reps=representatives(t); hist=Counter()
        assert len(reps)==(75 if t==10 else 49)
        for mask in reps:
            zs,w=calc(mask)
            if t==11: degree10(zs,w,byc)
            for h in (range(t) if t==10 else [-1]):
                light=[i for i in range(t) if i!=h]
                pat=patterns(zs,w,t-9,light)
                isp,rank=in_span(pat,[34]*len(light))
                assert not isp
                hist[len(pat),rank]+=1
        print('t',t,'representatives',len(reps),'cases',sum(hist.values()),'hist',sorted(hist.items()))
    print('MASS187 EMPTY-PLANE CERTIFICATE PASS: 885 profiles, 98 centered leading-coefficient cases, 750+49 modular rank obstructions')
if __name__=='__main__':main()
