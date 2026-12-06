#!/usr/bin/env python3
"""Exact finite census, certificates, and independent slot/positivity diagnostics.

No solver, nonstandard library, floating-point, or guessed coefficient bounds.
Run python3 sims/singly_anchored_mak_agent17.py [max diagnostic order, default 7].
The unbounded generating-function proofs and finite equality lemma are in the manuscript.
"""
from collections import Counter, defaultdict
from itertools import permutations, product, combinations
from math import factorial
from fractions import Fraction
import sys

PATS = tuple(permutations((1,2,3)))
INDEX = {p:i for i,p in enumerate(PATS)}
def std(w): return tuple(1+sum(y<x for y in w) for x in w)
def typ(w): return INDEX[std(w)]
def inv(w): return sum(x>y for i,x in enumerate(w) for y in w[i+1:])
def mak(w):
    return sum(1+sum(x<w[i] for x in w[i+2:])+sum(x<w[i+1] for x in w[:i])
               for i in range(len(w)-1) if w[i]>w[i+1])
def feat(w):
    aa,bb=[0]*6,[0]*6
    for j in range(2,len(w)):
        aa[typ((w[0],w[1],w[j]))]+=1
        bb[typ((w[0],w[j-1],w[j]))]+=1
    return mak(w),tuple(a-b for a,b in zip(aa,bb)),tuple(bb)
def score(f,key):
    m,ab,b=f; s,a=key
    return m+sum(x*y for x,y in zip(a,ab))+sum(x*y for x,y in zip(s,b))
def words(n): return permutations(range(1,n+1))
def hist(n): return Counter(inv(w) for w in words(n))

R4=[(mak(w),typ(w[:3]),typ((w[0],w[1],w[3])),typ((w[0],w[2],w[3]))) for w in words(4)]
T4=hist(4)
def component(s, inds):
    p=inds[0]; bounds=[]
    for i in inds[1:]:
        lowers,uppers=[],[]
        for m,j,a,b in R4:
            base=m+s[j]+s[b]
            if (a,b)==(i,p): lowers.append(-base); uppers.append(6-base)
            if (a,b)==(p,i): lowers.append(base-6); uppers.append(base)
        assert lowers and uppers
        bounds.append(range(max(lowers),min(uppers)+1))
    result=[]
    rows=[(m+s[j]+s[b],a,b) for m,j,a,b in R4 if a in inds]
    assert all(b in inds for _,_,b in rows)
    for v in product(*bounds):
        a=dict(zip(inds,(0,)+v))
        h=Counter(m+a[i]-a[j] for m,i,j in rows)
        if all(0<=k<=6 and c<=T4[k] for k,c in h.items()):
            result.append((tuple(a[i] for i in inds),tuple(h[k] for k in range(7))))
    return result
def census():
    m3=tuple(mak(w) for w in PATS)
    z=sorted(set(permutations((0,1,1,2,2,3))))
    assert len(z)==180
    four=[]
    for zz in z:
        s=tuple(x-y for x,y in zip(zz,m3))
        lo=component(s,(0,1,2)); hi=component(s,(3,4,5))
        hmap=defaultdict(list)
        for a,h in hi: hmap[h].append(a)
        for a,h in lo:
            for b in hmap[tuple(T4[k]-h[k] for k in range(7))]:
                four.append((s,a+b))
    assert len(four)==len(set(four))==268
    f5=list(map(feat,words(5))); t5=hist(5)
    five=sorted(k for k in four if Counter(score(f,k) for f in f5)==t5)
    assert len(five)==13
    witness=((0,-1,0,2,0,-1),(0,-1,1,0,0,0))
    assert witness in four and witness not in five
    assert Counter(score(f,witness) for f in f5)[11]==1
    return five

