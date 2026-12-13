#!/usr/bin/env python3
"""Independent exact Schneider 3D checker, Python 3 standard library only.
A27: exact manuscript fb2ede6ee8273426ee1ef4a187cddcb2bce2edc4, author
certificate 8b587c89af53290f5f75352dcba1248ba01eb1b2.
A130: smaller 14-facet construction, discovered by floating search but
proved solely by the rational calculations here and the contraction lemma.
Run without -O. No external files or optimizer required.
"""
from fractions import Fraction as Q
from itertools import combinations
from decimal import Decimal, localcontext

def det(A):
    (a,b,c),(d,e,f),(g,h,i)=A
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def add(a,b): return [x+y for x,y in zip(a,b)]
def ev(a): return list(a)*2
def od(a): return list(a)+[-x for x in a]

def check(label,N0,a,s,r,t,expected):
    # N0 integer normals, s even supports, a odd supports, r even-support
    # contraction box, t maximum odd parameter. Compute EVERYTHING in Q.
    N=N0+[tuple(-x for x in v) for v in N0]; m=len(N0); h=ev(s); ao=od(a)
    assert len(a)==len(s)==m and min(s)>r+t*max(map(abs,a))
    assert len({tuple(v) for v in N})==2*m
    def solve(T,H):
        A=[list(N[i]) for i in T]; d=det(A); out=[]
        for k in range(3):
            B=[row[:] for row in A]
            for p,i in enumerate(T):B[p][k]=H[i]
            out.append(Q(det(B),d))
        return tuple(out)
    # For each of all independent plane triples, obtain center vertex and
    # its coefficients by Cramer's rule. The even-support errors are grouped
    # by antipodal pair, and odd perturbation is one correlated variable.
    Ts=[]; nind=0; ex=0; mm=[]; em=[]
    for T in combinations(range(2*m),3):
        if not det([N[i] for i in T]):continue
        nind+=1
        v=solve(T,h); z=solve(T,ao)
        cols=[]
        for i in range(m):
            U=[int(j%m==i) for j in range(2*m)]
            cols.append(solve(T,U))
        low=[]; high=[]
        for j in range(2*m):
            if j in T:continue
            d=dot(N[j],v)-h[j]
            e=r*sum(abs(dot(N[j],b)-int(k==j%m)) for k,b in enumerate(cols))
            e+=t*abs(dot(N[j],z)-ao[j])
            low.append(d-e); high.append(d+e)
        if max(high)<0:Ts.append(T);mm.append(-max(high))
        else:
            assert max(low)>0,(label,T,'fan uncertain')
            em.append(max(low));ex+=1
    assert (nind,len(Ts),ex)==expected
    assert len(Ts)==4*m-4 and min(mm)>0 and min(em)>0
    # All facets are polygons with cyclically ordered vertices; orient by
    # determinant of fan triangulation relative to the integer normal.
    cycs=[]
    for j in range(2*m):
        U=[T for T in Ts if j in T]
        def nbr(T):return [S for S in U if S!=T and len(set(S)&set(T))==2]
        assert len(U)>=3 and all(len(nbr(T))==2 for T in U)
        cyc=[U[0],nbr(U[0])[0]]
        while True:
            other=next(T for T in nbr(cyc[-1]) if T!=cyc[-2])
            if other==cyc[0]:break
            assert other not in cyc
            cyc.append(other)
        assert set(cyc)==set(U)
        v=[solve(T,h) for T in cyc]
        A=sum(det([N[j],sub(v[k],v[0]),sub(v[k+1],v[0])]) for k in range(1,len(v)-1))
        assert A
        if A<0:cyc.reverse()
        cycs.append(cyc)
    def qareas(H):
        v={T:solve(T,H) for T in Ts};q=[]
        for j,c in enumerate(cycs):
            w=[v[T] for T in c];w0=w[0]
            q.append(sum(det([N[j],sub(w[k],w0),sub(w[k+1],w0)]) for k in range(1,len(w)-1))/2)
        return q
    qe=qareas(h);qo=qareas(ao)
    assert qe[:m]==qe[m:] and qo[:m]==qo[m:]
    assert min(qe)>0 and max(qo)<0
    res=add(qe[:m],qo[:m])
    # Compute q_i(E(s)) coefficients via independent polarization of exact
    # polygon-area evaluations, and the Jacobian via finite differences.
    E=[[Q(i==j) for i in range(m)] for j in range(m)]
    diag=[qareas(ev(e))[:m] for e in E]
    Jcols=[]
    for e in E:
        qp=qareas(ev(add(s,e)));qm=qareas(ev(sub(s,e)))
        Jcols.append([(x-y)/2 for x,y in zip(qp[:m],qm[:m])])
    J=[list(x) for x in zip(*Jcols)]
    Qpol=[[[Q(0) for _ in range(m)] for _ in range(m)] for _ in range(m)]
    for j in range(m):
        for i in range(m):Qpol[i][j][j]=diag[j][i]
        for k in range(j+1,m):
            f=qareas(ev(add(E[j],E[k])))[:m]
            for i in range(m):Qpol[i][j][k]=Qpol[i][k][j]=(f[i]-diag[j][i]-diag[k][i])/2
    for i in range(m):
        assert sum(s[j]*Qpol[i][j][k]*s[k] for j in range(m) for k in range(m))==qe[i]
        assert all(2*dot(row,s)==J[i][j] for j,row in enumerate(Qpol[i]))
    # Exact inverse via forward elimination and triangular back substitution.
    A=[row[:]+[Q(i==j) for j in range(m)] for i,row in enumerate(J)]
    for j in range(m):
        k=next(k for k in range(j,m) if A[k][j]); A[j],A[k]=A[k],A[j]
        for i in range(j+1,m):
            if not A[i][j]:continue
            f=A[i][j]/A[j][j]
            for k in range(j,2*m):A[i][k]-=f*A[j][k]
    Lcols=[]
    for k in range(m):
        x=[Q(0)]*m
        for i in range(m-1,-1,-1):x[i]=(A[i][m+k]-dot(A[i][i+1:m],x[i+1:]))/A[i][i]
        Lcols.append(x)
    L=[list(x) for x in zip(*Lcols)]
    assert all(dot(J[i],Lcols[j])==Q(i==j) for i in range(m) for j in range(m))
    eta=max(abs(dot(row,res)) for row in L)
    C=max(sum(abs(sum(L[i][p]*Qpol[p][j][k] for p in range(m))) for j in range(m) for k in range(m)) for i in range(m))
    assert eta+C*r*r<r and 2*C*r<1
    with localcontext() as ctx:
        ctx.prec=12
        pr=lambda q:str(Decimal(q.numerator)/Decimal(q.denominator))
        print(label,'PASS:',nind,'independent triples;',len(Ts),'feasible;',ex,'excluded')
        print('  facet degrees:',list(map(len,cycs[:m])))
        print('  margins:',pr(min(mm)),pr(min(em)),'eta:',pr(eta),'C:',pr(C))
        print('  radius:',r,'max odd parameter:',t,'brightness ratio:',1-t*t)
    return eta,C,min(mm),min(em)

