"""Finite diagnostics for the divisor-algebra and ternary sign construction.
Not an exhaustive proof of the theorem or a search for huge Dirichlet primes.
Run: python3 test_metabelian_odd_spectrum52.py
"""
from itertools import product
from math import gcd, lcm, prod
from random import Random
from collections import defaultdict


def divs(n):
    return [d for d in range(1, n+1) if n % d == 0]


def phi(n):
    return sum(gcd(i, n) == 1 for i in range(1, n+1))


def mul(x, y, n, m):
    z = {d: 0 for d in divs(n)}
    for i, j in product(z, repeat=2):
        z[lcm(i,j)] = (z[lcm(i,j)] + phi(gcd(i,j))*x[i]*y[j]) % m
    return z


def h(x, d, m):
    return sum(phi(i)*x[i] for i in divs(d)) % m


def split(n, p):
    a, b = 1, n
    for q in range(2,n+1):
        if q % p == 1 and all(q % i for i in range(2, int(q**.5)+1)):
            while b % q == 0:
                a *= q
                b //= q
    return a, b


def local(x, a, b, m):
    return {i: sum(phi(j)*x[i*j] for j in divs(b)) % m for i in divs(a)}


def from_local(gs, a, b, m):
    x = {}
    for j in divs(b):
        for i in divs(a):
            x[i*j] = ((gs[j][i] - sum(phi(t)*x[i*t] for t in divs(j) if t != j))
                      * pow(phi(j), -1, m)) % m
    return x


def unit(x, n, p):
    return all(h(x, d, p) != 0 for d in divs(n))


def unit_factor(x, n, p, k):
    m = p**k
    y = {d: 0 for d in divs(n)}
    y[1] = 1
    for d in divs(n)[1:]:
        for u in range(1,p):
            y[d] = u
            if mul(x,y,n,p)[d] and h(y,d,p):
                break
        else:
            raise AssertionError(('unit factor', n,p,x,d))
    assert unit(y,n,p)
    z = mul(x,y,n,m)
    assert all(v % p for v in z.values()) and all(v % p for v in y.values())
    return y, z


def singular_factor(x, n, p, k, star):
    m = p**k
    a, b = split(n,p)
    goal = local(x,a,star,m)
    assert goal[1] % p == 0 and star > 1
    y = {1: 1}
    pen = max(divs(star)[:-1])
    def fill(j):
        for i in divs(a):
            if i*j in y: continue
            for u in range(1,p):
                y[i*j] = u
                if i != 1 or h(y,j,p): break
            else: raise AssertionError('fill')
    for j in divs(star)[:-1]:
        if j != pen: fill(j)
    for i in divs(a):
        vals = [1] if i*pen == 1 else range(1,p)
        for u in vals:
            y[i*pen] = u
            rhs = (goal[i]-sum(phi(j)*y[i*j] for j in divs(star)[:-1])) % m
            val = rhs * pow(phi(star), -1, m) % m
            if val % p and (i != 1 or h(y,pen,p)):
                y[i*star] = val
                break
        else: raise AssertionError(('singular',n,p,star,i))
    for j in divs(b):
        if star % j: fill(j)
    assert set(y) == set(divs(n))
    assert all(v % p for v in y.values())
    assert local(y,a,star,m) == goal
    assert all(local(y,a,j,m)[1] % p for j in divs(b) if j != star)
    return y


