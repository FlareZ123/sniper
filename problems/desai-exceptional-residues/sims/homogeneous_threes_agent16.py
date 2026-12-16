#!/usr/bin/env python3
"""All-r fixed-D certificates for profiles (3^r,1^u) and (3^(r-1),2,1^u).
No external packages. Analytic reductions and finite parameter bounds are
proved in ../im-results/homogeneous-threes-agent16.md.
"""
from fractions import Fraction as F
from math import comb, prod
import argparse

def moment_poly(d,mu):
    p,q=[1],[mu]
    for n in range(1,d):
        a,b,c=mu+2*n,3*n*(-mu+n-1),6*n
        v=[0]*max(len(q),len(p)+1)
        for i,x in enumerate(q): v[i]+=a*x
        for i,x in enumerate(p): v[i]+=b*x;v[i+1]+=c*x
        while len(v)>1 and v[-1]==0:v.pop()
        p,q=q,v
    return q,p

def epoly(d,mu):
    q,p=moment_poly(d,mu)
    v=[0]*max(len(q)+1,len(p)+1)
    for i,x in enumerate(q):v[i]+=(-1-d-2*mu)*x;v[i+1]+=3*x
    for i,x in enumerate(p):v[i]+=-3*d*(-mu+d-1)*x;v[i+1]+=-6*d*x
    while len(v)>1 and v[-1]==0:v.pop()
    return v

def horner(p,x):
    v=0
    for a in reversed(p):v=v*x+a
    return v

def shift(p,k):
    q=[p[-1]]
    for a in reversed(p[:-1]):
        q=[a+k*q[0]]+[q[i-1]+k*q[i] for i in range(1,len(q))]+[q[-1]]
    return q

def variations(p):
    signs=[x>0 for x in p if x]
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def certify(p,k,stats):
    assert p!=[0]
    k+=1-k%2
    q=shift(p,k)
    if q[0]==0:
        while q[0]==0:q=q[1:]
        # All boundary-root cases in the claimed finite range have no other
        # positive root. Abort rather than claiming beyond this certificate.
        assert variations(q)==0
        stats[0]+=1
        return [k]
    v=variations(q)
    assert v<=1,('not covered by sign certificate',k,v)
    stats[v]+=1
    if not v:return []
    # Descartes: exactly one simple positive root of p(k+x).
    a=k; fa=horner(p,a); b=k+2
    while horner(p,b)*fa>0:b=2*b+1
    while b-a>2:
        c=(a+b)//2
        if c%2==0:c+=1
        if c==b:break
        if horner(p,c)*fa>0:a=c
        else:b=c
    return [b] if horner(p,b)==0 else []

def run(kind,lo,hi):
    stats=[0,0];roots=[]
    for d in range(lo,hi+1):
        if kind=='odd':
            if d<3 or d%2==0:continue
            for m in range(1,2*d-2):
                p,_=moment_poly(d,-m)
                for k in certify(p,max(3,2*d-m),stats):
                    r=d+(k-1)//2;s=3*r-4*d+1+m
                    assert s>=r and horner(p,k)==0
                    roots.append((d,-m,k,r,s))
        else:
            if d<2:continue
            for mu in range(-2*d+3,d+5):
                p=epoly(d,mu)
                for k in certify(p,max(1,mu+2*d-1),stats):
                    r=d+(k-1)//2;s=(3*k+1)//2-d-mu
                    assert s>=r and s>=2 and horner(p,k)==0
                    roots.append((d,mu,k,r,s))
    print(kind,lo,hi,'sign variation 0/1:',stats,'roots:',roots,flush=True)
    return stats,roots

def moments(d,K,mu):
    p,q=1,mu
    if not d:return p,0
    for n in range(1,d):p,q=q,(mu+2*n)*q+3*n*(2*K-mu+n-1)*p
    return q,p

def parity(r,s,D,v=0):
    # r effective count: v=0 means r threes; v=1 means r-1 threes and 1 two.
    R=r-v; N=2*r-v; d=D//2; w=2*s+D-(1-D%2); l=2*d
    h=F(0)
    for j in range(min(R,d)+1):
        x=F((-1)**j*comb(R,j)*prod((l-2*i)*(w+2*i) for i in range(j)),
            3**j*prod(N-i for i in range(2*j)))
        if D%2==0:x*=F(s-1+2*j,s-1)
        h+=x
    return h

def literal(r,s,D,v=0):
    R=r-v; N=2*r-v; J=s+D-1; counts=[1]
    for a in [3]*R+[2]*v:
        q=[0]*(len(counts)+a-1)
        for i,c in enumerate(counts):
            for j in range(a):q[i+j]+=c
        counts=q
    return sum((-1)**m*comb(J+s+m-1,J-1)*comb(N-m,D-m)*
               sum(c*comb(x,m) for x,c in enumerate(counts) if x>=m)
               for m in range(D+1))

def diagnostic():
    n=z=0
    for r in range(2,26):
      for s in range(r,r+20):
        for D in range(2,2*r+1):
            d=D//2; K=2*r-2*d+1; mu=3*r-s-4*d+2-D%2
            M,Mprev=moments(d,K,mu)
            scale=3**d*prod(F(2*r-1-2*i,2) for i in range(d))
            q=F(M,1)/scale if D%2 else F((2*(s-1)+d)*M-3*d*(r+s+d-1)*Mprev,2*(s-1))/scale
            assert q==parity(r,s,D)
            if D<2*r:assert q==parity(r,s,D,1)
            if D%4 in (0,1):assert q!=0
            n+=1;z+=q==0
    print('PASS',n,'parity/moment comparisons, one-two identities, and universal residue-class exclusions;',z,'zeros')
    for r,s,D in [(3,4,2),(2,3,3),(11,22,6),(12,18,10)]:
        for v in [0,1]:assert literal(r,s,D,v)==0
    print('PASS eight direct literal source zero computations')

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--kind',choices=['odd','even','both'],default='both')
    p.add_argument('--min-d',type=int,default=2)
    p.add_argument('--max-d',type=int)
    p.add_argument('--skip-diagnostic',action='store_true')
    a=p.parse_args()
    if not a.skip_diagnostic:diagnostic()
    if a.kind in ('both','odd'):
        stats,roots=run('odd',a.min_d,a.max_d or 201)
        if a.min_d<=3 and (a.max_d or 201)==201:assert stats==[19799,301] and not roots
    if a.kind in ('both','even'):
        stats,roots=run('even',a.min_d,a.max_d or 170)
        if a.min_d<=2 and (a.max_d or 170)==170:
            assert stats==[43641,299] and roots==[(3,1,17,11,22),(5,0,15,12,18)]
if __name__=='__main__':main()
