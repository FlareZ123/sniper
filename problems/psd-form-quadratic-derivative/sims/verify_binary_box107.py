"""Exact box certificate for the six independently biased binary grid.

Python 3 standard library only.  All comparisons use exact integers;
no LP, tolerance, numerical optimization, or sampled parameter test.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, lcm

BINS = [(F(i,10), F(i+1,10), F(s,1000))
        for i,s in enumerate((624,705,787,871,956),5)]
# One rational auxiliary box parameter per weak composition of six into
# five parts, in the order of compositions() below.
CHOICES = list(map(int, '''
956 956 871 871 871 871 871 956 871 871 871 871 871 787 787
787 787 787 787 787 787 787 787 787 787 787 787 787 956 871
871 871 871 871 705 705 705 705 705 705 705 705 705 705 705
705 705 705 705 705 705 705 705 705 705 705 705 705 705 705
705 705 705 705 705 705 705 705 705 705 705 705 705 705 705
705 705 705 705 705 705 705 705 705 956 956 871 871 871 673
690 690 690 690 673 690 690 690 673 690 690 673 690 673 673
690 690 690 690 673 690 690 690 673 690 690 673 690 673 673
690 690 690 673 690 690 673 690 673 673 690 690 673 690 673
673 690 673 673 673 657 657 657 657 673 657 657 657 673 657
657 673 657 673 673 657 657 657 673 657 657 673 657 673 673
657 657 673 657 673 673 657 673 673 664 657 657 657 649 657
657 649 657 649 657 657 657 649 657 649 657 657 649 657 664
624 624 624 624 624 624 624 624 624 624 624 624 624 624 624
'''.split()))


def compositions(n,k):
    if k==1:
        yield (n,)
        return
    for a in range(n+1):
        for b in compositions(n-a,k-1):
            yield (a,)+b


def density(s0):
    """Integer-scaled vertex density of a symmetric pairwise-independent law."""
    theta=s0/(1+s0)
    for a in range(5):
        m6=(30*theta*theta-12*a*theta+a*(a+1))/((6-a)*(5-a))
        mnext=6*theta-a-(6-a)*m6
        ma=1-m6-mnext
        if min(ma,mnext,m6)>=0:
            masses=[F(0)]*7
            masses[a],masses[a+1],masses[6]=ma,mnext,m6
            break
    else:
        raise AssertionError('no nonnegative law')
    assert sum(masses)==1
    assert sum(k*masses[k] for k in range(7))==6*theta
    assert sum(k*(k-1)*masses[k] for k in range(7))==30*theta*theta
    R=[masses[k]/(comb(6,k)*theta**k*(1-theta)**(6-k)) for k in range(7)]
    den=lcm(*(x.denominator for x in R))
    W=[int(x*den) for x in R]
    assert all(w>=0 for w in W)
    return W,den


def conv(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r


def prob(x):
    assert 0<=x<=1
    return ([x.denominator-x.numerator,x.numerator],x.denominator)


def merge(X,Y):
    # (product beta numerator, denominator, diagonal probability
    #  polynomial numerator, denominator, row polynomial numerator, denominator)
    a,b,p,d,q,e=X
    A,B,P,D,Q,E=Y
    return a*A,b*B,conv(p,P),d*D,conv(q,Q),e*E


ONE=(1,1,[1],1,[1],1)


def group(n,lo,hi,s,s0):
    h=min(F(1),s0/s)
    types=[]
    for label in (0,1):
        for r in (hi,lo):
            b=s*s/(s*s+r)
            beta=b if label else 1-b
            diag=F(1) if label else s*s
            mu=beta*diag-(1-beta)*s
            P,D=prob((h*diag+s0)/(1+s0))
            Q,E=prob((h*mu+s0)/(1+s0))
            types.append((beta.numerator,beta.denominator,P,D,Q,E))
    powers=[]
    for t in types:
        p=[ONE]
        for _ in range(n):
            p.append(merge(p[-1],t))
        powers.append(p)
    rows=[]
    for c in compositions(n,4):
        t=ONE
        for i,k in enumerate(c):
            t=merge(t,powers[i][k])
        rows.append(t)
    return rows


def verify_box(counts,s0):
    W,den=density(s0)
    tables=[group(n,*bin_,s0) for n,bin_ in zip(counts,BINS) if n]
    checks=0
    for rows in product(*tables):
        t=ONE
        for row in rows:
            t=merge(t,row)
        a,b,p,d,q,e=t
        v=sum(x*y for x,y in zip(W,p))
        w=sum(x*y for x,y in zip(W,q))
        # 16 prod(beta) R(diagonal) - R(row) >= 1/1000.
        assert 1000*(16*a*v*e-b*d*w)>=b*d*e*den,(counts,s0)
        checks+=1
    return checks


def verify():
    assert BINS[0][0]==F(1,2) and BINS[-1][1]==1
    assert all(x[1]==y[0] for x,y in zip(BINS,BINS[1:]))
    counts=list(compositions(6,len(BINS)))
    assert len(CHOICES)==len(counts)==210
    checks=0
    for c,s in zip(counts,CHOICES):
        checks+=verify_box(c,F(s,1000))
    assert checks==177100
    print('PASS: all 210 count boxes, 177100 exact endpoint checks; reserve >= 1/1000.')


if __name__=='__main__':
    verify()