# A27's data, same actual planes after multiplying both normals and supports by 2000.
N=[(1105,-1064,1283),(1333,261,1468),(608,-1828,-536),
   (1154,824,1410),(661,-1820,-501),(-1742,728,-660),
   (-745,9,-1856),(-1603,48,1195),(-1700,31,1054),(326,1879,-603)]
a=[Q(x,10) for x in (7371,-4531,2897,-8813,-1525,-2515,-6736,-3184,6341,10995)]
s=[2000*Q(x) for x in ['1.4816712491141426','1.6581242885742664','0.2958993947182413',
 '1.6193644891499257','0.3414034986324947','1.5897529881019266','1.4713209516905890',
 '0.5420853042625476','0.6717477922616059','0.3462290565500689']]
eta,C,ms,me=check('A27 twenty facets',N,a,s,Q(1,50000),Q(1,100000),(960,36,924))
assert eta<Q(1,5_000_000_000) and C<Q(27,200)

# A130: 7 antipodal pairs (14 facets), small integer normals and rational odd supports.
N=[(-10,-1,1),(-9,7,-6),(3,8,-4),(10,-2,0),(1,0,-2),(7,-8,-4),(-2,7,7)]
a=[Q(x,1000) for x in (-5799,7355,-3568,-2075,-250,4796,3078)]
s=list(map(Q,['16.84950567379465465195','21.84728474998274752026',
 '3.859257197865423105728','17.75161563255216530292','0.2535417250446726525816',
 '11.3291969491295644798','3.82576275536135143759']))
eta,C,ms,me=check('A130 fourteen facets',N,a,s,Q(1,10**10),Q(1,1000),(280,24,256))
assert eta<Q(1,10**15) and C<1000000
assert ms>Q(1,10000) and me>Q(1,10000)
