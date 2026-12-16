import mpmath as mp
mp.mp.dps = 85
p=mp.mpf(2)/3
q=1/p
# Shift-one naturally normalized Hankel. At rho=0,
# L_n=(1+z p^n)^(n-1). Only a finite numerical diagnostic.
def block(N,z):
    L=[(1+z*p**n)**(n-1) for n in range(1,2*N)]
    return mp.matrix([[p**((i-j)**2)*L[i+j] for j in range(N)] for i in range(N)])
def schur(N,z,ret=False):
    B=block(N,z)
    D=B[1:,1:]; b=B[1:,0]
    v=mp.cholesky_solve(D,b)
    s=B[0,0]-mp.fdot(b,v)
    if ret:
        return s,mp.matrix([1]+[-x for x in v])
    return s
N=55
root=mp.findroot(lambda z:schur(N,z),(mp.mpf('52.15'),mp.mpf('52.16')),tol=mp.mpf('1e-70'))
s,u=schur(N,root,True)
c=u[30]/(-p)**30
C=mp.qp(p**2,p**2)
A=C**3/(1-p**2)*c**2
print('finite N=55 root:',mp.nstr(root,60),flush=True)
print('c approx:',mp.nstr(c,25),'C:',mp.nstr(C,25),'Schur constant:',mp.nstr(A,25),flush=True)
print('N, schur residual / predicted asymptotic, smallest root shift / predicted',flush=True)
d=mp.diff(lambda z:schur(N,z),root)
for n in (10,15,20,25,30,35,40):
    res=schur(n,root)
    rn=mp.findroot(lambda z:schur(n,z),(root,root+res/(-d)*mp.mpf('1.01')),tol=mp.mpf('1e-60'))
    print(n,mp.nstr(res/(A*p**(2*n)),15),mp.nstr((rn-root)*(-d)/(A*p**(2*n)),15),flush=True)
