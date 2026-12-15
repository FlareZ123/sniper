#!/usr/bin/env python3
"""Exact coefficient certificate for the 3-tree marked-subset theorem.

Independent replay of the mixed (difference,difference,affine-residual)
certificate in A135's coefficientwise theorem. No numerical optimization or fixed-width arithmetic. X=(1,1) means weight
1+t; X=(0,1) means ordinary weight t. Coefficient tuples are padded only
when needed. All up-sets are generated from their unique minimal antichain.
"""
from functools import cache
from itertools import combinations, permutations, product, repeat
from itertools import zip_longest

MASKS = tuple(range(1,8))
PERMS = tuple(permutations(range(3)))
UP = tuple(sorted({tuple(s for s in MASKS if any(a&s==a for a in antichain))
  for j in range(1,8) for antichain in combinations(MASKS,j)
  if all(a&b not in (a,b) for a,b in combinations(antichain,2))},
  key=lambda u:(len(u),u)))
assert len(UP)==18 and UP[-1]==MASKS
# Child-root positions: retained roots in their old order, then new vertex.
RET=tuple(tuple(int(''.join(str((s>>i)&1) for i in reversed(range(3)) if i!=d),2)
                for s in range(8)) for d in range(3))
ONE=(1,)
ZERO=(0,)

def add(a,b):
    return tuple(x+y for x,y in zip_longest(a,b,fillvalue=0))

def sub(a,b):
    return tuple(x-y for x,y in zip_longest(a,b,fillvalue=0))

@cache
def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return tuple(p)

def sum_poly(ps):
    out=ZERO
    for p in ps: out=add(out,p)
    return out

def prod_poly(ps):
    out=ONE
    for p in ps: out=mul(out,p)
    return out

@cache
def power(X,n):
    return ONE if n==0 else mul(X,power(X,n-1))

@cache
def abc(X,n):
    if n==0:return ONE,ONE,ONE
    a,b,c=abc(X,n-1)
    z=mul(X,c)
    return add(ONE,z),add(a,z),add(b,z)

@cache
def sig(X,n,p):
    a=abc(X,n)
    return (ONE,)+tuple(a[max(PERMS[p][i] for i in range(3) if s>>i&1)] for s in MASKS)

def weighted(X,signature):
    return tuple(mul(power(X,s.bit_count()),signature[s]) for s in MASKS)

def join(X,rows,tetra):
    if not tetra:return tuple(prod_poly(row[s] for row in rows) for s in range(8))
    return (ONE,)+tuple(add(prod_poly(rows[d][RET[d][s]] for d in range(3)),
                           mul(X,prod_poly(rows[d][RET[d][s]+4] for d in range(3)))) for s in MASKS)

def subtract_rows(a,b):
    return tuple(sub(x,y) for x,y in zip(a,b))

def mixed(grid,axes,X,affine=False):
    # Coordinate zero is the value at length 1; coordinate j=1,2,3 is
    # the difference at successive lengths j+1 and j. Transform each axis.
    for d in range(axes):
        if affine and d==2:
            grid={t: (row if t[d]<3 else tuple(sub(x,mul(X,sum_poly(grid[t[:d]+(j,)+t[d+1:]][i] for j in range(3))))
                  for i,x in enumerate(row))) for t,row in grid.items()}
        else:
            grid={t: (row if t[d]==0 else subtract_rows(row,grid[t[:d]+(t[d]-1,)+t[d+1:]]))
                  for t,row in grid.items()}
    return grid

@cache
def comparators(X,tetra,axes,p):
    grid={t:weighted(X,sig(X,sum(t)+axes+int(tetra),p))
          for t in product(range(4),repeat=axes)}
    return mixed(grid,axes,X,affine=X==(0,1) and tetra and axes==3)

def valid(gaps):
    return all(c>=0 for gap in gaps for U in UP for c in sum_poly(gap[s-1] for s in U))

def check(X,restrict=False):
    allw={}
    for tetra,k in ((False,2),(True,3)):
        count=tests=0;least=None;table=[]
        for bs in product(range(-1,6),repeat=k):
            active=tuple(i for i,b in enumerate(bs) if b>=0)
            if restrict and len(active)>2:continue
            grid={}
            for t in product(range(4),repeat=len(active)):
                lengths=[0]*k
                for i,j in zip(active,t):lengths[i]=j+1
                row=join(X,tuple(sig(X,m,max(b,0)) for m,b in zip(lengths,bs)),tetra)
                grid[t]=weighted(X,row)
            origin=(0,)*len(active)
            # Value at ordinary weight 1: the constant term after shift,
            # or sum of ordinary polynomial coefficients before shift.
            if len(active)>=2:
                gap=subtract_rows(grid[origin],comparators(X,tetra,len(active),0)[origin])
                g=sum_poly(gap);v=g[0] if X==(1,1) else sum(g)
                assert v>0,(X,tetra,bs,v)
                least=v if least is None else min(least,v)
            actual=mixed(grid,len(active),X,affine=X==(0,1) and tetra and len(active)==3)
            for p in range(6):
                target=comparators(X,tetra,len(active),p)
                gaps=[subtract_rows(row,target[t]) for t,row in actual.items()]
                if valid(gaps):break
            else:raise AssertionError((X,tetra,bs,'no orientation'))
            table.append(p);allw[tetra,bs]=p
            count+=1
            # 18 upper sets times corners, with every coefficient checked.
            tests+=len(actual)*len(UP)
        print(f'weight={X} tetra={tetra}: {count} oriented cases, {tests} mixed polynomials, strict scalar gap >= {least}',flush=True)
        if __import__('sys').argv[1:]==['--witnesses']:print('witness table:',','.join(map(str,table)))
    return allw

if __name__=='__main__':
    check((0,1))
