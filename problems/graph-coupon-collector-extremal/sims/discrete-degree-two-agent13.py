"""Exact standard-library replay of degree-two parity subsolution."""
from math import comb
from functools import lru_cache
from fractions import Fraction as F
H=50
def mul(x,y):
    return [sum(comb(k,i)*x[i]*y[k-i] for i in range(k+1)) for k in range(H+1)]
def power(x,j):
    assert j>=0
    y=[1]+[0]*H
    for _ in range(j): y=mul(y,x)
    return y
def add(x,y): return [a+b for a,b in zip(x,y)]
def sub(x,y): return [a-b for a,b in zip(x,y)]
def scale(x,k): return [a*k for a in x]
def exp(r): return [r**k for k in range(H+1)]
C=exp(2); B=C[:];B[0]-=1
A=B[:];A[1]-=2
D=sub(mul(B,B),mul(A,C))
L=sub(scale(mul(A,C),2),mul(B,B))
E=scale(sub(mul(A,B),L),F(1,2))
J=[0]*(H+1)
for k in range(3,H+1): J[k]=2**(k-1)*(k*k-4)
assert all(x>=0 for vec in (D,L,E,J) for x in vec)
@lru_cache(None)
def G(n,m,r):
    assert 0<=r<=min(m,n-m) and (m-r)%2==0
    return mul(mul(power(A,(m-r)//2),power(B,r)),power(C,(n-m-r)//2))
@lru_cache(None)
def Q(n,m,r):
    if (m-r)%2==0:return G(n,m,r)
    if r:return scale(add(G(n,m,r-1),G(n,m,r+1)),F(1,2))
    assert m>=3 and n-m>=3
    p=Q(n,m-1,1); q=[F(0)]
    for k in range(H): q.append((n-m)*q[k]+m*p[k])
    return q
def parts(n,lo=2):
    if n==0:yield ()
    for k in range(lo,n+1):
        for p in parts(n-k,k):yield (k,)+p
def edges(p):
    res=[];s=0
    for k in p:
        res += [(s+i,s+(i+1)%k) for i in range(k)]
        s+=k
    return res
seen=set()
def check(n,p):
    es=edges(p); states=[]
    for mask in range(1<<n):
        m=mask.bit_count(); a=[0]*n; cut=0;idle=0
        for i,j in es:
            x=(mask>>i)&1;y=(mask>>j)&1
            if x+y==0:idle+=2
            elif x+y==1:
                cut+=1; a[i if x else j]+=2
            else:a[i]+=1;a[j]+=1
        assert cut%2==0
        r=cut//2; states.append((m,r,idle,a))
        if m==0:continue
        rates={}
        for u,w in enumerate(a):
            if w:
                r2=states[mask^(1<<u)][1]
                rates[r2]=rates.get(r2,0)+w
        key=(n,m,r,tuple(sorted(rates.items())))
        if key in seen:continue
        seen.add(key)
        f=Q(n,m,r); rhs=scale(f,F(idle,2))
        for r2,w in rates.items():rhs=add(rhs,scale(Q(n,m-1,r2),F(w,2)))
        assert all(rhs[k]>=f[k+1] for k in range(H)),(n,p,mask,m,r)
    w=[0]*(1<<n); w[0]=1
    block=G(n,n,0)
    for h in range(1,H+1):
        z=[]
        for mask,(m,r,idle,a) in enumerate(states):
            z.append(idle*w[mask]+sum(x*w[mask^(1<<i)] for i,x in enumerate(a) if x))
        w=z
        assert w[-1]>=2**h*block[h],(n,p,h)
        if h>=n and any(k>2 for k in p): assert w[-1]>2**h*block[h],(n,p,h)
    return len(states)
if __name__=='__main__':
    configs=states=0
    for n in range(2,13,2):
        for p in parts(n):
            states+=check(n,p);configs+=1
        print('n',n,'configs',configs,'states',states,'transition types',len(seen),flush=True)
    print('PASS',configs,states,len(seen),'horizons through',H)
