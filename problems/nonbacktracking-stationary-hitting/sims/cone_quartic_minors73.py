"""Exact local 4-neighbor augmented-system denominator certificate."""
import sympy as S
from itertools import combinations
from math import lcm
x=S.symbols('x')

def certs():
    out={};edges=list(combinations(range(4),2));rowsets=list(combinations(range(4),3))
    for mask in range(63):
        A=S.zeros(4)
        for i,(r,s) in enumerate(edges):
            if mask>>i&1:A[r,s]=A[s,r]=1
        N=x*S.eye(4)+A;C=N[:,:3]-N[:,3:4]*S.ones(1,3)
        ms=[S.Poly(C[list(rows),:].det(),x,domain=S.QQ) for rows in rowsets]
        g=S.Poly(0,x,domain=S.QQ);bs=[]
        for m in ms:
            if m.is_zero:bs.append(S.Poly(0,x,domain=S.QQ));continue
            if g.is_zero:g=m.monic();bs=bs+[S.Poly(1/m.LC(),x,domain=S.QQ)];continue
            u,v,h=S.gcdex(g,m);bs=[b*u for b in bs]+[v];g=h
        assert sum((b*m for b,m in zip(bs,ms)),S.Poly(0,x,domain=S.QQ))==g
        den=lcm(*[int(q.q) for b in bs for q in b.all_coeffs()]);assert den>0
        bs=[S.Poly(b.as_expr()*den,x,domain=S.ZZ) for b in bs]
        g2=S.Poly(0,x,domain=S.QQ)
        for rows in combinations(range(4),2):
            for cols in combinations(range(3),2):g2=S.gcd(g2,S.Poly(C[list(rows),list(cols)].det(),x,domain=S.QQ))
        g2=S.Poly(g2.as_expr(),x,domain=S.ZZ);assert g2.is_monic
        h=S.Poly(g.as_expr(),x,domain=S.ZZ).exquo(g2)
        D=S.zeros(3,4)
        for b,rows in zip(bs,rowsets):
            adj=C[list(rows),:].adjugate()
            for i in range(3):
                for j,k in enumerate(rows):
                    D[i,k]+=b.as_expr()*S.Poly(adj[i,j],x,domain=S.ZZ).exquo(g2).as_expr()
        assert (D*C-den*h.as_expr()*S.eye(3)).applyfunc(S.expand)==S.zeros(3)
        key=S.factor(h.as_expr());out[key]=lcm(out.get(key,1),den)
    return out
if __name__=='__main__':
    got=certs()
    assert got=={x:2,x*(x-1):1,x-1:2,(x-1)*(x+1):1,x*x-x-1:1,x*(x-2):1},got
    print(got)
