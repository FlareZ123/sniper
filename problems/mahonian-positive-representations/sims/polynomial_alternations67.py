#!/usr/bin/env python3
"""Exact local tables and diagnostics for the weighted-alternation extension."""
from itertools import permutations, product
from fractions import Fraction as Q
from polynomial_mahonian67 import desc, inv, mak

def alts(w):
    ds=[w[i]>w[i+1] for i in range(len(w)-1)]
    return tuple(i+1 for i,(a,b) in enumerate(zip(ds,ds[1:])) if a!=b)
def phi(w):
    D=desc(w);A=alts(w);return len(D),len(A),inv(w),mak(w),sum(D),sum(A)
def term(w,i,j):return int(w[i]>w[i+1])*(Q(int(w[j]<w[i+1 if j<i else i]))-Q(1,2))
def cov_table(i,j):
    sites=sorted(set([i,i+1,j,3,4,5]));S=0;z=0
    for v in permutations(range(len(sites))):
        x=dict(zip(sites,v));A=int((x[3]>x[4])!=(x[4]>x[5]));S+=term(x,i,j)*(A-Q(2,3));z+=1
    return S/z

def main():
    pairs=[((0,2,1,4,3),(0,3,1,4,2),2),((0,3,2,1,4),(2,0,1,4,3),3),((0,3,2,1,5,4,6),(1,0,3,4,2,6,5),4),((0,2,1,5,4,3,6,7),(2,0,3,1,4,5,7,6),5)]
    for w,z,j in pairs:assert tuple(b-a for a,b in zip(phi(w),phi(z)))==tuple(int(k==j) for k in range(6))
    table=[[cov_table(i,j) for j in (0,7)] for i in range(2,6)]
    assert table==[[Q(1,180),Q(1,360)],[-Q(1,36),-Q(1,72)],[Q(1,72),Q(1,36)],[-Q(1,360),-Q(1,180)]]
    print('far covariance table',table)
    for n in range(4,9):
        cnt=0;uc=[0]*(n-2);ul=ll=0;t2k=0;k2=0
        for w in permutations(range(n)):
            D=desc(w);A=alts(w);d=len(D);a=len(A);U=2*mak(w)-n*d;L=2*sum(A)-(n-1)*a;T=2*d-(n-1);K=3*a-2*(n-2);cnt+=1
            ul+=U*L;ll+=L*L;t2k+=T*T*K;k2+=K*K
            for i in A:uc[i-1]+=U
        expected=[Q(n-4,120)]+[Q(n-1-2*i,90) for i in range(2,n-2)]+[-Q(n-4,120)]
        assert [Q(x,2*cnt) for x in uc]==expected
        assert Q(ul,4*cnt)==-Q((n-4)*(n-3)*(2*n-1),1080)
        assert Q(ll,4*cnt)==Q(16*n**3-87*n*n+140*n-57,1080)
        assert Q(k2,9*cnt)==Q(16*n-29,90)
        if n>=5:assert Q(t2k,12*cnt)==-Q(2*(n+1),45)
        print('n',n,'words',cnt,'covariances PASS')
    candidates=[]
    for a,b,c,e,p,q in product(range(-1,2),range(-2,3),range(-2,3),range(-1,2),range(-3,4),range(-2,3)):
        if 180*a*a+45*(b*b+c*c)+96*e*e-24*b*e+15*p*p+32*q*q==180:candidates.append((a,b,c,e,p,q))
    assert len(candidates)==18
    assert all(q==0 and ((e==0 and (4*a*a+b*b+c*c+Q(p*p,3)==4)) or (abs(e)==1 and b==-e and a==c==0 and abs(p)==1)) for a,b,c,e,p,q in candidates)
    print('leading integral tuples',len(candidates),'exceptional e!=0',sum(e!=0 for a,b,c,e,p,q in candidates))
    print('all exact checks PASS')
if __name__=='__main__':main()
