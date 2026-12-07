#!/usr/bin/env python3
"""Independent exact A44 grid8 replay in coordinates (s,x1,x2,y1,...,y5).
Stdlib only; no imports from the author checker.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import prod
from pathlib import Path
import random,json
D=8
Z=(0,)*D
class Poly(dict):
    def __init__(self,a=0):
        if isinstance(a,dict): super().__init__((k,Q(v)) for k,v in a.items() if v)
        else: super().__init__({Z:Q(a)} if a else {})
    def __add__(self,b):
        b=b if isinstance(b,Poly) else Poly(b)
        c=defaultdict(Q,self)
        for k,v in b.items(): c[k]+=v
        return Poly(c)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.items()})
    def __sub__(self,b): return self+-b
    def __rsub__(self,b): return -self+b
    def __mul__(self,b):
        b=b if isinstance(b,Poly) else Poly(b)
        c=defaultdict(Q)
        for k,v in self.items():
            for l,w in b.items(): c[tuple(i+j for i,j in zip(k,l))]+=v*w
        return Poly(c)
    __rmul__=__mul__
    def __pow__(self,n):
        if n==0:return Poly(1)
        if n==1:return self
        a=self**(n//2)
        return a*a*(self if n%2 else 1)
    def diff(self,i):
        c={}
        for k,v in self.items():
            if k[i]:
                j=list(k);j[i]-=1;c[tuple(j)]=k[i]*v
        return Poly(c)
    def direction(self,w):return sum((a*self.diff(i) for i,a in enumerate(w) if a),Poly())
    def laplace(self,K):
        return sum((K[i][j]*self.diff(i).diff(j) for i in range(D) for j in range(D) if K[i][j]),Poly())
    def eval(self,w):return sum(v*prod(a**j for a,j in zip(w,k)) for k,v in self.items())
def variable(i):return Poly({tuple(int(i==j) for j in range(D)):1})
def symmetric3(xs):return sum((a*b*c for a,b,c in combinations(xs,3)),Poly())
def squarepenalty(xs):return sum(((a*b*c)**2 for a,b,c in combinations(xs,3)),Poly())
def main():
    z=[variable(i) for i in range(D)]
    s=z[0];xs=z[1:3]+[s-sum(z[1:3])];ys=z[3:]+[s-sum(z[3:])]
    S=s*s;U=sum(x*x for x in xs);V=sum(y*y for y in ys);R=U+V
    F=S*(2*U-S)*(2*V-S);G=s**3*symmetric3(xs);H=s**3*symmetric3(ys);B=squarepenalty(xs)+squarepenalty(ys)
    directions=[tuple([1]+[int(i==k) for k in range(2)]+[int(j==k) for k in range(5)]) for i in range(3) for j in range(6)]
    def q4(f):
        out=Poly()
        for i in range(D):
            for j in range(i,D):
                a=sum(f.diff(i).diff(j).eval(w) for w in directions)
                out+=12*(1 if i==j else 2)*a*z[i]*z[j]
        return out
    def literal_q4(f):
        ans=Poly()
        for w in directions:
            h=f
            for _ in range(4):h=h.direction(w)
            ans+=h
        return ans
    for f,expected in [(F,12*(72*R-148*S)),(G,72*(S-U)),(H,144*(S-V)),(B,Poly()),(R**3,12*(432*R+288*U+144*V+96*S))]:
        assert q4(f)==expected==literal_q4(f)
    eps=Q(1,4320); M=1000*8640000**6
    P=F+Q(73,6)*G+Q(73,12)*H+eps*R**3+M*B
    c=[Q(1)]+[Q(1,3)]*2+[Q(1,6)]*5
    L0=[[2*a*b for b in c] for a in c]
    Lx=[[Q(int(i==j))-Q(1,3) if 1<=i<3 and 1<=j<3 else Q(0) for j in range(D)] for i in range(D)]
    Ly=[[Q(int(i==j))-Q(1,6) if i>=3 and j>=3 else Q(0) for j in range(D)] for i in range(D)]
    Ks=[L0,Lx,Ly];L=[[sum(K[i][j] for K in Ks) for j in range(D)] for i in range(D)]
    A=[[t.get(tuple(int(j==i) for j in range(D)),0) for i in range(D)] for t in xs+ys]
    gram=[[sum(a[i]*a[j] for a in A) for j in range(D)] for i in range(D)]
    assert all(sum(gram[i][k]*L[k][j] for k in range(D))==int(i==j) for i in range(D) for j in range(D))
    eta=Q(1,1+360*(8000+21*M))
    def strict(f):return q4(f)+eta*f.laplace(L).laplace(L)
    rs=[S*Q(1,2),U-S*Q(1,3),V-S*Q(1,6)]
    assert sum(rs)==R
    dims=[1,2,5]
    for i,r in enumerate(rs):
        for j,K in enumerate(Ks):
            assert (r**3).laplace(K)==(6*(dims[i]+4)*r**2 if i==j else Poly())
    print('block trace table q4, Lap^2:')
    expected_traces=[
        [(-5376,256),(3456,768),(8640,640)],
        [(192,Q(256,3)),(-288,-64),(0,0)],
        [(480,Q(-320,3)),(0,0),(-1440,-320)],
        [(20736,5760),(34560,11520),(69120,28800)],
        [(0,Q(896,27)),(0,Q(832,27)),(0,Q(18880,27))],
        [(3240,720),(0,0),(0,0)],
        [(0,0),(6912,2304),(0,0)],
        [(0,0),(0,0),(16200,15120)]]
    for (name,f),expected in zip([('F',F),('G',G),('H',H),('R3',R**3),('B',B)]+[(f'r{i}3',r**3) for i,r in enumerate(rs)],expected_traces):
        qf=q4(f);lf=f.laplace(L).laplace(L)
        tr=[(qf.laplace(K).get(Z,0),lf.laplace(K).get(Z,0)) for K in Ks]
        assert tr==expected
        print(name,tr)
    qp=strict(P)
    corr=[]
    for r,K in zip(rs,Ks):
        n=-qp.laplace(K).get(Z,0);d=strict(r**3).laplace(K).get(Z,0)
        assert n>0 and d>0
        corr.append(n/d)
    Pstar=P+sum(a*r**3 for a,r in zip(corr,rs))
    assert strict(Pstar)==Poly()
    assert literal_q4(Pstar)+eta*Pstar.laplace(L).laplace(L)==Poly()
    print('PASS five Hessian identities; exact metric inverse; positive corrections; exact annihilation')
    p=101
    assert all(p%d for d in range(2,11))
    cols=[Pstar.diff(i).diff(j) for i in range(D) for j in range(i,D)]
    exps=sorted(set().union(*cols))
    def mod(q):
        q=Q(q);assert q.denominator%p!=0
        return q.numerator*pow(q.denominator,-1,p)%p
    def choose_minor(rows):
        T=[row[:] for row in rows];ids=list(range(len(T)));pv=[];iv=[]
        for j in range(36):
            k=next(k for k in range(j,len(T)) if T[k][j])
            T[j],T[k]=T[k],T[j];ids[j],ids[k]=ids[k],ids[j]
            v=T[j][j];pv.append(v);inv=pow(v,-1,p);iv.append(inv)
            for k in range(j+1,len(T)):
                if T[k][j]:
                    a=T[k][j]*inv%p
                    for l in range(j,36):T[k][l]=(T[k][l]-a*T[j][l])%p
        return ids[:36],prod(pv)%p,iv
    rows=[[mod(c.get(e,0)) for c in cols] for e in exps]
    _,det,_=choose_minor(rows)
    assert det==97
    print('PASS coefficient rank 36; determinant',det,'mod',p)
    rng=random.Random(9744)
    points=[tuple(rng.randrange(-2,3) for _ in range(D)) for _ in range(72)]
    mcols=[[(e,mod(a)) for e,a in c.items()] for c in cols]
    def meval(c,w):return sum(a*prod(pow(v,k,p) for v,k in zip(w,e)) for e,a in c)%p
    E=[[meval(c,w) for c in mcols] for w in points]
    idx,det,iv=choose_minor(E)
    assert det==75
    assert [mod(a) for a in corr]==[21,58,82]
    E0=[E[i] for i in idx]
    augmented=[row[:]+[int(i==j) for j in range(36)] for i,row in enumerate(E0)]
    for i in range(36):
        a=pow(augmented[i][i],-1,p);augmented[i]=[(a*b)%p for b in augmented[i]]
        for k in range(36):
            if k!=i:
                a=augmented[k][i];augmented[k]=[(b-a*c)%p for b,c in zip(augmented[k],augmented[i])]
    assert all(augmented[i][j]==int(i==j) for i in range(36) for j in range(36))
    invmat=[row[36:] for row in augmented]
    assert all(sum(E0[i][k]*invmat[k][j] for k in range(36))%p==int(i==j) for i in range(36) for j in range(36))
    print('PASS evaluation determinant',det,'mod',p,'and inverse')
    return {'p':p,'pts':[points[i] for i in idx],'matrix':E0,'inverseT':list(map(list,zip(*invmat))),'pivot_inverses':iv,'determinant':det}
if __name__=='__main__':
    data=main()
    Path('grid8_evaluation97.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
