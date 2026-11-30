from itertools import product
from math import gcd,lcm,isqrt
from collections import Counter


def normals(d):
    return [v for v in product((-1,0,1), repeat=d) if next((a for a in v if a),0)==1]

def large_prime_placement(n,d,p):
    assert 2**(d-1)<p<2**d and n%p==0
    assert all(n%ell or ell==p for ell in range(2,2**d) if all(ell%i for i in range(2,isqrt(ell)+1)))
    a=tuple(2**i for i in range(d)); L=lcm(*(i for i in range(1,2**d,2) if i!=p))
    K=2*L*(p-1); m=n//p
    points=[tuple((t*a[i]+L*(t//m)*(a[i]-(i==0)))%n for i in range(d)) for t in range(max(0,n-K))]
    for v in normals(d):
        c=sum(x*y for x,y in zip(v,a))
        assert c
        if abs(c)!=p:
            assert gcd(c,n)==1 and (L*(c-v[0]))%c==0 and 0<=L*(c-v[0])//c<=2*L
        else:
            assert gcd(L*v[0],p)==1
        vals={sum(x*y for x,y in zip(v,pt))%n for pt in points}
        assert len(vals)==len(points),(n,d,p,v)
    return len(points)

def rank_mod(rows,p):
    a=[list(row) for row in rows]; r=0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]%p),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]
        inv=pow(a[r][j]%p,-1,p); a[r]=[(v*inv)%p for v in a[r]]
        for i in range(r+1,len(a)):
            t=a[i][j]%p
            if t:a[i]=[(x-t*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r

def plane_first_moments():
    p=7; X=list(product(range(p),repeat=3)); V=normals(3)
    def normalize(v):
        inv=pow(next(x%p for x in v if x%p),-1,p)
        return tuple(x*inv%p for x in v)
    allowed={normalize(v) for v in X if any(v)}-{normalize(v) for v in V}
    hist=Counter()
    for h in sorted(allowed):
        P=[x for x in X if sum(a*b for a,b in zip(x,h))%p==0]
        assert len(P)==49
        A=[]; b=[]
        for v in V:
            dots=[sum(a*b for a,b in zip(x,v)) for x in P]
            for t in range(p):
                mask=[z%p==t for z in dots]
                assert sum(mask)==p
                A.append([a if inside else 0 for inside in mask for a in v])
                b.append(-sum((z-t)//p for z,inside in zip(dots,mask) if inside)%p)
        r=rank_mod(A,p); r1=rank_mod([row+[c] for row,c in zip(A,b)],p)
        hist[r,r1]+=1
    assert hist=={(54,54):12,(57,57):24,(59,59):8},hist
    return hist

if __name__=='__main__':
    total=0; count=0
    for p,other in [(5,42),(7,30)]:
        for n in range(p,3001,p):
            if gcd(n,other)==1:
                total+=large_prime_placement(n,3,p);count+=1
    print('d=3 valid modulus tests:',count,'points:',total)
    for p in (11,13):
        L=lcm(*(j for j in range(1,16,2) if j!=p));K=2*L*(p-1)
        n=K*2+(p-K*2%p)%p
        while gcd(n,2*3*5*7*(13 if p==11 else 11))!=1:n+=p
        print('d=4:',p,n,large_prime_placement(n,4,p))
    print('affine plane first-moment ranks:',dict(plane_first_moments()))
