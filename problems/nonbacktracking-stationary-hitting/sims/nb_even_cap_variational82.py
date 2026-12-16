#!/usr/bin/env python3
"""Exact rational diagnostics for fixed-even-regular cap variational principle.
Requires networkx and sympy. These are diagnostics, not a census of all graphs.
"""
from fractions import Fraction as F
import networkx as nx
import sympy as S
from itertools import combinations
from random import Random


def cap_graph(d,k):
    g=nx.complete_graph(d+2)
    m=d+1-k
    g.remove_edges_from([(0,j) for j in range(1,m+1)]+[(j,j+1) for j in range(m+1,d+2,2)])
    assert g.degree(0)==k and all(g.degree(v)==d for v in g if v!=0)
    return g


def cap_formula(d,k):
    m=d+1-k;l=F(d-1,d-2)
    return F(m*(m-1),d*k*(d+1))/(1+d*l)+F(m,m+1)/(1+(k-1)*l)+F(k*(k-2),d*(m+1)*(d+2))/(1+(d+1)*l)


def Jprep(g,d):
    vs=list(range(len(g)));assert set(vs)==set(g)
    edges=sorted(tuple(sorted(e)) for e in g.edges());m=len(edges);n=len(vs)
    D=S.zeros(n,m)
    for i,(u,v) in enumerate(edges):D[u,i]=1;D[v,i]=-1
    K=S.zeros(n);K[1:,1:]=(D*D.T)[1:,1:].inv(method='DM')
    Q=D.T*K*D;P=S.eye(m)-Q
    stars=[];response=[];edge_to_idx={e:i for i,e in enumerate(edges)}
    for v in vs:
        star=[edge_to_idx[tuple(sorted((v,u)))] for u in sorted(g[v])]
        stars.append(star)
        response.append((S.eye(len(star))+P.extract(star,star)/S.Integer(d-2)).inv(method='DM'))
    return edges,D,K,P,stars,response


def portvecs(g,d,alpha,prep=None):
    if prep is None:prep=Jprep(g,d)
    edges,D,K,P,stars,response=prep
    values=[];vs=list(range(len(g)))
    src=S.Matrix([S.Rational(alpha.get(v,0)) for v in vs]);assert sum(src)==1
    for v in vs:
        b=src.copy();b[v]-=1
        I=D.T*K*b
        p=I.extract(stars[v],[0]);q=response[v]*p
        # All vectors use fixed orientations, not inward signs.
        values.append((p,q))
    return values


def J(values):return F(sum((p.T*q)[0] for p,q in values))


def point(g,d,r,prep=None):return portvecs(g,d,{r:1},prep)


def direct(g,d,src,v):
    """Independent target-star conductance Laplacian solve, orientation sorted."""
    n=len(g);keep=[u for u in g if u!=v];pos={u:i for i,u in enumerate(keep)}
    L=S.zeros(n-1);lam=S.Rational(d-1,d-2)
    for x,y in g.edges():
        c=1/lam if v in (x,y) else S.Integer(1)
        for a,b in [(x,y),(y,x)]:
            if a!=v:
                L[pos[a],pos[a]]+=c
                if b!=v:L[pos[a],pos[b]]-=c
    b=S.Matrix([S.Rational(src.get(u,0)) for u in keep]);z=L.inv(method='DM')*b
    return S.Matrix([(-1 if v<u else 1)*z[pos[u]]/lam for u in sorted(g[v])])


def subdiv(g,e):
    u,v=e;h=g.copy();t=len(g);h.remove_edge(u,v);h.add_edges_from([(u,t),(t,v)]);return h,t


def oriented_ports(g,vals,v,mode):
    return {u:(1 if v<u else -1)*x for u,x in zip(sorted(g[v]),vals[v][mode])}


def compare_surgery(g,d,e):
    u,w=e;h,t=subdiv(g,e)
    prep=Jprep(g,d);preph=Jprep(h,d)
    old=point(g,d,u,prep);mid=point(h,d,u,preph);new=point(h,d,t,preph)
    assert all(mid[v][1]==direct(h,d,{u:1},v) for v in (u,w,t))
    # Compare inward current orientation (negative of oriented_ports).
    for mode in (0,1):
        D1=S.Integer(0);D2=S.Integer(0);D3=S.Integer(0)
        for v in g:
            a=oriented_ports(g,old,v,mode);b=oriented_ports(h,mid,v,mode);c=oriented_ports(h,new,v,mode)
            for z in g[v]:
                zz=t if (v,z) in [(u,w),(w,u)] else z
                D1+=(a[z]-b[zz])**2
                D2+=(b[zz]-c[zz])**2
                D3+=(a[z]-c[zz])**2
        assert D1<=2 and D2<=2 and D3<=8
    diff=J(old)-J(new)
    assert diff*diff<=32*len(g)
    # Jensen and baseline correction for uniform source.
    ju=J(portvecs(g,d,{v:F(1,len(g)) for v in g},prep));avg=sum(J(point(g,d,r,prep)) for r in g)/len(g)
    assert ju<=avg
    return 3*2


