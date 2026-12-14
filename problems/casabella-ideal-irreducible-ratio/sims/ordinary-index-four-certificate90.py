"""Exact rational certificate for ordinary index-four volume ratio bounds."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
import sympy as sp
b,d=sp.symbols('b d'); u,v=sp.symbols('u v')

def value(f,p): return Q(f.subs({b:sp.Rational(p[0]),d:sp.Rational(p[1])})) if hasattr(f,'subs') else Q(f)
def clip(poly,f,sign):
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        x,y=sign*value(f,p),sign*value(f,q)
        if x>=0:out.append(p)
        if x*y<0:
            t=x/(x-y);out.append(tuple(a+t*(z-a) for a,z in zip(p,q)))
    return out

def area2(poly):return sum(x*y2-y*x2 for (x,y),(x2,y2) in zip(poly,poly[1:]+poly[:1]))

def split(poly,lines):
    ps=[poly]
    for f in lines:
        nxt=[]
        for p in ps:
            vs=[value(f,x) for x in p]
            if min(vs)<0<max(vs):nxt.extend(clip(p,f,s) for s in (-1,1))
            else:nxt.append(p)
        ps=nxt
    return ps

cuts=list(map(sp.sympify,[0,b,d,1,1+d,b-1,d+2-b]))
lines=list(set(sp.expand(x-y) for x,y in combinations(cuts,2)))+[3*b-2,3*b-2-2*d]

def formulas(p):
    def pos(f):return f if value(f,p)>=0 else sp.S.Zero
    C=b*b-b**3/2-(b-d)**3/6+(pos(3*b/2-1)**3+pos(3*b/2-1-d)**3)/9
    ts=sorted([t for t in cuts if 0<=value(t,p)<=p[0]],key=lambda t:value(t,p))
    def f(y):
        x=pos(y-1);z=1+(d if value(d-y,p)<=0 else y);l=pos(y-1-d)
        return (1-x)*(z-l)-pos(1-b)**2/2-pos(z-b-x)**2/2
    D=sum((r-l)*(f(l)+4*f((l+r)/2)+f(r))/6 for l,r in zip(ts,ts[1:]))
    return sp.expand(C),sp.expand(D)

def bernstein(f,tri):
    x,y,z=tri
    B=x[0]+u*(y[0]-x[0])+v*(z[0]-x[0]);D=x[1]+u*(y[1]-x[1])+v*(z[1]-x[1])
    p=sp.Poly(f.subs({b:B,d:D},simultaneous=True),u,v)
    mon={m:Q(c) for m,c in p.terms()}
    assert all(i+j<=3 for i,j in mon)
    return [sum(c*Q(comb(k,i)*comb(l,j),comb(3,i+j)*comb(i+j,i)) for (i,j),c in mon.items() if i<=k and j<=l) for k in range(4) for l in range(4-k)]

def mid(p,q):return tuple((a+b)/2 for a,b in zip(p,q))

def cert(f,tri,depth=0):
    co=bernstein(f,tri)
    if min(co)>=0:return 1,depth
    if depth>=6:
        print('FAIL',f,tri,co);raise RuntimeError('Bernstein subdivision failed')
    a,b,c=tri;ab,bc,ac=mid(a,b),mid(b,c),mid(a,c)
    res=[cert(f,t,depth+1) for t in [(a,ab,ac),(ab,b,bc),(ac,bc,c),(ab,bc,ac)]]
    return sum(x[0] for x in res),max(x[1] for x in res)

if __name__=='__main__':
    cells=split([(Q(0),Q(0)),(Q(2),Q(0)),(Q(2),Q(2))],sorted(lines,key=str))
    assert sum(area2(p) for p in cells)==4
    n=0;depth=0;triangles=0
    for poly in cells:
        p=tuple(sum(x[i] for x in poly)/len(poly) for i in [0,1]);C,D=formulas(p)
        for i in range(1,len(poly)-1):
            tri=[poly[0],poly[i],poly[i+1]]
            if area2(tri)==0:continue
            triangles+=1
            for f in [3*C-D,D-2*C]:
                k,j=cert(sp.expand(f),tri);n+=k;depth=max(depth,j)
    print('cells',len(cells),'triangles',triangles,'Bernstein blocks',n,'depth',depth,'PASS')
