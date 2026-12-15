"""Exact witnesses in fixed subfields of Q(zeta_p), no numerical eigenvalues."""
from sympy import divisors, primitive_root
from sympy.polys.domains import QQ


def solve(A,b,K):
    n=len(b); A=[list(row)+[rhs] for row,rhs in zip(A,b)]
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i]!=K.zero)
        A[i],A[j]=A[j],A[i]
        v=A[i][i]; A[i]=[x/v for x in A[i]]
        for j in range(n):
            if j==i: continue
            v=A[j][i]
            A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [row[-1] for row in A]


def action(a,z,K):
    v=K.zero
    for c in a.to_list():
        v=v*z+K.convert(c)
    return v


def witness(p,d,a):
    K=QQ.cyclotomic_field(p); z=K.unit; m=(p-1)//2; g=(p-1)//d
    gen=int(primitive_root(p)); H={pow(gen,g*i,p) for i in range(d)}
    orbits=[]; rem=set(range(1,p))
    while rem:
        k=min(rem); o={k*h%p for h in H}; rem-=o; orbits.append(o)
    J=set().union(*orbits[:(g+1)//2]); S=J|({0} if g%2==0 else set())
    # Projection kernel, invariant under H. The consecutive principal block
    # is nonsingular over Q(zeta_p) (positive definite Gram matrix).
    zpow=[z**i for i in range(p)]
    P=[sum((zpow[(s*x)%p] for s in S),K.zero)/K.convert(p) for x in range(p)]
    C=solve([[P[(i-j)%p] for j in range(m+1)] for i in range(m+1)],
            [K.one]+[K.zero]*m,K)
    h=[sum((P[(x-j)%p]*C[j] for j in range(m+1)),K.zero) for x in range(p)]
    assert h[0]==K.one and all(h[i]*h[-i]==K.zero for i in range(1,p))
    assert all(action(v,zpow[pow(gen,g,p)],K)==v for v in h)
    mean=sum(h,K.zero)/K.convert(p)
    assert (mean!=K.zero)==(g%2==0)
    q=p**(a-1); n=p*q
    if g%2:
        f=[K.zero]*n
        for i,v in enumerate(h): f[i*q]=v
        expected=q*len(J)
    else:
        f=[K.one]
        for _ in range(a):
            q=len(f)
            f=[h[x//q] if x%q==0 else mean*f[x%q] for x in range(p*q)]
        expected=(n+1)//2
    assert f[0]==K.one and all(f[i]*f[-i]==K.zero for i in range(1,n))
    assert all(action(v,zpow[pow(gen,g,p)],K)==v for v in f)
    R=K.poly_ring('x'); x=R.gens[0]
    poly=R.zero
    for v in reversed(f): poly=poly*x+R(v)
    rank=n-int(poly.gcd(x**n-1).degree())
    assert rank==expected,(p,d,a,rank,expected)
    return rank


if __name__=='__main__':
    checks=0
    for p in (3,5,7,11,13):
        for d in divisors(p-1):
            for a in range(1,4):
                if p**a>125 or (p>7 and a>1): continue
                rank=witness(p,int(d),a)
                print(p,d,a,rank,flush=True); checks+=1
    print('PASS',checks,'exact invariant-field witnesses')
