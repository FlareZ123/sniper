"""Independent exact check of the negative-factor resolvent identity.
No computation is required by the asymptotic theorem.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod


def choose(x,k):
    return prod((x-i for i in range(k)),start=Q(1))/factorial(k)


def conv(p,q):
    out=[Q(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):out[i+j]+=x*y
    return out


def prefix_moments(prefix, J, u):
    H=[Q(1)]+[Q(0)]*(sum(prefix)+J)
    for r in prefix:
        H=[sum(choose(r*u,r+j-l)*H[l] for l in range(r+j+1))
           for j in range(len(H)-r)]
    return H


def resolvent(prefix,r,b,u):
    # Coefficients in v=z^-1 of the exponential of the complete
    # nonpositive Laurent part of -log(1-w*S).
    # Includes the scalar G_r (the v^0 terms).
    K=[[Q(1)]]
    T=[[]]+[[choose(r*l*u,r*l-h) for h in range(r*l+1)]
             for l in range(1,b+1)]
    for j in range(1,b+1):
        P=[Q(0)]*(r*j+1)
        for l in range(1,j+1):
            for k,x in enumerate(conv(T[l],K[j-l])):P[k]+=x
        K.append([x/j for x in P])
    return sum(x*y for x,y in zip(K[b],prefix_moments(prefix,r*b,u)))


def moments(prefix,r,b,u):
    H=prefix_moments(prefix,r*b,u)
    for _ in range(b):
        H=[sum(choose(r*u,r+j-l)*H[l] for l in range(r+j+1))
           for j in range(len(H)-r)]
    return H[0]


def direct(comp,t):
    v=[1];s=0
    for r in comp:
        s+=r;cap=s*t
        for _ in range(r):
            out=[0]*(cap+1);running=0
            for j in range(cap+1):
                if j<len(v):running+=v[j]
                out[j]=running
            v=out
    return sum(v)


if __name__=='__main__':
    c=0;d=0
    for prefix in [(1,),(2,),(3,),(4,),(5,),(1,2),(2,1),(3,2),(1,2,1),(2,1,3)]:
        for r in range(1,5):
            for b in range(0,5):
                for u in [Q(-1,3),Q(0),Q(1,7),Q(1,2),Q(2,3),Q(6,7),Q(1),Q(2),Q(3)]:
                    x=resolvent(prefix,r,b,u);assert x==moments(prefix,r,b,u),(prefix,r,b,u)
                    c+=1
                    if u>=1 and u.denominator==1:
                        assert x==direct(prefix+(r,)*b,int(u)-1),(prefix,r,b,u);d+=1
    print(f'PASS {c} exact resolvent-vs-moment identities and {d} direct integer lattice counts')
