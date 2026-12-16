#!/usr/bin/env python3
"""Exact all-partition S4 left-cover certificate. Requires SymPy.
No sampling, floats, or external data. See associated mathematical note.
"""
import itertools as it
import math
import sys
import sympy as s
from sympy.polys.rings import ring
from sympy import QQ

N=4
G=s.symbols('A B C')
PERMS=list(it.permutations(range(N)))

def word(w):
    p=[w.index(i) for i in range(N)]; out=[]
    while True:
        i=next((i for i in range(N-1) if p[i]>p[i+1]),None)
        if i is None:return out
        out.append(i);p[i],p[i+1]=p[i+1],p[i]

def terms(w):
    D={tuple(range(N)):[s.S(1)]}
    for i in word(w):
        E={}
        for p,co in D.items():
            a,b=p[i],p[i+1];q=list(p);q[i],q[i+1]=q[i+1],q[i];q=tuple(q)
            for r,sg,z in [(p,1,a),(q,-1,b)]:
                f=s.Rational(sg,a-b);arr=[s.S(0)]*(len(co)+1)
                for j,v in enumerate(co):arr[j]+=f*v;arr[j+1]+=f*z*v
                E[r]=[u+v for u,v in zip(E.get(r,[s.S(0)]*len(arr)),arr)]
        D=E
    return D

def dimensions():
    A,B,C=G; lam=[A+B+C,B+C,C,0];dmax=6
    def mul(x,y):
        z=[s.Poly(0,*G)]*min(dmax+1,len(x)+len(y)-1)
        for i,u in enumerate(x):
            for j,v in enumerate(y):
                if i+j<=dmax:z[i+j]+=u*v
        return z
    R={};BINC={l:[s.Poly(s.prod(l-j for j in range(q))/s.Integer(math.factorial(q)),*G) for q in range(dmax+1)] for l in lam}
    for p in PERMS:
        r=[s.Poly(1,*G)]
        for i in range(N):r=mul(r,[BINC[lam[i]][j]*p[i]**j for j in range(dmax+1)])
        R[p]=r
    P={}
    for w in PERMS:
        L=len(word(w));D=terms(w)
        P[w]=sum((co[j]*R[r][L-j] for r,co in D.items() for j in range(L+1)),s.Poly(0,*G))
        assert P[w].total_degree()==L and P[w].as_expr().subs(dict.fromkeys(G,0))==1
    return P

def left_edges(ps):
    for w in ps:
        for i in range(N-1):
            if w.index(i)<w.index(i+1):
                v=tuple(i+1 if j==i else i if j==i+1 else j for j in w)
                if v in ps:yield w,v

def values(p,active):
    L=p.total_degree();e=p.as_expr();g=[G[i] for i in active]
    return [e.subs({v:j*v for v in g}) for j in range(L+1)]

def T(p,active,R,subs):
    vals=[R.from_expr(z.subs(subs)) for z in values(p,active)]
    return [sum(((-1)**(j-i)*math.comb(j,i)*vals[i] for i in range(j+1)),R.zero) for j in range(len(vals))]

def H(p,active):
    vals=values(p,active);L=len(vals)-1
    return [s.expand(sum((-1)**j*math.comb(L+1,j)*vals[m-j] for j in range(m+1))) for m in range(L+1)]

def nonnegative(p):return all(v>=0 for v in p.values())

def bez(f,g,R):
    d=len(g)-1;M=[[R.zero for j in range(d)] for i in range(d)];ff=f+[R.zero]*(len(g)-len(f))
    for i in range(d+1):
        for j in range(i):
            z=g[i]*ff[j]-g[j]*ff[i]
            for r in range(i-j):M[i-1-r][j+r]+=z
    return M

def leading(M,R):
    d=len(M);out=[];A=[r[:] for r in M];prev=R.one
    for k in range(d):
        pivot=A[k][k];out.append(pivot)
        if not pivot:return out
        for i in range(k+1,d):
            for j in range(k+1,d):A[i][j]=(pivot*A[i][j]-A[i][k]*A[k][j]).exquo(prev)
        prev=pivot
    return out

def determinant(M,R):
    n=len(M);out=R.zero
    for p in it.permutations(range(n)):
        sign=(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n));v=R.one
        for i,j in enumerate(p):v*=M[i][j]
        out+=sign*v
    return out

