"""Independent exact ternary trace/subtrace replay. Standard-library only."""
from itertools import product

def mul(a,b,f):
    n=len(f)-1; c=[0]*(2*n-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%3
    for k in range(2*n-2,n-1,-1):
        x=c[k]
        if x:
            for j in range(n): c[k-n+j]=(c[k-n+j]-x*f[j])%3
    return tuple(c[:n])

def cube(a,f): return mul(mul(a,a,f),a,f)

def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))

def sub(a,b): return tuple((x-y)%3 for x,y in zip(a,b))

def mod(a,b):
    a=list(a)
    while a and not a[-1]: a.pop()
    while len(a)>=len(b):
        t=a[-1]*pow(b[-1],-1,3)%3; off=len(a)-len(b)
        for j,y in enumerate(b): a[off+j]=(a[off+j]-t*y)%3
        while a and not a[-1]: a.pop()
    return a

def gcd(a,b):
    a,b=list(a),list(b)
    while b and not b[-1]: b.pop()
    while b:a,b=b,mod(a,b)
    return a

def irr(f):
    n=len(f)-1; x=(0,1)+(0,)*(n-2); a=x
    for j in range(1,n+1):
        a=cube(a,f)
        if j<=n//2 and len(gcd(f,sub(a,x)))!=1:return False
    return a==x

def field(n):
    for a in product(range(3),repeat=n):
        if a[0] and irr(a+(1,)):return a+(1,)
    raise AssertionError('no irreducible polynomial')

def conv(a,b):return tuple(sum(a[i]*b[(j-i)%3] for i in range(3)) for j in range(3))

def replay(n):
    f=field(n); zero=(0,)*n; x=(0,1)+(0,)*(n-2)
    # Frobenius linear, square via multiplication. Precompute trace on monomials.
    traces=[]
    for i in range(n):
        y=tuple(int(j==i) for j in range(n)); s=zero
        for _ in range(n):s=add(s,y);y=cube(y,f)
        assert not any(s[1:]);traces.append(s[0])
    def tr(a):return sum(x*y for x,y in zip(a,traces))%3
    # Compute full quadratic form matrix Tr(X^(i+j)).
    powers=[(1,)+(0,)*(n-1)]
    for _ in range(2*n-2):powers.append(mul(powers[-1],x,f))
    h=[tr(z) for z in powers]
    counts=[[0]*3 for _ in range(3)]
    for a in product(range(3),repeat=n):
        u=tr(a); v=sum(a[i]*a[j]*h[i+j] for i in range(n) for j in range(n))%3
        t=(v-u*u)%3;counts[u][t]+=1
    # Independent trace pairing form diagonal model: identity for odd n,
    # last -1 coefficient for even n.
    model=(1,0,0)
    for j in range(n):model=conv(model,(1,0,2) if n%2==0 and j==n-1 else (1,2,0))
    assert tuple(sum(counts[u][t] for u in range(3)) for t in range(3))==model
    assert counts[1]==counts[2]==[3**(n-2)]*3
    k=n//3;expected=(-3 if k%2 else -9)*(-27)**((k-1)//2)
    assert model[1]-3**(n-1)==expected
    print('n',n,'irreducible',f,'pair counts',counts,'single',model,'error',expected,flush=True)

if __name__=='__main__':
    for n in (3,6,9):replay(n)
    print('PASS: 20439 field elements, all 27 pair counts and 9 marginal counts')
