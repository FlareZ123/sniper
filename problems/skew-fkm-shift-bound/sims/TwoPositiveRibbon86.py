"""Exact grouped-kernel certificate for five-row ribbons with at most two positive blocks.
Requires SymPy and FiveRibbon86.py from the adjacent repository directory.
"""
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from math import comb,lcm,factorial,prod
from collections import Counter
from functools import lru_cache
from FiveRibbon86 import mults,short,mul,polynomial,carry
p,t,x=S.symbols('p t x')
PAT=((0,1),(0,2),(0,3),(1,2),(1,3))

def blocks(C):
    start=0
    for e in range(1,6):
        if e==5 or C>>(e-1)&1:
            yield start,e,e-start
            start=e

def separated(C,i,j):return any(C>>k&1 for k in range(i,j))

def coarse(i,j):
    P=0
    for C in range(16):
        if separated(C,i,j):continue
        rows=[(k,l<=i<e) for l,e,k in blocks(C)]
        k=next(k for k,has in rows if has)
        M=S.Integer(1)*S.prod(p+l for l in range(k+1,6))/S.prod(S.factorial(k) for k,has in rows if not has)
        P+=M*t**C.bit_count()*S.prod(S.prod(l-t for l in range(1,k)) for k,has in rows)
    return [S.expand(P).coeff(t,k) for k in range(5)]

def symbolic_carry(f):
    d=len(f)-1;R=list(f);levels=[[S.Integer(0)]*(d+1-b) for b in range(d+1)]
    for a in range(d+1):
        m=R[a];levels[d-a][a]=m
        for k in range(d+1-a):R[a+k]=S.expand(R[a+k]-comb(d-a,k)*m)
    assert all(v==0 for v in R)
    mod=lcm(*(int(c.q) for row in levels for v in row for c in S.Poly(v,p).all_coeffs()))
    out=[];Pmin=1
    for r in range(mod):
        L=[row[:] for row in levels]
        for b in range(d,0,-1):
            for a,K in enumerate(L[b]):
                q,c=S.div(K,p,p)
                assert not c.has(p)
                assert all(mod%int(v.q)==0 for v in S.Poly(q,p).all_coeffs())
                fr=q.subs(p,r)%1
                if c:
                    dist=(1-fr) if c>0 else (fr if fr else S.Integer(1))
                    Pmin=max(Pmin,int(S.floor(abs(c)/dist))+1)
                Q=q-fr-(1 if c<0 and fr==0 else 0)
                L[b][a]=S.expand(K-p*Q)
                L[b-1][a+1]=S.expand(L[b-1][a+1]+(p-1)*Q)
                L[b-1][a]=S.expand(L[b-1][a]+Q)
        out.append(L[0])
    P0=max(48,Pmin)
    bounds=[]
    for j in range(d+1):
        cs=[S.Poly(-row[j].subs(p,x+P0),x) for row in out]
        deg=max(0,max(z.degree() if not z.is_zero else 0 for z in cs))
        b=sum(max([0]+[z.nth(i) for z in cs])*x**i for i in range(deg+1))
        bounds.append(S.expand(b.subs(x,p-P0)))
    return mod,P0,out,bounds

@lru_cache(None)
def symbolic(i,j):return symbolic_carry(coarse(i,j))

def sign_cert(i,j,A0,B0):
    R,X,Y=ring('X,Y',QQ);a=A0+X;b=B0+Y;P=a+b
    D=24*prod(a+h for h in range(1,5))*prod(b+h for h in range(1,5))
    num=prod(P+h for h in range(1,6));K=[R.zero]*5
    for C in range(16):
        if not separated(C,i,j):continue
        rows=[(k,1 if l<=i<e else 2 if l<=j<e else 0) for l,e,k in blocks(C)]
        k1=next(k for k,h in rows if h==1);k2=next(k for k,h in rows if h==2)
        Z=24//prod(factorial(k) for k,h in rows if h==0)*prod(a+h for h in range(k1+1,5))*prod(b+h for h in range(k2+1,5))*num
        h=[1]
        for k,_ in rows:
            for l in range(1,k):h=mul(h,[P+l,-l])
        h=[(-1)**(4-C.bit_count())*v*P**C.bit_count() for v in h]
        for l,v in enumerate(h):K[l]+=v*Z
    _,_,_,bounds=symbolic(i,j)
    assert bounds[0]==bounds[1]==0
    def pol(expr):return sum(R(c)*P**k[0] for k,c in S.Poly(expr,p).terms())
    ct=0
    for k in range(1,5):
        T=K[4-k] if k==1 else (K[4-k]-D*P**4*pol(bounds[k]))*(P-1)-8*D*P**4
        assert all(c>=0 for c in T.values()), (i,j,A0,B0,k)
        ct+=len(T)
    return ct

