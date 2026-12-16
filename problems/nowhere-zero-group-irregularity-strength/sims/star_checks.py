from itertools import product,combinations
from sympy import factorint

def partitions(n,lo=1):
    if n==0:yield ()
    for i in range(lo,n+1):
        for p in partitions(n-i,i):yield (i,)+p

def group_types(h):
    choices=[[tuple(p**a for a in v) for v in partitions(e)] for p,e in factorint(h).items()]
    for c in product(*choices):yield sum(c,())

def group(mods):
    A=list(product(*(range(m) for m in mods)));z=A[0]
    def add(a,b):return tuple((x+y)%m for x,y,m in zip(a,b,mods))
    def neg(a):return tuple(-x%m for x,m in zip(a,mods))
    def sumA(it):
        t=z
        for x in it:t=add(t,x)
        return t
    return A,z,add,neg,sumA

def star_works(n,mods):
    A,z,add,neg,sumA=group(mods);S=sumA(A);h=len(A)
    if h<n:return False
    for O in combinations(A[1:],h-n):
        c=add(S,neg(sumA(O)))
        if c==z or c in O:return True
    return False

def expected_star(n):
    if n%2:return n
    return n+2 if (n+2)&(n+1) else n+3

if __name__=='__main__':
    ct=0
    for n in range(3,41):
        s=expected_star(n)
        for h in range(n,s+1):
            vals=[star_works(n,A) for A in group_types(h)]
            assert all(vals)==(h==s),(n,h,vals)
            ct+=len(vals)
    assert ct==135
    print('PASS: star group cases',ct)
