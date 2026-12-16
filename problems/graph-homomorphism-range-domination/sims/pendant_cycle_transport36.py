#!/usr/bin/env python3
"""Exact integer certificate for pendant even-cycle replacement.
All inequalities used by the transport are proved in the accompanying note.
No external libraries or floating arithmetic. Python without -O.
"""
from math import comb

class Kernel:
    def __init__(self,m):
        self.m=m;self.L=2*m-1;self.P=1<<self.L;self.B=comb(2*m,m)
        self.bin2=[comb(2*m,i) for i in range(2*m+1)]
        self.prefix=[0]
        for i in range(self.L+1):self.prefix.append(self.prefix[-1]+comb(self.L,i))
    def term(self,i):return self.bin2[i] if 0<=i<=2*self.m else 0
    def band(self,lo,hi):
        lo=max(0,lo);hi=min(self.L,hi)
        return self.prefix[hi+1]-self.prefix[lo] if lo<=hi else 0
    def d(self,k):
        # Two-wall reflection sum, r period k+2. For bridge terms index m+r*period,
        # m+i+1+r*period; for the open path sum use a binomial index band.
        s=k+2;out=[];m=self.m;L=self.L
        for i in range(k//2+1):
            b=p=0
            q=(2*m+k+2)//s+1
            for r in range(-q,q+1):
                b+=self.term(m+r*s)-self.term(m+i+1+r*s)
                p+=self.band((L-i+2*r*s+1)//2,(L+k-i+2*r*s)//2)
                p-=self.band((L+i+2+2*r*s+1)//2,(L+k+i+2+2*r*s)//2)
            assert b>=0 and p>=0
            out.append((1 if 2*i==k else 2)*(self.P*b-self.B*p))
        return out
    def halfline(self):
        D=[]
        for i in range(self.L):
            p=self.band((self.L-i+1)//2,(self.L+i+1)//2)
            b=self.term(self.m+i+1)
            D.append(self.B*(self.P-p)-self.P*b)
        sums=[0,0]
        for i in range(len(D)-1,-1,-1):
            sums[i%2]+=D[i];assert sums[i%2]>=0,(self.m,i,sums[i%2])
        assert self.d(2*self.L)==[2*x for x in D]+[0]
        return D

def transport(A,B,k):
    # Inputs: folded new coefficient, NEGATIVE folded old coefficient.
    # Invariant: original functional minus residual is a nonnegative sum
    # of the reflection/inclusion/monotonicity inequalities in the proof.
    A=A.copy();B=B.copy();a=len(A);b=len(B);assert a+b==k+1
    count=0
    def beta(i):return min(i,k-1-i)
    # Eliminate a negative A_i by a later same-parity A_j, moving the B debt
    # toward the boundary using expansion reflection (A_j-B_j)-(A_i-B_i).
    for i in range(a):
        if A[i]>=0:continue
        for j in range(i+2,a,2):
            if A[i]>=0:break
            if A[j]<=0:continue
            assert i+j<=k-1
            x=min(-A[i],A[j]);A[i]+=x;A[j]-=x
            B[beta(i)]-=x;B[beta(j)]+=x;count+=1
        # When k is odd the full folded A vector is nondecreasing.
        if k%2:
            for j in range(i+1,a):
                if A[i]>=0:break
                if A[j]<=0:continue
                x=min(-A[i],A[j]);A[i]+=x;A[j]-=x;count+=1
    if min(A,default=0)<0:return False,count,('A',A,B)
    # A negative B_i can use a later positive B_j along a monotone chain.
    s=1 if (k-1)%2 else 2
    for i in range(b-1,-1,-1):
        if B[i]>=0:continue
        for j in range(i+s,b,s):
            if B[i]>=0:break
            if B[j]<=0:continue
            x=min(-B[i],B[j]);B[i]+=x;B[j]-=x;count+=1
    # For any i>=j, A_i>=B_j: if new width odd, use A_i>=A_j>=B_j;
    # if old width odd, use A_i>=B_beta(i)>=B_j.
    for j in range(b-1,-1,-1):
        if B[j]>=0:continue
        for i in range(j,a):
            if B[j]>=0:break
            if A[i]<=0:continue
            assert i>=j and (k%2 or beta(i)>=j)
            x=min(-B[j],A[i]);B[j]+=x;A[i]-=x;count+=1
    return min(A+B,default=0)>=0,count,(A,B)

def check(m,max_width=None):
    K=Kernel(m);K.halfline();D=K.d(0);count=0
    high=2*K.L if max_width is None else min(2*K.L,max_width)
    for k in range(1,high+1):
        E=K.d(k);ok,n,err=transport(E,[-v for v in D],k)
        assert ok,(m,k,err);count+=n;D=E
    return high,count

if __name__=='__main__':
    import sys,time
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 2
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 176
    max_width=int(sys.argv[3]) if len(sys.argv)>3 else None
    assert 3*comb(32,16)<=2**31
    assert 9**25>=18*8**25
    t=time.monotonic();cases=transfers=0
    for m in range(lo,hi+1):
        c,n=check(m,max_width);cases+=c;transfers+=n
        if m==lo or m==hi or m%10==0:
            print('PASS m=',m,'pairs=',cases,'transfers=',transfers,'seconds=',round(time.monotonic()-t,2),flush=True)
