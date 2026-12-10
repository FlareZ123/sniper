from fractions import Fraction
from math import prod
from functools import lru_cache

@lru_cache(None)
def gaussian(n, k):
    if k < 0 or k > n:
        return 0
    numerator = prod((1 << (n-i))-1 for i in range(k))
    denominator = prod((1 << (k-i))-1 for i in range(k))
    q, rem = divmod(numerator, denominator)
    assert rem == 0
    return q

def rank_maps(n, h, r):
    return gaussian(n, r)*prod((1 << h)-(1 << i) for i in range(r))

def codim(f, h, r):
    return f*(f-1)//2+f*h-(h-r)*(h-r-1)//2+r*(h-r)+r*(r-1)//2

def tensor(a, b, d):
    return sum(1 << (i*d+j) for i in range(d) if a>>i&1 for j in range(d) if b>>j&1)

def constraints(d, f, h, r):
    diagonals = [(1<<i,1<<i) for i in range(f)]
    lifts = [(u,u^(1<<j)) for j in range(h) for u in [(1<<(f+j)) if j<r else 0]]
    basis = diagonals+lifts
    rows=[]
    for i, (a,b) in enumerate(basis):
        for c,e in basis[:i]:
            rows += [tensor(a,e,d)^tensor(c,b,d), tensor(b,c,d)^tensor(e,a,d)]
    return rows

def rank(rows):
    pivots={}
    for v in rows:
        while v:
            j=v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j]=v
                break
    return len(pivots)

def union_bound(d, k, s):
    terms=[]
    for h in range(k//2+1):
        f=k-h
        for r in range(min(h,d-f)+1):
            c=codim(f,h,r)
            actual=rank(constraints(d,f,h,r))
            assert actual==c,(d,f,h,r,c,actual)
            number=gaussian(d,f)*gaussian(f,h)*rank_maps(d-f,h,r)
            terms.append((f,h,r,c,number,Fraction(number,2**(s*c))))
    return sum(x[-1] for x in terms), terms

if __name__ == '__main__':
    checked=0
    for d in range(1,13):
        for f in range(d+1):
            for h in range(f+1):
                for r in range(min(h,d-f)+1):
                    assert rank(constraints(d,f,h,r))==codim(f,h,r),(d,f,h,r)
                    checked+=1
    p,terms=union_bound(31,10,6)
    assert p<Fraction(1,100)
    print('independent canonical matrix rank identities:',checked,'small types +',len(terms),'witness types')
    print('exact union bound =',p)
    print('approx =',float(p))
    print('witness order 2^75; elementary abelian rank >=43; normal abelian log-order <=21; 43>42')
    for f,h,r,c,n,v in terms:
        print(f'f={f}, h={h}, r={r}, rank={c}, contribution~{float(v):.8g}')
