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

def normalized(a,b,L,X):
    r,s=a-1,b-1
    Y=L-X
    return Fraction(a*C(Y+r,r),C(L+r,r))+Fraction(b*C(X+s,s),C(L+s,s))-1+Fraction(r*s,L+1)

def argmin(a,b,L):
    lo,hi=0,L
    while lo<hi:
        k=(lo+hi)//2
        if normalized(a,b,L,k+1)<normalized(a,b,L,k): lo=k+1
        else: hi=k
    return lo

def threshold(a,b):
    def val(L):return normalized(a,b,L,argmin(a,b,L))
    hi=1
    while val(hi)>=0:
        hi*=2
        if hi>1<<20: raise ValueError('no threshold in bound')
    lo=0
    while lo<hi:
        mid=(lo+hi)//2
        if val(mid)<0:hi=mid
        else:lo=mid+1
    x=argmin(a,b,lo)
    return lo+a+b,(x+b,lo-x+a),val(lo),val(lo-1) if lo else None

def check_phase():
    count=0
    for a in range(1,9):
        for b in range(1,9):
            r,s=a-1,b-1
            for L in range(13):
                values=[normalized(a,b,L,X) for X in range(L+1)]
                for X,v in enumerate(values):
                    Y=L-X;m=b+X;n=a+Y;d=m+n
                    z,den=H(m,n,a,b)
                    P0=Fraction(C(d-2-s,r),C(d-2,r))
                    assert Fraction(z*d*(d-1),den)==P0*v
                    nxt=((X+1)*normalized(a,b,L+1,X+1)+(Y+1)*normalized(a,b,L+1,X))/(L+2)
                    assert nxt<v if r+s else nxt==v
                    count+=1
                assert all(values[i+2]+values[i]>=2*values[i+1] for i in range(L-1))
    print('normalized and padding checks',count)
    expected={(2,9):(272,(164,108)),(3,6):(184,(101,83)),(4,5):(104,(54,50)),(5,7):(61,(33,28)),(6,6):(61,(30,31))}
    for (a,b),target in expected.items():
        res=threshold(a,b);assert res[:2]==target and res[2]<0 and res[3]>=0
        print('threshold',a,b,res)
    r=13; L=r*r; X=L//2; Y=L-X
    assert (r+1)*(L+1)*(C(Y+r,r)+C(X+r,r))-C(L+r,r)==-1011854479790246820
    assert normalized(14,14,L,X)<0
    print('balanced sharp base r=13 passed')

if __name__=='__main__': check_phase()
