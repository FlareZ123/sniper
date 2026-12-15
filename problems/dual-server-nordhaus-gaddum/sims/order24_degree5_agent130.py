#!/usr/bin/env python3
"""Actual M=20,21, budget 9: exact degree-five closure and degree-six reduction.
No numerical optimizer. Graph reduction and scope in the companion manuscript.
"""
from functools import lru_cache as cache
from itertools import permutations
import residual_witness_agent23 as E
import order26_b7_low_agent30 as F

@cache(None)
def cap(M,d,r,s):
    return max(y for y in range(M+1-r-s)
        if E.cost(M,7,4,(d,2),3,(2,1),0,3,r,s,0,y)<=6-r-s)

def maximal(d):
    m=(1<<d)-1
    pairs=[(x,m^x) for x in range(1,m) if 2<=x.bit_count()<=d-2 and x<(m^x)]
    base=[x for x in range(1,m+1) if x.bit_count()>d-2]
    def rec(i,f):
        if i==len(pairs):
            yield tuple(sorted(f+base));return
        for a in pairs[i]:
            if all(a&x for x in f):yield from rec(i+1,f+[a])
    yield from rec(0,[])

def permute(F,P):
    return tuple(sorted(sum(1<<P[i] for i in range(len(P)) if x>>i&1) for x in F))

def minimal(F):
    return tuple(a for a in F if not any(x!=a and x&a==x for x in F))

def constraints(M,d,F,pair):
    ds=[]
    for A in minimal(F):
        r=A.bit_count()
        for B in range(1<<d):
            s=B.bit_count()
            if A&B or r+s>6:continue
            supp=tuple(i for i,f in enumerate(F) if f&B==0)
            ds.append(((supp,cap(M,d,r,s)+1),))
            if pair and r==2:
                K=6-r-s
                bad=tuple(i for i in supp if F[i]&A==A)
                ds.append(((supp,2*K+1),(bad,K+1)))
    return tuple(ds)

def feasible(F,ds,e):
    seen=set()
    def rec(v,total):
        if v in seen:return False
        seen.add(v);best=None
        for cs in ds:
            alt=[]
            for supp,t in cs:
                diff=t-sum(v[i] for i in supp)
                if diff<=0:break
                if supp and diff<=e-total:alt.append((supp,diff))
            else:
                if not alt:return False
                support=set(i for supp,t in alt for i in supp)
                score=(len(support),-min(t for supp,t in alt))
                if best is None or score<best[0]:best=(score,support)
        if best is None:return True
        if total==e:return False
        for i in sorted(best[1]):
            w=list(v);w[i]+=1
            if rec(tuple(w),total+1):return True
        return False
    return rec((0,)*len(F),0)

def verify_traces(M,d,e,expected):
    seen=set();nf=no=nh=ne=0
    for family in maximal(d):
        nf+=1
        if family in seen:continue
        no+=1
        seen.update(permute(family,P) for P in permutations(range(d)))
        amin=minimal(family)
        # Disjointness is monotone under projection; containing both reds is not.
        if not feasible(amin,constraints(M,d,amin,False),e):continue
        nh+=1
        if feasible(family,constraints(M,d,family,True),e):ne+=1
    assert (nf,no,nh,ne)==expected,(M,d,e,nf,no,nh,ne)
    print("PASS exact trace screen",M,d,e,nf,no,nh,ne,flush=True)

def verify_anchors(M,d,us):
    P,L=F.P,F.L
    P.M=L.M=M;P.b=L.b=7;P.g=L.g=4;P.t=L.t=3
    P.A=L.A=9;P.LG=L.LG=(2,1)
    expected={4:9,5:45,6:140,7:295,8:575}
    for u in us:
        row=F.check(d,u)
        assert row["counts"]["valid"]==expected[u] and not row["bad"],(M,d,u,row)
    print("PASS actual-order small anchors",M,d,list(us),flush=True)

if __name__=="__main__":
    for M in (20,21):
        verify_traces(M,5,12,(76,6,3,0))
        verify_traces(M,6,9,(2640,29,2,0))
        verify_anchors(M,5,range(4,M-12))
        verify_anchors(M,6,range(4,9))
    cases=[(a,b,c) for a in range(4,18) for b in range(a,18)
           for c in range(b,18) if a+b+c<=17]
    assert cases and all(4*a*b>18*(a-3)*(b-3) for a,b,c in cases)
    print("PASS triangle-core cross-class arithmetic",len(cases),flush=True)
