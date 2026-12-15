#!/usr/bin/env python3
"""Independent exact parity-core audit and constructive product-budget replay."""
from math import isqrt
from itertools import product

BOUNDS = (4,9,12,13,18,25,28,33,37,49,54,57,64,69,74,79,96,121,128,135,120,149,
          156,163,170,177,184,187,198,205,212,239,247,255,263,271,279,321,330,337,
          348,357,366,375,384)

def cs(n):
    return isqrt(n-1)+1 if n else 0

def budget(w):
    return max(sum(a for a,b in w),sum(b for a,b in w))

def residual(u):
    if u==0: return []
    q=cs(u); p,r=divmod(u,q)
    return ([(p,q)] if p else [])+([(1,r)] if r else [])

def construct(t):
    n=isqrt(t); s=t-n*n
    j=(2*s+n)//(2*n); e=s-j*n
    assert 0<=j<=2 and 2*abs(e)<=n
    if e==0: return [(n,n+j)]
    if e<0:
        d=-e; i=cs(d)
        while i>0 and (i-1)*(i-1+j)>=d: i-=1
        v=i*(i+j)-d
        assert 1<=i<n and 0<=v<=2*i+j-2
        return [(n-i,n+j+i)]+([(v,1)] if v else [])
    m=cs(e)
    while m>1 and (m-1)*(m+j-1)>=e: m-=1
    if m==1: return [(n,n+j),(e,1)]
    delta=m*(m+j)-e; x=cs(m)
    while x>0 and 2*(x-1)*(x-1+j)>=delta: x-=1
    u=2*x*(x+j)-delta
    assert 0<=delta<=2*m+j-2 and 0<=x<m and x<n and 0<=u<=4*x+1
    return [(n-x,n+j+x),(m+j+x,m-x)]+residual(u)

def audit_odd():
    states=rows=0
    for a in range(3,13):
        l=a-1
        if a>3: assert (2*(a-2))**5>l**6
        layer={(1,1)}
        for k in range(5):
            states+=len(layer)
            for p,q in layer:
                for e in range(k+2):
                    f=k+1-e
                    if p>l**e or q>l**f: continue
                    t=p*(-1 if e%2==0 else 1)%a
                    if t:
                        rows+=1
                        assert p*l>=t*l**e and q*l>=(a-t)*l**f, (a,k,p,q,e,t)
            layer={(p*b,q*(a-b)) for p,q in layer for b in range(2,a-1)}
    return states,rows

def audit_even():
    states=rows=0; exceptional=[]
    for a,B in enumerate(BOUNDS,3):
        l=a-1; h=a//2
        all2={(x*y,(a-x)*(a-y)) for x,y in product(range(1,a),repeat=2)}
        g={(u,v) for u,v in all2 if max(u,v)<=B and u%a}
        reachable={0}|{u%a for u,v in g}
        reachable|={(u+x)%a for u,v in g for x,y in g if u+x<=B and v+y<=B}
        assert reachable==set(range(a)) and B<=l*l
        if B<h*(a-h): continue
        exceptional.append(a)
        if a>3: assert (2*(a-2))**8*l*l>B*B*l**8
        layer={(1,1)}
        for k in range(8):
            states+=len(layer)
            for p,q in layer:
                for z in range(k+3):
                    num1,num2=p*l**z,q*l*l
                    den1,den2=l**k,l**z
                    r=p*(-1 if (z+k)%2 else 1)%a
                    if num1>B*den1 or num2>B*den2 or not r: continue
                    rows+=1
                    assert any(u%a==r and u*den1<=num1 and v*den2<=num2 for u,v in g),(a,k,p,q,z)
            layer={(p*b,q*(a-b)) for p,q in layer for b in range(2,a-1)
                   if p*b*q*(a-b)*l*l<=B*B*l**(k+1)}
        assert not layer
    return states,rows,exceptional

def exact_budget_table(kmax):
    # Reachable edge counts of vertex-disjoint complete bipartite components.
    dp=[[1]*(kmax+1) for _ in range(kmax+1)]
    for a in range(1,kmax+1):
        for b in range(1,kmax+1):
            mask=1
            for p in range(1,a+1):
                for q in range(1,b+1): mask |= dp[a-p][b-q] << (p*q)
            dp[a][b]=mask
    vals={}
    for k in range(1,kmax+1):
        mask=dp[k][k]
        for t in range(1,k*k+1):
            if mask>>t&1: vals.setdefault(t,k)
    for t,k in vals.items():
        w=construct(t); assert budget(w)>=k
    return len(vals)

def main():
    print('independent odd closed core states / nonzero rows:', audit_odd())
    print('independent even core states / nonzero rows / exceptional caps:', audit_even())
    nmax=1_000_000; pos=neg=zero=0
    for t in range(1,nmax+1):
        n=isqrt(t); s=t-n*n; j=(2*s+n)//(2*n); e=s-j*n; d=abs(e)
        w=construct(t)
        assert 1<=len(w)<=4 and all(a>0 and b>0 for a,b in w)
        assert sum(a*b for a,b in w)==t
        M=cs(n//2); X=cs(M); Y=cs(4*X+1)
        assert budget(w)<=n+2+M+2*Y
        if e>0: pos+=1
        elif e<0: neg+=1
        else: zero+=1
        if d:
            M=cs(d); X=cs(M); Y=cs(4*X+1)
            assert budget(w)<=n+2+M+2*Y
        else: assert budget(w)<=n+2
    print('literal decompositions positive/negative/zero phase:',pos,neg,zero)
    print('independent exact budget minima through 64:',exact_budget_table(64))
    print('PASS')
if __name__=='__main__': main()
