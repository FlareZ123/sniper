"""Exact rational diagnostics for tuned Newton insertion and multichain obstruction."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def basis(nodes):
    p = [[Q(1)]]
    for b in nodes:
        f = p[-1]
        p.append([b*f[0]] + [f[j-1]+b*f[j] for j in range(1,len(f))] + [f[-1]])
    return p


def coeff(f, polys):
    f = f[:]
    r = [Q(0)]*len(f)
    for j in range(len(f)-1,-1,-1):
        r[j] = f[j]
        for k in range(j+1):
            f[k] -= r[j]*polys[j][k]
    assert not any(f)
    return r


def nodes(heads,q,n):
    return sorted({h*q**j for h in heads for j in range(n)},reverse=True)[:n]


def operator(f,q,c,z=Q(0)):
    n = len(f)-1
    g = [f[j]+c*(1-q**(j+1))*f[j+1] if j<n else f[j] for j in range(n+1)]
    return [sum(g[k]*comb(k,j)*z**(k-j) for k in range(j,n+1)) for j in range(n+1)]


def mat(heads,q,c,n,insert=False):
    b = nodes(heads,q,n)
    R = basis(b)
    S = basis([c]+b[:-1]) if insert else R
    return b, [coeff(operator(f,q,c),S)+[Q(0)]*(n-i) for i,f in enumerate(R)]


def det(a):
    a = [r[:] for r in a]; d = Q(1)
    for i in range(len(a)):
        if a[i][i] == 0:
            j = next((j for j in range(i+1,len(a)) if a[j][i]),None)
            if j is None: return Q(0)
            a[i],a[j] = a[j],a[i]; d = -d
        p = a[i][i]; d *= p
        for j in range(i+1,len(a)):
            w = a[j][i]/p
            for k in range(i+1,len(a)):
                a[j][k] -= w*a[i][k]
    return d


def minor(M,I,J):
    return det([[M[i][j] for j in J] for i in I])


def verify_two(q,c,d,n):
    tuned = c*q
    # The first n roots must be distinct across chains; skip coincident chains.
    if any(d == tuned*q**k for k in range(-100,101)):
        return 0
    b,W = mat([tuned,d],q,c,n,True)
    m = sum(d*q**j > tuned for j in range(n))
    m = min(m,n)
    v = [Q(0)]*(n+1); u = v[:]
    for i in range(1,n+1):
        if i < m: v[i] = b[i-1]-c
        if i <= m:
            delta = (d-tuned)*q**(i-1)
            u[i] = delta-v[i]
        else:
            k = sum(tuned*q**j in b[:i] for j in range(i))
            l = i-k
            if l == 0: gamma = Q(0)
            elif b[i-1] == tuned*q**(k-1): gamma = c*q**k*(1-q**l)
            else: gamma = d*q**(l-1)-c*q**(k+l)
            u[i] = gamma
    assert min(u+v)>=0
    # (I+L_u)(I-L_v)^-1; explicit triangular recursion.
    V = [[Q(0)]*(n+1) for _ in range(n+1)]
    for i in range(n+1):
        V[i][i] = 1
        if i:
            for j in range(i): V[i][j] = v[i]*V[i-1][j]
    for i in range(n+1):
        for j in range(n+1):
            assert W[i][j] == V[i][j]+(u[i]*V[i-1][j] if i else 0)
    return (n+1)**2


def verify_boundary(q,c,z,n):
    d=c*q; e=d-z
    assert e>=0 and z>0
    heads=[d]+([e] if e else [])
    b=nodes(heads,q,n)
    # The translated node list starts with c+z, then z+b_j.
    x=c+z; R=basis([x]+b[:-1]); S=basis([x]+[z+h for h in b[:-1]])
    T=[coeff(f,R)+[Q(0)]*(n-i) for i,f in enumerate(S)]
    K=[coeff(operator(f,q,c,z),R)+[Q(0)]*(n-i) for i,f in enumerate(R)]
    checked=0
    for k in range(1,min(4,n+1)+1):
        for I in combinations(range(n+1),k):
            for J in combinations(range(n+1),k):
                if any(i<j for i,j in zip(I,J)): continue
                assert minor(T,I,J)>=0 and minor(K,I,J)>=0,(q,c,z,I,J)
                checked+=2
    return checked


def obstruction(q,c,heads,insert):
    s=len(heads); n=10*s+3
    b,M=mat(heads,q,c,n,insert)
    for h in range(s,n-s-1):
        I=[h+1,h+s-1,h+s]; J=[h,h+1,h+s-1]
        if not insert: I=[i+1 for i in I]
        if minor(M,I,J)<0: return h
    raise AssertionError((q,c,heads,insert))


def main():
    checks=0; cases=0
    for q in [Q(1,5),Q(1,3),Q(1,2),Q(2,3),Q(4,5)]:
        for c in [Q(1),Q(5,3)]:
            for d in [Q(1,9),Q(2,7),Q(3,5),Q(4,3),Q(11,5),Q(5)]:
                k=verify_two(q,c,d,18)
                checks+=k; cases+=bool(k)
    print('two-chain insertion:',cases,'cases;',checks,'exact matrix identities')
    checks=0; cases=0
    for q in [Q(1,5),Q(1,3),Q(1,2),Q(2,3),Q(4,5)]:
        lo=max(q,Q(1,2))
        for delta in [lo,(lo+1)/2,Q(1)]:
            checks+=verify_boundary(q,Q(1),delta*q,6);cases+=1
        if q<=Q(1,3):
            for j in [1,2,3]:
                for delta in [(1-q**j)/2,(1-q**j)/(2-q**j)]:
                    checks+=verify_boundary(q,Q(1),delta*q,6);cases+=1
    print('new matching boundary:',cases,'cases;',checks,'exact minors')
    cases=0; max_h=0
    for q in [Q(1,4),Q(1,2),Q(3,4)]:
        for s in [3,4,5]:
            c=1/q
            heads=[Q(1)-(1-q)*Q(j,s+1) for j in range(s)]
            for insert in [False,True]:
                h=obstruction(q,c,heads,insert);max_h=max(h,max_h);cases+=1
    print('multichain negative 3x3 minors:',cases,'cases; max offset',max_h)


if __name__=='__main__': main()
