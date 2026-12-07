from itertools import product

p = 11
S = ([((1,t,6),1) for t in (0,1,2,4,7)]
     + [((1,t,4),-1) for t in (0,1,2,4,7)]
     + [((1,5,7),1),((1,5,9),1),((1,5,1),-1),((1,5,3),-1),((0,0,1),1)])

def monos(d):
    return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]

def ev(v,m):
    return v[0]**m[0]*v[1]**m[1]*v[2]**m[2] % p

def rref(A):
    A = [[x%p for x in r] for r in A]
    piv = []
    i = 0
    for j in range(len(A[0])):
        k = next((k for k in range(i,len(A)) if A[k][j]),None)
        if k is None:
            continue
        A[i],A[k] = A[k],A[i]
        u = pow(A[i][j],-1,p)
        A[i] = [u*x%p for x in A[i]]
        for k in range(len(A)):
            if k!=i and A[k][j]:
                u = A[k][j]
                A[k] = [(x-u*y)%p for x,y in zip(A[k],A[i])]
        piv.append(j)
        i += 1
        if i==len(A):
            break
    return A,piv

for d,expected in enumerate((3,6,9,12,14),1):
    m = monos(d)
    R,P = rref([[ev(v,k) for k in m] for v,e in S])
    assert len(P)==expected
    print(d,len(P),len(m)-len(P))
    if d==3:
        j = next(j for j in range(len(m)) if j not in P)
        b = [0]*len(m)
        b[j] = 1
        for i,k in enumerate(P):
            b[k] = -R[i][j]%p
        assert all(sum(c*ev(v,k) for c,k in zip(b,m))%p==0 for v,e in S)
        print('cubic coefficients',[(m[i],c) for i,c in enumerate(b) if c])

for m in monos(5):
    assert sum(e*ev(v,m) for v,e in S)%p==0
D = ([(1,x,y) for x,y in product(range(p),repeat=2)]
     + [(0,1,x) for x in range(p)] + [(0,0,1)])
f = {(0,0,0):2}
for v,e in S:
    for s in range(1,p):
        if pow(s,5,p)==e%p:
            x = tuple(s*a%p for a in v)
            assert x not in f
            f[x] = 1
assert sum(f.values())==77 and sum(w*(w-1) for w in f.values())==2
for u in D:
    c = [0]*p
    for x,w in f.items():
        c[sum(a*b for a,b in zip(u,x))%p] += w
    assert len(set(x%p for x in c))==1
secant = max(sum(sum(a*b for a,b in zip(u,v))%p==0 for v,e in S) for u in D)
assert secant==5
print('maximum secant',secant)
print('PASS independent explicit witness')
