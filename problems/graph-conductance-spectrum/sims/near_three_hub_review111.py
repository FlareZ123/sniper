#!/usr/bin/env python3
"""Independent exact labelled residual-edge certificate. Python 3, stdlib only."""
from itertools import product
from fractions import Fraction
from collections import Counter

P = ((1,5),(2,1),(3,6),(4,11),(5,16))
EXPECTED = {(1,5,5),(1,5,14),(1,5,23),(1,5,32),(1,5,41),
            (2,1,1),(2,1,10),(2,1,19),
            (3,6,6),(3,6,15),(3,6,24),
            (4,2,11),(5,7,16)}

def patterns():
    for h in range(8):
        for f in range((h.bit_count()+1)//2+1):
            for a in product(range(1,7), repeat=f):
                yield h,a,False
    for a,b in product(range(8),repeat=2):
        if a or b:
            yield 7,(a,b),True
            for c in range(1,7):
                yield 7,(a,b,c),True

def edges(p):
    h,a,e=p
    ed=[(i,j) for k,(i,j) in enumerate(((0,1),(0,2),(1,2))) if (h>>k)&1]
    ed += [(i,j+3) for j,mask in enumerate(a) for i in range(3) if (mask>>i)&1]
    if e: ed.append((3,4))
    return ed

def cuts(p):
    ed=edges(p); f=len(p[1]); M=len(ed)
    for subset in range(1<<f):
        for hub in (0,1,2,4):
            mask=(subset<<3)|hub
            if not mask: continue
            a=b=c=0
            for i,j in ed:
                x,y=bool(mask&(1<<i)),bool(mask&(1<<j))
                if x and y:a+=1
                elif not x and not y:b+=1
                else:c+=1
            assert a+b+c==M
            yield bool(hub),a,b,c

def counts(cut,z,q):
    hub,a,b,c=cut
    if hub:return a+q,b+2*(z-q),c+z+q
    return a,b+3*(z-q),c+3*q

def ratio(cut,z,q):
    a,b,c=counts(cut,z,q)
    return Fraction(c,c+2*min(a,b))

def ceildiv(a,b):return -((-a)//b)

def low_at(cut,z):
    hub,a,b,c=cut
    if not hub:return 2*c<=5*min(a,b+3*z)
    l=max(0,ceildiv(2*c+2*z-5*a,3))
    u=min(z,(5*b+8*z-2*c)//12)
    return l<=u

def low_onset(cut,z0):
    """Least t>=0 with low cut for z=z0+3t; None if never."""
    hub,a,b,c=cut
    if not hub:
        if 2*c>5*a:return None
        return max(0,ceildiv(2*c-5*b-15*z0,45))
    l=ceildiv(2*c+2*z0-5*a,3)
    u=(5*b+8*z0-2*c)//12
    if l>u:return None
    return max(0,l-z0,ceildiv(-u,2))

def exact_min(cs,z):
    return min(ratio(c,z,q) for c in cs for q in range(z+1))

def candidate_min(c,z):
    hub,a,b,x=c
    if not hub:return ratio(c,z,0)
    q=max(0,min(z,(2*z+b-a)//3))
    return min(ratio(c,z,0),ratio(c,z,q))

def inP(v):
    if v<=Fraction(5,9):return False
    for g,D in P:
        den=Fraction(2*g,9)/(v-Fraction(5,9))
        if den.denominator==1 and den>=D and (den-D)%9==0:return True
    return False

def main():
    ps=list(patterns()); assert len(ps)==527
    records=set(); high=0; hist=Counter(); finite=Counter(); badfinite=[]; checks=0
    for p in ps:
        M=len(edges(p));cs=list(cuts(p)); assert cs
        # All positive z below M, not just A101's M<=6z interval.
        for z in range(1,max(1,M)):
            val=exact_min(cs,z); assert val==min(candidate_min(c,z) for c in cs)
            if val>Fraction(5,9):
                finite[val]+=1
                assert M<=10
                assert inP(val) or val==Fraction(5,7),(p,z,val)
                if M>6*z:badfinite.append((p,z,M,val))
        for rho in range(3):
            base=max(1,M);z0=base+(rho-base)%3;m0=3*z0+M
            starts=[low_onset(c,z0) for c in cs]
            # Independently check all q in the base size and residue+3 continuation.
            for z in (z0,z0+3):
                for c,t in zip(cs,starts):
                    brute=any(ratio(c,z,q)<=Fraction(5,9) for q in range(z+1))
                    assert brute==low_at(c,z)==(t is not None and (z-z0)//3>=t)
                    assert candidate_min(c,z)==min(ratio(c,z,q) for q in range(z+1))
                    checks+=1
            # Under z0>=M every cut is either low for the whole residue or never low.
            assert all(t in (0,None) for t in starts)
            if any(t==0 for t in starts):continue
            high+=1;hist[M]+=1
            assert M<=10
            pairs=[];nohub=[]
            for c in cs:
                hub,a,b,x=c
                if not hub:nohub.append(ratio(c,z0,0));continue
                q,r=divmod(2*z0+b-a,3)
                assert 0<=q<=z0
                A=4*a+b-2*x
                u=r-A
                assert ratio(c,z0,q)==Fraction(5,9)+Fraction(2*u,9*(m0-r))
                pairs.append((u,r))
            g,s=min(pairs);D=m0-s;assert g>0
            assert all(u>=g and g*(m0-r)<=u*D for u,r in pairs)
            value=Fraction(5,9)+Fraction(2*g,9*D)
            assert all(v>=value for v in nohub) and value<=1
            assert exact_min(cs,z0)==value
            records.add((g,D%9,D))
    assert high==62 and records==EXPECTED
    print('patterns',len(ps),'retained residues',high,'edge histogram',sorted(hist.items()))
    print('triples',sorted(records),'direct cut/profile tests',checks)
    print('finite z<M high ratios',sorted(finite.items()),'outside M<=6z',badfinite)
    for h,z,g,D in ((0,2,1,5),(0,1,2,1),(3,2,3,6),(7,3,4,11),(7,5,5,16)):
        p=(h,(),False);cs=list(cuts(p))
        for t in range(25):
            assert exact_min(cs,z+3*t)==Fraction(5,9)+Fraction(2*g,9*(D+9*t))
    print('all five direct witness rays tested; exact affine continuation established in text')

if __name__=='__main__':main()
