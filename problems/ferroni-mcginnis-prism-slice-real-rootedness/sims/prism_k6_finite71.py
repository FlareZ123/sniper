#!/usr/bin/env python3
"""Exact all-profile k=6 sign certificate for 12<=n<=159.
Only sample selection uses floats; all inequalities and order checks are exact.
"""
from math import comb, factorial, gcd, sin, pi
import argparse
from itertools import product

K=6
DX,DY=5,2
KEYS=[(a,j) for a in range(1,7) for j in range(0 if a==6 else 1,7-a) if a!=6 or j==0]
# Nonempty subsets by counts m1,...,m5 with weighted sum below 6.
TYPES=[m for m in product(*(range(1+5//i) for i in range(1,6))) if sum(i*x for i,x in enumerate(m,1))<6]


def mul(P,Q):
    out={}
    for (i,j),a in P.items():
        for (r,s),b in Q.items():
            if a and b: out[i+r,j+s]=out.get((i+r,j+s),0)+a*b
    return {ij:v for ij,v in out.items() if v}


def falling(P,r):
    ans={(0,0):1}
    for i in range(r):
        Q=P.copy(); Q[0,0]=Q.get((0,0),0)-i
        ans=mul(ans,Q)
    return ans


def bern_weights(n):
    """For each remaining-count vertex, 2400 times each Bernstein weight by (a,j)."""
    A={(1,0):n}; B={(0,1):n,(1,1):-n}
    R={(0,0):n,(1,0):-n,(0,1):-n,(1,1):n}
    out=[]
    for vertex in (3,4,5,6):
        C=[A,B]+[R if i==vertex else {} for i in (3,4,5)]
        W={key:{} for key in KEYS}
        for m in TYPES:
            j=sum(m); s=sum(i*x for i,x in enumerate(m,1)); a=6-s
            P={(0,0):1}
            den=1
            for X,r in zip(C,m):
                P=mul(P,falling(X,r)); den*=factorial(r)
            assert 120%den==0
            factor=(-1)**j*(120//den)
            for ij,val in P.items():
                assert ij[0]<=DX and ij[1]<=DY, (m,ij)
                W[a,j][ij]=W[a,j].get(ij,0)+factor*val
        for i in range(DX+1):
            for j in range(DY+1):
                row=[]
                for key in KEYS:
                    val=0
                    for (r,s),c in W[key].items():
                        if r<=i and s<=j:
                            den=comb(DX,r)*comb(DY,s)
                            assert 20%den==0
                            val+=c*(20//den)*comb(i,r)*comb(j,s)
                    row.append(val)
                out.append(tuple(row))
    return tuple(dict.fromkeys(out))


def advance(coeffs,a):
    """Multiply by 1+z+...+z^(a-1) using a sliding sum."""
    q=[]; running=0
    for i in range(len(coeffs)+a-1):
        if i<len(coeffs): running+=coeffs[i]
        if 0<=i-a<len(coeffs): running-=coeffs[i-a]
        q.append(running)
    return q


def eval_sections(sections,p,q,d):
    """q^(6d) T(-p^6/q^6) for each section, via shared powers."""
    x=-p**6; y=q**6
    powers=[1]
    for _ in range(d):powers.append(powers[-1]*y)
    out=[]
    for c in sections:
        m=len(c)-1
        v=c[-1]
        for i in range(1,m+1):v=v*x+c[m-i]*powers[i]
        out.append(v*powers[d-m])
    return out


def check_dimension(n,polys):
    sections=[([0]*j+polys[a])[::a] for a,j in KEYS]
    d=5*n//6
    assert max(map(len,sections))<=d+1
    rows=bern_weights(n)
    prev=(0,1); checks=0
    for ell in range(1,d):
        # Arbitrary ordered rational samples suffice. The phase only suggests them.
        phi=ell*pi/n
        q=10000; p=round(q*sin(phi)/sin(phi+pi/6))
        g=gcd(p,q);p//=g;q//=g
        assert p>0 and p*prev[1]>prev[0]*q,(n,ell,p,q,prev)
        prev=p,q
        values=eval_sections(sections,p,q,d)
        sign=(-1)**ell
        for w in rows:
            assert sign*sum(a*b for a,b in zip(w,values) if a)>0,(n,ell,p,q,w)
            checks+=1
    return d-1,checks


def main():
    p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=12);p.add_argument('--end',type=int,default=159);args=p.parse_args()
    assert 12<=args.start<=args.end<=159
    polys={a:[1] for a in range(1,7)}; samples=checks=0
    for n in range(1,args.end+1):
        polys={a:advance(c,a) for a,c in polys.items()}
        if n<args.start:continue
        s,c=check_dimension(n,polys);samples+=s;checks+=c
        if n%20==0:print(f'passed through {n}: {samples} samples, {checks} exact signs',flush=True)
    print(f'PASS: n={args.start}..{args.end}; {samples} samples; {checks} distinct exact Bernstein signs')

if __name__=='__main__':main()
