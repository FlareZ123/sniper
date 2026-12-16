import mpmath as mp
from fractions import Fraction as Q
mp.mp.dps=70

def S(a,b,x,N=30):
    p=mp.mpf(1);c=mp.mpf(1);s=c;d=mp.mpf(0);dd=mp.mpf(0)
    for j in range(1,N+1):
        if j>=2:p*=a if j%2==0 else b
        c*=-x/p;s+=c;d+=j*c/x;dd+=j*(j-1)*c/x**2
    return s,d,dd

def boundary(a):
    a=mp.mpf(a)
    beta0=8/(a*(4-a))
    b,x=mp.findroot(lambda b,x:S(a,b,x)[:2],(max(a,beta0),2.1))
    return b,x,beta0
for aa in ['3.2337','3.234','3.235','3.236','3.25','3.3','3.5','3.75','3.9','3.99']:
    b,x,b0=boundary(aa)
    print(aa,'beta=',mp.nstr(b,30),'x=',mp.nstr(x,20),'beta-beta0=',mp.nstr(b-b0,16))

def section(a,b,x,N):
    p=term=s=Q(1)
    for j in range(1,N+1):
        if j>=2:p*=a if j%2==0 else b
        term*=-x/p;s+=term
    return s

for a,b,x in [('3.235','3.236','2.3'),('3.235','3.236','2.318'),('3.235','3.236','2.320'),('3.234','3.2341','2.32'),('3.3','3.464','2.3')]:
    print('certificate',a,b,x,'S6=',float(section(Q(a),Q(b),Q(x),6)))
