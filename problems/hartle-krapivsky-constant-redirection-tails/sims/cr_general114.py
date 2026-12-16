import mpmath as mp
from fractions import Fraction as F
mp.mp.dps=45

def recurrence(beta,K):
    beta=F(beta); q=beta/(1+beta); n={}
    for k in range(2,K+1):
        for l in reversed(range(k)):
            n[k,l]=(q*((k,l)==(2,1))+(l-1)*n.get((k-1,l-1),0)+beta*(l+1)*n.get((k,l+1),0))/(1+(1+beta)*l)
    return n

def integral(beta,k,y):
    b=mp.mpf(beta); y=mp.mpf(y); A=(1+b)/2; X=A*A/b; q=b/(1+b)
    def oscill(w):
        if w==0:return mp.mpf(0)
        x=X+w*w/b; phi=mp.atan2(w,A-x*y)
        return 2*w/b*x**(-k)*mp.exp(-(mp.pi-phi)/w)/(-mp.expm1(-mp.pi/w))
    val=mp.quad(oscill,[0,mp.mpf('.1'),1,10,mp.inf])
    if y>b/A:
        xstar=(2*A*y-b)/y**2
        def hyp(x):
            if x<=xstar:return mp.mpf(0)
            if x>=X:return X**(-k)*mp.exp(-1/(X*y-A))
            s=mp.sqrt(A*A-b*x); B=x*y-A
            return x**(-k)*mp.exp(mp.log(x*y*y*(x-xstar)/(B+s)**2)/(2*s))
        val+=mp.quad(hyp,[xstar,(xstar+X)/2,X])
    return q*val

if __name__=='__main__':
    err=mp.mpf(0);count=0
    for b in ['0.5','1','2']:
        n=recurrence(b,8)
        for k in range(2,9):
            for ys in ['0','.5','1','1.5']:
                y=F(ys); v=sum(n[k,l]*y**l for l in range(k)); exact=mp.mpf(v.numerator)/v.denominator
                got=integral(b,k,ys);err=max(err,abs(got-exact));count+=1
    print(count,'independent exact rational comparisons; max absolute error',mp.nstr(err,10))
    assert err<mp.mpf('1e-36')
