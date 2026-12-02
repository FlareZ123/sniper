#!/usr/bin/env python3
"""Algebraic Gram certificates for McKay's triple fourth moments, n=7..12.
Requires SymPy. All verification uses exact integers, rationals, polynomial
reduction, and outward-rounded rational intervals. No numerical optimizer.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from math import comb, factorial
from fractions import Fraction
from sympy.polys.domains import QQ
from sympy.polys.polyclasses import ANP
import sys

# Root brackets are [j/10^6,(j+1)/10^6]. P coefficients (descending)
# define the algebraic root A; B is the listed polynomial in A divided
# by the indicated positive integer. No numerical root finder is needed.
DATA={
 7:(168206,[56,19,19,-4],2,[3,-1]),
 8:(95983,[35,1,10,-1],1,[-2,0]),
 9:(61476,[17920000,10944000,-11571660,-19477623,-13917168,-6417279,-2181714,-297288,-8208,2240],6189734880,[4890493440000,2007975488000,-3667681479620,-4655199669501,-2766283567528,-1068854398181,-321224610102,-29083888,551419120]),
 10:(42267,[6002500,3627225,-3052665,-4618956,-2734299,-1097811,-374991,-36270,-1017,140],7668788400,[13280693317500,5996866405075,-7870829851780,-9150494455632,-4509530542181,-1569804324706,-523607192091,15428352811,-561492820]),
 11:(30530,[196689920,117750528,-83841912,-114940815,-56709864,-20156094,-7417740,-498267,-13932,1120],805789215000,[2704310165831680,1276806601183232,-1345701738218880,-1430274923515880,-580740182258851,-183493473502275,-72185697177185,3626601114167,-124351460520]),
 12:(22881,[165957120,98579376,-61882128,-77506514,-31875180,-10102620,-4239011,-193872,-5451,280],31639110300,[184931163486720,89165325157776,-80752609389312,-78477988814086,-25864129493206,-7436974049266,-3635897720747,235907200051,-6311102630]),
}
FREE={7:[-220000,722235,-177063,2743,-487790,127229],8:[57093,339350,-32072,-170589,-21815,257680],9:[-50542,611732,120807,185825,-233520,62894],10:[-18867,286708,-34195,21218,-123834,25988],11:[-32798,425140,31787,-18432,-83487,18714],12:[-19528,405737,17587,13636,-19023,3951]}
KERNEL={
 7:[([14,3,23,0,7,17],[(0,1,2),(1,2,3),(0,1,4),(3,4,5),(0,3,4),(1,3,5)]),([20,0,21,6,3],[(4,5,6),(0,1,3),(0,1,4),(0,4,5),(0,2,4)]),([0,9,3],[(0,1,2),(2,3,4),(0,2,3)])],
 8:[([14,3,0,7,23,17],[(0,1,2),(1,2,3),(0,1,4),(0,3,5),(3,4,5),(1,3,4)]),([0,20,6,12,3],[(0,1,2),(4,5,6),(0,1,4),(0,2,4),(0,5,7)]),([0,9,3],[(0,1,2),(2,5,6),(0,2,3)])],
 9:[([14,0,3,7,23,17],[(0,1,2),(1,2,3),(0,1,4),(0,3,4),(3,4,5),(1,3,6)]),([0,6,20,12,1],[(0,1,2),(0,1,4),(4,5,6),(0,2,4),(0,5,8)]),([0,9,3],[(0,1,2),(0,3,4),(2,3,4)])],
 10:[([14,0,3,7,23,17],[(0,1,2),(1,2,3),(0,1,4),(0,3,4),(1,3,4),(3,4,5)]),([0,6,20,12,1],[(0,1,2),(0,1,4),(0,2,4),(6,7,8),(0,5,7)]),([0,3,9],[(0,1,2),(0,6,7),(2,3,4)])],
 11:[([14,0,3,7,17,23],[(0,1,2),(1,2,3),(0,1,4),(0,3,4),(1,3,6),(3,4,5)]),([0,6,20,1,12],[(0,1,2),(0,1,4),(0,2,10),(4,5,6),(0,4,9)]),([0,3,9],[(0,1,2),(0,2,4),(2,3,4)])],
 12:[([14,0,3,7,17,23],[(0,1,2),(1,2,3),(0,1,4),(0,3,5),(1,3,4),(3,5,8)]),([0,6,7,20,12],[(0,1,2),(0,1,4),(0,2,4),(4,6,9),(0,4,7)]),([0,3,9],[(0,1,2),(0,2,3),(2,3,5)])],
}

class Interval:
    """Closed interval [lo/S,hi/S], exact outward rounding at each operation."""
    S=10**70
    def __init__(self,x=0,hi=None):
        if hi is not None:self.lo,self.hi=int(x),int(hi);return
        if isinstance(x,Interval):self.lo,self.hi=x.lo,x.hi;return
        x=Fraction(x);num=x.numerator*self.S;den=x.denominator
        self.lo=num//den;self.hi=-((-num)//den)
    def __add__(a,b):
        b=Interval(b);return Interval(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return Interval(-a.hi,-a.lo)
    def __sub__(a,b):return a+-Interval(b)
    def __rsub__(a,b):return Interval(b)+-a
    def __mul__(a,b):
        b=Interval(b);v=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]
        return Interval(min(v)//a.S,-((-max(v))//a.S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=Interval(b);assert b.lo>0 or b.hi<0,'division interval contains zero'
        if b.hi<0:return -a/-b
        v=[Fraction(x*a.S,y) for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return Interval(min(v).__floor__(),max(v).__ceil__())
    def __repr__(a):
        d=10**14;lo=a.lo*d//a.S;hi=-((-a.hi*d)//a.S)
        def fmt(x):return ('-' if x<0 else '')+str(abs(x)//d)+'.'+str(abs(x)%d).zfill(14)
        return '['+fmt(lo)+','+fmt(hi)+']'
    def sign(a):return 1 if a.lo>0 else -1 if a.hi<0 else 0


def algebraic(n):
    j,coeff,den,bcoeff=DATA[n]
    lo=Fraction(j,10**6);hi=lo+Fraction(1,10**6)
    def frac(q):return Fraction(int(q.numerator),int(q.denominator))
    def val(c,t):
        v=0
        for w in c:v=v*t+w
        return v
    assert val(coeff,lo)*val(coeff,hi)<0
    # The derivative has one strict sign throughout the initial bracket.
    deriv=[c*(len(coeff)-1-i) for i,c in enumerate(coeff[:-1])]
    initial=Interval(Interval(lo).lo,Interval(hi).hi)
    assert val(deriv,initial).sign()!=0
    low_sign=val(coeff,lo)>0
    for _ in range(270):
        t=(lo+hi)/2;v=val(coeff,t);assert v!=0
        if (v>0)==low_sign:lo=t
        else:hi=t
    root=Interval(Interval(lo).lo,Interval(hi).hi)
    mod=[QQ(x,coeff[0]) for x in coeff]
    def el(x):return ANP([QQ.convert(x)],mod,QQ)
    A=ANP([QQ.one,QQ.zero],mod,QQ)
    B=ANP([QQ(x,den) for x in bcoeff],mod,QQ)
    f=[el(3)*A,A+el(2)*B,el(1)+el(2)*B,el(3)]
    mult=[el(comb(3,i)*comb(n-3,3-i)) for i in range(4)]
    F=sum((c*x*x for c,x in zip(mult,f)),el(0));Q=sum((c*x**4 for c,x in zip(mult,f)),el(0))
    C=Q/F**2
    for d in ([3,1,0,0],[0,2,2,0]):
        assert F*sum((c*x**3*el(v) for c,x,v in zip(mult,f,d)),el(0))==Q*sum((c*x*el(v) for c,x,v in zip(mult,f,d)),el(0))
    def interval(x):return val([frac(c) for c in x.to_list()],root)
    assert interval(F).sign()==1
    print('n',n,'degree',len(coeff)-1,'a',root,'b',interval(B),'C',interval(C),flush=True)
    return el,A,B,C,interval

class System:
    def __init__(self,n):
        self.n=n;E=self.E=list(combinations(range(n),2));Z=self.Z=list(combinations_with_replacement(E,2))
        self.base=[((0,1),(0,2)),((0,1),(2,3)),((0,1),(0,1))]
        def trans(a,b):
            p=list(range(n));p[a],p[b]=p[b],p[a];return p
        self.trans=trans
        p=list(range(n));p[:4]=[2,3,0,1]
        gens=[ [trans(1,2)]+[trans(i,i+1) for i in range(3,n-1)],
               [trans(0,1),trans(2,3),p]+[trans(i,i+1) for i in range(4,n-1)],
               [trans(0,1)]+[trans(i,i+1) for i in range(2,n-1)] ]
        self.parts=[self.orbits(g) for g in gens]
        self.norms={z:self.normalize(z) for z in Z}
        self.ren={};self.reps=[]
        for k,(_,groups) in enumerate(self.parts):
            for i,g in enumerate(groups):
                z,w=self.base[k],g[0];u=(k,i);v=self.code(w,z)
                if u not in self.ren:
                    assert v not in self.ren
                    self.ren[u]=self.ren[v]=len(self.reps);self.reps.append((z,w))
                else:assert self.ren[u]==self.ren[v]
        assert len(self.ren)==sum(len(p[1]) for p in self.parts)
        self.rows=[' '.join(''.join(map(str,e)) for e in (*z,*w)) for z,w in self.reps]
        self.no=len(self.reps)
        self.rowcache={}
    @staticmethod
    def perm_z(z,p):return tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in z))
    @staticmethod
    def kind(z):return 2 if z[0]==z[1] else 0 if len(set(z[0])&set(z[1]))==1 else 1
    def orbits(self,gens):
        lookup={};groups=[]
        for z in self.Z:
            if z in lookup:continue
            j=len(groups);g=[z];lookup[z]=j
            for u in g:
                for p in gens:
                    v=self.perm_z(u,p)
                    if v not in lookup:lookup[v]=j;g.append(v)
                    else:assert lookup[v]==j
            groups.append(g)
        assert len(lookup)==len(self.Z)
        return lookup,groups
    def normalize(self,z):
        kind=self.kind(z);e,f=z
        if kind==0:
            c=next(iter(set(e)&set(f)));fixed=[c]+sorted((set(e)|set(f))-{c})
        elif kind==1:fixed=list(e)+list(f)
        else:fixed=list(e)
        order=fixed+[a for a in range(self.n) if a not in fixed];p=[0]*self.n
        for i,v in enumerate(order):p[v]=i
        assert self.perm_z(z,p)==self.base[kind]
        return kind,p
    def code(self,z,w):
        k,p=self.norms[z];return k,self.parts[k][0][self.perm_z(w,p)]
    def idx(self,z,w):return self.ren[self.code(z,w)]
    def row(self,z):
        if z not in self.rowcache:self.rowcache[z]=[self.idx(z,w) for w in self.Z]
        return self.rowcache[z]
    @staticmethod
    def pair(e,f):return tuple(sorted((e,f)))
    def H(self,*edges):
        u=len(set().union(*map(set,edges)));return comb(self.n-u,3-u) if u<=3 else 0
    def coeff_eqs(self):
        seen={};out=[];N=self.n-2
        for z,w in self.reps:
            edges=(*z,*w);row=[0]*self.no;cc=0
            # Distinct ordered pairings, each monomial itself in sorted order.
            for e,f,g,h in set(permutations(edges)):
                if e>f or g>h:continue
                row[self.idx((e,f),(g,h))]+=1
                cc+=(N if e==f else 2*self.H(e,f))*(N if g==h else 2*self.H(g,h))
            q=factorial(4)*self.H(*edges)
            for cnt in Counter(edges).values():q//=factorial(cnt)
            key=tuple(row)
            if key in seen:assert seen[key]==(cc,q)
            else:out.append((row,cc,q));seen[key]=(cc,q)
        return out
    def kernel_eqs(self,el,A,B):
        x=[A,B,el(1)];M=[x[sum(v<3 for v in e)]*x[sum(v<3 for v in f)] for e,f in self.Z]
        _,groups=self.orbits([self.trans(0,1),self.trans(1,2)]+[self.trans(i,i+1) for i in range(3,self.n-1)])
        out=[]
        for g in groups:
            row=[el(0)]*self.no
            for j,m in zip(self.row(g[0]),M):row[j]=row[j]+m
            out.append(row)
        return out
    def restricted_counts(self,k):
        lookup,groups=self.parts[k];m=len(groups);out=[]
        for i,g in enumerate(groups):
            row=[[0]*self.no for _ in range(m)]
            for w,j in zip(self.Z,self.row(g[0])):row[lookup[w]][j]+=len(g)
            out.append(row)
        assert all(out[i][j]==out[j][i] for i in range(m) for j in range(m))
        return out
    def projected(self,k,B,a,b):
        """Orbit-averaged candidate vector in indicator basis."""
        x=[a,b,Interval(1)];_,groups=self.parts[k];B=set(B)
        return [sum(x[sum(v in B for v in e)]*x[sum(v in B for v in f)] for e,f in g)/len(g) for g in groups]

def echelon(rows,rhs,el):
    M=[r[:]+[y] for r,y in zip(rows,rhs)];m=len(M);n=len(M[0])-1;piv=[];i=0
    for j in range(n):
        k=next((k for k in range(i,m) if M[k][j]),None)
        if k is None:continue
        M[i],M[k]=M[k],M[i];p=M[i][j];M[i]=[el(0)]*j+[v/p for v in M[i][j:]]
        for k in range(i+1,m):
            if M[k][j]:
                q=M[k][j];M[k][j]=el(0)
                for t in range(j+1,n+1):M[k][t]-=q*M[i][t]
        piv.append(j);i+=1
        if i==m:break
    assert all(not any(row) for row in M[i:]),'inconsistent Gram equations'
    return M[:i],piv

def interval_pd(K):
    K=[r[:] for r in K];m=len(K)
    for i in range(m):
        p=K[i][i];assert p.sign()==1,('not positive pivot',i,p)
        for j in range(i+1,m):
            for k in range(j,m):
                K[j][k]=K[j][k]-K[j][i]*K[i][k]/p;K[k][j]=K[j][k]
    return m

def interval_nonsingular(M):
    M=[r[:] for r in M];m=len(M)
    for i in range(m):
        j=next((j for j in range(i,m) if M[j][i].sign()),None)
        assert j is not None,('rank pivot failure',i)
        M[i],M[j]=M[j],M[i];p=M[i][i]
        for j in range(i+1,m):
            q=M[j][i]/p
            for k in range(i+1,m):M[j][k]=M[j][k]-q*M[i][k]
    return m

def certify(n):
    el,A,B,C,interval=algebraic(n);sys0=System(n);co=sys0.coeff_eqs();ker=sys0.kernel_eqs(el,A,B)
    rows=[[el(v) for v in row] for row,_,_ in co]+ker;rhs=[el(cc)*C-el(q) for _,cc,q in co]+[el(0)]*len(ker)
    M,piv=echelon(rows,rhs,el);free=[j for j in range(sys0.no) if j not in piv]
    assert len(free)==6;print('Gram rank',len(piv),'free columns',free,flush=True)
    fr=FREE[n]
    assert len(fr)==len(free);x=[el(0)]*sys0.no
    for i,q in zip(free,fr):x[i]=el(QQ(q,10**6))
    for row,j in reversed(list(zip(M,piv))):x[j]=row[-1]-sum((row[t]*x[t] for t in range(j+1,len(x))),el(0))
    assert all(sum((u*v for u,v in zip(row,x)),el(0))==y for row,y in zip(rows,rhs)), 'Gram or kernel identity failed'
    iv=[interval(y) for y in x];a,b=interval(A),interval(B)
    checks=[]
    for k,(_,groups) in enumerate(sys0.parts):
        m=len(groups);raw=sys0.restricted_counts(k)
        K=[[sum((c*v for c,v in zip(raw[i][j],iv) if c),Interval(0)) for j in range(m)] for i in range(m)]
        I,bs=KERNEL[n][k]
        assert len(set(I))==len(I)==len(bs)
        J=[i for i in range(m) if i not in I]
        V=[sys0.projected(k,B0,a,b) for B0 in bs]
        rank=interval_nonsingular([[V[j][i] if isinstance(V[j][i],Interval) else Interval(V[j][i]) for j in range(len(I))] for i in I])
        dim=interval_pd([[K[i][j] for j in J] for i in J]);assert rank+dim==m
        checks.append((m,rank,dim));print('stabilizer',k,'dimension',m,'independent kernel',rank,'positive pivots',dim,'PASS',flush=True)
    print('n',n,'C',interval(C),'all',len(co),'coefficient and',len(ker),'kernel representative equations PASS',checks,flush=True)

if __name__=='__main__':
    for n in (list(map(int,sys.argv[1:])) or range(7,13)):certify(n)
