"""Exact rational certificate for odd-order generator-rainbow excess 7/2."""
from fractions import Fraction as F

def H(e, L):
    c, E0 = e+2, (e+1)//2
    def V(k):
        E = E0+k
        return F(1, 2**(E-E//L))*(F(3,2) if (E+1)%L==0 else 1)
    def a(k):
        return V(k-1)-2*V(k)+V(k+1)
    z = F(1, 2**(L-1))
    assert all(a(k)>=0 and a(k+L)==z*a(k) for k in range(1,L+1))
    s0, s1, s2 = 1/(1-z), z/(1-z)**2, z*(1+z)/(1-z)**3
    P = lambda k: 8*k*k+2*c*k-1
    return (sum(a(k)*(P(k)*s0+(16*L*k+2*c*L)*s1+8*L*L*s2) for k in range(1,L+1))+
            sum(a(k)*(4*c*k-P(k)) for k in range(1,c//4+1)))/4

def power(n,p):
    h=1
    while n%p==0:
        h*=p
        n//=p
    return h

def rank(n,p,e):
    r=max(e+2,(n+e*p+2*p-1)//(2*p))
    E=r//2
    return E-E//p

assert H(7,7)==F(8689,10752)
assert H(7,9)==F(31539,43520)
assert H(9,5)==F(2099,2560)
assert max(H(7,7),H(9,5))+F(225,2048)<1
bad=[]; direct=0; combo=0
for e,L,ps in [(7,7,(3,5)),(9,5,(3,))]:
    for n in range(e+2,200,4):
        m=(n-e-2)//4
        ranks=[rank(n,p,e) for p in ps if n%p==0]
        if F(m,2**min(ranks+[4]))<1:
            direct+=1
            continue
        low=sum(F(min(m,(power(n,p)-1)//2),2**rank(n,p,e)) for p in ps if n%p==0)
        if low+H(e,L)>=1:
            bad.append((e,n))
        else:
            combo+=1
assert bad==[(7,81),(7,125)]
assert F(18,64)<1 and F(13,64)+H(7,9)<1
assert F(29,128)<1 and F(12,128)+H(7,7)<1
print('H(7,7), H(7,9), H(9,5):',H(7,7),H(7,9),H(9,5))
print('finite direct, combined, exceptional:', direct,combo,bad)
print('all exact rational inequalities passed')