def ring_test():
    rng = Random(5239)
    total = uf = sf = 0
    for n,p,k in [(2,5,1),(4,5,2),(6,5,1),(12,5,2),(10,3,2),
                  (11,5,1),(22,5,2),(66,5,2),(26,7,1),(91,5,2),
                  (242,5,1),(70,3,2)]:
        if n % p == 0: continue
        m=p**k
        ds=divs(n)
        a,b=split(n,p)
        for _ in range(100):
            x={d:rng.randrange(m) for d in ds}; x[1]=1
            y={d:rng.randrange(m) for d in ds}; y[1]=1
            xy=mul(x,y,n,m)
            assert all(h(xy,d,m)==h(x,d,m)*h(y,d,m)%m for d in ds)
            gs={j:local(x,a,j,m) for j in divs(b)}
            assert from_local(gs,a,b,m)==x
            assert all(local(xy,a,j,m)==mul(gs[j],local(y,a,j,m),a,m) for j in divs(b))
            assert unit(x,n,p)==all(gs[j][1]%p for j in gs)
            total+=1
            if p>=5 and unit(x,n,p):
                unit_factor(x,n,p,k); uf+=1
            if p>=5:
                for j in gs:
                    if gs[j][1]%p==0:
                        singular_factor(x,n,p,k,j); sf+=1
        if p==3:
            for _ in range(50):
                x={d:3*rng.randrange(m//3) for d in ds}; x[1]=1
                unit_factor(x,n,p,k); uf+=1
    return total, uf, sf


def cyclic_classes(mods):
    cls={}
    for x in product(*(range(m) for m in mods)):
        d=lcm(*(m//gcd(m,i) for i,m in zip(x,mods))) if mods else 1
        c=frozenset(tuple(j*i % m for i,m in zip(x,mods)) for j in range(d))
        cls.setdefault(c,x)
    return sorted(((len(c),x) for c,x in cls.items()),key=lambda z:(z[0],z[1]))


def incidence(mods):
    cs=cyclic_classes(mods)
    n=lcm(*mods) if mods else 1
    mat=[[int(sum(x*y*(n//m) for x,y,m in zip(v,w,mods))%n==0)
          for _,w in cs] for _,v in cs]
    return [d for d,_ in cs],mat


def rank(mat,p):
    a=[list(map(lambda x:x%p,r)) for r in mat]
    if not a: return 0
    r=0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]
        v=pow(a[r][j],-1,p)
        a[r]=[(v*x)%p for x in a[r]]
        for i in range(r+1,len(a)):
            v=a[i][j]
            a[i]=[(x-v*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r


def sign_test():
    count=0
    for mods in [(),(2,),(4,),(2,2),(4,2),(4,4),(2,2,2),(5,),(5,5),(2,5),(4,5)]:
        ds,mat=incidence(mods)
        s=len(ds)
        assert len(set(map(tuple,mat)))==s
        assert rank(mat,3)==s
        assert rank([[1-v for v in row[1:]] for row in mat[1:]],3)==s-1
        if all(m%2 for m in mods): assert rank(mat,2)==s
        if all(m%2==0 for m in mods):
            # Enumerate distinct sign functions rather than all parameters.
            im={0}
            for j in range(s):
                v=sum(mat[i][j]<<i for i in range(s))
                im |= {f^v for f in im}
            order=sorted(set(ds))
            vals=set()
            for f in im:
                vals.add(tuple(sum((-1 if f>>i&1 else 1) for i,d in enumerate(ds) if d==j)%3 for j in order))
            assert rank(list(vals),3)==len(order)
            assert all(tuple(-x%3 for x in v) in vals for v in vals)
            # All prescribed vectors by at most rank many sign vectors and padding.
            sums={(0,)*len(order)}
            for _ in order:
                sums |= {tuple((x+y)%3 for x,y in zip(v,w)) for v,w in product(sums,vals)}
            assert len(sums)==3**len(order)
            count+=len(vals)
    return count


def pure_two_test():
    checks=0
    for a in range(1,7):
        for goal in product(range(3), repeat=a):
            v=[1]*(a+1)
            for j0,g in enumerate(goal,1):
                if g: continue
                s=[1]
                for j in range(1,a+1):
                    s.append(0 if j==j0 else (1 if s[-1]==0 else -s[-1]))
                assert all(s[j]!=s[j-1] for j in range(1,a+1))
                v=[x*y%3 for x,y in zip(v,s)]
            assert [j for j in range(1,a+1) if v[j]==0]==[j for j,g in enumerate(goal,1) if g==0]
            # Solve min-matrix by first differences.
            sign=[0]+[int(g!=0 and g!=v[j]) for j,g in enumerate(goal,1)]
            diff=[(sign[j]-sign[j-1])%2 for j in range(1,a+1)]+[0]
            mult=[(diff[j]-diff[j+1])%2 for j in range(a)]
            out=[v[j]*(-1)**sum(mult[k-1]*min(j,k) for k in range(1,a+1))%3 for j in range(1,a+1)]
            assert tuple(out)==goal
            checks+=1
    return checks


if __name__=='__main__':
    print('ring / unit / singular cases:',ring_test())
    print('distinct sign vectors in small 2-groups:',sign_test())
    print('pure-2 prescribed ternary profiles:',pure_two_test())
    print('PASS')
