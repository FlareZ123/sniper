"""Exact last-run synthesis for A,S,D,DQ and literal MAX eccentricity.
A/S/D/DQ: None means all d>=1 (prefix has order one), [] means none.
MAX: None if prefix complement adjacency is integral, else [].
Requires SymPy. Positive prefix word has odd number of runs, begins/ends 0.
"""
from itertools import product
import sympy as sp
x=sp.symbols('x')

def poly(z):return sp.Poly(z,x,domain=sp.QQ)

def split_integer(p):
    return all(q.degree()==1 and (-q.nth(0)/q.nth(1)).is_Integer for q,m in poly(p).factor_list()[1])

def complement_quotient(prefix):
    r=len(prefix)
    return sp.Matrix(r,r,lambda i,j: (prefix[i]-1 if i%2==0 else 0) if i==j else (prefix[j] if max(i,j)%2==0 else 0))

def last_sizes(prefix,kind):
    if len(prefix)%2!=1 or any(n<1 or int(n)!=n for n in prefix):raise ValueError('positive odd prefix required')
    N=sum(prefix); r=len(prefix); C=complement_quotient(prefix)
    if kind=='MAX':return None if split_integer(C.charpoly(x).as_expr()) else []
    if N==1:return None
    if kind=='DQ':
        B=C+sp.diag(*[sum(C.row(i)) for i in range(r)]); beta=1; sign=1; bound=2*(N-1)-1
    else:
        alpha,beta={'A':(0,1),'S':(1,-1),'D':(2,1)}[kind]; delta=alpha-beta
        B=delta*C; sign=1 if delta>0 else -1; bound=abs(delta)*(N-1)-1
    p=poly(B.charpoly(x).as_expr()); J=sp.ones(r,1)*sp.Matrix(1,r,prefix)
    g=p-poly((B+J).charpoly(x).as_expr())
    gcd=sp.gcd(p,g); P=p.exquo(gcd); G=g.exquo(gcd); ds=set()
    for k in range(1,bound+1):
        t=sign*k; v=P.eval(t)
        if v==0:continue
        d=t*(v-beta*G.eval(t))/(beta*v)
        if d.is_Integer and d>0:ds.add(int(d))
    return sorted(d for d in ds if split_integer((x-beta*d)*p.as_expr()-beta*x*g.as_expr()))

def direct(word,kind):
    r=len(word); N=sum(word)
    if kind=='MAX':return split_integer(complement_quotient(word[:-1]).charpoly(x).as_expr())
    alpha,beta={'A':(0,1),'S':(1,-1),'D':(2,1),'DQ':(2,1)}[kind]; ws=[alpha,beta]*(r//2)
    Q=sp.Matrix(r,r,lambda i,j: ws[i]*(word[i]-1) if i==j else ws[max(i,j)]*word[j])
    if kind=='DQ':Q+=sp.diag(*[sum(Q.row(i)) for i in range(r)])
    return split_integer(Q.charpoly(x).as_expr())

if __name__=='__main__':
    from random import Random
    rng=Random(60159)
    pref=[(1,),(2,),(3,),(4,),(7,),(1,1,1),(1,2,1),(5,1,3),(7,4,3),(6,3,8)]
    pref += [tuple(rng.randint(1,4) for _ in range(r)) for r in (3,5,7) for _ in range(3)]
    checks=0
    for p,kind in product(pref,('A','S','D','DQ','MAX')):
        ds=last_sizes(p,kind)
        for d in range(1,31):
            assert direct(p+(d,),kind)==(ds is None or d in ds),(p,kind,d,ds)
            checks+=1
        if ds is not None:
            for d in ds:assert direct(p+(d,),kind)
    print(checks,'exact prefix/last-run checks passed')
    for c in range(3,30):assert 2*c-4 in last_sizes((5,1,c),'DQ')
    print('27 distance-signless linear-family checks passed')
    for kind in ('A','S','D','DQ','MAX'):print(kind,'prefix (5,1,3):',last_sizes((5,1,3),kind))
