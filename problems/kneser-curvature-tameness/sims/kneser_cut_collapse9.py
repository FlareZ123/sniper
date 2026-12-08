"""Exact diagnostics for the central Hall and three closed transport cuts.
Agent 9, 2026-12-08. Standard library only; analytical proof is separate.
"""
from math import comb
from itertools import accumulate
import argparse


def data(k,t,s):
    m=k-s; p=(s+t-1)//t; q=(m+t-1)//t
    e=p*t-s; B=m-(q-1)*t; b=min(t,m)
    w=[comb(m,i)*comb(s+t,t-i) for i in range(b+1)]
    return p,q,e,B,b,w


def all_deficits(w,a,b,H):
    if a>b:return 0
    P=[0]+list(accumulate(w))
    def W(l,r):return P[r+1]-P[l] if l<=r else 0
    return max(0,max(W(l,b)-W(a,min(b,H-l)) for l in range(a,b+1)))


def central_deficit(w,a,b,H):
    if a>b or 2*b<=H:return 0
    c=H//2+1
    return max(0,sum(w[c:b+1])-sum(w[a:H-c+1]))


def dp_reference(w,a,b,H,B):
    """Independent symmetric half-integral dual DP, no cut collapse assumed."""
    if a>b:return 0
    c=min(b,H//2)
    fixed=sum(w[j] for j in range(max(a,c+1),b+1) if H-j<a and j>=B)
    states=[2,3,4]; dp=[0,0,0]
    for i in range(a,c+1):
        j=H-i
        cost=[w[i]*z+(w[j]*max(int(j>=B),4-z) if c<j<=b else 0) for z in states]
        dp=[cost[h]+min(dp[h:]) for h in range(3)]
    return fixed+min(dp)


def three_cuts(w,e,B,t):
    H=t+e;a=e+1
    L=sum(w[a:(H+1)//2]);R=sum(w[H//2+1:t]);R1=sum(w[max(B,H//2+1):t])
    mid=w[H//2] if H%2==0 else 0
    scores=[2*(L+R),3*L+R,4*L+R1]
    return 2*mid+w[t]+min(scores),scores.index(min(scores))


def check(K,only_delta2=False):
    n=d2=0;wins=[0,0,0]; examples=[None]*3
    for k in range(1,K+1):
        for t in range(1,k+3):
            for s in range(k):
                p=(s+t-1)//t;q=(k-s+t-1)//t
                if q<=p or (only_delta2 and q!=p+2):continue
                p,q,e,B,b,w=data(k,t,s);a=e+1;H=t+e
                r=min(t-1,b,B-1) if q==p+1 else min(t-1,b)
                if not only_delta2:
                    assert central_deficit(w,a,r,H)==all_deficits(w,a,r,H),(k,t,s)
                    n+=1
                if q==p+2:
                    assert b==t
                    val,win=three_cuts(w,e,B,t)
                    assert val==dp_reference(w,a,t,H,B),(k,t,s,val)
                    d2+=1;wins[win]+=1
                    if examples[win] is None:examples[win]=(k,t,s)
    return {'central':n,'delta2':d2,'winners':wins,'first_examples':examples}


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('K',type=int,nargs='?',default=70);p.add_argument('--delta2-only',action='store_true');a=p.parse_args()
    print(check(a.K,a.delta2_only))
