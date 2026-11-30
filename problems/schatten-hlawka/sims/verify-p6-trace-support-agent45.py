#!/usr/bin/env python3
"""Exact trace-SOS certificate. Requires SymPy; no numerical acceptance."""
from itertools import product, permutations
from fractions import Fraction as F
from math import comb, lcm
import sympy as sp
from sympy.polys.matrices import DomainMatrix

CELLS=[('17/25','7/10',[-595,-1167,4821,-43010,8728,110927,13016,7798,-25040,53722,22477,11406,5852,49073]),('7/10','18/25',[-121,2108,8744,-35938,11320,115627,16402,9729,-23264,59126,28037,13459,7229,54532]),('18/25','37/50',[766,5678,13363,-28183,14416,120726,20292,12203,-20999,65034,34230,15890,9385,60781]),('37/50','19/25',[2625,9557,18483,-20022,17792,126015,24496,15224,-17927,71319,40899,18837,12388,68007]),('19/25','39/50',[5829,13873,24068,-11640,21425,131288,28839,18828,-13811,77889,47923,22409,16252,76371]),('39/50','4/5',[10374,18991,30373,-2995,25611,136430,33233,23085,-8591,84721,55251,26687,20946,85999])]
FIXED=[('21/20',[240958,205740,216248,192414,216166,325500,207550,194853,196550,324980,298736,227218,235991,401168]),('4/5',[13067,22037,33958,1497,28085,138925,35433,25486,-5588,88243,59029,29113,23591,91323]),('13/20',[-1666,-6974,-477,-54675,5723,102850,7952,5461,-27865,44657,13494,7980,4959,39899])]
HALF=['-5500739/4860000','-3997411/1620000','-10697/10000','-79363/10000','904/625','78853/10000','2607/10000','17117/10000','-35681/10000','5183/2500','-6027/10000','-123/200','7443/5000','2719/1000']
PIV=[4,15,19,30,31,3,33,8,28,24,14,12,37,1,42,26,13,25,23,35,43,18,29,27,16,36,41,11,0,22]
ROWS=[25,4,27,7,17,18,20,58,92,19,103,11,12,14,16,28,37,13,43,2,95,105,102,96,15,36,35,97,108,0]

def canon(w):
    return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(w)))

def spd(M):
    # Fraction-free Bareiss: positive successive leading principal minors.
    a=[list(map(int,r)) for r in M]; n=len(a); prev=1
    for k in range(n):
        p=a[k][k]; assert p>0, ('nonpositive leading minor',k)
        for i in range(k+1,n):
            for j in range(i,n):
                q,r=divmod(p*a[i][j]-a[i][k]*a[j][k],prev)
                assert r==0
                a[i][j]=a[j][i]=q
        prev=p

