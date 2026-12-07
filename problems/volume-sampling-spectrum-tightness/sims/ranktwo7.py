from fractions import Fraction as Q
from math import ceil
from itertools import combinations_with_replacement

def elementary(xs):
    e=[1]+[0]*len(xs)
    for x in xs:
        for j in range(len(xs),0,-1): e[j]+=x*e[j-1]
    return e
count=0
for n in range(3,10):
    for seq in combinations_with_replacement(range(1,10), n):
        x=seq[::-1];e=elementary(x)
        for k in range(2,n):
            assert 2*e[k+1] <= (x[0]+sum(x[k+1:]))*e[k]
            count+=1
print('spectral coefficient inequalities',count)
count=0
for n in range(3,121):
    for a in range(1,24):
        for b in range(1,a+1):
            a,b=Q(a),Q(b)
            L=Q(n-1)*2*(2*a-b)/(3*(3*a-b));m=ceil(L)
            N=[m,(n-m)//2,(n-m+1)//2];d=[b,(3*a+b)/4,(3*a+b)/4]
            assert min(N)>=Q(n,6)
            S0=2*(a+b)/n;D0=2*a*b/(n*(n-1))
            for i in range(3):
                for j in range(i,3):
                    if i==j and N[i]<2: continue
                    s=2*d[i]/(3*N[i])+2*d[j]/(3*N[j]); det=0 if i==j else a*b/(3*N[i]*N[j])
                    assert 4*S0-s>=0 and 6*D0+s*S0-4*det>=0 and 3*s*D0-2*S0*det>=0
                    count+=1
print('rank-two pair polynomial coefficient inequalities',count)
