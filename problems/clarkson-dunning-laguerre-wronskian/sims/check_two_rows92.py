"""Independent exact regression for two-row Laguerre theorem (SymPy)."""
import sympy as S
from time import perf_counter
x,a=S.symbols('x a')
def laguerres(n):
    p=[S.Integer(1),x-a-1]
    for i in range(1,n): p.append(S.expand((x-2*i-a-1)*p[-1]-i*(i+a)*p[-2]))
    return p
def tail(s,d):
    if d==0:return S.Integer(1)
    t=[S.Integer(1),x-2*s-a-3]
    for k in range(1,d):
        n=s+k+1;t.append(S.expand((x-2*n-a-1)*t[-1]-n*(n+a)*t[-2]))
    return t[d]
def formulas(r,s):
    E={1:1}
    E.update({j:4*(j-1) for j in range(2,s+1)})
    E.update({j:j-2 for j in range(s+1,r+1)})
    C=S.Rational((-1)**s* S.prod(j**j for j in range(1,r+1))*S.prod(j**(3*j) for j in range(1,s+1)),(r-s)**(r+s))
    return C,S.prod((a+j)**v for j,v in E.items())
def real_counts(r,s,v):
    cells=[(i,c,S.Integer(i-c-2)) for i,n in [(1,r-1),(2,s)] for c in range(1,n+1)]
    pos=sum((-1)**(i+1) for i,c,t in cells if t<v)-sum(i%2==0 for i,c,t in cells if t==v)
    neg=sum((-1)**(c+1) for i,c,t in cells if t>v)-sum(c%2==0 for i,c,t in cells if t==v)
    origin=max((i*c for i,c,t in cells if t==v),default=0)
    return pos,neg,origin
def main():
    start=perf_counter();p=laguerres(11);nr=nd=nt=0
    for r in range(2,12):
        for s in range(1,r):
            W=S.expand((S.diff(p[r],x)*p[s]-p[r]*S.diff(p[s],x))/(r-s))
            assert S.Poly(W,x).LC()==1
            assert S.expand(x*S.diff(W,x)+(a+1-x)*W+p[r]*p[s])==0
            T=tail(s,r-s-1);R=S.Poly(S.resultant(p[s],T,x),a)
            degree=s*(r-s-1)//2
            assert R.degree()==degree
            intervals=R.intervals()
            assert sum(m for _,m in intervals)==degree
            assert not degree or R.count_roots(-S.oo,-s)==0
            if r==s+2: assert R.gcd(R.diff()).degree()==0
            nr+=1
            C,orig=formulas(r,s)
            if r<=7:
                D=S.discriminant(W,x)
                assert S.expand(D-C*orig*R.as_expr()**2)==0,(r,s)
                nd+=1
            if r<=10:
                for i in range(-2*r-2,7):
                    v=S.Rational(i,2)
                    pos,neg,org=real_counts(r,s,v)
                    Wv=S.Poly(W.subs(a,v),x)
                    assert min(m[0][0] for m in Wv.terms())==org,(r,s,v,org)
                    Wv=Wv.exquo(S.Poly(x**org,x)).sqf_part()
                    assert Wv.count_roots(0,S.oo)==pos,(r,s,v,pos, Wv.count_roots(0,S.oo))
                    assert Wv.count_roots(-S.oo,0)==neg,(r,s,v,neg,Wv.count_roots(-S.oo,0))
                    nt+=1
        print('r=',r,'passed so far',nr,nd,nt,'seconds',round(perf_counter()-start,2),flush=True)
    print('PASS',nr,'real-rooted residual resultants;',nd,'symbolic discriminant identities;',nt,'exact real-root census instances; elapsed',round(perf_counter()-start,2),'s')
if __name__=='__main__':main()