def circ(n,d):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,(u+j)%n) for u in range(n) for j in range(1,d//2+1));assert set(dict(g.degree()).values())=={d};return g


def B(d,t=None):return F(2,3)-F(1,d) if t is None else F(1,2)+F(t-2,1)/(6*(t+F(2,d-2)))-F(1,d)


def C(d):
    if d==4:return F(19,147)
    r=d//2-1
    return max((B(d)+cap_formula(d,d-2))/(d+2),(B(d)+r*cap_formula(d,2))/(1+r*(d+1)))


def potentials(d,c):
    e=lambda r:cap_formula(d,2*r)-c*(d+1)
    return [F(0)]+[max(e(r),r*e(1)) for r in range(1,d//2)]


def parts(r,a=1):
    if r==0:yield ()
    for j in range(a,r+1):
        for tail in parts(r-j,j):yield (j,)+tail


def main():
    ncheck=0
    for d in range(4,22,2):
        for k in range(2,d,2):
            h=cap_graph(d,k);prep=Jprep(h,d)
            val=point(h,d,0,prep)
            assert J(val)-F(len(h)-1,d)==cap_formula(d,k)
            assert val[1][1]==direct(h,d,{0:1},1)
            ncheck+=1
    print('generalized minimal cap exact solves',ncheck)
    rng=Random(882)
    total=0
    for d,n in [(4,5),(4,7),(4,10),(6,7),(6,9),(6,12),(8,9),(8,11),(8,13),(10,11),(10,14)]:
        for typ in (0,1):
            g=circ(n,d) if typ==0 else nx.random_regular_graph(d,n,seed=rng)
            if not nx.is_connected(g):continue
            for e in sorted(g.edges())[:2]:total+=compare_surgery(g,d,e)
    print('edge-subdivision/source-shift exact squared-norm diagnostics',total)
    assert C(4)*4==F(76,147) and C(6)*6==F(8333,16065) and C(8)*8==F(1156379,2192475)
    ct=0
    for d in range(4,42,2):
        c=C(d);M=potentials(d,c)
        for r in range(1,d//2):
            assert max(sum((cap_formula(d,2*j)-c*(d+1) for j in p),F(0)) for p in parts(r))==M[r]
            for i in range(1,r):assert M[i]+M[r-i]<=M[r]
        for t in range(3,101):
            assert (t-1)*(B(d,t)-c+M[-1])<=M[1];ct+=1
    print('cycle dual exact diagnostics',ct)
    d,k,x=S.symbols('d k x');m=d+1-k;l=(d-1)/(d-2)
    a=lambda k: (d+1-k)*(d-k)/(d*k*(d+1)*(1+d*l))+(d+1-k)/((d+2-k)*(1+(k-1)*l))+k*(k-2)/(d*(d+2-k)*(d+2)*(1+(d+1)*l))
    residual=-(d-2)*(3*d**4+8*d**3-2*d**2*k-d**2-d*k-15*d+4*k-6)/(d*(d+1)*(d+2)*(d**2-2)*(d**2+d-3))
    assert S.cancel(a(k)-(d-2)/(k*(d**2-2))-(d-2)*(d**2-2)/((d**2+d-3)*((d-1)*k-1))-residual)==0
    b=S.Rational(2,3)-1/d;c=(b+a(d-2))/(d+2);small=(b+(d-2)/2*a(2))/(1+(d-2)/2*(d+1));M1=a(2)-(d+1)*c
    for label,q in [('large cap beats all-small',c-small),('cycle certificate',M1+2*(1+1/(d-2))/(3*(3+2/(d-2)))),('M1 negative',-M1)]:
        num,den=S.fraction(S.factor(q));co=S.Poly(num.subs(d,x+8),x).all_coeffs();assert all(v>0 for v in co);print(label,'positive shifted numerator degree',len(co)-1)
    print('C4,C6,C8',4*C(4),6*C(6),8*C(8));print('PASS')

if __name__=='__main__':main()
