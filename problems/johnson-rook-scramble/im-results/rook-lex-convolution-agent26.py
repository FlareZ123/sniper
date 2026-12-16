#!/usr/bin/env python3
"""Exact grouped rook avoidance algorithm, integer-only comparisons."""
from collections import deque
from functools import lru_cache
from math import isqrt

def cut(D,b,e):
    q,p=divmod(e,b)
    return q*b*(D-b-q)+p*(D-2*q-1-p)

def groups(m,n,r):
    D=m+n; R=r-1; T=m-2
    for a in range(1,isqrt(T)+2):
        q=a-1
        if not q:
            h=0
            for b in range(1,T+1):
                if cut(D,b,b)>R: break
                h=b
            if h: yield (a,1,h,'linear',D,R)
            continue
        full=[]; partial=[]; cap=None
        for b in range(a,(T-1)//q+1):
            low=q*b+1; hi=min(T,a*b)
            if cut(D,b,low)>R: break
            if cut(D,b,hi)<=R:
                if hi==a*b:
                    full.append(b)
                    if hi==T: break
                else:
                    cap=(b,hi)
                    break
            else:
                partial.append(b)
        if full:
            assert full==list(range(full[0],full[-1]+1))
            yield (a,full[0],full[-1],'linear',D,R)
        if partial:
            assert partial==list(range(partial[0],partial[-1]+1))
            yield (a,partial[0],partial[-1],'root',D,R)
        if cap:yield (a,cap[0],cap[0],'single',cap[1],0)

def root_data(a,b,D,R):
    q=a-1; L=D-2*q-1
    delta=L*L-4*(R-q*b*(D-b-q))
    assert delta>=0
    return 2*q*b+L,delta

def ceil_sqrt(x):
    y=isqrt(x)
    return y+(y*y<x)

def ge(I1,d1,I2,d2):
    h=I1-I2
    if h>=0:
        if d1<=d2:return True
        z=d1-d2-h*h
        return z<=0 or (h>0 and z*z<=4*h*h*d2)
    if d2<=d1:return False
    h=-h;z=d2-d1-h*h
    return z>=0 and z*z>=4*h*h*d1

def linear_conv(V,a,L,U):
    out=[-1]*len(V);Q=deque()
    for j in range(len(V)):
        t=j-L
        if t>=0:
            v=V[t]-a*t
            while Q and Q[-1][1]<=v: Q.pop()
            Q.append((t,v))
        while Q and Q[0][0]<j-U:Q.popleft()
        if Q:out[j]=a*j+Q[0][1]
    return out

class RootConv:
    def __init__(self,n,a,L,U,D,R):
        self.n=n
        self.data={b:root_data(a,b,D,R) for b in range(L,U+1)}
        self.floors={b:(I-ceil_sqrt(d))//2 for b,(I,d) in self.data.items()}
        self.cols=[[] for _ in range(4*(n+1))]
        for t in range(n+1):
            l=t+L;u=min(n,t+U)
            if l<=u:self.add(1,0,n,l,u,t)
    def add(self,node,x,y,l,u,t):
        if l<=x and y<=u:
            self.cols[node].append(t);return
        mid=(x+y)//2
        if l<=mid:self.add(node*2,x,mid,l,u,t)
        if u>mid:self.add(node*2+1,mid+1,y,l,u,t)
    def __call__(self,V):
        out=[-1]*(self.n+1)
        def compare(j,t,best):
            I,d=self.data[j-t];I0,d0=self.data[j-best]
            return ge(2*V[t]+I,d,2*V[best]+I0,d0)
        def dc(x,y,cols,l,u):
            if x>y:return
            mid=(x+y)//2
            k=u
            for i in range(u-1,l-1,-1):
                if compare(mid,cols[i],cols[k]):k=i
            t=cols[k]
            out[mid]=max(out[mid],V[t]+self.floors[mid-t])
            dc(x,mid-1,cols,k,u)
            dc(mid+1,y,cols,l,k)
        def walk(node,x,y):
            cols=self.cols[node]
            if cols:dc(x,y,cols,0,len(cols)-1)
            if x<y:
                mid=(x+y)//2
                walk(node*2,x,mid);walk(node*2+1,mid+1,y)
        walk(1,0,self.n)
        return out

def grouped_pack(m,n,r):
    P=[[0]*(n+1) for _ in range(m+1)]
    for a,L,U,kind,D,R in groups(m,n,r):
        for transpose in [False,True]:
            A,B=(n,m) if transpose else (m,n)
            if a>A or L>B:continue
            U0=min(U,B)
            if kind=='root':
                conv=RootConv(B,a,L,U0,D,R)
            elif kind=='linear':
                def conv(V):return linear_conv(V,a,L,U0)
            else:
                def conv(V):return [-1]*L+[x+D for x in V[:B+1-L]]
            for i in range(a,A+1):
                V=[P[j][i-a] for j in range(B+1)] if transpose else P[i-a]
                W=conv(V)
                if transpose:
                    for j in range(B+1):P[j][i]=max(P[j][i],W[j])
                else:
                    P[i]=[max(x,y) for x,y in zip(P[i],W)]
    return P[m][n]

def solve(m,n):
    if not 2<=m<=n:raise ValueError("require 2<=m<=n")
    lo=m+n-2;hi=(m-1)*n
    if n>=(m-1)*(m-2):return hi
    while lo<hi:
        mid=(lo+hi+1)//2
        if mid+grouped_pack(m,n,mid)<=m*n:lo=mid
        else:hi=mid-1
    return lo

# Independent baseline: original exact-support degree-square and packing DP.
@lru_cache(None)
def Q(a,b,e):
    if e==0:return 0
    if min(a,b)<1 or e>a*b or e<0:return -10**20
    return max(Q(a,b-1,e),b*(b+1)+2*(e-b)+Q(a-1,b,e-b))

def baseline(m,n,r):
    T=[]
    for a in range(1,m-1):
        for b in range(1,m-a):
            for e in range(min(a*b,m-2),a+b-2,-1):
                z=e-a-b+1
                B=(m+n)*e-a*a-b*b-a-b+2-4*z-Q(a-1,b-1,z)
                if B<r:T.append((a,b,e));break
    P=[[0]*(n+1) for _ in range(m+1)]
    for i in range(1,m+1):
        for j in range(1,n+1):
            P[i][j]=max([P[i-1][j],P[i][j-1]]+
                [P[i-a][j-b]+e for a,b,e in T if a<=i and b<=j])
    return P[m][n]

def test():
    import random
    random.seed(26)
    count=0
    for a in range(1,35):
        for b in range(a,35):
            for e in range(min(a*b,100)+1):
                q,p=divmod(e,b)
                assert Q(a,b,e)==q*b*b+p*p+b*q*q+2*q*p+p
                count+=1
    print("strip Q states:",count)
    count=0
    for m in range(2,17):
        for n in range(m,m+4):
            for r in range(m+n-2,(m-1)*n+1):
                assert grouped_pack(m,n,r)==baseline(m,n,r),(m,n,r)
                count+=1
    print("all-threshold comparisons:",count)
    for _ in range(160):
        m=random.randint(4,38);n=random.randint(m,min(m*m,4*m))
        r=random.randint(m+n-2,(m-1)*n)
        assert grouped_pack(m,n,r)==baseline(m,n,r),(m,n,r)
    print("160 random thresholds passed")
    for m,n in [(20,20),(32,32),(50,50),(50,100),(80,80),(100,100)]:
        print(m,n,solve(m,n))

if __name__=="__main__":
    import sys
    if len(sys.argv)==3:print(solve(int(sys.argv[1]),int(sys.argv[2])))
    else:test()
