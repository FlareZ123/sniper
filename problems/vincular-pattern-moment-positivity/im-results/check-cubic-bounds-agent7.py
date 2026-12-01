import itertools as I, math, collections, sympy as s
from fractions import Fraction as Q
from functools import lru_cache

def orders(v,T,cl):
    pre=[0]*v
    for i,j,k in T:
        if cl==2:j,k=k,j
        pre[j]|=1<<i;pre[k]|=1<<j
    @lru_cache(None)
    def f(mask):
        if mask==(1<<v)-1:return 1
        return sum(f(mask|1<<i) for i in range(v) if not(mask>>i&1) and pre[i]&mask==pre[i])
    return f(0)

def marked_check(cl):
    c=collections.defaultdict(Q)
    for r in range(3,10):
        triples=[(i,j,j+1) for j in range(1,r-1) for i in range(j)]
        for T in I.combinations(triples,3):
            if len(set(sum(T,())))!=r:continue
            e=len({t[1] for t in T});d=r-e
            c[e,d]+=Q(orders(r,T,cl),math.factorial(r))
    c={key:v for key,v in c.items() if v}
    common={(1,4):Q(1,20),(2,4):Q(19,72),(2,5):Q(5,36),(3,5):Q(2,9),(3,6):Q(5,72)}
    if cl==1:
        expected={**common,(2,2):Q(1,24),(3,2):Q(1,20),(2,3):Q(23,120),(3,3):Q(8,45),(3,4):Q(181,630)}
    else:
        expected={**common,(3,2):Q(1,120),(2,3):Q(1,8),(3,3):Q(73,720),(3,4):Q(619,2520)}
    assert c==expected
    n,x=s.symbols('n x')
    p=s.expand(sum(s.Rational(z)*s.prod(n-e-i for i in range(d))/math.factorial(d) for (e,d),z in c.items()))
    target=((n-3)*(35*n**5+42*n**4-409*n**3-480*n**2+716*n-480) if cl==1 else (n-4)*(n-3)*(35*n**4+182*n**3-311*n**2-926*n+1044))/362880
    assert s.expand(p-target)==0
    w=0;z=p
    for j in range(6,-1,-1):
        a=z.coeff(n,j);w+=a*x**j;z=s.expand(z-a*s.prod(n+i for i in range(1,j+1)))
    assert z==0
    w1=(x*x-6*x+6)/12
    w2=(5*x**4-68*x**3+(240 if cl==1 else 210)*x*x+(-240*x+120 if cl==1 else -240))/1440
    log3=(-9*x**4+280*x**3-798*x**2+420 if cl==1 else -9*x**4+294*x**3+147*x**2-5670*x+6300)/30240
    assert s.expand(w-w1*w2+w1**3/3-log3)==0
    assert [-p.subs(n,i)*math.factorial(i) for i in range(3)]==list(map(s.Rational, [Q(-1,252),Q(-1,315),Q(-17,1260)] if cl==1 else [Q(-29,840),Q(-1,2520),Q(1,2520)]))
    print('PASS marked table, density and boundary',cl)

m,N=s.symbols('m N',positive=True, integer=True)
d=N-m*m
M1,M2,M3=s.symbols('A B C')
b,bz,bp3,cz,c,D=s.symbols('b bz bp3 cz c D')
R=lambda n,k:s.prod(n+i for i in range(k))
T3=M3-18*(N+4-m)*M2+108*((N+2)*(N+3)-2*m*(N+2)+m*m)*M1-216*(R(N,3)-3*m*R(N,2)+3*m*m*N-m**3)
ZP3=(2*m+d)*M2+(N+2)*(N+3)*M1+2*M2
P3=(2*m+d/m)*M1+N*(N+1)
BT2=m*M2-4*(N+2)*M1-12*(N+2-m)*bz+36*(R(N-1,2)-2*(m-1)*(N-1)+(m-1)**2)*b
BT=bz-6*(N-m)*b
CT=cz-6*(N-m-1)*c
exact=[]
for cl in (1,2):
    marked_check(cl)
    if cl==1:
        TG=-8*ZP3+48*(N+3-m)*P3+120*(N+2)*M1-720*R(N,2)+1080*m*N-60*m*M1-360*m*m
        H=-9*M2+280*P3-798*M1+420*m
        BG=-8*bp3+120*(N-1)*b-60*(m-1)*b
        Bd=-210*BT2-42*BG-1512*BT-1008*CT-1440*b-1152*c-4896*D
        Bd=Bd.subs(cz,m*m*M1-(2*m-1)*bz).subs(c,-(m-1)*b).subs(D,m**3)
    else:
        TG=-8*ZP3+48*(N+3-m)*P3-30*M2+540*(N+2)*M1-600*m*M1-2160*R(N,2)+4680*m*N-2520*m*m
        H=-9*M2+294*P3+147*M1-5670*N+6300*m
        BG=-8*bp3-30*bz+360*(N-1)*b-420*(m-1)*b
        Bd=-210*BT2-42*BG+2268*BT+252*CT-12528*b-144*c+144*D
        Bd=Bd.subs(cz,-(m-1)*bz).subs(c,m*m-(2*m-1)*b).subs(D,-m**3)
    assert s.expand(Bd).coeff(bz)==s.expand(504*(5*N-m+5) if cl==1 else 252*(10*N-11*m+35))
    assert s.expand(Bd).coeff(bp3)==336
    Bd=s.expand(Bd.subs(bz,N*(N-1)/(m-1)*b).subs(bp3,(N-1)*N*(N+1)/(m-1)**2*b))
    bound=s.expand(35*T3+21*TG+12*H+Bd)
    assert bound.coeff(M3)==35
    exact.append([bound.coeff(Mj) for Mj in (M1,M2,M3,b)]+[bound.subs({M1:0,M2:0,M3:0,b:0})])
x,t=s.symbols('x t',nonnegative=True)
al=[(m+N/m)*(N+2*r)*(N+2*r+1)/(N+1) for r in range(3)]
for cl,l in enumerate(exact,1):
    a,b2,c3,bc,k=l
    c3=s.Rational(35,2);b2+=c3*al[2]
    der=s.factor(2*c3*al[1]+b2)
    aa=s.factor(a+b2*al[1]+c3*al[1]**2)
    vals=[('derivative',der),('coef A',aa),('value b=0',aa*al[0]+k),('value b=m',aa*al[0]+k+bc*m)]
    for name,val in vals:
        num,den=s.fraction(s.factor(val))
        factors=[2*m*(N+1),m**2*(N+1)**2,m**3*(N+1)**2,m**3*(N+1)**2*(m-1)**2]
        ratio=s.cancel(den/factors[[x[0] for x in vals].index(name)])
        assert ratio.is_Rational and ratio>0
        p=s.Poly(num.subs({N:m*m+t}).subs(m,x+6),x,t)
        assert all(co>=0 for co in p.coeffs()) and p.eval({x:0,t:0})>0,(cl,name)
        for mm,cut in [(2,26),(3,37),(4,43),(5,45)]:
            p=s.Poly(num.subs({m:mm,N:x+cut}),x)
            assert all(co>=0 for co in p.coeffs()) and p.eval(0)>0,(cl,name,mm)
        print('PASS',cl,name)
