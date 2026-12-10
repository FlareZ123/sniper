import itertools, random

def vp(n,p):
    assert n>0
    v=0
    while n%p==0: v+=1; n//=p
    return v

def codewords(p, rows, d):
    return {tuple(sum(a*r[j] for a,r in zip(x,rows))%p for j in range(d)) for x in itertools.product(range(p),repeat=len(rows))}

def check(p, rows, weights):
    d=len(weights); Q=codewords(p, rows, d)
    k=0
    while p**k<len(Q):k+=1
    assert p**k==len(Q)
    D=sum(any(x[i] for x in Q) for i in range(d))
    f=sum(tuple(int(j==i) for j in range(d)) in Q for i in range(d))
    F=p-1+sum(p**sum(b for a,b in zip(x,weights) if a) for x in Q)
    v=vp(F,p)
    # Squared form of bound, no floats. Use loss exponent 2(D-k)+max(0,f-1).
    E=2*(D-k)+max(0,f-1)
    C=D+k+4
    assert v*v*4**E <= C*C*4**D*3**E, (p,rows,weights,v,D,k,f)
    return v,D,k,f

rng=random.Random(231216)
n=0; best={}
for p in (3,5,7):
    for d in range(1,8):
        for k in range(min(d,4)+1):
            for _ in range(30):
                rows=[tuple(rng.randrange(p) for _ in range(d)) for _ in range(k)]
                b=[rng.randrange(1,21) for _ in range(d)]
                v,D,r,f=check(p,rows,b); n+=1
                best[p,d]=max(best.get((p,d),0),v)
print('random exact code checks:',n)
# Exhaust all ternary subspaces of dimension <= 2 in length 4, every weight vector from 1,2,3.
# Deduplicate by actual code, keeping generators.
seen={}
for k in range(3):
    for flat in itertools.product(range(3),repeat=4*k):
        rows=[flat[4*i:4*i+4] for i in range(k)]
        Q=frozenset(codewords(3,rows,4)); seen.setdefault(Q,rows)
for rows in seen.values():
    for b in itertools.product(range(1,4),repeat=4):check(3,rows,b); n+=1
print('exhaustive small codes:',len(seen),'total exact checks:',n)

# Syndrome recurrence independently checked against direct enumerations.
def syndrome_step(p, W, a, b):
    z=tuple(0 for _ in a); out=dict(W); X=p**b
    for s,w in W.items():
        for t in range(1,p):
            v=tuple((x+t*y)%p for x,y in zip(s,a))
            out[v]=out.get(v,0)+X*w
    return out

def V(p,W,a):
    return sum(W.get(tuple(t*x%p for x in a),0) for t in range(1,p))

def check_syndrome(p, cols, weights, literal=True):
    l=len(cols[0]) if cols else 0; z=(0,)*l; W={z:1}; c=p-1
    for a,b in zip(cols,weights):
        F=c+W[z]; Va=V(p,W,a); N=syndrome_step(p,W,a,b)
        assert c+N[z]==F+p**b*Va
        # Operator identity also holds for a=0, where S=cI.
        assert V(p,N,a)==Va+p**b*((p-2)*Va+c*(F-c))
        for s,w in N.items():
            assert all(N[tuple(t*x%p for x in s)]==w for t in range(1,p))
        W=N
    if literal:
        direct={}
        for x in itertools.product(range(p),repeat=len(cols)):
            s=tuple(sum(t*a[j] for t,a in zip(x,cols))%p for j in range(l))
            direct[s]=direct.get(s,0)+p**sum(b for t,b in zip(x,weights) if t)
        assert W==direct
    return vp(c+W[z],p)

m=0
for p in (3,5,7):
    for _ in range(100):
        d=rng.randrange(1,6); l=rng.randrange(1,4)
        cols=[tuple(rng.randrange(p) for _ in range(l)) for _ in range(d)]
        weights=[rng.randrange(0,9) for _ in range(d)]
        check_syndrome(p,cols,weights); m+=1
# Long low-dimensional examples (the entire code is not enumerated).
for p in (3,5,7):
    for _ in range(40):
        d=rng.randrange(12,65); l=rng.randrange(1,3)
        cols=[tuple(rng.randrange(p) for _ in range(l)) for _ in range(d)]
        weights=sorted(rng.randrange(1,40) for _ in range(d))
        check_syndrome(p,cols,weights,literal=False); m+=1
print('syndrome and repeat-line recurrence checks:',m)
