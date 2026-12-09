#!/usr/bin/env python3
"""Independent standard-library audit of the maximal-outerplanar equality certificate."""
from functools import lru_cache
from itertools import combinations, product
from collections import Counter

DATA = r"""
.....ddd.dcc.dcc .c..acc..cca..ca
.....ccc.ccc.ccc .b..bdd..ddb..bb
.....ddd.dcc.dcc .a..aec..cca..aa
.....dcc.ccc.ccc .a..aee..eca..aa
.....ddd.dcc.dcc .a..ccc..ccc..aa
.....ddd.ccc.ccc .c..ccc..ccc..cc
.....dcc.dcc.dcc .c..aec..cca..ca
.....dcc.ccc.ccc .b..bed..ddb..b.
.....dcc.ccc.ccc ....bee..edb....
.....dcc.ccc.ccc .b...ee..ed...b.
.....ccc.ccc.ccc .....ee..ee.....
.....ddd.ccc.ccc .a..cec..ccc..aa
.....dcc.dcc.dcc .c..ccc..ccc..cc
.....ddd.ccb.ccb .c..cec..ccc..cc
.....ccc.ccc.ccc .c..cec..ccc..cc
.....dcc.dcc.dcc .b...dd..dd...b.
.....edd.dcc.dcc .....dd..dd.....
.....ddd.ccc.ccc ....bdd..ddb....
.....dcc.dcc.dbb .c..cec..ccc..cc
.....dcc.dcc.dbb .d...dd..dd...d.
.....ddd.ccb.ccb ....ddd..ddd....
.....dcc.dbb.dbb .d...ed..dd...d.
.....ddd.cbb.cbb ....ded..ddd....
.....d...d...d.. .....ee..ee.....
.....d...d...d.. .b..bdb..dbb..bb
.....ddd........ .b..bdd..bbb..bb
.....d...d...d.. .a..aec..eca..aa
.....d...d...d.. ....bed..edb....
.....e...d...d.. ....bdb..dbb....
.....e.......... .a..aec..caa..aa
.....d...d...d.. .b...ed..ed...b.
.....ddd........ .....ee..ee.....
.....ddd........ .a..aee..cca..aa
.....edd........ .b...dd..bb...b.
.....ddd........ .b...ee..dd...b.
.....e.......... .....ed..db.....
.....ddd........ ....bee..ddb....
.....e...d...d.. ....aec..eca....
.....edd........ .a...ee..cc...a.
""".strip()

def decode_profiles():
    rows = DATA.splitlines()
    assert len(rows) == 39
    result = []
    for row in rows:
        left, right = row.split()
        assert len(left) == len(right) == 16
        result.append(tuple(None if c == "." else ord(c)-ord("c")
                            for c in left+right))
    return result

D_STATES = [(a,b) for a in (1,2,3) for b in (1,2,3)]
P_STATES = [(a,b) for a in range(4) for b in range(4)
            if abs(a-b) <= 1 and (a != 0 or b == 1) and (b != 0 or a == 1)]
D_INDEX = {s: 4*s[0]+s[1] for s in D_STATES}
P_INDEX = {s: 16+4*s[0]+s[1] for s in P_STATES}
VALID_D = set(D_INDEX.values())
VALID_P = set(P_INDEX.values())

def obs(a,b):
    if a == 1:
        return 1
    if a == 3 or b == 1:
        return 3
    return 2

def weaken_d(state):
    a,b = state
    return [(x,y) for x in ([a,2] if a == 3 else [a])
                   for y in ([b,2] if b == 3 else [b])]

def weaken_p(state):
    a,b = state
    return [(x,y) for x in range(a+1) for y in range(b+1)
            if (x == 0) == (a == 0) and (y == 0) == (b == 0)
            and abs(x-y) <= 1 and (x != 0 or y == 1)
            and (y != 0 or x == 1)]

def make_base():
    z = [None]*32
    for a,b in product((1,2), repeat=2):
        state = (obs(a,b), obs(b,a))
        for w in weaken_d(state):
            z[D_INDEX[w]] = 0
    for state in ((0,1),(1,0),(3,3)):
        for w in weaken_p(state):
            z[P_INDEX[w]] = 0
    return tuple(z)

def make_transitions():
    ts = []
    for a,b in D_STATES:
        for c,d in D_STATES:
            if (b == 1) != (c == 1):
                continue
            if b != 1 and c != 1 and b == 2 and c == 2:
                continue
            out = (obs(a,d), obs(d,a))
            for w in weaken_d(out):
                ts.append((D_INDEX[(a,b)],D_INDEX[(c,d)],D_INDEX[w],-int(b == 1)))
    for a,b in P_STATES:
        for c,d in P_STATES:
            if (b == 0) != (c == 0):
                continue
            if b != 0 and min(b+c,a+1+d,a+1+c,b+1+d) < 3:
                continue
            out = (min(a,1+c,1+d), min(d,1+a,1+b))
            for w in weaken_p(out):
                ts.append((P_INDEX[(a,b)],P_INDEX[(c,d)],P_INDEX[w],2*int(b == 0)))
    return ts

BASE = make_base()
TRANSITIONS = make_transitions()

def merge(left,right):
    z = [None]*32
    for i,j,k,inc in TRANSITIONS:
        x,y = left[i],right[j]
        if x is None or y is None:
            continue
        v = x+y+inc
        if z[k] is None or v > z[k]:
            z[k] = v
    return tuple(z)

def root_dom(z):
    return max(z[D_INDEX[(a,b)]]-int(a==1)-int(b==1)
               for a,b in D_STATES
               if z[D_INDEX[(a,b)]] is not None and a != 2 and b != 2)

