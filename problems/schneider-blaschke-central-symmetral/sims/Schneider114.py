#!/usr/bin/env python3
"""Independent exact fan and contraction certificate. Standard Python only.
Default: new 16-facet construction. --original: exact A27 20-facet data.
--twelve: A68 exact 12-facet data and extended directional interval.
All computations use Fraction, including facet orientations and inverse checks.
"""
from fractions import Fraction as F
from itertools import combinations
import sys

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def cross(x,y): return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def sc(t,x): return tuple(t*a for a in x)
def add(*xs): return tuple(map(sum,zip(*xs)))

def check(normals, s, a, R, r, t, directional=False):
    m=len(normals); N=[tuple(map(F,v)) for v in normals];N += [sc(-1,v) for v in N];h=s+s
    assert all(v>r+t*abs(w) for v,w in zip(s,a))
    if not directional: assert min(h)>R and r+t*max(map(abs,a))<R
    ah=a+[-v for v in a]
    # Normal rank three implies boundedness for the antipodal inequalities.
    triples=[]; bad=0; gaps=[]; outside=[]; independent=0
    for T in combinations(range(2*m),3):
        i,j,k=T; d=dot(N[i],cross(N[j],N[k]))
        if d==0: continue
        independent+=1
        C=[sc(1/d,cross(N[j],N[k])),sc(1/d,cross(N[k],N[i])),sc(1/d,cross(N[i],N[j]))]
        # A linear functional on the support box attains exact extremes at sign corners.
        tests=[]
        for l in range(2*m):
            if l in T:continue
            v=[dot(N[l],c) for c in C]; z=dot(v,[h[j] for j in T])-h[l]
            e=(r if directional else R)*(1+sum(map(abs,v)))
            if directional:e+=t*abs(dot(v,[ah[j] for j in T])-ah[l])
            tests.append((z-e,z+e))
        if max(u for l,u in tests)<0:
            gaps.append(-max(u for l,u in tests)); triples.append((T,C))
        else:
            assert max(l for l,u in tests)>0
            outside.append(max(l for l,u in tests));bad+=1
    assert independent>0 and independent==len(triples)+bad
    # Euler: exactly 4m-4 vertices for a simple 3-polytope with 2m facets.
    assert len(triples)==4*m-4
    faces=[]
    for i in range(2*m):
        ts=[j for j,(T,C) in enumerate(triples) if i in T]; assert len(ts)>=3
        adj={j:[k for k in ts if k!=j and len(set(triples[j][0])&set(triples[k][0]))==2] for j in ts}
        assert all(len(v)==2 for v in adj.values())
        # Each facet's cycle is recovered from the edge graph, then oriented exactly.
        order=[ts[0],adj[ts[0]][0]]
        while len(order)<len(ts):
            nxt=next(k for k in adj[order[-1]] if k!=order[-2]);assert nxt not in order;order.append(nxt)
        assert order[0] in adj[order[-1]] and set(order)==set(ts)
        def vertex(idx,h):
            T,C=triples[idx];return add(*(sc(h[j],c) for j,c in zip(T,C)))
        def area(h):
            return sum(dot(N[i],cross(vertex(j,h),vertex(k,h))) for j,k in zip(order,order[1:]+order[:1]))/2
        sign=area(h);assert sign!=0
        if sign<0:order.reverse()
        faces.append((i,tuple(order)))
    # Evaluate quadratic forms by polarization at standard basis vectors,
    # independent of direct coefficient accumulation in the author's code.
    def areas(h):
        def v(TC):T,C=TC;return add(*(sc(h[j],c) for j,c in zip(T,C)))
        X=list(map(v,triples))
        return [sum(dot(N[i],cross(X[j],X[k])) for j,k in zip(order,order[1:]+order[:1]))/2 for i,order in faces[:m]]
    def forms(odd):
        def phi(x):return x+([-v for v in x] if odd else x)
        B=[[F(i==j) for i in range(m)] for j in range(m)]
        diag=[areas(phi(x)) for x in B]
        Q=[[[F(0) for k in range(m)] for j in range(m)] for i in range(m)]
        for j in range(m):
            for i in range(m):Q[i][j][j]=diag[j][i]
            for k in range(j+1,m):
                ev=areas(phi(list(add(B[j],B[k]))))
                for i in range(m):Q[i][j][k]=Q[i][k][j]=(ev[i]-diag[j][i]-diag[k][i])/2
        return Q
    Qe,Qo=forms(False),forms(True)
    def quad(Q,x):return [sum(x[j]*q[j][k]*x[k] for j in range(m) for k in range(m)) for q in Q]
    assert quad(Qe,s)==areas(s+s) and quad(Qo,a)==areas(a+[-x for x in a])
    assert all(x>0 for x in quad(Qe,s)) and all(x<0 for x in quad(Qo,a))
    F0=add(quad(Qe,s),quad(Qo,a)); J=[[2*dot(row,s) for row in q] for q in Qe]
    # Exact inverse, with independent multiplication check J L = L J = I.
    I=[[F(i==j) for j in range(m)] for i in range(m)];A=[row+ei for row,ei in zip(J,I)]
    for j in range(m):
        p=next(k for k in range(j,m) if A[k][j]); A[p],A[j]=A[j],A[p];A[j]=list(sc(1/A[j][j],A[j]))
        for k in range(m):
            if k!=j:A[k]=list(add(A[k],sc(-A[k][j],A[j])))
    L=[row[m:] for row in A]
    def mm(A,B):return [[dot(row,col) for col in zip(*B)] for row in A]
    assert mm(J,L)==I and mm(L,J)==I
    eta=max(abs(dot(row,F0)) for row in L)
    C=max(sum(abs(sum(L[i][ell]*Qe[ell][j][k] for ell in range(m))) for j in range(m) for k in range(m)) for i in range(m))
    assert eta<r/4 and C*r< F(1,4) and eta+C*r*r<r and 2*C*r<1
    print('PASS',2*m,'facets',len(triples),'vertices',independent,'independent triples',bad,'excluded')
    print('facet degrees',[len(order) for i,order in faces[:m]])
    print('fan margins',float(min(gaps)),float(min(outside)),'eta',float(eta),'C',float(C),'t',t)
    return Qe,Qo,J,L,F0,eta,C

