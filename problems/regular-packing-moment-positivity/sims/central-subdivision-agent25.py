#!/usr/bin/env python3
"""Exact central-subdivision leading factorization via independent finite differences."""
from collections import defaultdict
from itertools import product
from fractions import Fraction
from math import comb, factorial

def count(h,v,r):
    m=len(h); d=m-1
    c=tuple(v[i]+1+h[i+1] for i in range(d)); P={c:1}
    for _ in range(r):
        Q=defaultdict(int)
        for a,p in P.items():
            ws=[[comb(l+h[i],h[i])*comb(a[i]-l+v[i],v[i]) for l in range(a[i]+1)] for i in range(d)]
            for ls in product(*(range(k+1) for k in a)):
                b=tuple(c[i]+a[i]-ls[i]+(ls[i+1] if i+1<d else 0) for i in range(d))
                w=p
                for i,l in enumerate(ls): w*=ws[i][l]
                Q[b]+=w
        P=Q
    return sum(P.values())

def poly_samples(vals):
    D=len(vals)-1; out=[Fraction(0)]*(D+1); basis=[Fraction(1)]
    for k in range(D+1):
        for i,b in enumerate(basis): out[i]+=vals[0]*b
        if k==D: break
        vals=[y-x for x,y in zip(vals,vals[1:])]
        b2=[Fraction(0)]*(len(basis)+1)
        for i,b in enumerate(basis): b2[i]-=k*b/(k+1); b2[i+1]+=b/(k+1)
        basis=b2
    return out

def mul(a,b):
    out=[Fraction(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def main():
    tests=0
    for a,b,v,w in product(range(1,3),range(1,3),range(2),range(2)):
        for r in range(4):
            C=(a+b+v+w)*r; A=(a+v)*r; B=(b+w)*r
            p=poly_samples([count((a-1,H,b-1),(v,w),r) for H in range(C+2)])
            q=poly_samples([count((a-1,H),(v,),r) for H in range(A+2)])
            t=poly_samples([count((H,b-1),(w,),r) for H in range(B+2)])
            assert p[-1]==q[-1]==t[-1]==0
            assert p[-2]==q[-2]*t[-2]>0,(a,b,v,w,r,p[-2],q[-2],t[-2])
            pq=mul(q[:-1],t[:-1])
            assert len(pq)==len(p)-1
            assert all(x>=y for x,y in zip(p,pq)),(a,b,v,w,r,p,pq)
            if a==b==1 and v==w==0:
                tree=Fraction(1) if r==0 else Fraction((r+1)**(r-1),factorial(r))
                assert p[-2]==tree**2
            tests+=1
    print(tests,'width-three exact full polynomials: degrees, leading factorization, and coefficientwise lower product checked')
    n=0
    for m in (4,5):
        for i in range(1,m-1):
            for r in range(3):
                h=[0]*m; v=[0]*(m-1)
                dl=sum(max(r+1-(i-k),0)*(h[k]+1+v[k]) for k in range(i))
                dr=sum(max(r+1-(k-i),0)*(h[k]+1+v[k-1]) for k in range(i+1,m))
                def evals(m0,i0,D):
                    hh=[0]*m0; vv=[0]*(m0-1)
                    vals=[]
                    for H in range(D+2):
                        hh[i0]=H
                        vals.append(count(tuple(hh),tuple(vv),r))
                    return poly_samples(vals)
                p=evals(m,i,dl+dr); q=evals(i+1,i,dl); t=evals(m-i,0,dr)
                assert p[-1]==q[-1]==t[-1]==0
                assert p[-2]==q[-2]*t[-2]>0,(m,i,r,p,q,t)
                assert all(x>=y for x,y in zip(p,mul(q[:-1],t[:-1])))
                n+=1
    print(n,'additional exact full polynomials, widths 4 and 5, checked')

if __name__=='__main__': main()
