from math import gcd,isqrt
from itertools import product

def cyclic_distance(n):
    d=isqrt(2*n)
    if d%2==0 and d>=4:
        s=d//2;k=n-2*s*s
        if 0<k<s and k%(2 if s%2==0 else 4):d-=1
    return d

def hnfs(n):
    for a in range(1,n+1):
        if n%a==0:
            c=n//a
            for b in range(a):yield a,b,c

def min_lee(a,b,c):
    # basis (a,0),(b,c); second coordinate jc. Reduce first modulo a.
    best=a
    for j in range(1,(a-1)//c+1):
        z=(b*j)%a
        best=min(best,j*c+min(z,a-z))
    return best

def signs(pair,n):
    a,b=pair
    for x,y in product((-1,1),repeat=2):yield tuple(sorted((x*a%n,y*b%n)))

def check_cyclic_tight(t):
    d=t+1;n=(d*d+1)//2
    actual=set()
    for a in range(n):
        for b in range(a+1,n):
            if gcd(gcd(a,b),n)>1:continue
            if all((x*a+y*b)%n for x in range(-t,t+1) for y in range(-(t-abs(x)),t-abs(x)+1) if x or y):actual.add((a,b))
    expected=set()
    if t%2==0:
        r=t//2;seeds=[(r,r+1)]
    else:
        s=d//2;seeds=[(1,2*s*l-1) for l in range(s) if gcd(l,s)==1]
    for a,b in seeds:
        for u in range(n):
            if gcd(u,n)==1:expected.update(signs((u*a,u*b),n))
    assert actual==expected,(t,len(actual),len(expected),actual^expected)
    return len(actual)

def check_group(h,e):
    G=list(product(range(h),range(e)))
    pred=h*cyclic_distance(e//h)
    def good(A,B,d):
        return all((x*A[0]+y*B[0])%h or (x*A[1]+y*B[1])%e for x in range(1-d,d) for y in range(-(d-1-abs(x)),d-abs(x)) if x or y)
    assert any(good(A,B,pred) for A in G for B in G),(h,e,pred)
    assert not any(good(A,B,pred+1) for A in G for B in G),(h,e,pred)

if __name__=='__main__':
    count=0
    for n in range(1,301):
        best=0
        for a,b,c in hnfs(n):
            if gcd(gcd(a,b),c)==1:
                count+=1
                best=max(best,min_lee(a,b,c))
        assert best==cyclic_distance(n),(n,best,cyclic_distance(n))
    print('cyclic HNF checks',count,'indices 1..300')
    print('tight cyclic direct pair counts',[(t,check_cyclic_tight(t)) for t in range(2,13)])
    types=0
    for h in range(1,6):
        for e in range(h,15,h):
            check_group(h,e);types+=1
    print('direct group checks',types)
