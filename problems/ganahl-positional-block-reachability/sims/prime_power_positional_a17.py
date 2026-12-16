from math import gcd,lcm
from collections import deque

def vp(n,p):
    z=0
    while n%p==0:n//=p;z+=1
    return z

def orbit(m,b):
    a=1; xs=[]
    while a not in xs:
        xs.append(a);a=m*a%b
    assert a==1
    return xs

def formula(p,b,m):
    B=p**b
    assert gcd(p,m)==1
    if p>2:
        if m%p==1:
            return 1, {0}, m-1
        d=len(orbit(m,p))
        s=vp(m**d-1,p)
        q=p**min(s,b)
        return q,set(orbit(m,q)),m-1
    if b==1 or m%4==1:
        return 1,{0},m-1
    s=vp(m+1,2)
    if b<=s:
        return (m-1)*B,{1,m},1
    return 2**(s+1),{1,2**s-1},m-1

def brute(p,b,m):
    B=p**b
    H=orbit(m,B)
    D=(m-1)*sum(H)
    P=p**vp(D,p)
    E=(m-1)//p**vp(m-1,p)
    if m%B==1:
        assert D==m-1
        return m-1,1
    assert P<=B*B
    K=P//B
    seen={1}; todo=deque([1])
    while todo:
        r=todo.popleft();a,x=divmod(r,B)
        for s in ((a*B+m*x)%P, ((m*a)%K)*B+x):
            if s not in seen:seen.add(s);todo.append(s)
    q,hs,extra=formula(p,b,m)
    for r in range(P):
        n=r+P*((1-r)*pow(P,-1,E)%E) if E>1 else r
        predicted=n%q in hs and n%extra==1%extra
        assert (r in seen)==predicted,(p,b,m,P,r,q,hs,extra)
    period=1
    while { (r+period)%P for r in seen } != seen:period*=p
    got=period*E
    assert got==lcm(q,extra),(p,b,m,got,lcm(q,extra))
    return got,len(seen)

if __name__=='__main__':
    checks=vertices=0
    for p,maxb in [(2,9),(3,5),(5,4),(7,3),(11,2),(13,2),(17,2),(19,2)]:
        for b in range(1,maxb+1):
            for m in range(2,70):
                if gcd(p,m)>1:continue
                if p**b>650:continue
                got,n=brute(p,b,m)
                checks+=1;vertices+=n
    print('prime-power pairs',checks,'reachable P-vertices',vertices,'PASS')
