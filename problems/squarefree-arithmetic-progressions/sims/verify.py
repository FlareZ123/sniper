"""Exact independent verifier for all-residue square-free words.
Run: python3 verify.py. No third-party packages.
"""
from itertools import product
from math import gcd
A = (0, 1, 2)
P = 21
B01 = tuple(map(int, '010201202102012102120'))
B02 = tuple(map(int, '010212012102120210201'))

def squarefree(w):
    return all(w[i:i+d] != w[i+d:i+2*d]
               for d in range(1, len(w)//2+1)
               for i in range(len(w)-2*d+1))

def good_append(w, step):
    s = w[::-step]
    return all(s[:d] != s[d:2*d] for d in range(1, len(s)//2+1))

def maximum(p):
    stack = [(0,1)]
    maxlen = count = 0
    witness = ()
    while stack:
        w = stack.pop()
        count += 1
        if len(w) > maxlen:
            maxlen, witness = len(w), w
        for a in A:
            v = w + (a,)
            if good_append(v,1) and good_append(v,p):
                stack.append(v)
    return maxlen,count,witness

EXPECTED = {2:(5,4),3:(7,11),4:(7,13),5:(81,2830),6:(30,162),
            7:(113,7513),8:(13,75),9:(17,147),10:(36,595),
            11:(41,890),12:(51,3891),14:(54,2486),15:(45,1279),
            16:(45,2369),20:(141,104749),22:(123,113592)}

def verify_blocks():
    assert len(B01)==len(B02)==P
    eps = tuple((y-x)%3 for x,y in zip(B01,B02))
    assert set(eps) <= {0,1}
    c = tuple((x-e)%3 for x,e in zip(B01,eps))
    blocks = {(x,y):tuple((c[r]+(x if eps[r]==0 else y))%3
                         for r in range(P)) for x,y in product(A,repeat=2) if x!=y}
    assert blocks[0,1]==B01 and blocks[0,2]==B02
    pairs=0
    for x,y,z in product(A,repeat=3):
        if x==y or y==z: continue
        w=blocks[x,y]+blocks[y,z]
        for off in range(1,P):
            assert w[off:off+P] not in blocks.values()
        pairs+=1
    factors=0
    for t in product(A,repeat=6):
        if not squarefree(t): continue
        w=sum((blocks[x,y] for x,y in zip(t,t[1:])),())
        assert squarefree(w), (t,w)
        factors+=1
    print('blocks',len(blocks),'adjacent pairs',pairs,'source factors',factors)
    print('offsets',''.join(map(str,eps)))
    print('constants',''.join(map(str,c)))
    good=[]
    for q in range(399,421):
        def j(i):
            d,r=divmod(i*q,P)
            return d+eps[r]
        period=P//gcd(P,q)
        m=min(j(i+1)-j(i) for i in range(period))
        if m>=19: good.append(q)
    print('q in [399,420] with all gaps >=19:',good)
    assert good == [399] + list(range(405,421))

if __name__ == '__main__':
    verify_blocks()
    for p,expected in EXPECTED.items():
        m,c,w=maximum(p)
        print(p,m,c, ''.join(map(str,w)),flush=True)
        assert (m,c)==expected, (p,(m,c),expected)
        assert squarefree(w) and all(squarefree(w[r::p]) for r in range(p))
