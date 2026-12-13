#!/usr/bin/env python3
"""Exact order-31 completion: finite intersecting families and small profiles.

No numerical optimization or third-party dependency is used for verification.
Run in sims/ against the canonical inherited modules.
"""
from functools import lru_cache as cache, reduce
from itertools import combinations, permutations
from fractions import Fraction as Q
from math import comb
import residual_witness_agent23 as E
import order31_intersecting_traces_agent23 as P

def bits(x):
    while x:
        q=x&-x
        yield q.bit_length()-1
        x^=q

def intersection(a):
    return reduce(int.__and__,a)

def maximal_orbits(D, masks):
    """Enumerate all maximal intersecting families, quotient by S_D."""
    pos={a:i for i,a in enumerate(masks)}
    adj=tuple(sum(1<<j for j,b in enumerate(masks) if i!=j and a&b)
              for i,a in enumerate(masks))
    def bk(R,P,X):
        if not P and not X:
            yield R
            return
        u=max(bits(P|X),key=lambda j:(P&adj[j]).bit_count())
        for i in bits(P&~adj[u]):
            q=1<<i
            yield from bk(R|q,P&adj[i],X&adj[i])
            P^=q
            X|=q
    fs=set(bk(0,(1<<len(masks))-1,0))
    count=len(fs)
    reps=[]
    maps=[tuple(1<<pos[sum(1<<pi[j] for j in bits(a))] for a in masks)
          for pi in permutations(range(D))]
    while fs:
        f=min(fs)
        I=tuple(bits(f))
        reps.append(f)
        fs-=set(sum(m[i] for i in I) for m in maps)
    return count,tuple(reps)

@cache(None)
def cap(d,l,r,s):
    return max(y for y in range(29-r-s)
               if E.cost(28,7,4,(d,l),3,(3,1),3,3,r,s,0,y)<=9-r-s)

# Only the nonuniform mixtures need stored witnesses. The rest are found
# by exact uniform allocation search. Family masks use numeric ordering of
# subsets of [6] of cardinality >=2.
W6={
131116563299542863: [(3,4,'1/4'),(3,8,'1/4'),(5,2,'1/4'),(6,1,'1/4')],
132101740750874459: [(3,12,'5/18'),(5,10,'5/18'),(9,6,'5/18'),(14,1,'1/6')],
132106138797385051: [(3,28,'7/33'),(5,26,'7/33'),(9,22,'7/33'),(30,33,'4/33'),(46,17,'4/33'),(49,14,'4/33')],
132242461059426123: [(3,12,'2/7'),(5,10,'2/7'),(14,17,'1/7'),(22,9,'1/7'),(25,6,'1/7')],
132242463206385483: [(3,12,'5/18'),(5,10,'5/18'),(14,49,'1/9'),(22,41,'1/9'),(38,25,'1/9'),(57,6,'1/9')],
132242478239229771: [(3,12,'10/37'),(5,10,'10/37'),(14,17,'5/37'),(25,38,'4/37'),(41,22,'4/37'),(54,9,'4/37')],
132246876285740363: [(3,28,'7/38'),(5,26,'7/38'),(25,38,'2/19'),(30,33,'2/19'),(41,22,'2/19'),(46,17,'2/19'),(49,14,'2/19'),(54,9,'2/19')],
}

def six_score(F,mini,rows):
    assert all(A in F and not A&B and 0<=B<64 and Q(w)>=0 for A,B,w in rows)
    assert sum(Q(w) for A,B,w in rows)==1
    return max(sum(18*Q(w)*int(not S&B)/(cap(6,2,A.bit_count(),B.bit_count())+1)
                   for A,B,w in rows) for S in mini)

def six_family(f,masks):
    F=tuple(masks[i] for i in bits(f))
    mini=tuple(a for a in F if not any(a!=b and a&b==b for b in F))
    rows=[]
    for A in mini:
        for B in range(64):
            if A&B:continue
            r,s=A.bit_count(),B.bit_count()
            scores=tuple(Q(18*int(not S&B),cap(6,2,r,s)+1) for S in mini)
            if max(scores)<1:return max(scores)
            if scores not in [x[2] for x in rows]:rows.append((A,B,scores))
    for r in range(2,7):
        for s in range(7-r):
            Z=[x for x in rows if x[0].bit_count()==r and x[1].bit_count()==s]
            if Z:
                z=max(sum(x[2][i] for x in Z)/len(Z) for i in range(len(mini)))
                if z<1:return z
    assert f in W6,("missing exact six-family witness",f)
    return six_score(F,mini,W6[f])

def verify_six():
    masks=tuple(a for a in range(1,64) if a.bit_count()>=2)
    count,reps=maximal_orbits(6,masks)
    assert (count,len(reps))==(2640,29)
    scores=[six_family(f,masks) for f in reps]
    assert max(scores)<1
    print("PASS arbitrary-triple degree 6",count,len(reps),"worst",max(scores),flush=True)