KEYS=[
 ((0,-1,0,1,0,0),(0,0,0,0,-1,-1)),
 ((0,-1,0,1,0,0),(0,0,0,0,0,0)),
 ((0,-1,1,0,0,0),(0,0,0,0,0,0)),
 ((0,-1,1,1,-1,0),(0,0,1,0,-2,-1)),
 ((0,-1,1,1,-1,0),(0,0,1,0,-1,-1)),
 ((0,0,0,0,0,0),(0,0,0,0,-1,-1)),
 ((0,0,0,0,0,0),(0,0,0,0,0,0)),
 ((0,0,0,0,0,0),(0,1,0,0,0,0)),
 ((0,0,0,1,-1,0),(0,0,0,0,0,0)),
 ((0,0,0,2,-1,-1),(0,0,0,0,-1,-1)),
 ((0,0,1,0,-1,0),(0,0,0,0,0,0)),
 ((0,0,1,0,-1,0),(0,1,1,0,-1,0)),
 ((1,-1,1,-1,0,0),(0,0,0,0,1,1))]
POS={
 1:"^2-1$ 1-32 ^2-13 ^23-1 31-2 32-1 ^3-21",
 2:"^21 1-32 ^2-31 ^2-31 31-2 32-1 ^3-21",
 3:"^21 1-32 ^2-13 ^2-31 31-2 32-1 ^3-21",
 6:"^21 1-32 ^1-32 ^23-1 31-2 32-1 ^3-21",
 7:"21 31-2 32-1 1-32",
 8:"^2-1$ ^13-2 1-32 ^2-13 31-2 32-1 ^3-21",
 9:"^21 13-2 1-32 ^2-31 ^2-31 32-1 ^3-21",
 10:"^2-1$ 13-2 1-32 ^2-13 ^23-1 ^2-31 32-1",
 11:"^21 13-2 1-32 ^2-13 ^2-31 32-1 ^3-21"}
def parse(p):
    l,r=p.startswith("^"),p.endswith("$")
    p=p.strip("^$")
    digits=tuple(map(int,p.replace("-","")))
    mask=0;j=0
    for i,c in enumerate(p):
        if c.isdigit():
            if i+1<len(p) and p[i+1].isdigit(): mask|=1<<j
            j+=1
    return (digits,mask,int(l),int(r))
def pattern_features(w):
    n=len(w); h=Counter()
    for d in range(1,min(3,n)+1):
        for js in combinations(range(n),d):
            p=std(tuple(w[j] for j in js))
            adj=sum(1<<j for j in range(d-1) if js[j]+1==js[j+1])
            for mask in range(1<<(d-1)):
                if mask&adj != mask: continue
                for l in range(1+(js[0]==0)):
                    for r in range(1+(js[-1]==n-1)):
                        h[p,mask,l,r]+=1
    return h
def separator(terms, ids):
    sums=Counter(); values=[0]*len(ids)
    for text,c in terms:
        w=tuple(map(int,text)); h=pattern_features(w)
        for p,num in h.items(): sums[p]+=c*num
        for j,i in enumerate(ids): values[j]+=c*score(feat(w),KEYS[i-1])
    assert all(x>=0 for x in sums.values()) and values==[-1]*len(ids)
def reduced(w):
    a,b=w[:2]; v=w[1:]; m=len(v); L=a-1; H=m-L; I=int(b<a)
    low=[x<a for x in v]
    crossHL=sum(not x and y for x,y in zip(low,low[1:]))
    crossLH=sum(x and not y for x,y in zip(low,low[1:]))
    DH=sum(x>y and y>a for x,y in zip(v,v[1:]))
    DL=sum(x>y and x<a for x,y in zip(v,v[1:]))
    KL=DL+crossHL; K=KL+DH
    R=sum(sum(y<a for y in v[i+2:]) for i in range(m-1) if v[i]>a>v[i+1])
    S=sum(sum(y<a for y in v[i+2:]) for i in range(m-1) if v[i]<a<v[i+1])
    assert (1-I)*L==crossHL+R-S
    mv=mak(std(v))
    g=(L,L*I+crossHL,L*I+crossLH,L if not I else H+b,
       KL+(H+1)*I,L-crossHL+DH,L*I+DH,b-a-1 if not I else L,
       K-L+(L+1)*I+crossHL,I+2*crossHL+DH,K-L+(L+1)*I+crossLH,
       b-a-1 if not I else H+b,(2*L+1)*I+H-L-1-DH)
    assert mv+g[8]==mv-R+K+I+S
    assert mv+g[10]==mv-R+K-crossHL+crossLH+I+S
    assert mv+g[12]==mv-DH-crossHL-R+H-(1-I)+L*I+S
    assert mv-R>=0 and mv-DH-crossHL-R>=0
    return tuple(mv+x for x in g)
