"""Exact necessary coatom conditions for one-Z, J=3, Delta=105.
No bound on any primary exponent is imposed. See the accompanying proof.
"""
from itertools import product
from functools import lru_cache
from math import gcd


def vp(x, p=3):
    assert x
    n = 0
    while x % p == 0:
        x //= p
        n += 1
    return n


def digits(vals, p=3):
    """vals are diagonal or trace differences normalized by p."""
    n = 0
    out = []
    for i in range(len(vals)-1, 0, -1):
        q = p**(i-1)
        d = vals[i]-vals[i-1]
        if d % q:
            return None
        n += d//q
        out.append(n)
    return out[::-1]


@lru_cache(None)
def cube(a):
    if max(a)-min(a)>32 or any(abs(a[i]+a[j]-a[k])>48 for i,j,k in ((0,1,2),(0,2,1),(1,2,0))):
        return False
    for y01,y02,y12,z in product(range(-8,9),repeat=4):
        x=(a[0]+y01+y02-z,a[1]+y01+y12-z,a[2]+y02+y12-z)
        if max(map(abs,x))<=8:
            return True
    return False


def cc_first():
    result = {}
    for T in range(-32,33):
        if T%3!=2 or T%5==0 or T%7==0:
            continue
        S=1+vp(35-T)
        seq=[]
        for v in product([T,35],repeat=S-1):
            if 35 not in v:
                continue
            a=digits([0,T,*v])
            if a is not None and max(map(abs,a))<=16:
                seq.append(a)
        n=sum(cube((a[0]+b[0],21,d7)) for a,b in product(seq,repeat=2) for d7 in [15,30])
        if n:
            result[T]=n
    return result


def bc_first():
    result = {}
    for T in range(-64,65):
        if T==35 or T%3!=2 or T%5==0 or T%7==0:
            continue
        S=1+vp(35-T)
        n=0
        for v in product([T,35],repeat=S-1):
            if 35 not in v:
                continue
            a=digits([0,T,*v])
            if a is not None and max(map(abs,a))<=32:
                n+=sum(cube((a[0],21,d7)) for d7 in [15,30])
        if n:
            result[T]=n
    return result


def ab_first(ac):
    """Finite relative jump patterns, valid for every L>=k+1."""
    out=[]
    for m in range(1,(16 if ac else 32)+1):
        if gcd(m,105)!=1:
            continue
        for k in range(4):
            for mask in range(1<<k):
                exps=[k]+[j for j in range(k-1,-1,-1) if mask>>j&1]
                terms=[(-1 if i%2==0 else 1)*m*3**h for i,h in enumerate(exps)]
                sums=[sum(terms[i:]) for i in range(len(terms))]
                if not(-32<=sums[0]<=-3 and all(abs(s)<=32 for s in sums)):
                    continue
                if ac and abs(terms[-1])>16:
                    continue
                d3=35+sums[0]
                d7s=tuple(d7 for d7 in [15,30] if cube((d3,21,d7)))
                if d7s:
                    out.append((m,tuple(exps),d3,d7s))
    return out


if __name__=='__main__':
    cc=cc_first()
    bc=bc_first()
    ac=ab_first(True)
    ab=ab_first(False)
    print('CC first',cc)
    print('BC first',bc)
    print('AB first -> AC',len(ac), sorted({x[0] for x in ac}))
    print('AB first -> BC',len(ab), sorted({x[0] for x in ab}))
    print('AC patterns',ac)
    print('BC patterns',ab)
    assert cc == {-19:6,-13:2,-4:2,-1:18,2:2,8:72}
    assert bc == {-34:1,-31:1,-22:1,-19:4,-16:1,-13:2,-4:2,-1:6,2:2,8:14,11:2,17:6,23:2,26:6,29:2}
    assert len(ac)==31 and len(ab)==42
