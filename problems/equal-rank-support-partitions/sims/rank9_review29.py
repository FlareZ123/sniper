"""Independent exact arithmetic replay of Agent100's rank-nine certificate tables."""
from fractions import Fraction
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def P(N,j,v):
    w=(N-v)//2
    return sum((-1)**i*C(w,i)*C(N-1-w,j-i) for i in range(j+1))

certs=[
(21,192,[-15,132,14,-12,1],1920,192,[(20,120)]),
(22,135168,[-58752,87848,19600,-8468,581],1806336,0,[(16,168),(17,1824),(20,31512),(21,15744)]),
(23,384,[-531,260,170,-20,1],3456,0,[(20,120),(21,480),(22,1440)]),
(24,1792,[2200,3120,532,-120,7],22528,0,[(21,520),(22,1720),(23,9640)])]
nchecks=0
for N,d,c,h,p,kr in certs:
    for v in range(N-36,37-N,2):
        for e in [0,1]:
            if e and v>N-18: continue
            rhs=sum(cj*v**j for j,cj in enumerate(c))+h*e-p*e*v-sum(k*P(N,j,v) for j,k in kr)
            assert rhs>=d*e*v*v,(N,v,e)
            nchecks+=1
    mom=[511,512-N,512*N-N*N,512*(3*N-2)-N**3,512*(N+3*N*(N-1))-N**4]
    for M in range(N,25):
        U=(sum(cj*mj for cj,mj in zip(c,mom))+h*C(M,2)+sum(k*C(N-1,j) for j,k in kr)+Fraction(p*N*M,2))/d
        L=Fraction(N*N*M*(M-10),20)
        assert L>U,(N,M)
        print(N,M,L-U)
assert nchecks==98
print("PASS",nchecks,"point inequalities, 10 margins")