# Degree eight, pair-common count at least three. In the hard branch
# there are at most 16 exterior traces and at most two of size >=4.
T8=tuple(sum(1<<j for j in c) for c in combinations(range(8),3))
L8=tuple(a for a in range(1,256) if a.bit_count()>=4)
S8=tuple(a for a in range(1,256) if a<(255^a))
B8=tuple(a for a in S8 if a.bit_count()==4)
SCORES8={a:tuple(Q(int(not(s&a) or not(s&(255^a))),2) for s in range(256))
         for a in S8}

@cache(None)
def red8(A,B):
    return tuple(Q(int(not(s&B)),cap(8,3,A.bit_count(),B.bit_count())+1)
                 for s in range(256))

def bound8(f,large,scores):
    v=[scores[a] for a in f]
    mx=max(v)
    ml=max((scores[a] for a in large),default=Q(0))
    m=len(f)
    return sum(v)+(16-m)*mx+min(2,16-m)*max(Q(0),ml-mx)

def average8(keys,table):
    return tuple(sum(table(k)[s] for k in keys)/len(keys) for s in range(256))

def eight_family(f):
    good=[a for a in B8 if all(a&b and (255^a)&b for b in f)]
    if len(good)>=2:
        # All triples split. Each larger trace is mono in at most one
        # of two distinct balanced splits; the score is at most 1/2.
        return Q(1,2),"two-balanced"
    large=tuple(a for a in L8 if all(a&b for b in f))
    for splits in (B8,S8):
        counts=[sum(not(a&b) or not((255^a)&b) for b in f) for a in splits]
        keys=[a for a,c in zip(splits,counts) if c==min(counts)]
        z=bound8(f,large,average8(keys,SCORES8.__getitem__))
        if z<1:return z,"split"
    for s in range(1,6):
        keys=[(A,B) for A in f for B in range(1,256)
              if not A&B and B.bit_count()==s]
        counts=[sum(not b&k[1] for b in f) for k in keys]
        opt=[k for k,c in zip(keys,counts) if c==min(counts)]
        for ks in (keys,opt):
            z=bound8(f,large,average8(ks,lambda k:red8(*k)))
            if z<1:return z,"red"
    raise AssertionError(("unresolved degree-eight family",f))

def verify_eight():
    count,reps=maximal_orbits(8,T8)
    assert (count,len(reps))==(23936,15)
    allfs=set()
    for mf in reps:
        F=tuple(T8[i] for i in bits(mf))
        if intersection(F):continue
        assert len(F)<=16
        for u in range(1,1<<len(F)):
            f=tuple(F[i] for i in bits(u))
            if not intersection(f):allfs.add(tuple(sorted(f)))
    assert len(allfs)==103251
    counts={}
    worst=Q(0)
    for f in sorted(allfs,key=lambda f:(len(f),f)):
        z,tag=eight_family(f)
        assert z<1
        counts[tag]=counts.get(tag,0)+1
        worst=max(worst,z)
    assert counts=={"two-balanced":97196,"red":52,"split":6003}
    assert worst==Q(41,42)
    print("PASS degree 8",count,len(reps),len(allfs),counts,"worst",worst,flush=True)

def verify_ten_constants():
    # Balanced splits are unordered.
    P0,Q0=3,12
    splits=tuple(a for a in range(1,1024) if a.bit_count()==5 and a<(1023^a))
    def cross(a,B):return bool(a&B) and bool((1023^a)&B)
    good=tuple(a for a in splits if cross(a,P0) or cross(a,Q0))
    assert len(splits)==126 and len(good)==100
    for S in range(1,1024):
        if S.bit_count()<4:continue
        mono=sum(not cross(a,S) for a in good)
        assert mono<=6
        if S.bit_count()!=4 or not(cross_trace(S,P0) and cross_trace(S,Q0)):
            assert mono<=5
    assert 5*17+12<100
    assert Q(17,21)+Q(1,6)<1
    # Expected red+blue defects when four red and four blue out of ten.
    for e in range(0,17):
        for h in range(6,11):
            for I in (0,1):
                if e< h+I:continue
                if e==16 and h==6 and I==0:continue
                assert Q(17+e-h-I,14)+Q(10+h,126)<2
    print("PASS degree 10 counting constants",flush=True)

def cross_trace(S,P):
    return (S&P).bit_count()==1

def main():
    # These arbitrary-triple repair inequalities supplement the prior
    # small-profile and d=4,5 checks.
    assert E.cost(28,7,4,(3,2),3,(3,1),3,3,2,1,0,8)<=6
    verify_six()
    verify_eight()
    verify_ten_constants()
    # Only small-profile checks needed by the stronger six-family theorem.
    for d,r,s,k,y in ((4,2,2,5,8),(5,2,3,4,6),(5,3,2,4,4)):
        assert E.cost(28,7,4,(d,2),3,(3,1),3,3,r,s,0,y)<=k
    P.check_range(4,2,7,False)
    P.check_range(6,2,9,True)
    assert P.mono(7,2,10)
    P.check_range(7,2,9,True)
    P.check_range(8,3,11,True)
    for d,l,umax,u0 in ((9,3,11,12),(10,4,11,None),(11,4,11,12),(12,4,8,9)):
        if u0 is not None:assert P.mono(d,l,u0)
        P.check_range(d,l,umax,True)
    print("PASS order-31 all nine residual rows",flush=True)

if __name__=="__main__":main()
