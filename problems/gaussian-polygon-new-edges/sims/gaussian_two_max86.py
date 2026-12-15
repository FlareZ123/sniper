from math import isqrt
from fractions import Fraction as Q

S=10**12
H=256
J=128

def cd(n,d):return (n+d-1)//d
def up(a,b):return cd(a*b,S)

def expupper(i):
    n=i*i; d=128*H*H; l=h=S; p=S
    for k in range(1,13):
        l=l*n//(d*k);h=cd(h*n,d*k)
        p+=h if k%2==0 else -l
    p=min(S,p)
    for _ in range(6):p=up(p,p)
    return p

E=[expupper(i) for i in range(6*H+1)]
F=[S//2];t=0
for i in range(1,6*H+1):
    t+=E[i-1]+E[i]
    integral=cd(t,2*H)+cd(i*S,6*H**3)
    F.append(min(S,S//2+up(398942281*S//10**9,integral)))

def powup(a,n):
    p=S
    for _ in range(n):p=up(p,a)
    return p

def csqrt(n):
    r=isqrt(n)
    return r+int(r*r<n)

W=[csqrt(cd(S*S*J*J,J*J+j*j)) for j in range(J)]
# Exact Machin bounds, using alternating 16- and 17-term series.
def atan_sum(x,n):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
pi_lo=Q(314159265,10**8); pi_hi=Q(314159266,10**8)
assert pi_lo < 16*atan_sum(Q(1,5),16)-4*atan_sum(Q(1,239),17)
assert 16*atan_sum(Q(1,5),17)-4*atan_sum(Q(1,239),16) < pi_hi
assert 2*pi_lo*Q(398942281,10**9)**2>1
# C=4sqrt(2/pi)/pi < 1016/1000; exact rational pi lower 3.14159265.
assert 1016**2*314159265**3 > 32*1000**2*10**24
# integral tail < 2e-8
assert 2**18*10**8 < 12*5**18
# Lower bound for N(2,2) from arctan z >= z-z^3/3.
assert pi_hi<Q(3142,1000)
assert Q(1415,1000)**2>2
assert Q(35,9)/(Q(3142,1000)**2*Q(1415,1000))>Q(275,1000)

def bound(s,unsigned=False):
    pos=[powup(f,s-1) for f in F];neg=[powup(S-f,s-1) for f in F]
    total=0
    for i in range(6*H):
        for j in range(J):
            v=cd((i+1)*(j+1),J)
            if unsigned:
                p=up(pos[i+1]+neg[i+1],pos[v]+neg[v])
            else:
                p=up(pos[i+1],pos[v])+up(neg[i+1],neg[v])
            weight=up(up(E[i],E[i*j//J]),W[j])
            total+=up(weight,p)
    num=total+2*S*H*J//10**8
    den=S*H*J
    upper=Q(1016*s*s*num,1000*den)
    assert upper < Q(2275,1000)
    print(s,unsigned,'upper <=',Q(cd(upper.numerator*10**9,upper.denominator),10**9), ' < 2.275',flush=True)

if __name__=='__main__':
    for s,un in [(3,False),(4,False),(5,True)]:bound(s,un)
    print("all diagonal competitors and unsigned tail certified below 2.275; N(2,2)>2.275")
