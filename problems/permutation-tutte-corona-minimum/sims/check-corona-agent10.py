from fractions import Fraction as F
from math import lcm, comb
from itertools import permutations

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def product_coeff(q,p,r):
    # (4-z)^q (2-z)^p (2-z^2)^r; DP'=NP.
    D=mul(mul([4,-1],[2,-1]),[2,0,-1])
    N=[0]*4
    for i,x in enumerate(mul([2,-1],[2,0,-1])): N[i]-=q*x
    for i,x in enumerate(mul([4,-1],[2,0,-1])): N[i]-=p*x
    for i,x in enumerate(mul([0,1],mul([4,-1],[2,-1]))): N[i]-=2*r*x
    a=[4**q*2**(p+r)]
    deg=q+p+2*r
    for k in range(deg):
        v=sum(N[i]*a[k-i] for i in range(min(k,len(N)-1)+1))-sum(D[j]*(k-j+1)*a[k-j+1] for j in range(1,min(k+1,len(D)-1)+1))
        x,rem=divmod(v,(k+1)*D[0]); assert not rem
        a.append(x)
    return a

def integ(a,s):
    den=lcm(*range(s+1,s+len(a)+1))
    return F(sum(x*(den//(s+j+1)) for j,x in enumerate(a)),den)

def value(p,q):
    assert p>=0 and q>=0 and p+q>0
    x=F(0)
    if p: x+=p*integ(product_coeff(q,p-1,q),p+q)
    if q: x+=2*q*integ(product_coeff(q,p,q-1),p+q+1)
    x+=(p+2*q)*sum((F(comb(q,j)*2**(q-j),2*p+2*q+2*j) for j in range(q+1)),F(0))
    return x/4**q

def brute(p,q):
    k=p+q; n=2*p+4*q
    ed=[(i,k+j) for i in range(k) for j in range(k)]
    A=set(range(k)); B=set(range(k,2*k))
    for i in range(p,k):
        ed.extend([(i,2*k+i-p),(k+i,2*k+q+i-p)])
        B.add(2*k+i-p); A.add(2*k+q+i-p)
    adj=[[] for _ in range(n)]
    for u,v in ed: adj[u].append(v); adj[v].append(u)
    ans=0; count=0
    for z in permutations(range(n)):
        count+=1
        if any(all(z[i]>z[j] for j in adj[i]) for i in B): continue
        ans+=2**sum(all(z[i]>z[j] for j in adj[i]) for i in A)
    return F(ans,count)

if __name__=='__main__':
    for p,q in [(1,0),(0,1),(2,0),(1,1),(0,2),(2,1)]:
        a=value(p,q); b=brute(p,q)
        print('brute',p,q,a,b,a==b,flush=True); assert a==b
    k=1050
    a,b=value(2,k-1),value(0,k)
    ratio=a/b
    assert F(99999258,10**8)<ratio<F(99999259,10**8)<1
    print('n=4200, p=2, q=1049: 0.99999258 < axis ratio < 0.99999259')
