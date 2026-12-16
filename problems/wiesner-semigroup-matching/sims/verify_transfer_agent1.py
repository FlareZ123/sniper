"""Exact checks for the seven-element witness and Boolean-branch family."""
from collections import Counter
from itertools import product, combinations

def check(S, op, expected, semilattice_optimum):
    n = len(S)
    assert all(op(a,b)==op(b,a) for a,b in product(S,repeat=2))
    assert all(op(op(a,b),c)==op(a,op(b,c)) for a,b,c in product(S,repeat=3))
    def omega(a):
        y=a
        for _ in S:
            z=op(a,y)
            if z==y: return y
            y=z
        raise AssertionError("not aperiodic")
    om={a:omega(a) for a in S}
    def meet(a,b):
        if a==b:return a
        z=op(a,b)
        return z if z in (a,b) else om[z]
    assert all(meet(a,a)==a for a in S)
    assert all(meet(meet(a,b),c)==meet(a,meet(b,c)) for a,b,c in product(S,repeat=3))
    def stats(f):
        strict,weak,full=0,0,0
        for a,b in combinations(S,2):
            c=Counter(f(a,x) for x in S)
            d=Counter(f(b,x) for x in S)
            overlap=sum((c&d).values())
            full=max(full,overlap)
            u=sum((Counter(f(a,x) for x in S if x!=b)&Counter(f(b,x) for x in S if x!=a)).values())
            v=sum((Counter(f(a,x) for x in S if x not in (a,b))&Counter(f(b,x) for x in S if x not in (a,b))).values())
            assert u==overlap-1
            if n==7 and f is op: print("pair",a,b,"TV",n-overlap,"strict",v)
            weak=max(weak,u); strict=max(strict,v)
        return strict,weak
    assert stats(op)==(expected,expected)
    assert stats(meet)==(semilattice_optimum,semilattice_optimum)
    print("PASS",n,expected,semilattice_optimum)

T=[
[0,0,0,0,0,0,0],
[0,1,0,0,0,0,1],
[0,0,2,0,2,0,0],
[0,0,0,3,3,5,5],
[0,0,2,3,4,5,5],
[0,0,0,5,5,0,0],
[0,1,0,5,5,0,1]]
check(list(range(7)),lambda a,b:T[a][b],4,5)

for m in range(2,7):
    S=[0]+[(i,x) for i in range(2) for x in range(1,1<<m)]+['b0','b1','a']
    def op(x,y):
        if x==0 or y==0:return 0
        if isinstance(x,tuple) and isinstance(y,tuple):
            i,u=x;j,v=y
            return (i,u&v) if i==j and u&v else 0
        if isinstance(x,tuple): x,y=y,x
        if not isinstance(y,tuple):return 0
        i,u=y
        if x=='a' or x=='b'+str(i): return 'b'+str(i) if u&1 else 0
        return 0
    check(S,op,len(S)-1-2**(m-1),len(S)-2)
