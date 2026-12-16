"""Exact finite cone certificate for polyhedral-star-euler-chow-agent15.md."""
from fractions import Fraction as F

def vertices(n,l):
    return [(F(0),F(0),0)]+[
        (F(1,min(k,l)), F(k,min(k,l)**2),k)
        for k in range(1,n+1) if n==l or k!=l]

def fmax(n,l,x):
    assert 0<=x<=1
    if x<=F(1,l):
        return n*x*x
    k=min(l-1,1//x)
    r=1-k*x
    q=k*x*x+r*r
    if n==l:
        return q
    xs=F(1,l)
    for j in (1,k):
        xj=F(1,j)
        if xj>=x and xj>xs:
            t=(xj-x)/(xj-xs)
            q=max(q,x+t*t*xs*xs-(x-xs)*t)
    return q

def usums(ns):
    sums={F(0)}
    for n in ns:
        sums={a+b for a in sums for b,_,_ in vertices(n,n) if a+b<=1}
    return sorted(sums)

def check():
    a=vertices(63,62)
    b=vertices(125,124)
    checks=[0,0,0]
    ns=[3,6,6,6,6]
    for u in usums(ns):
        for x,q,k in a:
            for y,r,j in b:
                if k!=63 and j!=125: continue
                if u+x+y>1: continue
                checks[0]+=1
                assert u+q+r<=1, ("A",u,k,j,u+q+r)
        for n,l,other in [(63,62,b),(125,124,a)]:
            for x,q,k in other:
                z=1-u-x
                if not 0<=z<=1: continue
                checks[2]+=1
                assert u+q+fmax(n,l,z)<=1, ("C",u,n,k,u+q+fmax(n,l,z))
    for n in (3,6):
        ns0=ns.copy()
        ns0.remove(n)
        for u in usums(ns0):
            for x,q,k in a:
                for y,r,j in b:
                    if k!=63 and j!=125: continue
                    s=u+x+y
                    if s>1: continue
                    z=1-s
                    checks[1]+=1
                    assert u+q+r+fmax(n,n,z)<=1, ("B",u,n,k,j,u+q+r+fmax(n,n,z))
    assert checks==[5514,10322,5660], checks
    print("All exact rational inequalities verified; case counts", checks)

if __name__=="__main__":
    check()
