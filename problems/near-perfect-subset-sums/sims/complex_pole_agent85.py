#!/usr/bin/env python3
"""Exact diagnostics for the complex-pole deficit argument (not the proof)."""
from itertools import combinations_with_replacement
from math import comb, gcd

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z

def residue_zero(p,a,b):
    return (-1)**b*sum(p[i]*comb(b+a-2-i,a-1-i)
                       for i in range(min(a,len(p))))

def test_bernstein():
    cases=0
    for a in range(1,7):
        for b in range(1,7):
            N=a+b-2
            for h in range(N+1):
                for roots in combinations_with_replacement((-3,-2,-1,2,3,4),h):
                    p=[1]; coeff=[1]; sign=1
                    for k in roots:
                        p=mul(p,[-k,1])
                        if k>1: sign=-sign
                        coeff=mul(coeff,[abs(k),abs(1-k)])
                    for _ in range(N-h): coeff=mul(coeff,[1,1])
                    assert all(c>0 for c in coeff)
                    r0=residue_zero(p,a,b)
                    pp=[1]
                    for k in roots: pp=mul(pp,[1-k,1])
                    rr=sum(pp[i]*(-1)**(b-1-i)*comb(a+b-2-i,b-1-i)
                           for i in range(min(b,len(pp))))
                    assert r0==(-1)**b*sign*coeff[a-1] != 0
                    assert r0+rr==0
                    cases+=1
    return cases

def poly(fs):
    p={0:1}
    for d in fs:
        q={}
        for k,v in p.items():
            q[k+d]=q.get(k+d,0)+v
            q[k-d]=q.get(k-d,0)-v
        p={k:v for k,v in q.items() if v}
    return p

def test_three_poles(R=12):
    cases=tied=extreme=adjacent=nonadjacent=0
    for u in range(1,R):
        for v in range(u+1,R+1):
            pool=[i for i in range(-R,R+1) if i not in (0,u,v)]
            for E in combinations_with_replacement(pool,4):
                if gcd(u,v,*E)!=1: continue
                cases+=1
                fs=[(v-u,)+tuple(e for e in E),
                    (v,)+tuple(e-u for e in E),
                    (u,)+tuple(e-v for e in E)]
                ds=[sum(map(abs,f)) for f in fs]
                sig=[(-1)**sum(d<0 for d in f)*s for f,s in zip(fs,[1,-1,1])]
                U=[i for i,d in enumerate(ds) if d==max(ds)]
                if sum(sig[i] for i in U): continue
                tied+=1
                assert len(U)==2
                if not any(e%v==0 for e in E): continue
                extreme+=1
                n0=sum(e<0 for e in E); n1=sum(0<e<u for e in E)
                n2=sum(u<e<v for e in E); n3=sum(e>v for e in E)
                if U==[0,1]:
                    assert (n0,n1,n2+n3)==(0,2,2) and n2<=1
                    adjacent+=1
                elif U==[1,2]:
                    assert (n3,n2,n0+n1)==(0,2,2) and n1<=1
                    adjacent+=1
                else:
                    assert n0+n3==1 and n1+n2==3 and max(n0,n3)==1
                    nonadjacent+=1
                p={}
                for f,s in zip(fs,[1,-1,1]):
                    for k,z in poly(f).items(): p[k]=p.get(k,0)+s*z
                assert any(p.values()),(u,v,E)
    return cases,tied,extreme,adjacent,nonadjacent

if __name__=='__main__':
    print('Bernstein/residue exact cases:',test_bernstein())
    print('three-pole profiles, top ties, surviving root gate, adjacent, nonadjacent:',test_three_poles())
