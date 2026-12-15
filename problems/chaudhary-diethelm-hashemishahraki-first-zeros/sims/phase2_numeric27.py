"""Independent parameter-derivative comparison using the defining Gamma series."""
import mpmath as mp
mp.mp.dps=90
for n in range(1,7):
    a=2*mp.pi*n
    D=mp.euler+mp.log(a)-mp.ci(a)
    c=1+(a/2)*mp.si(a)/D
    terms=[]
    for k in range(int(6*a+100)):
        m=2*k+3
        term=(-1)**k*mp.exp((m-1)*mp.log(a)-mp.loggamma(m))*(mp.log(a)-mp.digamma(m))
        terms.append((term,k*term))
    B=mp.fsum(x[0] for x in terms)
    A=mp.fsum(x[1] for x in terms)
    assert abs(B-D)<mp.mpf('1e-40')
    assert abs(-A/B-c)<mp.mpf('1e-40')
    print(n,mp.nstr(c,25),mp.nstr(D,20))
