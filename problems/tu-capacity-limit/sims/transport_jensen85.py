#!/usr/bin/env python3
"""Exact certificate for global log-concavity of uncapped 3x3 counts.
Python 3 + sympy. No floating-point optimization or eigenvalue tests.
All arithmetic in Z or Q. See transport-jensen-agent85.md for the proof.
"""
from itertools import combinations, combinations_with_replacement
from collections import defaultdict
from functools import reduce
from math import gcd
import sympy as S

X = S.symbols('a b c d e')
a,b,c,d,e = X
f = a+b+c-d-e
cols = (d,e,f)
base_expr = (a,b-a,c-b,d-a,e-d,f-e)
wall_expr = tuple(dict.fromkeys([a+b-z for z in cols] + [b-z for z in cols] +
                    [a+b-z-w for z,w in combinations(cols,2)] +
                    [b-z-w for z,w in combinations(cols,2)]))
def vec(p):
    p=S.expand(p)
    return tuple(int(p.coeff(z)) for z in X)
base = tuple(map(vec,base_expr))
walls = tuple(map(vec,wall_expr))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def rank(v): return S.Matrix(v).rank() if v else 0

def chambers():
    # All extreme rays of all sub-cones of the pointed base cone
    # occur at four independent active hyperplanes from this list.
    forms=tuple(dict.fromkeys(base+walls)); candidates=set()
    for inds in combinations(range(len(forms)),4):
        A=S.Matrix([forms[i] for i in inds])
        r=[int((-1)**i*A[:,[j for j in range(5) if j!=i]].det()) for i in range(5)]
        if not any(r): continue
        g=reduce(gcd,r); r=tuple(z//g for z in r)
        for k in (-1,1):
            v=tuple(k*z for z in r)
            if all(dot(w,v)>=0 for w in base): candidates.add(v)
    cells=[(sorted(candidates),())]
    for w in walls:
        nxt=[]
        for rs,ss in cells:
            for k in (1,-1):
                rt=[v for v in rs if k*dot(w,v)>=0]
                if rank(rt)==5: nxt.append((rt,ss+(k,)))
        cells=nxt
    result=[]
    for rs,ss in cells:
        forms=base+tuple(tuple(k*z for z in w) for k,w in zip(ss,walls))
        rs=[v for v in rs if rank([w for w in forms if dot(w,v)==0])==4]
        assert len(rs)==5 and rank(rs)==5
        result.append((rs,ss))
    assert len(result)==13
    return result

def B(q,k): return S.prod(q-i for i in range(k))/S.factorial(k)
def polynomial(ss):
    sig=dict(zip(wall_expr,ss))
    def active(x,p): return p if sig[x]==1 else 0
    P=B(a+2,2)*B(b+2,2)
    for z in cols:
        h=b-z;u=a+h
        P-=active(u,B(u+3,4))-active(h,B(h+2,4)+(a+1)*B(h+1,3))
    for z,w in combinations(cols,2):
        H=a+b-z-w;h=b-z-w
        P+=active(H,(a+2)*B(H+1,3)-B(H+2,4))+active(h,B(h,4))
    return S.expand(P)

def restrict(P,rs):
    y=S.symbols('y:'+str(len(rs)))
    expr=P.subs(dict(zip(X,[sum(r[i]*v for r,v in zip(rs,y)) for i in range(5)])),simultaneous=True)
    return S.Poly(S.expand(expr),*y)

def mul(p,q):
    r=defaultdict(int)
    for i,a in p.items():
        for j,b in q.items(): r[tuple(x+y for x,y in zip(i,j))]+=a*b
    return {i:a for i,a in r.items() if a}
def deriv(p,k):
    return {tuple(v-1 if i==k else v for i,v in enumerate(e)):a*e[k] for e,a in p.items() if e[k]}
def sub(p,q):
    r=defaultdict(int,p)
    for e,a in q.items(): r[e]-=a
    return {i:a for i,a in r.items() if a}

def psd(M):
    # Exact fraction-free Schur complement. Positive pivot p gives
    # p*quadratic(M) = square(p*x_i+sum M_ij*x_j) + quadratic(p*C-b*b^T).
    while M:
        if any(M[i][i]<0 for i in range(len(M))): return False
        i=next((i for i in range(len(M)) if M[i][i]>0),None)
        if i is None: return all(x==0 for r in M for x in r)
        p=M[i][i]; idx=[j for j in range(len(M)) if j!=i]
        M=[[p*M[j][k]-M[j][i]*M[i][k] for k in idx] for j in idx]
    return True

def matrices(P,rs):
    q=restrict(24*P,rs); assert all(c.q==1 and c>0 for c in q.coeffs())
    p={e:int(c) for e,c in q.terms()}; assert p[(0,)*5]==24
    g=[deriv(p,i) for i in range(5)]; M={}
    for i,j in combinations_with_replacement(range(5),2):
        for e,v in sub(mul(g[i],g[j]),mul(p,deriv(g[i],j))).items():
            if e not in M: M[e]=[[0]*5 for _ in range(5)]
            M[e][i][j]=M[e][j][i]=v
    assert all(psd(m) for m in M.values())
    return len(M)

def jump(P,Q,w,rs):
    # P is on w.x >= 0 side, Q on opposite side. All wall values agree;
    # derivative change entering P is (w.direction)*(P-Q)/w evaluated on wall.
    L=sum(t*x for t,x in zip(w,X))
    quotient,remainder=S.div(P-Q,L,*X)
    assert remainder==0
    q=restrict(quotient,rs)
    assert all(c<=0 for c in q.coeffs())

def trans(v):
    a,b,c,d,e=v
    return (d,e,a+b+c-d-e,a,b)

def main():
    cs=chambers();polys=[polynomial(ss) for rs,ss in cs]
    counts=[matrices(P,rs) for P,(rs,ss) in zip(polys,cs)]
    assert sum(counts)==2704
    print('chambers',len(cs),'coefficient PSD counts',counts,'total',sum(counts))
    internal=0
    for i,j in combinations(range(len(cs)),2):
        rs,ss=cs[i];rt,st=cs[j];r=sorted(set(rs)&set(rt))
        if rank(r)!=4: continue
        k=next(k for k in range(len(walls)) if ss[k]!=st[k]);w=tuple(ss[k]*z for z in walls[k])
        jump(polys[i],polys[j],w,r);internal+=1
    assert internal==16
    # Fundamental-domain faces, except a=0 which is boundary of the domain.
    transforms={1:(b,a,c,d,e),2:(a,c,b,d,e),3:(d,e,f,a,b),4:(a,b,c,e,d),5:(a,b,c,d,f)}
    reflected=0
    for i,(rs,ss) in enumerate(cs):
        for k,tr in transforms.items():
            w=base[k];r=[v for v in rs if dot(v,w)==0]
            if rank(r)!=4: continue
            if k!=3: j=i
            else:
                js=[j for j,(rt,st) in enumerate(cs) if set(map(trans,[v for v in rt if dot(v,w)==0]))==set(r)]
                assert len(js)==1; j=js[0]
            Q=polys[j].subs(dict(zip(X,tr)),simultaneous=True)
            jump(polys[i],Q,w,r);reflected+=1
    assert reflected==28
    print('facet checks',internal,reflected,'all exact PASS')

if __name__=='__main__': main()
