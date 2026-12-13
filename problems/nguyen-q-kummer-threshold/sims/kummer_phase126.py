import mpmath as mp
mp.mp.dps=50

def H(a,b,t,N=100):
    p=a*a+b;u=(a+b)/p; r=mp.mpf(1)
    H=u-t+t*t; d=-1+2*t
    for n in range(3,N+1):
        r*=p/(a**n+b);v=(-1)**n*r*t**n
        H+=v;d+=n*v/t
        if abs(v)<mp.mpf('1e-45'):break
    return H,d

for b0 in ('0','0.001','.1','1','10','100','1000','10000','1000000'):
    b=mp.mpf(b0);lo=(3+mp.sqrt(9+8*b))/2;hi=(4+mp.sqrt(16+12*b))/2
    a,t=mp.findroot(lambda a,t:H(a,b,t),((lo+hi)/2,mp.mpf('.6')))
    print(b,mp.nstr(a,30),mp.nstr(t,16),'remainder',mp.nstr(a-mp.sqrt(3*b)-mp.mpf(14)/9,15))

def signratio(a,c,x):
    q=1/a;t=1/x
    S=term=mp.mpf(1)
    for n in range(1,100000):
        term*= (c-q**n)*t;S+=term
        if abs(term)<mp.mpf('1e-45'):break
    T=mp.qp(q,q,maxterms=100000)*mp.qp(q*x,q,maxterms=100000)*mp.qp(t,q,maxterms=100000)
    K=-mp.qp(c,q,maxterms=100000)*mp.qp(c*t,q,maxterms=100000)*t*S
    return T/K
for a0 in ['1.01','1.05','1.1','1.2','1.5','2','3']:
    a=mp.mpf(a0);c=(a+1)/2
    print('a,c',a,c)
    for k in range(2,12,2):
        x=a**(k+mp.mpf('.5'));r=signratio(a,c,x);print(k,mp.nstr(r,12),end='; ')
    print()
