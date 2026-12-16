from math import gcd
from collections import deque

def coprime_part(n,m):
    while (g:=gcd(n,m))>1: n//=g
    return n

def orbit(m,q,x=1):
    s=set(); x%=q
    while x not in s:
        s.add(x);x=x*m%q
    return s

def factor(n):
    p=2
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            yield p,e
        p+=1
    if n>1:yield n,1

def classify(b,m,cap=10000):
    b0=coprime_part(b,m); bs=b//b0
    if b0==1 or bs==1:return None
    h=orbit(m,b0)
    o={d for d in range(1,b) if d%bs==0 and d%b0 in h}
    d=(m-1)*sum(o); d0=coprime_part(d,m)
    p=d0//coprime_part(d0,b); e=coprime_part(m-1,b)
    assert p%b0==0
    if p>cap:return None
    # independent finite quotient using all single-digit projections
    adj={r:set() for r in range(p) if r%b0 in h}
    bt=1
    while bt%p:
        g=gcd(p,bt*b)
        for r in adj:
            for x in range(b):
                if (r-x*bt)%g<bt:
                    v=(r+(m-1)*x*bt)%p
                    adj[r].add(v);adj[v].add(r)
        bt*=b
    found={1%p};q=deque(found)
    while q:
        for v in adj[q.popleft()]:
            if v not in found:found.add(v);q.append(v)
    pp=gcd(p,(m-1)*b0)
    h2=orbit(m,pp)
    assert found=={r for r in adj if r%pp in h2},(b,m,p,pp,found,h2)
    # check class-period formula against exact cyclic period of H modulo L
    l=(m-1)*b0
    if l>cap:return len(adj),0
    h3=orbit(m,l); order=len(h3); period=l
    for p0,k in factor(l):
        for a in range(1,k):
            if order==p0**a*len(orbit(m,l//p0**a)):period//=p0
            else:break
    assert all((u+period)%l in h3 for u in h3)
    for p0,k in factor(period):
        assert any((u+period//p0)%l not in h3 for u in h3)
    return len(adj),1

if __name__=='__main__':
    count=vertices=period_count=0
    for b in range(2,101):
        for m in range(2,101):
            ans=classify(b,m)
            if ans:
                count+=1;vertices+=ans[0];period_count+=ans[1]
    print('PASS:',count,'mixed parameter pairs,',vertices,'projected vertices,',period_count,'least-period tests')
