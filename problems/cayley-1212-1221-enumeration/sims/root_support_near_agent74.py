#!/usr/bin/env python3
"""Exact two-defect-piece moments and one-support-defect transfer.
Requires SymPy. All calculations rational; no numerical fitting.
"""
from itertools import permutations, product
from fractions import Fraction as Q
from math import factorial, prod
import sympy as s
v,t=s.symbols('v t')

def rising(x,k):return prod(range(x,x+k))
def moment(N,r,s,p,q):
    if r>s:return moment(N,s,r,q,p)
    assert r<s
    return Q(rising(r,p)*rising(s+p,q),rising(N+1,p+q))

def M():
    out={(i,j):{} for i,j in product(range(2),repeat=2)}; counts={}
    for middle in [(4,5),(5,4)]:
        w=(0,1,4,0,2)+middle+(1,3,5,2,3);N=6
        f=[w.index(a) for a in range(N)];l=[len(w)-1-w[::-1].index(a) for a in range(N)]
        active=[{a for a in range(N) if f[a]<=j<l[a]} for j in range(len(w)-1)]
        private=[next(j for j,A in enumerate(active) if A&set(range(4))=={a}) for a in range(4)]
        for rank in permutations(range(1,N+1)):
            if not (rank[4]<rank[1] and rank[5]<rank[2]):continue
            e=sum(any(rank[a]<rank[b] and f[a]<j<l[a] for a in range(N)) for j,b in enumerate(w))
            for g,h in product(range(f[4],l[4]),range(f[5],l[5])):
                ms=[(1,g),(2,h)]
                if any(sum(f[a]<j<l[a] and b==c for j,b in enumerate(w))+sum(b==c and a in active[j] for b,j in ms)>1 for a,c in product(range(N),repeat=2) if rank[a]<rank[c]):continue
                if any(max((a for a in active[j] if rank[a]<rank[b]),key=lambda a:l[a],default=-1)!=a0 for (b,j),a0 in zip(ms,(4,5))):continue
                q=[sum(j==h for b,j in ms) for h in range(len(w)-1)]
                ways=prod(factorial(z) for z in q)*prod(1+q[j] for j in private)
                counts[e]=counts.get(e,0)+ways
                for i,j in out:
                    out[i,j][e]=out[i,j].get(e,Q(0))+Q(ways,factorial(N))*moment(N,rank[0],rank[3],2*i,2*j)
    assert counts=={4:360,5:1128,6:1036,7:360}
    return s.Matrix(2,2,lambda i,j:sum(s.Rational(c.numerator,c.denominator)*t**e for e,c in out[i,j].items()))

def L():
    def integ(i,j):
        p,q=2*i,2*j
        return t*(6/s.Integer(p+2)+3*t/s.Integer(p+1))/(p+q+3)+t*(6/s.Integer(q+2)+3*t/s.Integer(q+1))/(p+q+3)
    return s.Matrix(2,2,integ)

def main():
    Mmat=M();Lmat=L()
    assert Mmat==Mmat.T and Lmat==Lmat.T
    print('M(t)=',Mmat.applyfunc(s.factor));print('L(t)=',Lmat.applyfunc(s.factor))
    for T in [1,2]:
        C=s.Integer(T)**2;A=s.Integer(T)**2;B=s.Rational(3*T,2)-T**2
        K=C*s.Matrix([[A+B/3,A/3+B/5],[B,B/3]])
        R=(s.eye(2)-v*K).inv()*s.Matrix([1,0])
        S=s.factor((v*R.T*Lmat.subs(t,T)*R+v*v*R.T*Mmat.subs(t,T)*R)[0])
        target=(v*(56*v**3+7500*v**2+247905*v+226800)/(28*(v*v+60*v-45)**2) if T==1 else 20*v*(2044*v**3+36825*v**2+146160*v+8505)/(7*(64*v*v+600*v-45)**2))
        assert s.cancel(S-target)==0
        if T==1:
            vals=[s.Integer(4),s.Rational(2707,180),s.Rational(31471,945),s.Rational(590659,9450)]
            ser=s.series(S,v,0,5).removeO().expand()
            assert [ser.coeff(v,i) for i in range(1,5)]==vals
        print('t',T,'near series=',S,'series',s.series(S,v,0,7))
    print('PASS exact moments and connected q<=4')
if __name__=='__main__':main()
