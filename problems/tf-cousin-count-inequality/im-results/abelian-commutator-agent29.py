from itertools import product
from collections import Counter

def group(elements, mul):
    ix = {g: i for i, g in enumerate(elements)}
    T = [[ix[mul(a, b)] for b in elements] for a in elements]
    inv = [row.index(0) for row in T]
    return T, inv

def closure(T, S):
    H = {0}; todo = [0]
    while todo:
        a = todo.pop()
        for b in S:
            c = T[a][b]
            if c not in H:
                H.add(c); todo.append(c)
    return H

def comm(T, I, a, b):
    return T[T[T[I[a]][I[b]]][a]][b]

def conjugate(T, I, a, b):
    return T[T[I[b]][a]][b]

def classes(T, I, P, out):
    unseen = {y for y in out if T[y][y] == 0}; parts = []
    while unseen:
        y = min(unseen); orbit = {conjugate(T, I, y, p) for p in P}
        assert orbit <= unseen
        unseen -= orbit; parts.append(orbit)
    return parts

def quotient(T, C):
    left = set(range(len(T))); reps = []; q = {}
    while left:
        a = min(left); k = len(reps); reps.append(a)
        orbit = {T[a][c] for c in C}; assert orbit <= left
        for b in orbit:
            q[b] = k
        left -= orbit
    return reps, q

def check_group(name, T, I, chars):
    G = range(len(T)); summary = Counter(); count = 0; skipped = 0
    for chi in chars:
        P = [a for a in G if not chi[a]]; out = [a for a in G if chi[a]]
        assert len(P) == len(out)
        assert all(chi[T[a][b]] == (chi[a] ^ chi[b]) for a in G for b in G)
        parts = classes(T, I, P, out); N = len(parts)
        for part in parts:
            x = min(part); F = sum(T[a][x] == T[x][a] for a in P)
            K = closure(T, {comm(T, I, p, x) for p in P})
            if not all(T[a][b] == T[b][a] for a in K for b in K):
                skipped += 1; continue
            assert K <= set(P) and all(conjugate(T, I, k, x) == I[k] for k in K)
            C = {T[k][k] for k in K}
            h = len(K) // len(C); assert h == sum(T[k][k] == 0 for k in K)
            _, A = quotient(T, C); _, Q = quotient(T, K)
            qreps = {Q[p]: p for p in P}
            a = {q: A[comm(T, I, p, x)] for q, p in qreps.items()}
            m = len(set(a.values())); f = sum(v == A[0] for v in a.values())
            assert F == h*f and len(qreps) == m*f
            assert 4*N <= 4+F*F
            # Each full exterior involution class projects to a Q conjugacy class.
            qparts = {}
            for part2 in parts:
                qset = frozenset(Q[T[x][y]] for y in part2)
                qparts[qset] = qparts.get(qset, 0)+1
            for qs, number in qparts.items():
                q = min(qs)
                y = next(y for y in out if Q[T[x][y]] == q and T[y][y] == 0)
                p = T[x][y]
                assert Q[p] == q
                B = {k for k in K if conjugate(T,I,k,p) == k}
                D = {T[k][conjugate(T,I,k,p)] for k in K}
                U = {A[comm(T,I,k,p)] for k in K}
                v = len(B)//len(D)
                assert D <= B and v * len(U) <= h
                assert number <= v
                if q != Q[0] and a[q] not in U:
                    assert 2*number <= v
            regime = 'small' if 4*m <= F else ('half' if 2*m == F else 'saturated')
            summary[regime] += 1; count += 1
    print(name, 'order', len(T), 'checked', count, 'skipped(nonabelian K)', skipped, dict(summary))
    return count, skipped

def dihedral(n):
    E=list(product(range(n), range(2)))
    T,I=group(E,lambda a,b:((a[0]+(-1)**a[1]*b[0])%n,a[1]^b[1]))
    chars=[[((mask&1)*r+((mask>>1)&1)*s)%2 for r,s in E] for mask in range(1,4)]
    return T,I,chars

def wreath(mod, n):
    E=[(v,j) for v in product(range(mod),repeat=n) for j in range(n)]
    def mul(a,b):
        v,j=a; w,k=b
        return (tuple((v[i]+w[(i-j)%n])%mod for i in range(n)),(j+k)%n)
    T,I=group(E,mul)
    chars=[[((mask&1)*sum(v)+((mask>>1)&1)*j)%2 for v,j in E] for mask in range(1,4)]
    return T,I,chars

if __name__=='__main__':
    total=0
    for n in (4,8,16,32,64):
        total += check_group('D'+str(2*n),*dihedral(n))[0]
    for mod,n in ((2,2),(2,4),(2,8),(4,2),(4,4)):
        total += check_group(f'C{mod} wr C{n}',*wreath(mod,n))[0]
    E=list(product(range(2),repeat=6))
    def ut(a,b):
        u,v,w,r,s,t=a; U,V,W,R,S,T=b
        return (u^U,v^V,w^W,r^R^(u*V),s^S^(v*W),t^T^(u*S)^(r*W))
    T,I=group(E,ut)
    total += check_group('UT4(2)',T,I,[[sum(g[i]*((mask>>i)&1) for i in range(3))%2 for g in E] for mask in range(1,8)])[0]
    E=list(product(range(8),range(2),range(8),range(2)))
    def dd(a,b):
        r,s,t,u=a; R,S,T,U=b
        return ((r+(-1)**s*R)%8,s^S,(t+(-1)**u*T)%8,u^U)
    T,I=group(E,dd)
    total += check_group('D16 x D16',T,I,[[sum(g[i]*((mask>>i)&1) for i in range(4))%2 for g in E] for mask in range(1,16)])[0]
    print('total checked',total)

    # Saturated bijective crossed maps with nontrivial linear action.
    for symmetric in (False,True):
        V=list(product(range(2),repeat=3))
        def add(a,b): return tuple(x^y for x,y in zip(a,b))
        def ring(a,b): return (0,0,(a[0]*b[1])^(symmetric*a[1]*b[0]))
        def qmul(a,b): return add(add(a,b),ring(a,b))
        E=list(product(V,V,range(2)))
        def mul(a,b):
            q,k,e=a; r,l,f=b
            return (qmul(q,r), add(add(add(k,ring(k,r)),l),tuple(e*i for i in r)),e^f)
        T,I=group(E,mul)
        total += check_group('radical crossed '+str(symmetric),T,I,[[g[2] for g in E]])[0]
    # Sharpness family from the explicit nonsplit presentation.
    for r in (1,2,3):
        b=1<<(2*r)
        def J(v):
            for i in range(r):
                if v&(1<<(2*i+1)): v^=1<<(2*i)
            return v
        E=list(product(range(2*b),range(2),range(2)))
        def mul(a,z):
            v,e,f=a; w,j,k=z
            if f: w=J(w)^(j*b)
            return (v^(J(w) if e else w)^(e*j*b),e^j,f^k)
        T,I=group(E,mul)
        total += check_group('sharp r='+str(r),T,I,[[g[2] for g in E]])[0]
        x=E.index((0,0,1)); P=[i for i,g in enumerate(E) if not g[2]]; out=[i for i,g in enumerate(E) if g[2]]
        F=sum(T[a][x]==T[x][a] for a in P); N=len(classes(T,I,P,out))
        assert 4*N==4+F*F
    print('extended total checked',total)
