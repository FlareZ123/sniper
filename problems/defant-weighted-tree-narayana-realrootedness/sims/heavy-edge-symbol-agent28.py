from fractions import Fraction as F
from functools import reduce,lru_cache
from itertools import product
from math import gcd,lcm

def trim(a):
    a=list(a)
    while a and not a[-1]:a.pop()
    return a
def add(a,b):
    c=list(a)+[F(0)]*max(0,len(b)-len(a))
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def scale(a,s):return trim([x*s for x in a])
def mul(a,b):
    if not a or not b:return []
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
@lru_cache(None)
def B(n):
    c=[F(1)]
    for j in range(n):c.append(c[-1]*F(2*j+1,2*j+2)*F(2*(n-j),2*(n-j)+1))
    return scale(c,1/sum(c))
@lru_cache(None)
def L(n):
    c=[F(1)]
    for j in range(n):c.append(c[-1]*F(2*j+3,2*j+2)*F(2*(n-j),2*(n-j)+1))
    return scale(c,1/sum(c))

def allocations(edges,d):
    for ks in product(*(range(m+1) for _,_,m in edges)):
        ds=list(d)
        for (u,v,m),k in zip(edges,ks):ds[u]+=k;ds[v]+=m-k
        yield ds

def heavy_symbol(other_edges,d,u,v):
    a=[]
    for ds in allocations(other_edges,d):
        p=scale(add(B(ds[u]),B(ds[v])),F(1,2))
        for w in range(len(d)):
            if w not in (u,v):p=mul(p,L(ds[w]))
        a=add(a,p)
    return a

def large_translation_symbol(edges,d,large):
    a=[]
    for ds in allocations(edges,d):
        p=[F(1)]
        for w in range(len(d)):
            if w not in large:p=mul(p,L(ds[w]))
        a=add(a,p)
    return a

def primitive(a):
    a=trim(a)
    if not a:return []
    den=reduce(lcm,(F(x).denominator for x in a),1)
    ints=[int(F(x)*den) for x in a]
    g=reduce(gcd,(abs(x) for x in ints),0);assert g>0
    return [x//g for x in ints]

def strict_schur(p):
    # Outside-disk stability certificate; equality is undecided by this routine.
    # If constant dominance fails strictly at a reduction, the initial
    # polynomial is not closed-disk zero-free; additional work is required
    # before claiming an interior zero in the presence of possible boundary roots.
    p=primitive(p)
    while len(p)>1:
        a,b=p[0],p[-1]
        if abs(a)<=abs(b):return False
        p=primitive([a*x-b*y for x,y in zip(p[:-1],p[:0:-1])])
    return len(p)==1 and p[0]!=0

def main():
    for n in range(101):
        assert B(n+1)==scale(add(scale(B(n),2*n+3),[F(0)]+B(n)[::-1]),F(1,2*n+4))
        assert mul([1,-1],L(n))==scale(add(B(n),scale(B(n+1),-1)),4)
    for d in range(8):
        for m in range(1,9):
            c=reduce(add,(L(d+j) for j in range(m+1)),[])
            assert strict_schur(c)
    star=[(0,1,4),(0,2,2),(0,3,3)]
    d=[5,3,1,2]
    c=large_translation_symbol(star,d,{0})
    prod=[F(1)]
    for _,v,m in star:prod=mul(prod,reduce(add,(L(d[v]+j) for j in range(m+1)),[]))
    assert c==prod and strict_schur(c)
    # double star central edge omitted: four arbitrary translated leaves
    e=[(0,2,1),(0,3,1),(1,4,1),(1,5,1)]
    d=[2,3,1,3,0,2]
    assert strict_schur(heavy_symbol(e,d,0,1))
    print('PASS 202 recurrence identities, 64 consecutive L Schur certificates, weighted-star factorization and double-star symbol')
if __name__=='__main__':main()
