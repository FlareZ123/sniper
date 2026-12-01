#!/usr/bin/env python3
"""Exact conditional group peeling, special exponent-one base p=11,13,17."""
from fractions import Fraction as Q
from math import gcd,lcm,isqrt,prod
from pathlib import Path
import runpy
A=runpy.run_path(str(Path(__file__).with_name('mixed-prime-peeling-agent35.py')))
groups=A['groups'];val=A['val']
# special, low positive period, restricted step, special full period,
# prefix (before the special), suffix (after the special)
CASES=[
(11,12,37,9576,[],[5,61,127,761,67,977,547,79,101,113,131,179,743,211,967,229,241,373,269,271,331,379,419,503,509,599,601,647,673,691,701,727,733,809,823,829,863,883,907,941,997]),
(13,7,1,804468,[5],[79,479,977,547,37,103,743,983,101,113,401,127,131,179,967,229,241,373,269,331,673,929,347,379,419,883,421,503,509,523,541,599,601,647,691,701,727,733,761,809,823,829,863,907,941,997]),
(17,9,1,6588215361,[5,7],[73,991,127,761,67,103,983,101,131,179,853,743,211,967,229,241,373,269,271,929,829,331,379,419,503,509,523,977,547,599,601,631,647,673,691,701,727,733,809,823,863,883,907,941,997])]
def check(case):
    p0,ell,step,h0,prefix,suffix=case
    assert h0%ell==0 and len(set(prefix+suffix+[p0]))==len(prefix)+len(suffix)+1
    prior=[];ct=0;worst=(Q(0),0);high=Q(0);special=False
    for p in prefix+[p0]+suffix:
        L=lcm(ell,*(h for _,h in prior),h0 if special else 1)
        if p==p0:
            D=gcd(h0,L*prod(q**val(h0,q) for q,_ in prior))
            if p==11:assert not prior and D==12
            if p==13:assert D==7 and all(gcd(h0,h*q)==1 for q,h in prior)
            if p==17:
                assert D==63
                q=17**9;w=isqrt(q)+(isqrt(q)**2!=q)
                assert Q(2*w*D,h0)<Q(1,3)
            special=True;continue
        assert p>3 and p!=step and L%p!=0
        G,h=groups(p);G=[(g,self,d,h//gcd(h,step)) for g,self,d,h in G];h=lcm(*(a[3] for a in G))
        beta=Q(p-3,3*(p-1))-Q(1,1000);assert 0<beta<Q(1,3)
        hp=Q(1,p)+Q(p-1,p)*beta;assert hp<Q(1,3);high=max(high,hp)
        while G:
            rows=[]
            for i,(g,self,d,hj) in enumerate(G):
                L1=lcm(L,*(v[3] for j,v in enumerate(G) if i!=j))
                D=gcd(hj,L1*prod(q**val(hj,q) for q,_ in prior))
                q=p**d;w=isqrt(q)+(isqrt(q)**2!=q)
                rows.append((gcd(hj,ell)*Q(D+2*w,hj),i))
            z,i=min(rows);assert z<beta**2,(p,z,beta)
            ct+=1;worst=max(worst,(z,p));G.pop(i)
        prior.append((p,h))
    print('base',p0,'support',len(prior)+1,'groups',ct,'max squared bound',worst,'max high bound',high,flush=True)
if __name__=='__main__':
    for case in CASES:check(case)
