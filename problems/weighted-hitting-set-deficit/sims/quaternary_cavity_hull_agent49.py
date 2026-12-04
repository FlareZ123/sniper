from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import prod

x = F(1, 4)

def hull(P):
    P = sorted(set(P))
    def cross(a, b, c):
        return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def half(P):
        H = []
        for p in P:
            while len(H) >= 2 and cross(H[-2], H[-1], p) <= 0:
                H.pop()
            H.append(p)
        return H
    return half(P)[:-1]+half(P[::-1])[:-1] if len(P)>1 else P

V = [(F(0), F(1))]
for t in range(1, 5):
    V = hull([(prod(1-x*u for l,u in s), prod(1-x*l for l,u in s))
              for d in range(4) for s in combinations_with_replacement(V,d)])
    print(t, len(V), max(u-l for l,u in V))
    assert len(V) == [2,5,7,7][t-1]

states = sorted(set((x*z,x*l,x*u) for l,u in V for z in (l,u)))
assert len(states) == 12
a = F(39,500)
total = 0
for d in range(5):
    vals = []
    for ss in combinations_with_replacement(states,d):
        z,l,u = zip(*ss) if ss else ([],[],[])
        ds = (1-x)*sum(u[j]*prod(1-l[k] for k in range(d) if k!=j) for j in range(d))
        bal = sum(z)-x*sum(prod(1-z[k] for k in range(d) if k!=j) for j in range(d))
        vals.append(ds-a*bal)
    m = max(vals)
    total += len(vals)
    print("degree",d,"cases",len(vals),"maximum",m)
    assert m <= F(3143,10000)
    if d <= 2:
        assert m <= F(272,1000)
    if d == 3:
        assert m < F(296177,10**6)
    if d == 4:
        assert m < F(314238,10**6)
assert total == 1820

def exp_lo(t,N):
    term=F(1); s=term
    for k in range(1,N+1):
        term*=t/k; s+=term
    return s

def exp_hi(t,N):
    term=F(1); s=term
    for k in range(1,N+1):
        term*=t/k; s+=term
    next_=term*t/(N+1)
    return s+next_/(1-t/(N+2))

L=F(693148,1000000); Llo=F(693147,1000000); H=F(22933,100000)
assert exp_lo(L,16)>2
assert exp_hi(Llo,16)<2
assert exp_lo(F(9),30)>8000
assert (1-1/exp_hi(F(1),16))*exp_hi(2*H,16)<1
lam=F(1,8000)
C=L*F(3143,10000)+2*lam/3+F(9,11*4**5)*F(3,4)**5/(1-F(3,4))
saving=Llo*(F(3143,10000)-F(272,1000))
assert C==F(18475622323097,84480000000000)
assert C<F(218699,10**6)
assert C<H and 23*C<22*H
for n in (17,19,21):
    assert n*C-2*saving<(n-1)*H
    print("small odd",n,"margin",(n-1)*H-n*C+2*saving)
print("PASS",total,"lifted multisets")
