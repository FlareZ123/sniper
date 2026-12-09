"""Exact quotient-coordinate diagnostics for the three rank-two witness sources."""
from itertools import product, combinations

def valuation(n,p):
    assert n>0
    v=0
    while n%p==0:
        v+=1; n//=p
    return v

def pair_counts(p,d,basis,power):
    pairs=list(combinations(range(d),2))
    forms={}
    for lam in product(range(p),repeat=len(basis)):
        form=tuple(sum(lam[j]*basis[j][i] for j in range(len(basis)))%p
                   for i in range(len(pairs)))
        forms[form]=tuple(x%p for x in power(lam))
    assert len(forms)==p**len(basis)
    u=m=t=0
    vecs=list(product(range(p),repeat=d))
    for a in vecs:
        for b in vecs:
            form=tuple((a[i]*b[j]-a[j]*b[i])%p for i,j in pairs)
            if form not in forms:
                continue
            power_row=forms[form]
            t+=1
            u+=not any(power_row)
            m+=power_row==a
    return tuple(p**d*x for x in (u,m,t))

def w_epimorphisms(p,c):
    count=0
    for u,v,w,s,q,h,k in product(range(p),repeat=7):
        if u==0 or (s==0 and h==0):
            continue
        if (u*s*s*c-u)%p or (v*u*s*c)%p or (h*u*s*c)%p:
            continue
        if (s*k-q*h)%p:
            continue
        if (v*u*h*c)%p or (s*u*h*c)%p or (h*u*h*c)%p:
            continue
        count+=1
    return count*p**3

def main():
    checks=0
    for p in (5,7):
        basis=[(1,0,0),(0,1,0),(0,0,1)]
        u,m,t=pair_counts(p,3,basis,lambda z:(z[0],0,0))
        assert u==p**6*(p*p+p-1)
        assert m==p**6+(p-1)*p**5
        assert t==p**9
        assert min(valuation(x,p) for x in (p**6,u,m,t))==5
        checks+=4
        u,m,t=pair_counts(p,3,[(1,0,0),(0,1,0)],lambda z:(0,0,0))
        assert u==p**6*(p*p+p-1)==t
        assert m==p**6
        for c in range(1,p):
            e=w_epimorphisms(p,c)
            roots=sum((c*s*s-1)%p==0 for s in range(p))
            assert e==roots*(p-1)*p**5
            assert valuation(u+e,p)==(5 if roots else 6)
            checks+=2
        checks+=2
    p=5
    basis=[(1,0,0,0,0,0),(0,0,0,0,0,1)]
    u,m,t=pair_counts(p,4,basis,lambda z:(z[1],0,0,0))
    assert tuple(valuation(x,p) for x in (u,m,t))==(6,8,5)
    checks+=3
    print(f"PASS: {checks} exact checks; p=5,7; all nonzero shear parameters.")

if __name__=='__main__':
    main()