def root_pack(z):
    return max(z[P_INDEX[(a,b)]]+2*int(a==0)+2*int(b==0)
               for a,b in P_STATES
               if z[P_INDEX[(a,b)]] is not None)

def margin(z):
    return root_dom(z)+root_pack(z)

def implies(target,source):
    indices = [i for i in range(16) if target[i] is not None]
    indices += [i for i in range(16,32) if target[i] is not None]
    if any(source[i] is None for i in indices):
        return None
    lo = max(target[i]-source[i] for i in range(16)
             if target[i] is not None)
    hi = min(source[i]-target[i] for i in range(16,32)
             if target[i] is not None)
    return lo if lo <= hi else None

@lru_cache(None)
def expressions(n):
    if n == 2:
        return (".",)
    return tuple((left,right) for k in range(2,n)
                 for left,right in product(expressions(k),expressions(n+1-k)))

@lru_cache(None)
def evaluate(expr):
    if expr == ".":
        return BASE
    return merge(evaluate(expr[0]),evaluate(expr[1]))

def graph(expr):
    edges = {(0,1)}
    n = 2
    def build(node,u,v):
        nonlocal n
        if node == ".":
            return
        x = n
        n += 1
        edges.update(tuple(sorted(e)) for e in ((u,x),(x,v)))
        build(node[0],u,x)
        build(node[1],x,v)
    build(expr,0,1)
    neighborhoods = [1 << i for i in range(n)]
    for u,v in edges:
        neighborhoods[u] |= 1 << v
        neighborhoods[v] |= 1 << u
    return n,neighborhoods,edges

def brute_gamma_rho(expr):
    n,neighborhoods,_ = graph(expr)
    full = (1 << n)-1
    gamma = None
    for k in range(n+1):
        for subset in combinations(range(n),k):
            covered = 0
            for v in subset:
                covered |= neighborhoods[v]
            if covered == full:
                gamma = k
                break
        if gamma is not None:
            break
    rho = 0
    for k in range(n+1):
        found = False
        for subset in combinations(range(n),k):
            if all((neighborhoods[u] & neighborhoods[v]) == 0
                   for u,v in combinations(subset,2)):
                found = True
                break
        if found:
            rho = k
    return gamma,rho

def parse(text):
    pos = 0
    def go():
        nonlocal pos
        ch = text[pos]
        pos += 1
        if ch == ".":
            return "."
        assert ch == "("
        left,right = go(),go()
        assert text[pos] == ")"
        pos += 1
        return left,right
    result = go()
    assert pos == len(text)
    return result

def main():
    profiles = decode_profiles()
    for p in profiles:
        for i,v in enumerate(p):
            if v is not None:
                assert (i in VALID_D if i < 16 else i in VALID_P)
    margins = Counter(margin(p) for p in profiles)
    assert margins == Counter({1:8,2:27,3:4}), margins

    small = []
    for n in range(2,7):
        unique = {}
        for expr in expressions(n):
            z = evaluate(expr)
            unique.setdefault(z,expr)
            gamma,rho = brute_gamma_rho(expr)
            assert -root_dom(z) == gamma
            assert root_pack(z) == 2*rho
            assert margin(z) == 2*rho-gamma
        small.extend((n,z) for z in unique)

    classes = [
        ("small-small", ((a,b) for n,a in small for m,b in small if n+m-1 >= 7),236),
        ("small-large", ((a,b) for _,a in small for b in profiles),624),
        ("large-small", ((a,b) for a in profiles for _,b in small),624),
        ("large-large", ((a,b) for a in profiles for b in profiles),1521),
    ]
    totals = {}
    for name,pairs,expected in classes:
        count = 0
        for left,right in pairs:
            raw = merge(left,right)
            assert any(implies(target,raw) is not None for target in profiles), name
            count += 1
        assert count == expected, (name,count,expected)
        totals[name] = count
    assert sum(totals.values()) == 3005

    # Extra direct exhaustive regression for every rooted expression through order 10.
    total_expr = 0
    zero_orders = []
    for n in range(2,11):
        for expr in expressions(n):
            z = evaluate(expr)
            gamma,rho = brute_gamma_rho(expr)
            assert -root_dom(z) == gamma
            assert root_pack(z) == 2*rho
            assert margin(z) == 2*rho-gamma
            total_expr += 1
            if margin(z) == 0:
                zero_orders.append(n)
    assert total_expr == 2056
    assert zero_orders == [6,6]

    # Verify the exact sharp-family profile shift for ten successive members.
    e0 = parse("(..)")
    block = parse("(.((((..)(..)).).))")
    z1 = evaluate((e0,block))
    for j in range(1,11):
        expr = e0
        for _ in range(j):
            expr = (expr,block)
        z = evaluate(expr)
        shift = 2*(j-1)
        for i,(x,y) in enumerate(zip(z1,z)):
            if x is None:
                assert y is None
            else:
                assert y == (x-shift if i < 16 else x+shift)
        assert -root_dom(z) == 2*j+1
        assert root_pack(z) == 2*(j+1)
        if j <= 3:
            gamma,rho = brute_gamma_rho(expr)
            assert (gamma,rho) == (2*j+1,j+1)

    print("PASS: 39 profiles; margins",dict(sorted(margins.items())))
    print("PASS: 3005 profile merges",totals)
    print("PASS: 2056 rooted expressions through order 10; only zero gaps at order 6")
    print("PASS: sharp family E_j, 1<=j<=10; direct brute force through j=3")

if __name__ == "__main__":
    main()
