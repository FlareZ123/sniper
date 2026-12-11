#!/usr/bin/env python3
"""Exact rational diagnostics for capped petals, not a census or proof of global sharpness."""
from fractions import Fraction as F
import networkx as nx
import sympy as S


def cap_graph(d):
    g = nx.complete_graph(d + 2)
    g.remove_edges_from([(0, j) for j in (1, 2, 3)] +
                        [(j, j + 1) for j in range(4, d + 2, 2)])
    assert dict(g.degree())[0] == d - 2
    assert all(g.degree(j) == d for j in range(1, d + 2))
    return g


def currents(g, v, b, delta):
    # Ground v; all non-target edges have resistance 1.
    vs = sorted(g)
    keep = [u for u in vs if u != v]
    pos = {u: i for i, u in enumerate(keep)}
    L = S.zeros(len(keep))
    lam = 1 + S.Rational(delta.numerator, delta.denominator)
    for u, w in g.edges():
        c = 1 / lam if v in (u, w) else S.Integer(1)
        for x, y in ((u, w), (w, u)):
            if x != v:
                L[pos[x], pos[x]] += c
                if y != v:
                    L[pos[x], pos[y]] -= c
    z = L.inv(method='DM') * S.Matrix([S.Rational(b.get(u, 0)) for u in keep])
    return {u: F(z[pos[u]] / lam) for u in g[v]}


def cross(p, q, d, mass=F(1)):
    assert sum(p.values()) == sum(q.values()) == mass
    return sum((p[u] - mass / d) * (q[u] - mass / d) for u in p)


def ga(d):
    return F(2, d * (d + 1) * (d*d - 2))


def gc(d):
    return F(3, 4*(d*d - 3*d + 1)) + F((d-4)*(d-2), 4*d*(d+2)*(d*d+d-3))


def cap(d):
    return 3*ga(d)+(d-2)*gc(d)


def petal(d, t=None):
    a = F(2, 3) if t is None else F(1, 2) + F(t-2, 1)/(6*(t+F(2,d-2)))
    return F(d,d+2)*(a-F(1,d)+cap(d))


def necklace(d):
    return 2*d*d*(F(1,3)-F(1,d)+F(1,d*d))/((d-1)*(d+1)) + F(1,6*(d+1)) + F((d-1)*(d-2)**2,2*(d+1)**2*(d*d-2))


def petal_graph(d, k, t):
    assert k >= d-1 and t >= 3
    g=nx.Graph(); g.add_nodes_from(range(k))
    for u in range(k):
        for a in range(1,(d-2)//2+1):
            g.add_edge(u,(u+a)%k)
    cells={}
    for u in range(k):
        cycle=[u]
        for j in range(1,t):
            v=len(g); cell=list(range(v,v+d+2)); cells[u,j]=cell
            g.add_nodes_from(cell)
            g.add_edges_from((cell[a],cell[b]) for a,b in cap_graph(d).edges())
            cycle.append(v)
        g.add_edges_from(zip(cycle,cycle[1:]+cycle[:1]))
    assert nx.is_connected(g) and set(dict(g.degree()).values())=={d}
    assert len(g)==k*(1+(t-1)*(d+2))
    return g,cells


def split(d,t,j,n,delta):
    c=F(d+2,n); s=1-c
    p=((t-j+delta)*s+c*F(j*(j-1)-(t-j)*(t-j-1),2))/(t+2*delta)
    return p,s-p


def main():
    tests=0
    for d in range(4,26,2):
        h=cap_graph(d)
        for v,expected in [(1,ga(d)),(4,gc(d))]:
            p=currents(h,v,{0:1},F(0)); q=currents(h,v,{0:1},F(1,d-2))
            assert cross(p,q,d)==expected
            tests+=1
        for t in range(3,51):
            z=sum(F(t-j,t)*((t-j+F(1,d-2))/(t+F(2,d-2))) +
                  F(j,t)*((j+F(1,d-2))/(t+F(2,d-2))) for j in range(1,t))/(t-1)
            assert z==F(1,2)+F(t-2,1)/(6*(t+F(2,d-2)))
        assert petal(d)>necklace(d)
    print('point-cap orbit checks:',tests,'cycle means:',11*48)
    whole=0
    for d,k,t in [(4,3,3),(4,3,4),(6,5,3),(8,7,3)]:
        g,cells=petal_graph(d,k,t); n=len(g)
        # All cycle-root positions at one petal, plus one representative
        # of each of the two cap-interior orbits. Backbone targets omitted.
        for j in range(1,t):
            cell=cells[0,j]; v=cell[0]
            for delta in [F(0),F(1,d-2)]:
                b={u:F(1,n) for u in g if u!=v}
                p=currents(g,v,b,delta)
                left=0 if j==1 else cells[0,j-1][0]
                right=0 if j==t-1 else cells[0,j+1][0]
                assert (p[left],p[right])==split(d,t,j,n,delta)
                assert all(p[u]==F(d+1,n*(d-2)) for u in g[v] if u in cell)
                whole+=1
        for typ in [1,4]:
            cell=cells[0,1]; v=cell[typ]
            for delta in [F(0),F(1,d-2)]:
                p=currents(g,v,{u:F(1,n) for u in g if u!=v},delta)
                b={u:F(1,n) for u in range(1,d+2) if u!=typ}; b[0]=1-F(d+1,n)
                q=currents(cap_graph(d),typ,b,delta)
                assert p=={cell[u]:val for u,val in q.items()}
                whole+=1
        print('whole-graph exact orbit checks:',d,k,t,n)
    print('total whole-graph current solves:',whole)
    d=S.symbols('d'); A=6/(d*(d+1)*(d**2-2))+(d-2)*(3/(4*(d**2-3*d+1))+(d-4)*(d-2)/(4*d*(d+2)*(d**2+d-3)))
    P=d/(d+2)*(S.Rational(2,3)-1/d+A)
    N=2*d**2*(S.Rational(1,3)-1/d+1/d**2)/((d-1)*(d+1))+1/(6*(d+1))+(d-1)*(d-2)**2/(2*(d+1)**2*(d**2-2))
    num,den=S.fraction(S.factor(P-N)); x=S.symbols('x')
    assert S.expand(num)==5*d**9+27*d**8-132*d**7-9*d**6+497*d**5-456*d**4-417*d**3+801*d**2-340*d+60
    assert all(a>0 for a in S.Poly(num.subs(d,x+4),x).all_coeffs())
    assert petal(8)==F(1156379,2192475) and necklace(8)==F(5843,11718)
    assert petal(8,11)==F(18635288,37272075)>necklace(8)
    assert petal(8,13)*F(120,121)==F(1768354,3537193)>necklace(8)
    print('cap8',cap(8),'petal8',petal(8),'necklace8',necklace(8),'improvement',petal(8)-necklace(8))
    print('PASS')

if __name__=='__main__':
    main()
