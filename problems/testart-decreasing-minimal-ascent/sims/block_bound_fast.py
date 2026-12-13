#!/usr/bin/env python3
"""Polynomial-state optimization of Testart overlap-profile upper bound."""
import argparse

def bound(k):
    assert k>=3
    best=3*k-2
    for B in range(1,2*k-2):
        # q = number of overlaps in suffix, t = first block size in suffix;
        # row entries = maximum total pair count of such suffix.
        S={0:[-1,-1]+list(range(2,k+1))}
        for j in range(B-1,0,-1):
            N={}
            # Necessary total overlaps: q_total >= 2B-2(k-1).
            # At step j, at most j-1 overlaps can still be prepended.
            qmin=max(0,2*B-2*(k-1)-(j-1))
            for q,R in S.items():
                pre=[-1]*(k+1)
                for u in range(2,k+1):pre[u]=max(pre[u-1],R[u])
                M=pre[k]
                if M<0:continue
                for o in (0,1):
                    qq=q+o
                    if qq<qmin:continue
                    if qq not in N:N[qq]=[-1]*(k+1)
                    V=N[qq]
                    rhs=2*(k+j-B)+qq
                    for t in range(2,min(k,rhs//2)+1):
                        u=min(k,rhs-2*t+1) if o else k
                        if u>=2 and pre[u]>=0:V[t]=max(V[t],t+pre[u])
            S=N
            if not S:break
        for q,R in S.items():
            if 2*(k-1)-2*B+q<0:continue
            M=max(R)
            if M>=0:best=max(best,2*M+3*k-2-2*B)
    return best

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=20);a=p.parse_args()
    for k in range(3,a.max_k+1):
        n=bound(k)
        assert n<=(4*k*k+3*k-4)//3
        if k<=7:assert n==[13,22,33,50,67][k-3]
        print(k,n,flush=True)
