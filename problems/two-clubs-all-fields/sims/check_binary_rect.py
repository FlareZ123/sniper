"""Independent exact GF(64) check: every 3-space V admits a 4-space T
with a missing rank-one coset. No random choices or orbit assumptions."""
# X^6+X+1; validate irreducibility by verifying every nonzero element has inverse.
def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&64: a^=67
    return z
assert all(any(mul(a,b)==1 for b in range(1,64)) for a in range(1,64))

def spaces(d):
    # Generate all d-dimensional subspaces by extending each (d-1)-space.
    layer={frozenset({0}):()}
    for i in range(d):
        nxt={}
        for s,b in layer.items():
            for x in range(1,64):
                if x not in s:
                    t=s|frozenset(x^y for y in s)
                    nxt.setdefault(t,b+(x,))
        layer=nxt
    return layer

def basis(rows):
    b={}
    for z in rows:
        while z:
            k=z.bit_length()-1
            if k in b: z^=b[k]
            else: b[k]=z; break
    return b

def rem(z,b):
    for k in sorted(b,reverse=True):
        if z>>k&1: z^=b[k]
    return z

# All 4x3 matrices of rank at most one (binary outer products).
low={0}
for a in range(1,16):
    for b in range(1,8):
        low.add(sum((b if (a>>i)&1 else 0)<<(3*i) for i in range(4)))
assert len(low)==106
vs=spaces(3); ts=spaces(4)
assert len(vs)==1395 and len(ts)==651

def witness(v,t):
    prod=[mul(x,y) for x in t for y in v]
    # Nondegenerate trace pairing realizes all F_2-linear functionals on K.
    B=basis(sum(((z>>k)&1)<<i for i,z in enumerate(prod)) for k in range(6))
    images={rem(a,B) for a in low}
    if len(images)==1<<(12-len(B)): return None
    a=next(z for z in range(4096) if rem(z,B) not in images)
    assert all(rem(a^z,B)!=0 for z in low)
    return a

contain=extra=0
for s,v in vs.items():
    done=False
    for u,t in ts.items():
        if s<=u and witness(v,t) is not None:
            contain+=1; done=True; break
    if not done:
        for u,t in ts.items():
            if witness(v,t) is not None:
                extra+=1; done=True; break
    assert done, (s,v)
print(f'GF(64): V spaces={len(vs)} T spaces={len(ts)} contained-witness={contain} other-witness={extra}')
