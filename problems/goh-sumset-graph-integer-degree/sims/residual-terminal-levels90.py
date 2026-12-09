#!/usr/bin/env python3
"""Exact terminal multilevel filtering of A44 scalar ROW output."""
import sys

def tail(q,m,H,K):
    n,r=divmod(K,H)
    return H*sum(min(q,1+i*(m-1)) for i in range(n))+r*min(q,1+n*(m-1))

def impossible(q,b,c,s,t):
    h=s-b-c-t; g=c-t
    if h<0:return True
    if h==0:return b>2
    if t<=2*h or t+3*h>q:return False
    if b<=2:return False
    if b>4*h:return True
    W=min(h,4*h+1-b)
    Y=t>h+g
    if Y and b>h+2: W=min(W,(4*h-b)//3)
    for w in range(W+1):
        H=h-w if Y else h
        m=max(1,b-w-1)
        if H==0:
            if m>1:continue
            return False
        k=max(1,2*g)
        if any(t>j*H+g and ((j+1)*b+c-j*w-2*j>q or
                (k<=min(b,c) and 2*min(q,b+c-k)+min(q,1+j*(m-1))>q))
               for j in range(1,10)):continue
        K=min(t,q-(s-b-c))
        if K>0:
            bad=False
            for i in range(K//H+1):
                lo=max(1,i*H); hi=min(K,(i+1)*H)
                if lo>hi:continue
                slope=min(q,1+i*(m-1))
                mid=max(lo,min(hi,slope//2))
                if any(tail(q,m,H,k)>k*k for k in {lo,hi,mid,min(hi,mid+1)}):
                    bad=True;break
            if bad:continue
        return False
    return True

if __name__=="__main__":
    n=0; rem=[]
    for line in open(sys.argv[1]):
        if not line.startswith("ROW "):continue
        row=list(map(int,line.split()[1:])); n+=1
        if not impossible(*row[:5]):rem.append(row)
    print("rows",n,"remaining",len(rem),"first",rem[:12],"last",rem[-5:])
    if len(sys.argv)>2:
        with open(sys.argv[2],"w") as f:
            for row in rem:f.write(" ".join(map(str,row))+"\n")
    else:
        assert n==2550902 and not rem
