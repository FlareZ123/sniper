"""An exact, deterministic construction of a transcendental alpha in (12,13)
with every floor(alpha**n) positive even and composite. No floats in the
construction or its certification; Decimal only prints an enclosure.
"""
from fractions import Fraction as Q
from itertools import product
import argparse


def polys():
    # Each nonconstant integer polynomial of positive leading coefficient
    # is eventually visited, once, at height max(degree, coefficient magnitudes).
    h = 1
    while True:
        for d in range(1, h+1):
            for lead in range(1,h+1):
                for low in product(range(-h,h+1), repeat=d):
                    p=low+(lead,)
                    if max(d,max(map(abs,p)))==h:
                        yield p
        h+=1


def children(node):
    n,k=node
    # Find least even j such that (j+1/4)^(1/(n+1)) >= (k+1/4)^(1/n).
    # For even j=2*t, compare integers, after multiplying by 4^(n+1).
    target=(4*k+1)**(n+1)
    lo,hi=0,1
    while 4*(8*hi+1)**n < target: hi*=2
    while hi-lo>1:
        t=(lo+hi)//2
        if 4*(8*t+1)**n >= target: hi=t
        else: lo=t
    j=2*hi
    assert 4*(4*j+1)**n >= target
    assert 4*(4*j+11)**n <= (4*k+3)**(n+1)
    return ((n+1,j),(n+1,j+2))


def bounds(node,bits):
    # Outward enclosure with common denominator 2**bits.  All endpoint
    # comparisons use integer powers, so these bounds are rigorous.
    n,k=node; den=1<<bits
    def floor_root(a):
        lo,hi=12*den,13*den
        target=a*den**n
        while hi-lo>1:
            mid=(lo+hi)//2
            if 4*mid**n<=target: lo=mid
            else: hi=mid
        return lo
    return Q(floor_root(4*k+1),den),Q(floor_root(4*k+3)+1,den)


def evaluate(p,x):
    y=Q(0)
    for c in reversed(p): y=y*x+c
    return y


def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return tuple(p)


def divrem(p,q):
    # Exact Euclidean division in Q[X], coefficients in increasing order.
    p=list(p); q=trim(q)
    assert q
    quo=[Q(0)]*max(0,len(p)-len(q)+1)
    while len(p)>=len(q):
        d=len(p)-len(q); c=p[-1]/q[-1];quo[d]=c
        for i,v in enumerate(q):p[d+i]-=c*v
        p=list(trim(p))
    return trim(quo),tuple(p)


def derivative(p):return tuple(i*c for i,c in enumerate(p) if i)


def sturm(p):
    p=tuple(map(Q,p)); q=derivative(p)
    a,b=p,q
    while b:a,b=b,divrem(a,b)[1]
    # Divide by gcd(p,p') to make the input squarefree, up to scale.
    sf,r=divrem(p,a);assert not r
    seq=[sf,derivative(sf)]
    while seq[-1]:
        r=divrem(seq[-2],seq[-1])[1]
        if not r:break
        seq.append(tuple(-v for v in r))
    return seq


def variations(seq,x):
    signs=[]
    for p in seq:
        v=evaluate(p,x)
        if v:signs.append(1 if v>0 else -1)
    return sum(a!=b for a,b in zip(signs,signs[1:]))


def root_free(seq,node):
    n,_=node
    l,u=bounds(node,4*n+4)
    assert Q(12)<=l<u<=Q(13)
    return (evaluate(seq[0],l)!=0 and evaluate(seq[0],u)!=0
            and variations(seq,l)==variations(seq,u))


def advance(node,p):
    depth=(len(p)-1).bit_length() # 2**depth > deg p
    nodes=[node]
    for _ in range(depth): nodes=[y for x in nodes for y in children(x)]
    enclosures=[bounds(x,4*x[0]+4) for x in nodes]
    assert all(a[1]<b[0] for a,b in zip(enclosures,enclosures[1:]))
    seq=sturm(p)
    for j,candidate in enumerate(nodes):
        if root_free(seq,candidate):return candidate,j
    raise AssertionError('Degree root bound violated')

def construct(stages):
    node=(1,12)
    for i,p in zip(range(1,stages+1),polys()):
        node,j=advance(node,p)
        yield i,p,node,j


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--stages',type=int,default=30)
    args=parser.parse_args()
    # Exercise nontrivial diagonal branch and squarefree reduction.
    assert advance((1,12),(-7369,0,0,4))[1] == 1
    seq=sturm((1,-2,1))
    assert variations(seq,Q(0))-variations(seq,Q(2)) == 1
    node=(1,12)
    for i,p,node,j in construct(args.stages):
        print(i, 'P=',p,'n=',node[0], 'branch=',j)
    lo,hi=bounds(node,4*node[0]+4)
    from decimal import Decimal,localcontext,ROUND_FLOOR,ROUND_CEILING
    with localcontext() as ctx:
        ctx.prec=min(300,node[0]+10)
        ctx.rounding=ROUND_FLOOR
        print('outward decimal lower',Decimal(lo.numerator)/Decimal(lo.denominator))
        ctx.rounding=ROUND_CEILING
        print('outward decimal upper',Decimal(hi.numerator)/Decimal(hi.denominator))
    d=0
    while int(lo*10**(d+1))==int(hi*10**(d+1)):d+=1
    v=str(int(lo*10**d)); print('certified common prefix',v[:2]+'.'+v[2:])
    print('final n',node[0], 'k',node[1])

if __name__=='__main__':main()
