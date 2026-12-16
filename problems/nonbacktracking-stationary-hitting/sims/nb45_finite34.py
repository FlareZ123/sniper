"""Finite quotient-tree and leverage bound verification (Python standard library)."""
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter

RHO=F(16651,73260); LAM=F(19147,73260)
RS=[F(1,2),F(11,20),F(3,5)]; LS=[F(2,5),F(73,205),F(11,35)]

def cut_upper(q,t,k,b4):
    b5=k-b4
    # State: total vertices, number degree five, stubs on fours/fives.
    def valid(s,x,a,b):return 0<=x<=s and 0<=a<=s-x and 0<=b<=2*x
    def cutvalid(s,x,a,b):
        if s==0 or s==q:return False
        if not valid(s,x,a,b) or not valid(q-s,t-x,b4-a,b5-b):return False
        if (x-a-b)%2!=1:return False
        return s*(5-s)+x-a-b<=3 and (q-s)*(5-q+s)+t-x-(k-a-b)<=3
    def rootvalid(j,y,c,d,m):
        return j>=1 and valid(j,y,c,d) and j*(5-j)+y-c-d<=3*m and (y-c-d-m)%2==0
    @lru_cache(None)
    def forest(s,x,a,b,c):
        if c==0:return 0 if (s,x,a,b)==(0,0,0,0) else -100
        if s<c or not valid(s,x,a,b):return -100
        best=-100
        for j in range(1,s-c+2):
            for y in range(max(0,x-(s-j)),min(x,j)+1):
                for u in range(a+1):
                    for v in range(b+1):
                        if not cutvalid(j,y,u,v):continue
                        z=subtree(j,y,u,v)
                        if z<0:continue
                        z2=forest(s-j,x-y,a-u,b-v,c-1)
                        if z2>=0:best=max(best,z+z2)
        return best
    @lru_cache(None)
    def subtree(s,x,a,b):
        if not cutvalid(s,x,a,b):return -100
        return root(s,x,a,b,1)
    def root(s,x,a,b,parent):
        best=-100
        for j in range(1,s+1):
            for y in range(max(0,x-(s-j)),min(x,j)+1):
                for u in range(a+1):
                    for v in range(b+1):
                        if not valid(j,y,u,v):continue
                        for c in range(s-j+1):
                            if not rootvalid(j,y,u,v,c+parent):continue
                            z=forest(s-j,x-y,a-u,b-v,c)
                            if z>=0:best=max(best,1+z)
        return best
    return max(0,root(q,t,b4,b5,0)-1)

def basic_cut_upper(q,t,k):
    Q=q-1; L=max(0,2-k)
    return max(0,min(Q,(5*q-8+k-t-12*L)//5,(3*q+k-6-9*L)//3,Q-((t+1)//2+L-k+1)))

def leverage_bound(q,t,k,b4,N):
    Q=q-1; h=F(3*Q,3*q+2)
    H4=4*(q-t)-b4; H5=5*t-(k-b4)
    assert (H4-H5)%2==0
    vals=[]
    for x in range(H4%2,min(H4,H5)+1,2):
        m=[(H4-x)//2,x,(H5-x)//2]
        if m[0]>(q-t)*(q-t-1)//2 or m[1]>(q-t)*t or m[2]>t*(t-1)//2:continue
        if not sum(m[i]*LS[i] for i in range(3))<=Q<=sum(m)*h:continue
        bounds=[]
        for r0 in RS:
            A=[r/(3*r0)+(1-r/r0)*(1 if r<=r0 else F(1,2)) for r in RS]
            assert min(A)>0
            C=[A[i]*(LS[i]+h)+2*RS[i]/(9*r0) for i in range(3)]
            W=[m[i]*LS[i] for i in range(3)]; rem=Q-sum(W)
            for i in sorted(range(3),key=lambda i:C[i],reverse=True):
                add=min(rem,m[i]*(h-LS[i])); W[i]+=add; rem-=add
            assert rem==0
            J=sum(C[i]*W[i]-A[i]*LS[i]*h*m[i] for i in range(3))-RS[0]/(18*r0)*(Q-N)
            bounds.append(J)
        vals.append(min(bounds))
    return max(vals) if vals else None

def main():
    counts=Counter(); residual=[]; gap_min=None
    for q in range(9,30):
        for k in range(1,5):
            for t in range(q+1):
                if (t-k)%2:continue
                Q=q-1; target=RHO*q+LAM*(k-2)
                N=basic_cut_upper(q,t,k)
                E=F(31*q,180)+F(k,15)+F(14,45)+F(17*t,270)-F(Q-N,18)
                if E<target:
                    counts['simple triple']+=1; continue
                for b4 in range(k+1):
                    if b4>q-t or k-b4>2*t:continue
                    counts['profiles']+=1
                    base=1-F(q-t,4)-F(t,5)
                    J=leverage_bound(q,t,k,b4,N)
                    if J is None:counts['impossible edge totals']+=1; continue
                    gap=target-base-J
                    if gap<=0:
                        counts['quotient DP']+=1
                        J=leverage_bound(q,t,k,b4,min(N,cut_upper(q,t,k,b4)))
                        assert J is not None
                        gap=target-base-J
                    if gap<=0:
                        residual.append((q,t,k,b4,gap))
                        # This already suffices for arbitrary root sources.
                        assert gap+F(3,4)>0
                    elif gap_min is None or gap<gap_min:gap_min=gap
    print(dict(counts));print('Minimum positive finite margin:',gap_min)
    print('Residuals:',residual)
    assert [(q,t,k,b4) for q,t,k,b4,_ in residual]==[(9,7,1,1)]
if __name__=='__main__':main()
