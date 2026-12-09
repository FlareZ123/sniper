import sympy as s
from fractions import Fraction
k,l,th=s.symbols('k l th',real=True)

def jets(K,L,p,q,r,t):
    K,L,p,q,r,t=map(s.Rational,(K,L,p,q,r,t))
    P=[(p,K*(1-p)),(-q,K*(1-q)),(r,-L*(1-r)),(-t,-L*(1-t))]
    # sign conventions consistent with the paper
    z=s.Matrix([k,l,th]); base={k:K,l:L,th:0}
    X=lambda a:a[0]*s.cos(th)+a[1]*s.sin(th)
    Y=lambda a:-a[0]*s.sin(th)+a[1]*s.cos(th)
    u=Y(P[0])+k*X(P[0]); v=Y(P[1])-k*X(P[1]); w=-Y(P[2])+l*X(P[2]); x=-Y(P[3])-l*X(P[3]); H=(u+v+w+x)/2; D=l*(u-v)-k*(w-x)
    for i,func in enumerate([lambda a:a[1]+K*a[0],lambda a:a[1]-K*a[0],lambda a:-a[1]+L*a[0],lambda a:-a[1]-L*a[0]]):
        assert all(func(P[i])>func(P[j]) for j in range(4) if j!=i)
    def run(f):
        g=s.Matrix([s.diff(f,a).subs(base).simplify() for a in z]); d=s.Matrix([s.diff(D,a).subs(base).simplify() for a in z]); mu=s.simplify((g.dot(d))/(d.dot(d))); print('gD',list(d),'gF',list(g),'mu',mu); assert g==mu*d
        Hf=s.hessian(f,z).subs(base).applyfunc(s.simplify); Hd=s.hessian(D,z).subs(base).applyfunc(s.simplify)
        T=s.Matrix.hstack(*d.T.nullspace()); A=(T.T*(Hf-mu*Hd)*T).applyfunc(s.simplify); print('tangent basis',T,'matrix',A,'det',A.det()); assert A[0,0]>0 and A.det()>0
        return Hf,Hd
    return P,run,H,D
P,run,H,D=jets('1/2',1,'1/2','1/2','31/56','11/24'); run(H**2/(k+l));
P,run,H,D=jets('3/4','5/12','7/10','7/10','21/26','21/26'); run(2*H*(s.sqrt(1+k*k)+s.sqrt(1+l*l))/(k+l))