def main():
    t=sp.symbols('t'); W=list(product(range(3),repeat=3)); idx={w:i for i,w in enumerate(W)}
    words=list(product(range(3),repeat=6)); classes=sorted({canon(w) for w in words}); cid={w:i for i,w in enumerate(classes)}
    n=len(W); orbit=[]; seen=set(); perms=list(permutations(range(3)))
    for i in range(n):
        for j in range(i,n):
            if (i,j) in seen: continue
            o=set()
            for p in perms:
                for rev in (False,True):
                    a=tuple(p[k] for k in W[i]); b=tuple(p[k] for k in W[j])
                    if rev: a,b=a[::-1],b[::-1]
                    u,v=idx[a],idx[b]; o.update(((u,v),(v,u)))
            assert not (o & seen); seen.update(o); orbit.append(o)
    assert len(orbit)==44 and len(classes)==92 and len(seen)==729
    mi=[[None]*n for _ in range(n)]
    L=[[0]*len(orbit) for _ in classes]
    for k,o in enumerate(orbit):
        for i,j in o:
            mi[i][j]=k; L[cid[canon(W[i][::-1]+W[j])]][k]+=1
    A=(32-(1-t)**5)/(1+t**5); V=(A*t**5+2*(1-t)**5)/(2-t)**5
    rhs=[0]*len(classes)
    for w in words:
        k=len(set(w)); rhs[cid[canon(w)]]+=V+(A if k==1 else 0)-(3-k if k<3 else 0)
    vec=[(-t)**w.count(0) for w in W]
    for i in range(n):
        L.append([sum(vec[j] for u,j in o if u==i) for o in orbit]); rhs.append(0)
    L=sp.Matrix(L); rhs=sp.Matrix(rhs); free=sorted(set(range(44))-set(PIV)); assert len(free)==14
    B=L[ROWS,PIV]; C=L[ROWS,free]; R=rhs[ROWS,:]
    DM=DomainMatrix.from_Matrix(B).convert_to(sp.QQ.poly_ring(t)); inv,den=DM.inv_den(); inv=inv.to_Matrix(); den=DM.domain.to_sympy(den)
    sol=(inv*R).applyfunc(lambda q:sp.cancel(q/den)); coeff=(-inv*C).applyfunc(lambda q:sp.cancel(q/den))
    assert all(x==0 for x in (L[:,PIV]*sol-rhs).applyfunc(sp.cancel))
    assert all(x==0 for x in (L[:,PIV]*coeff+L[:,free]).applyfunc(sp.cancel))
    # Thus the cyclic trace identity and all 3 null vectors hold identically in t.
    # D is strictly positive on all certified intervals/points (0<t<2).
    D=8*t*(t-2)**6*(t+1)*(t*t-t+1)*(t**4-t**3+t*t-t+1)
    p0=[sp.Poly(sp.cancel(x*D),t) for x in sol]; pc=[[sp.Poly(sp.cancel(coeff[i,j]*D),t) for j in range(14)] for i in range(30)]; pd=sp.Poly(D,t)
    degree=max([p.degree() for p in p0]+[p.degree() for row in pc for p in row]+[pd.degree()]); assert degree==16
    def integer(q): assert q.is_Integer; return int(q)
    base=[[0]*(degree+1) for _ in range(44)]; var=[[[0]*(degree+1) for _ in range(44)] for _ in free]
    for i,j in enumerate(PIV):
        for k in range(degree+1):
            base[j][k]=10000*integer(p0[i].nth(k))
            for ell in range(14): var[ell][j][k]=integer(pc[i][ell].nth(k))
    for ell,j in enumerate(free):
        for k in range(degree+1):var[ell][j][k]=integer(pd.nth(k))
    omit=[idx[(0,1,1)],idx[(1,2,2)],idx[(2,0,0)]]; keep=[i for i in range(n) if i not in omit]
    restriction=sp.Matrix([[(-t)**W[i].count(j) for j in range(3)] for i in omit])
    assert sp.factor(restriction.det())==(t+1)**2*(t*t-t+1)**2
    def verify(a,b,params):
        assert 0<a<=b<2 and len(params)==14
        H=[[base[j][k]+sum(p*var[ell][j][k] for ell,p in enumerate(params)) for k in range(degree+1)] for j in range(44)]
        # Bernstein coefficients after t=a+(b-a)u, in a common positive integer scale.
        T=[[sum(F(comb(k,j)*comb(i,j),comb(degree,j))*a**(k-j)*(b-a)**j for j in range(min(k,i)+1)) for k in range(degree+1)] for i in range(degree+1)]
        den=lcm(*(q.denominator for row in T for q in row))
        for row in T:
            v=[sum(x*int(y*den) for x,y in zip(h,row)) for h in H]
            spd([[v[mi[i][j]] for j in keep] for i in keep])
    end=F(17,25)
    for l,r,params in CELLS:
        a,b=F(l),F(r); assert a==end and a<b; verify(a,b,params); end=b
    assert end==F(4,5)
    for x,p in FIXED: verify(F(x),F(x),p)
    # At t=1/2 there is also an all-ones nullvector; certify rank 23.
    a=sp.Rational(1,2); f=sp.Matrix([sp.Rational(q) for q in HALF]); g=[0]*44; z=sol.subs(t,a)+coeff.subs(t,a)*f
    for i,j in enumerate(PIV):g[j]=z[i]
    for i,j in enumerate(free):g[j]=f[i]
    G=sp.Matrix([[g[mi[i][j]] for j in range(n)] for i in range(n)]); assert G*sp.ones(n,1)==sp.zeros(n,1)
    omit4=omit+[idx[(0,0,0)]]; keep4=[i for i in range(n) if i not in omit4]; assert sp.Matrix([[(-a)**W[i].count(j) for j in range(3)]+[1] for i in omit4]).det()!=0
    den=lcm(*(int(sp.denom(x)) for x in g)); v=[int(x*den) for x in g]; spd([[v[mi[i][j]] for j in keep4] for i in keep4])
    # Exterior bound for equal-norm matrix triples: convex chord covers.
    R0=F(2304883,1000000); h=lambda x:2-1/R0+x/(3*R0)
    A0=lambda x:(32-(1-x)**5)/(1+x**5); V0=lambda x:(A0(x)*x**5+2*(1-x)**5)/(2-x)**5
    ext=[(F(21,20),F(0),F(21,20)),(F(4,5),F(21,20),F(63,50)),(F(13,20),F(7,5),F(3,2)),(F(1,2),F(3,2),F(3))]
    for x,l,r in ext:
        for y in (l,r):
            diff=h(y)**6-A0(x)-V0(x)*y**6/3
            assert diff>0 if y<3 else diff==0
    S6=lambda x:3*(2-x)**6/(2+x**6)
    assert S6(F(4,5))<F(63,50)**6 and S6(F(17,25))>F(7,5)**6
    print('PASS: 92 trace classes; 44 orbit variables; 6 contiguous degree-16 Bernstein cells; 4 fixed supports; exact exterior chords')
if __name__=='__main__':main()