def slot_states(m,q,shift):
    states={(1,0,0):1}
    for x in range(1,m+1):
        nxt=defaultdict(int)
        for (h,i,j),w in states.items():
            for k in range(1,h+1):
                for l,r in product(range(2),repeat=2):
                    nxt[h+1-l-r,int(i or (k==1 and l)),int(j or (k==h and r))]+=w*q**((x+shift)*(1-l)+k-1)
        states=nxt
    return states
def qfact(m,q):
    ans=1
    for i in range(1,m+1): ans*=sum(q**j for j in range(i))
    return ans
def slot_diagnostics():
    for q in (2,3,5):
        for m in range(1,11):
            for shift in (-1,0,1):
                states=slot_states(m,q,shift)
                for k in range(m+1):
                    b=states.get((k,1,1),0)
                    assert states.get((k+1,1,0),0)==b
                    assert states.get((k+1,0,1),0)==q**(m+shift)*b
                    assert states.get((k+2,0,0),0)==q**(m+shift)*b
                if shift==0:
                    coeff=[qfact(m,q)]
                    for i in range(1,m):
                        coeff=[(coeff[j] if j<len(coeff) else 0)+(q**i*coeff[j-1] if j else 0) for j in range(len(coeff)+1)]
                    assert all(states.get((k,1,1),0)==x for k,x in enumerate(coeff))
def main():
    assert census()==KEYS
    separator([("1243",1),("1432",1),("4123",-1),("12345",1),
               ("12543",-1),("13524",1),("15234",-1),("51234",1)],(4,5,12))
    separator([("132",1),("3412",1),("4132",-1),("4213",1),
               ("4231",1),("4312",-1)],(13,))
    N=max(7,int(sys.argv[1]) if len(sys.argv)>1 else 7)
    checked=0; positives=0; rankchecks=0
    pos={i:Counter(map(parse,s.split())) for i,s in POS.items()}
    for n in range(1,N+1):
        hs=[Counter() for _ in KEYS]
        for w in words(n):
            f=feat(w); vals=tuple(score(f,k) for k in KEYS)
            if n>=2: assert vals==reduced(w)
            if n<=7:
                h=pattern_features(w)
                for i,terms in pos.items():
                    assert vals[i-1]==sum(c*h[p] for p,c in terms.items())
                    positives+=1
            for j,x in enumerate(vals): hs[j][x]+=1
            checked+=1
        assert all(h==hist(n) for h in hs)
        if n>=2:
            for v in words(n-1):
                arr=[[],[],[],[]]
                mv=mak(v)
                for a in range(1,n+1):
                    w=(a,)+tuple(x+(x>=a) for x in v)
                    f=feat(w)
                    for k,i in enumerate((1,4,8,12)): arr[k].append(score(f,KEYS[i-1])-mv)
                assert all(sorted(a)==list(range(n)) for a in arr)
                rankchecks+=4
    slot_diagnostics()
    print("PASS 180 S3 assignments / 268 S4 / 13 S5; sharp witness; two exact real separators")
    print("PASS",checked,"words",positives,"positive length-3 equalities",rankchecks,"rank-code fibers; 90 slot-state tables")
if __name__=="__main__": main()