def thin_quotient(i,j,which):
    small,big=(i,j) if which==0 else (j,i)
    P=0
    for C in range(16):
        rows=list(blocks(C));k=next(k for l,e,k in rows if l<=big<e)
        same=not separated(C,i,j)
        M=S.Integer(1)*S.prod(p+h for h in range(k+(1 if same else 0),6))/S.prod(S.factorial(k0+int(l<=small<e)) for l,e,k0 in rows if not l<=big<e)
        P+=M*(t+(p if same else 1))*t**C.bit_count()*S.prod(S.prod(h-t for h in range(1,k0)) for _,_,k0 in rows)
    return [S.expand(P).coeff(t,k) for k in range(6)]

def grouped(a):
    M,mu,g=mults(a);pos=[i for i,v in enumerate(a) if v];out=[[0]*5,[0]*5]
    for C in range(16):
        D=int(separated(C,*pos));h=[M[C]]
        for m,k in g[C]:h=mul(h,short(k))
        h=[0]*C.bit_count()+h;assert len(h)==5
        for k,v in enumerate(h):out[D][k]+=v
    return out

def integer_levels(f,A):
    d=len(f)-1;R=f[:];levels=[[0]*(d+1-b) for b in range(d+1)]
    for a in range(d+1):
        m=R[a];levels[d-a][a]=m
        for k in range(d+1-a):R[a+k]-=comb(d-a,k)*m
    assert not any(R)
    for b in range(d,0,-1):
        for a,K in enumerate(levels[b]):
            q,r=divmod(K,A);levels[b][a]=r
            levels[b-1][a+1]+=(A-1)*q;levels[b-1][a]+=q
    return levels

def group_budget(a,A):
    u,v=grouped(a);U=integer_levels(u,A);V=integer_levels(v,A);B=comb(sum(a),next(v for v in a if v))
    return all(y>=B*max(-x,0) for x,y in zip(U[0],V[0]))

def finite_cert(a,A):
    if group_budget(a,A):return 'grouped'
    q=polynomial(a,True)
    if carry(q,A):return 'quotient-carry'
    if carry(polynomial(a,False),A):return 'full-carry'
    raise AssertionError(('uncovered',a,A))

def main():
    counts=Counter();signs=0
    for i,j in PAT:
        m,T,_,bounds=symbolic(i,j);L=(T+1)//2
        signs+=sign_cert(i,j,2,L)+sign_cert(i,j,L,2)
        print('coarse',i,j,'mod',m,'threshold',T,'debt',bounds,flush=True)
        thin=[];thin_q=[]
        for which in (0,1):
            q=thin_quotient(i,j,which)
            mod,P0,_,debts=symbolic_carry(q)
            print('thin',i,j,which,'mod',mod,'threshold',P0,'debt',debts,flush=True)
            for P in (4,7,23):
                a=[0]*5;a[i]=1 if which==0 else P-1;a[j]=P-1 if which==0 else 1
                assert [v.subs(p,P) for v in q]==polynomial(a,True)
            assert all(v==0 for v in debts),('thin tail',i,j,which,debts)
            thin.append(P0);thin_q.append(q)
        for P in range(2,T):
            for a in range(1,P):
                A=max(P,4);v=[0]*5;v[i]=a;v[j]=P-a
                counts[finite_cert(v,A)]+=1
        for which,P0 in enumerate(thin):
            for P in range(T,P0):
                q=[v.subs(p,P) for v in thin_q[which]]
                assert all(v.is_Integer for v in q)
                assert carry([int(v) for v in q],P),(i,j,which,P)
                counts['thin-quintic-carry']+=1
        print('finite cumulative',dict(counts),flush=True)
    print('PASS',40,'bivariate inequalities',signs,'nonnegative terms',dict(counts),'total',sum(counts.values()),flush=True)

if __name__=='__main__':main()
