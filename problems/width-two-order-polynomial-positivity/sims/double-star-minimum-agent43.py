from math import comb, lcm
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def H(m,n,a,b):
    d=m+n
    A,B=C(d-2,a-1),C(d-2,b-1)
    u=a*C(n-1,a-1)-C(d-b-1,a-1)+(b-1)*C(d-b-1,a-2)
    v=b*C(m-1,b-1)
    return u*B+v*A,A*B*d*(d-1)

def weak_maps(m,n,a,b,t):
    # Count by A_{m-b+1}=y, A_m=x, and k entries of B at most x.
    i=m-b+1
    def multiset(v,k):
        return 1 if k==0 else C(v+k-1,k) if v>0 else 0
    ans=0
    for x in range(1,t+1):
        for y in range(1,x+1):
            if i==m and y!=x: continue
            ma=multiset(y,i-1)*(multiset(x-y+1,m-i-1) if i<m else 1)
            mb=sum((multiset(x,k)-multiset(x-y,k))*multiset(t-x,n-k) for k in range(a,n+1))
            ans+=ma*mb
    return ans

def direct_c1(m,n,a,b):
    vals=[weak_maps(m,n,a,b,t) for t in range(m+n+1)]
    assert vals[0]==0
    ans=Fraction(0)
    for k in range(1,m+n+1):
        vals=[v-u for u,v in zip(vals,vals[1:])]
        ans+=Fraction((-1)**(k-1)*vals[0],k)
    return ans

def census():
    counts=[0,0,0]; first=[]; lower=0; at61=0
    for d in range(2,62):
        L=lcm(*(C(d-1,s) for s in range(d//2+1)))
        ws=[(-1)**(s+1)*(L//C(d-1,s)) for s in range(d//2+1)]
        for m in range(1,d//2+1):
            n=d-m
            for a in range(1,n+1):
                for b in range(1,m+1):
                    z,den=H(m,n,a,b)
                    q=sum(ws[s]*(C(a,s)*C(m-1,s-1)+C(b,s)*C(n-1,s-1)-C(a-1,s-1)*C(b-1,s-1)) for s in range(1,m+1))
                    assert z*L*d==q*den, (m,n,a,b)
                    counts[(z>0)-(z<0)+1]+=1
                    if d<61: lower+=1; assert z>=0
                    else:
                        at61+=1
                        if z<0: first.append((m,n,a,b,Fraction(z,den)))
    assert first==[(28,33,7,5,Fraction(-233,872541560)),(30,31,6,6,Fraction(-4563,6107790920))]
    print('through60',lower,'at61',at61,'negative/zero/positive',counts,'witnesses',first,flush=True)
    for m,n,a,b,q in first:
        v=direct_c1(m,n,a,b)
        assert v==q
        print('direct weak-map interpolation',m,n,a,b,v,flush=True)

if __name__=='__main__': census()
