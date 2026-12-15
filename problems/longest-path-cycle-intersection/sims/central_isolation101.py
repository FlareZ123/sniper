"""Exact incidence replay for central isolation and remaining connector graph.

No floating-point arithmetic, weight sampling, LP, or external dependencies.
The graph-to-incidence argument is in im-results/central-isolation-agent101.md.
"""
from collections import Counter
from itertools import combinations, product

R = tuple("01 12 23 34 45 56 67 07".split())
D = {"01", "34", "67"}
AR = set("07 12 56".split())
AB = set("02 16 57".split())
BR = set("23 45".split())
BB = set("24 35".split())
E = sorted(D | AR | AB | BR | BB)
UNITS = {"07", "16", "34"}
REMAIN = set(E) - UNITS
CENTRAL = {
    "01": ("32456701", "43576120"),
    "02": ("32457610", "43567012"),
    "12": ("32456701", "43576102"),
    "23": ("34567012", "42016753"),
    "24": ("32016754", "43567012"),
    "35": ("34201675", "45670123"),
    "45": ("35670124", "43201675"),
    "56": ("34201675", "45321076"),
    "57": ("34210765", "45320167"),
    "67": ("34201657", "45321076"),
}
ALLOWED = {
    tuple(sorted((e,f)))
    for e,f in (
        list(product(("01","02","12"),("35","45")))
        + list(product(("02","12"),("56","57")))
        + list(product(("23","24"),("56","57","67")))
    )
}

def paths(edges, a, b):
    adj = {v: [] for v in "01234567"}
    for e in sorted(edges):
        u,v = e
        adj[u].append(v)
        adj[v].append(u)
    def visit(s):
        if s[-1] == b:
            yield s
            return
        for v in adj[s[-1]]:
            if v not in s:
                yield from visit(s+v)
    return list(visit(a))

def edgecount(p):
    assert len(set(p)) == len(p)
    return Counter("".join(sorted((u,v))) for u,v in zip(p,p[1:]))

def vector(counter):
    return tuple(counter[e] for e in E)

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def mul(k,a):
    return tuple(k*x for x in a)

Aeq = sub(vector(Counter(AR)),vector(Counter(AB)))
Beq = sub(vector(Counter(BR)),vector(Counter(BB)))
target = mul(2,vector(Counter(R)))

def available(e,f):
    # A doubled group retains its other actual copy when one is deleted.
    return set(E)-({e,f}-D)

def difference(e,f,p,q):
    assert {p[0],q[0]} == set(e)
    assert {p[-1],q[-1]} == set(f)
    cp,cq = edgecount(p),edgecount(q)
    assert set(cp)|set(cq) <= available(e,f)
    return sub(vector(Counter((e,f))+cp+cq),target)

def identity(e,f,p,q,i,j):
    return add(difference(e,f,p,q),add(mul(i,Aeq),mul(j,Beq))) == (0,)*len(E)

assert set(CENTRAL) == REMAIN
for f,(p,q) in CENTRAL.items():
    assert identity("34",f,p,q,1,1), f

pairs = set(combinations(sorted(REMAIN),2))
assert len(pairs) == 45 and len(ALLOWED) == 16  # 6+4+6
for e,f in sorted(pairs-ALLOWED):
    avail=available(e,f)
    witness=None
    for a,b in (f,f[::-1]):
        for p,q in product(paths(avail,e[0],a),paths(avail,e[1],b)):
            d=difference(e,f,p,q)
            for i,j in product(range(-2,3),repeat=2):
                if add(d,add(mul(i,Aeq),mul(j,Beq))) == (0,)*len(E):
                    witness=(p,q,i,j)
                    break
            if witness: break
        if witness: break
    assert witness, (e,f)
    print("PAIR",e,f,*witness)

# Two seven-site cycle inequalities, after setting w34=1:
# c-weight = 1 +/- (w24-w23).
def cycvec(s):
    return vector(edgecount(s)+Counter(["".join(sorted((s[0],s[-1])))]))
unit = vector(Counter(["34"]))
delta = sub(vector(Counter(["24"])),vector(Counter(["23"])))
C = vector(Counter(R))
for s,sign in (("01243576",-1),("0123576",1)):
    pass
# The actual two cycles: 0-1-6-7-5-3-2-0 and 0-1-6-7-5-4-2-0.
assert sub(C,cycvec("0167532")) == add(add(unit,delta),Aeq)
assert sub(C,cycvec("0167542")) == add(add(unit,mul(-1,delta)),Aeq)

print("PASS: 10 central pairs, 29 other forbidden pairs, 2 cycle identities.")
