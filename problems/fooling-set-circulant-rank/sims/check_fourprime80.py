"""Independent exact support enumeration and universal coefficient checks."""
from itertools import product

# sparse polynomials in a,b,c (nonnegative prime gaps), no sympy
Z=(0,0,0)
def C(k): return {Z:k} if k else {}
def V(i): return {tuple(int(j==i) for j in range(3)):1}
def add(*ps):
    out={}
    for p in ps:
        for k,v in p.items(): out[k]=out.get(k,0)+v
    return {k:v for k,v in out.items() if v}
def neg(p):return {k:-v for k,v in p.items()}
def mul(*ps):
    out=C(1)
    for p in ps:
        nxt={}
        for u,x in out.items():
            for v,y in p.items():
                k=tuple(a+b for a,b in zip(u,v)); nxt[k]=nxt.get(k,0)+x*y
        out={k:v for k,v in nxt.items() if v}
    return out

def mins(even):
    # Compute coverage by independently enumerating allowed coordinatewise
    # presence/absence for each two-stratum combination.
    pair=[[0]*16 for _ in range(16)]
    for i,j in product(range(16),repeat=2):
        opts=[]
        for k in range(4):
            x=(i>>k)&1; y=(j>>k)&1
            opts.append([0] if not(x or y) else [1] if x!=y else [0] if k==0 and even else [0,1])
        for bits in product(*opts): pair[i][j]|=1<<sum(b<<k for k,b in enumerate(bits))
    cov=[0]*65536
    minimal=[]
    for M in range(1,65536):
        s=M&-M;i=s.bit_length()-1;rest=M^s
        w=cov[rest]|pair[i][i]; r=rest
        while r:
            bit=r&-r;j=bit.bit_length()-1;r^=bit;w|=pair[i][j]
        cov[M]=w
        if w==65535 and all(cov[M^(1<<j)]!=65535 for j in range(16) if M>>j&1):minimal.append(M)
    return minimal

def weight(mask,primes):
    return add(*(mul(*(add(p,C(-1)) for j,p in enumerate(primes) if i>>j&1)) for i in range(16) if mask>>i&1))
def test(even):
    p=C(2) if even else add(C(3),V(0)); q=add(C(3),V(1)) if even else add(p,C(2),V(1)); s=add(q,C(2),V(2)); qs=mul(q,s)
    exceptions={510,765,854,857,869,872,916,922,934,937} if even else {510,680,854}
    ms=mins(even); assert len(ms)==(474 if even else 129)
    assert exceptions<=set(ms)
    count=0
    for M in ms:
        d=(2 if even else 1) if M in exceptions else 0
        def W(t):return weight(M,(p,q,s,t))
        def R1(t):return add(mul(p,t),qs,C(-1))
        def R2(t):return add(mul(p,qs),t,C(-1))
        for t,R in [(add(s,C(2)),R1),(add(qs,C(-2)),R1),(add(qs,C(2)),R2)]:
            poly=add(W(t),neg(R(t)),C(d));assert all(c>=0 for c in poly.values()),(even,M,d,poly);count+=1
        poly=add(W(C(2)),neg(W(C(1))),C(-1));assert all(c>=0 for c in poly.values()),(even,M,poly);count+=1
    # Stronger upper closure conclusion follows because added strata each
    # cost >=1 (odd), and forbidden cross t with q/s costs >=4 (even).
    if even:
        for M in exceptions:
            assert all(not(i&8 and i&6) for i in range(16) if M>>i&1)
    print('PASS', 'even' if even else 'odd', len(ms),count,'exceptions',sorted(exceptions))
    return count
assert test(False)+test(True)==2412
