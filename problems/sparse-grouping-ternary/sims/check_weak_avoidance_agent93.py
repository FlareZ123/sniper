"""Exact finite regression for the weak m-grouping avoidance lower bound."""
from fractions import Fraction
from itertools import accumulate
from math import isqrt
from random import Random

def overlap(a,b):
    return max(0,min(a[1],b[1])-max(a[0],b[0]))

def cover(n,m):
    out=[(i,i+m) for i in range(0,n-m+1,m)]
    if n%m: out.append((n-m,n))
    return out

def balanced(n,m):
    k,r=divmod(n,m)
    lens=[k+1]*r+[k]*(m-r)
    ends=[0]+list(accumulate(lens))
    return list(zip(ends,ends[1:]))

def blocks(n,m,h):
    k=n//m
    return [(h+i*k,h+(i+1)*k) for i in range(m)]

def geometry(n,m,terminal):
    k=n//m
    assert 2*m*k>=n
    windows=cover(n,m) if terminal else balanced(n,m)
    parts=[(i,min(i+m,n)) for i in range(0,n,m)] if terminal else windows
    if terminal:
        # Only the last window may overlap a preceding disjoint window.
        assert all(w[1]-w[0]==m for w in windows)
        assert all(windows[i][1]<=windows[i+2][0] for i in range(len(windows)-2))
        assert all(any(w[0]<=p[0] and p[1]<=w[1] for w in windows) for p in parts)
    for h in (0,n-m*k):
        bs=blocks(n,m,h)
        for b in bs:
            assert sum(overlap(b,p)>0 for p in parts)<=2
            assert sum(overlap(b,p) for p in parts)==k
        for w in windows:
            t=sum(overlap(b,w)>0 for b in bs)
            assert t*k<=3*m if terminal else t<=3

def avoids(a,m,p,q):
    n=len(a)
    s=[0]+list(accumulate(a))
    for k in range(1,n//m+1):
        for h in range(n-m*k+1):
            b=[s[h+(i+1)*k]-s[h+i*k] for i in range(m)]
            z=sum(b)
            if q*sum(q*m*x>=p*z for x in b)<=p*m:
                return False
    return True

def mass(a,ij):
    return sum(a[ij[0]:ij[1]])

# Lower rational approximation, without floating-point square roots.
SCALE=10**12
def sqrt_lower(num,den):
    return Fraction(isqrt((num*SCALE*SCALE)//den),SCALE)

def affinity(a):
    s=sum(a); n=len(a)
    return sum((sqrt_lower(x,n*s) for x in a), Fraction())

def witness_checks(a,m,p,q):
    n=len(a); k=n//m; S=sum(a); eps=Fraction(p,q)
    hs=(0,n-m*k)
    h=max(hs,key=lambda j:sum(a[j:j+m*k]))
    z=sum(a[h:h+m*k])
    assert 2*z>=S
    heavy=[b for b in blocks(n,m,h) if q*m*mass(a,b)>=p*z]
    assert q*len(heavy)>p*m
    terminal=n<m*m
    windows=cover(n,m) if terminal else balanced(n,m)
    parts=[(i,min(i+m,n)) for i in range(0,n,m)] if terminal else windows
    assignment=[0]*len(windows)
    for b in heavy:
        def inter(w):
            l=max(w[0],b[0]); r=min(w[1],b[1])
            return sum(a[l:r]) if l<r else 0
        j=max(range(len(parts)),key=lambda t:inter(parts[t]))
        assert 2*inter(parts[j])>=mass(a,b)
        widx=next(i for i,w in enumerate(windows) if w[0]<=parts[j][0] and parts[j][1]<=w[1])
        assignment[widx]+=1
    assert sum(assignment)==len(heavy)
    for w,t in zip(windows,assignment):
        assert 4*q*m*mass(a,w)>=t*p*S
        assert t*k<=3*m if terminal else t<=3
    if terminal:
        assert affinity(a)>eps**3/10
    else:
        val=sum((sqrt_lower((w[1]-w[0])*mass(a,w),n*S) for w in windows),Fraction())
        assert val>eps**2/5
        for w in windows:
            witness_checks(a[w[0]:w[1]],m,p,q)
    d=0; v=1
    while v<n:
        d+=1; v*=m
    # Rationally weakened c=epsilon^2/5; d=ceil(log_m n).
    assert affinity(a)>(eps**2/5)**(d+1)

def main():
    geom=0
    for m in range(2,26):
        for n in range(m,m*m):
            geometry(n,m,True); geom+=1
        for n in range(m*m,m*m+3*m+1):
            geometry(n,m,False); geom+=1
    rng=Random(9320261215)
    for _ in range(1500):
        m=rng.randint(2,65)
        n=rng.randint(m*m,m*m+100*m)
        geometry(n,m,False); geom+=1
    accepted=0; tried=0; noncompare=0; terminal=0; internal=0
    for m in range(2,10):
        for _ in range(160):
            n=rng.randint(m,min(120,m*m*2))
            a=[rng.randint(1,rng.choice([2,4,10,100])) for _ in range(n)]
            for p,q in ((1,5),(1,3),(1,2),(4,5),(9,10)):
                tried+=1
                if not avoids(a,m,p,q): continue
                accepted+=1
                terminal+=n<m*m; internal+=n>=m*m
                noncompare+=p*max(a)>q*min(a)
                witness_checks(a,m,p,q)
    assert accepted and terminal and internal and noncompare
    print(f"PASS geometry={geom}, exact avoidance={accepted}/{tried}, terminal={terminal}, internal={internal}, nonuniform arrays={noncompare}")
if __name__=="__main__":
    main()
