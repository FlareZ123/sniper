#!/usr/bin/env python3
"""Independent exact finite edge-limit LC checks for fixed multiplicity s.
A[k,s]=associated Stirling numbers (blocks >=2).
T[k,s]=A[k,s]+k*A[k-1,s-1] (at most one singleton).
See the companion analytic proof for unbounded s and the asymptotic transfer.
"""
import argparse

def cutoff(s):
    if s==1: return 3
    k=2*s+1
    while 4*(k+1)*(s+k)*(s-1)**(k-1)>s**(k-1):
        k+=s
    return k

def certify(S):
    cuts=[0]+[cutoff(s) for s in range(1,S+1)]
    for s in range(2,S+1):
        k=cuts[s]
        assert 4*(k+1)*(s+k)*(s-1)**(k-1)<=s**(k-1)
        assert (k+2)*(s+k+1)*(s-1)<(k+1)*(s+k)*s
    a2=[0]*(S+1)
    a1=[1]+[0]*S
    t2=[0]*(S+1)
    t1=[0]*(S+1)
    counts=[0]*(S+1)
    for k in range(1,max(cuts)+2):
        a=[0]+[s*a1[s]+(k-1)*a2[s-1] for s in range(1,S+1)]
        t=[0]+[a[s]+k*a1[s-1] for s in range(1,S+1)]
        for s in range(1,S+1):
            if 2*s<=k-1<=cuts[s]:
                assert t2[s]>0 and t1[s]>0 and t[s]>0
                assert k*t1[s]*t1[s]>(k-1)*t2[s]*t[s], (s,k-1)
                counts[s]+=1
        a2,a1=a1,a
        t2,t1=t1,t
    for s in range(1,S+1):
        assert counts[s]==cuts[s]-2*s+1
    print(f'PASS s=1..{S}; {sum(counts)} strict edge determinants; max cutoff {max(cuts)}')
    print('cutoffs at selected s:', [(s,cuts[s]) for s in [1,2,4,8,16,32,64,100,128,256] if s<=S])

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-s',type=int,default=128)
    certify(p.parse_args().max_s)