def certify_strict(P):
    R,*_=ring('A,B,C',QQ);subs={v:v+1 for v in G};active=list(range(3));nf=nq=nb=mx=0
    for w,p in P.items():
        constant,factors=s.factor_list(p.as_expr());assert constant>0
        for q,m in factors:
            qp=s.Poly(q,*G);d=qp.total_degree();assert d in (1,2)
            h=[R.from_expr(z.subs(subs)) for z in H(qp,active)]
            assert all(nonnegative(z) for z in h) and h[0] and h[0].get((0,0,0),0)>0
            assert qp.as_expr().subs(dict.fromkeys(G,0))>0
            assert T(qp,active,R,subs)[-1].get((0,0,0),0)>0
            if d==2:
                assert nonnegative(h[1]**2-4*h[0]*h[2]);nq+=1
            nf+=1
    for w,v in left_edges(P):
        p,q=P[w],P[v];common=s.gcd(p,q);assert all(s.total_degree(f)==1 for f,m in s.factor_list(common.as_expr())[1])
        u,z=p.exquo(common),q.exquo(common);assert u.as_expr().subs(dict.fromkeys(G,0))>0 and z.as_expr().subs(dict.fromkeys(G,0))>0
        f,g=T(u,active,R,subs),T(z,active,R,subs);assert len(g)==len(f)+1
        assert f[-1].get((0,0,0),0)>0 and g[-1].get((0,0,0),0)>0
        M=bez(f,g,R);D=[determinant([r[:j] for r in M[:j]],R) for j in range(1,len(M)+1)];assert len(D)==len(g)-1 and all(z and nonnegative(z) for z in D),(w,v)
        nb+=len(D);mx=max(mx,max(map(len,D)))
    print('strict: factor checks',nf,'quadratic discriminants',nq,'leading minors',nb,'max monomials',mx,flush=True)

def certify_faces(P,masks=range(1,7)):
    K=3;regions=nc=nd=mx=edges=0
    for mask in masks:
        active=[i for i in range(3) if mask>>i&1];inactive=[i for i in range(3) if not mask>>i&1]
        Q={w:s.Poly(p.as_expr().subs({G[i]:0 for i in inactive}),*[G[i] for i in active]) for w,p in P.items() if all(w[i]<w[i+1] for i in inactive)}
        for w,p in Q.items():assert p.total_degree()==len(word(w))
        HH={w:H(p,active) for w,p in Q.items()}
        for vals in it.product(range(1,K+1),repeat=len(active)):
            free=[i for i,v in zip(active,vals) if v==K];syms=[G[i] for i in free];R,*_=ring(','.join(map(str,syms)) if free else 'dummy',QQ)
            subs={G[i]:G[i]+K if v==K else s.Integer(v) for i,v in zip(active,vals)}
            h={w:[R.from_expr(z.subs(subs)) for z in hh] for w,hh in HH.items()};zero=(0,)*R.ngens
            for w,f in h.items():
                while len(f)>1 and not f[-1]:f.pop()
                assert all(nonnegative(z) for z in f) and f[0]==R.one and f[-1],(mask,vals,w)
                nc+=sum(map(len,f))
            for w,v in left_edges(h):
                f,g=h[w],h[v];assert len(g) in (len(f),len(f)+1),(mask,vals,w,v)
                M=bez(f,g,R);d=len(M);D=leading(M,R);assert all(nonnegative(z) for z in D),(mask,vals,w,v)
                if D:mx=max(mx,max(map(len,D)))
                nd+=len(D);edges+=1
                if len(D)<d or (D and not D[-1]):
                    for r in range(1,d+1):
                        for S in it.combinations(range(d),r):
                            z=determinant([[M[i][j] for j in S] for i in S],R)
                            assert nonnegative(z),(mask,vals,w,v,S)
                            nd+=1;mx=max(mx,len(z))
            regions+=1
    print('faces: regions',regions,'coefficient monomials',nc,'cover instances',edges,'minor checks',nd,'max monomials',mx,flush=True)

if __name__=='__main__':
    P=dimensions();assert len(P)==24 and len(list(left_edges(P)))==36
    if len(sys.argv)==1 or sys.argv[1]=="strict":certify_strict(P)
    if len(sys.argv)==1 or sys.argv[1]=="faces":certify_faces(P,[int(x) for x in sys.argv[2:]] or range(1,7))
    print("PASS")
