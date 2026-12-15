"""Exact finite regression for A96 local conic cardinals (standard library).
Checks incidence triangularity, K^5=0, inverse and interpolation.
Not a proof of the lattice-count or analytic shell estimates.
"""
from fractions import Fraction as F
from itertools import product

def ev(c,p):
    x,y=p
    return sum(a*b for a,b in zip(c,(1,x,y,x*x,x*y,y*y)))

def mul(a,b):
    n=len(a)
    out=[[F(0) for _ in range(n)] for _ in range(n)]
    for i,row in enumerate(a):
        for k,x in enumerate(row):
            if x:
                for j,y in enumerate(b[k]):
                    if y: out[i][j]+=x*y
    return out

def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def invert_nilpotent(k):
    n=len(k)
    e=eye(n)
    out=eye(n)
    power=e
    for j in range(1,6):
        power=mul(power,k)
        if j==5:
            assert all(not x for row in power for x in row)
        else:
            for i in range(n):
                for v in range(n): out[i][v]+=(-1)**j*power[i][v]
    return out

def check(curves,points,label):
    curves=list(dict.fromkeys(curves))
    points=sorted(set(points))
    n=len(points)
    sig=[frozenset(i for i,c in enumerate(curves) if ev(c,p)==0)
         for p in points]
    assert all(sig)
    for i,j in product(range(len(curves)),repeat=2):
        if i<j: assert sum(i in s and j in s for s in sig)<=4
    mat=[[F(0) for _ in points] for _ in points]
    for i,p in enumerate(points):
        for j,q in enumerate(points):
            val=F(1)
            for k,c in enumerate(curves):
                if k not in sig[i]:
                    val*=F(ev(c,q),ev(c,p))
                    if not val: break
            if val:
                for t,z in enumerate(points):
                    if t!=i and sig[t]==sig[i]:
                        dx,dy=z[0]-p[0],z[1]-p[1]
                        val*=1-F((q[0]-p[0])*dx+(q[1]-p[1])*dy,dx*dx+dy*dy)
            mat[j][i]=val
            if i==j: assert val==1
            elif val: assert sig[j]<sig[i]
    k=[[mat[i][j]-int(i==j) for j in range(n)] for i in range(n)]
    inv=invert_nilpotent(k)
    assert mul(mat,inv)==eye(n)==mul(inv,mat)
    print(f"{label}: {n} nodes, {len(curves)} conics, {len(set(sig))} signatures PASS")
    return n

def parabolas(params,shift=(0,0)):
    sx,sy=shift
    curves=[]; points=[]
    for a,b,c in params:
        assert a
        # y-sy = a(x-sx)^2+b(x-sx)+c
        curves.append((a*sx*sx-b*sx+c+sy,b-2*a*sx,-1,a,0,0))
        points.extend((x+sx,a*x*x+b*x+c+sy) for x in range(-5,6))
    return curves,points

def main():
    total=0
    for j,params in enumerate([
        [(1,0,0),(2,0,-1),(3,0,-2),(4,0,-3)],
        [(1,0,0),(1,1,0),(1,-1,0),(2,0,0),(3,1,-1)],
        [(1,2,1),(-1,0,3),(2,1,-2),(1,0,0),(3,-1,3),(1,-2,1)],
        [(1,0,0),(2,-2,1),(3,-4,2),(4,-6,3),(5,-8,4)],
    ]):
        for shift in [(0,0),(10**5,-10**6)]:
            curves,points=parabolas(params,shift)
            total+=check(curves+curves[:1],points,f"parabolas {j} shift {shift}")
    # Distinct irreducible conics through four common integer points.
    curves=[(-5-3*t,0,0,1+t,0,1-t) for t in (0,2,3,4)]
    points=[p for p in product(range(-15,16),repeat=2)
            if any(ev(c,p)==0 for c in curves)]
    total+=check(curves,points,"fourfold intersection pencil")
    # Abstract sharp chain: four nodes share a pair of indices,
    # then a singleton. Tests why power five, not power four, is safe.
    sig=[frozenset(range(1,6-j)) for j in range(5)]
    assert all(sum(i in s and j in s for s in sig)<=4
               for i in range(1,6) for j in range(i+1,6))
    k=[[F(sig[i]<sig[j]) for j in range(5)] for i in range(5)]
    k2=mul(k,k); k4=mul(k2,k2)
    assert any(x for row in k4 for x in row)
    inv=invert_nilpotent(k)
    m=[[k[i][j]+int(i==j) for j in range(5)] for i in range(5)]
    assert mul(m,inv)==eye(5)
    print(f"sharp abstract chain PASS; {total} actual node instances tested")
if __name__=="__main__":
    main()