if __name__=='__main__':
    if '--original' in sys.argv:
        N=[tuple(F(x,2000) for x in row) for row in [(1105,-1064,1283),(1333,261,1468),(608,-1828,-536),(1154,824,1410),(661,-1820,-501),(-1742,728,-660),(-745,9,-1856),(-1603,48,1195),(-1700,31,1054),(326,1879,-603)]]
        a=[F(x,20000) for x in (7371,-4531,2897,-8813,-1525,-2515,-6736,-3184,6341,10995)]
        s=list(map(F,['1.4816712491141426','1.6581242885742664','0.2958993947182413','1.6193644891499257','0.3414034986324947','1.5897529881019266','1.4713209516905890','0.5420853042625476','0.6717477922616059','0.3462290565500689']))
        check(N,s,a,F(1,10**5),F(1,10**8),F(1,10**5))
    elif '--twelve' in sys.argv:
        N=[tuple(F(x,2000) for x in row) for row in [(2000,0,0),(0,2000,0),(0,0,2000),(-518,-499,-1999),(324,1901,-416),(681,418,1789)]]
        a=[F(x,2000) for x in (0,0,0,2035,2283,-1372)]
        s=list(map(F,['1.00002075277067507317466447107','0.998641059296705357130439539794','1.00040743627929054615715035037','0.999393656381729357323930450242','0.999701992890950315876726244386','0.99282318780521511313451941561']))
        check(N,s,a,F(3,2000),F(1,10**10),F(1,1000))
        check(N,s,a,F(0),F(1,10**10),F(31,4000),directional=True)
    else:
        N=[(-4,-4,4),(-3,3,-3),(4,-1,3),(-4,-1,4),(-3,-3,-3),(-2,1,2),(0,3,-1),(-3,-2,-4)]
        a=[F(x,16) for x in (0,0,-16,0,16,13,3,4)]
        s=list(map(F,['1.5116110363701556','0.9473094862762675','0.8392814286346520','1.3406139432669237','0.7568980925276353','0.6582806151982337','0.4625005870369056','1.0190195235013009']))
        check(N,s,a,F(0),F(1,10**8),F(1,125),directional=True)
