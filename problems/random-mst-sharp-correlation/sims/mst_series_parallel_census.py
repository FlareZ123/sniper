"""Exact uniform-weight MST law on two-terminal series-parallel expressions.

States are (mask of marks in optimal separating forest, mask of special edge).
Densities of the terminal minimax threshold are ordinary polynomials in t.
A parallel node takes the smaller threshold; a series node takes the larger.
No floating point. Exhaustive census covers expression representatives, not
distinct graph or matroid isomorphism classes.
"""
from fractions import Fraction as Q
from math import factorial
from functools import lru_cache
from itertools import product, combinations, permutations

def add(a,b):
    return [x+y for x,y in zip(a,b)]

def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def integrate(a):
    return [Q(0)]+[v/(i+1) for i,v in enumerate(a)]

def cdf(a):
    p=integrate(a)
    q=[-x for x in p]
    q[0]+=sum(p)
    return p,q

@lru_cache(None)
def dp(tree):
    if not isinstance(tree,tuple):
        return {(0,tree):[Q(1)]}
    op,a,b=tree
    a=dp(a);b=dp(b)
    n=len(next(iter(a.values())))+len(next(iter(b.values())))
    out={}
    for (i,j),u in a.items():
        ua=cdf(u)[op=='P']
        for (k,l),v in b.items():
            vb=cdf(v)[op=='P']
            for s,t,w in [(i|k|(l if op=='S' else 0),j,mul(u,vb)),
                          (i|k|(j if op=='S' else 0),l,mul(v,ua))]:
                out[s,t]=add(out.get((s,t),[Q(0)]*n),w)
    return out

def probs(tree):
    mass=[Q(0)]*4
    for (i,j),u in dp(tree).items():
        mass[i|j]+=sum(integrate(u))
    assert sum(mass)==1
    return mass[1]+mass[3],mass[2]+mass[3],mass[3]

def ser(*x):
    return x[0] if len(x)==1 else ('S',x[0],ser(*x[1:]))

def chain(k,d):
    g=('P',ser(1,*([0]*d)),0)
    for _ in range(k-2):
        g=('P',ser(g,*([0]*d)),0)
    return ('P',ser(g,2),ser(*([0]*d)))

def canon(op,*children):
    c=[]
    for x in children:
        if isinstance(x,tuple) and x[0]==op:
            c.extend(x[1:])
        else:
            c.append(x)
    return (op,*sorted(c,key=repr))

@lru_cache(None)
def shapes(n):
    if n==1:
        return (0,)
    out=set()
    for k in range(1,n//2+1):
        for a,b in product(shapes(k),shapes(n-k)):
            for op in 'SP':
                out.add(canon(op,a,b))
    return tuple(sorted(out,key=repr))

def mark(tree,i,j):
    ctr=0
    def rec(t):
        nonlocal ctr
        if not isinstance(t,tuple):
            ctr+=1
            return 1 if ctr==i else 2 if ctr==j else 0
        return canon(t[0],*(rec(x) for x in t[1:]))
    return rec(tree)

def binary(t):
    if not isinstance(t,tuple):
        return t
    op,*ch=t
    return (op,binary(ch[0]),binary(ch[1] if len(ch)==2 else (op,*ch[1:])))

def swap(t):
    if not isinstance(t,tuple):
        return 3-t if t else 0
    return canon(t[0],*(swap(x) for x in t[1:]))

def run(n):
    best=Q(-1);tested=set();bad=[]
    for shape in shapes(n):
        if shape[0]!='P':
            continue  # root series factors into independent MSTs
        for i,j in combinations(range(1,n+1),2):
            t=mark(shape,i,j);t=min(t,swap(t),key=repr)
            if t in tested:
                continue
            tested.add(t)
            p,q,k=probs(binary(t));r=k/(p*q)
            best=max(best,r)
            if r>1:
                bad.append((r,t,p,q,k))
    print(n,'unmarked',len(shapes(n)),'marked',len(tested),
          'positive',len(bad),'max',best,flush=True)
    return len(tested),len(bad),best

def brute_fan(n):
    e=[(1,2),(n-1,n)]+[(i,i+1) for i in range(2,n-1)]+[(0,i) for i in range(1,n+1)]
    count=[0]*4
    for perm in permutations(range(len(e))):
        par=list(range(n+1));m=0;r=0
        def root(x):
            while x!=par[x]:
                x=par[x]
            return x
        for z in perm:
            i,j=e[z];i=root(i);j=root(j)
            if i!=j:
                par[i]=j;r+=1
                if z<2:
                    m|=1<<z
                if r==n:
                    break
        count[m]+=1
    den=factorial(len(e));assert sum(count)==den
    return Q(count[1]+count[3],den),Q(count[2]+count[3],den),Q(count[3],den)

if __name__=='__main__':
    expected=[(1,0,Q(0)),(3,0,Q(3,4)),(12,0,Q(8,9)),
              (44,0,Q(1320,1369)),(168,0,Q(285,289)),
              (625,0,Q(12964,13005)),(2342,0,Q(168770,168831)),
              (8702,82,Q(198156,198005))]
    for n,v in enumerate(expected,2):
        assert run(n)==v
    for n in range(3,6):
        assert probs(chain(n-1,1))==brute_fan(n)
    assert probs(chain(3,2))==(Q(1823,2520),Q(1823,2520),Q(7913,15120))
    print('PASS: exact census and independent fan edge-order enumeration')
