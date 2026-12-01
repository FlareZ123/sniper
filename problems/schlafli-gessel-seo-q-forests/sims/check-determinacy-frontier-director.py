from fractions import Fraction as F
from math import prod

def poch(p,n): return prod(1-p**j for j in range(1,n+1))
def lag(nodes,k,z):
    return prod((z-nodes[j])/(nodes[k]-nodes[j]) for j in range(len(nodes)) if j!=k)
ident=interp=atom=shift=0
for q in map(F,['3/2','2','3','5/4']):
    p=1/q
    for c in map(F,['1/2','1','3']):
        for N in range(1,11):
            nodes=[c*q**k for k in range(N+1)]
            for k in range(N+1):
                assert lag(nodes,k,F(0))==(-1)**k*p**(k*(k+1)//2)/(poch(p,k)*poch(p,N-k))
                ident+=1
            for z in map(F,['0','1/3','5/2','7']):
                ls=[lag(nodes,k,z) for k in range(N+1)]
                for d in range(N+1):
                    assert sum(ls[k]*nodes[k]**d for k in range(N+1))==z**d
                    interp+=1
    for W in map(F,['1/7','1','9']):
        for v in map(F,['1/5','1','8']):
            D=v/(W+v)
            for k in range(1,21):
                assert v/(W*q**k+v)>=D*p**k
                atom+=1
    for k in range(-20,21):
        for n in range(11):
            assert p**(k*(k+1)//2)*q**(n*k)==q**(n*(n-1)//2)*p**((k-n)*(k-n+1)//2)
            shift+=1
print(f'PASS: {ident} exact cardinal values, {interp} monomial interpolations, {atom} tail-atom bounds, {shift} bilateral lognormal shift identities')
