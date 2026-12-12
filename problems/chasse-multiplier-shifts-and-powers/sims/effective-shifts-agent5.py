"""Exact companion tests for Chasse Questions 56--59 (SymPy)."""
import sympy as S
from math import comb, factorial
x,n,t,a=S.symbols('x n t a', real=True)

def B(p,z=0):
    p=S.Poly(p,t)
    if p.is_zero: return S.Integer(0)
    p=p.monic()
    return S.expand(sum(sum((-1)**(j-i)*comb(j,i)*p.eval(z+i)
                             for i in range(j+1))*x**j/factorial(j)
                        for j in range(p.degree()+1)))

def hermite_constraints(P):
    U=S.Poly(P,x).monic(); d=U.degree()
    if d<=0: return []
    b=U.all_coeffs()[1:]
    s=[S.Integer(d)]
    for k in range(1,2*d-1):
        if k<=d: v=sum(b[j-1]*s[k-j] for j in range(1,k))+k*b[k-1]
        else: v=sum(b[j-1]*s[k-j] for j in range(1,d+1))
        s.append(S.expand(-v))
    H=S.Matrix(d,d,lambda i,j:s[i+j])
    E=(-H).charpoly().all_coeffs()[1:]
    return [S.expand(z) for z in b+E]

def threshold(p):
    fs=hermite_constraints(B(p,n))
    R=[]
    for f in fs:
        f=S.Poly(f,n); assert f.LC()>0
        if f.degree()>0: R.append(1+max(abs(v/f.LC()) for v in f.all_coeffs()[1:]))
    hi=int(S.ceiling(2+max([0]+R))); lo=-1
    def good(k): return all(f.subs(n,k)>=0 for f in fs)
    assert good(hi)
    while hi-lo>1:
        k=(hi+lo)//2
        if good(k): hi=k
        else: lo=k
    assert good(hi) and (hi==0 or not good(hi-1))
    return hi

def main():
    F=B((t-a)**2); assert S.expand(F-(x*x+(1-2*a)*x+a*a))==0
    assert S.discriminant(F,x)==1-4*a
    for d in (2,4,6,8,10):
        P=B((t-a)**d); D=S.Poly(S.discriminant(P,x),a)
        roots=D.intervals(inf=0,sup=S.Rational(293,1000),eps=S.Rational(1,10**9))
        assert len(roots)==1 and roots[0][1]==1 and D.eval(0)>0 and D.eval(S.Rational(293,1000))<0
        print(d,roots,flush=True)
    for p,want in [(t*t+1,1),(t*t+100,100),(t*t-100,10),(t,0),(t-5,5),(t*t+S.Rational(1,4),0),(t*t+S.Rational(1,4)+S.Rational(1,100),1)]:
        got=threshold(p); assert got==want,(p,got,want)
        print('shift',p,got,flush=True)
    for p in (t**3+2*t+10,t**3-3*t+2,t**4+4*t*t+20):
        got=threshold(p); print('shift',p,got,flush=True)
    p=t**2+1; q=S.expand(p*p-p.subs(t,t+1)*p.subs(t,t-1)); print('Turan',q,threshold(q),flush=True)
if __name__=='__main__': main()
