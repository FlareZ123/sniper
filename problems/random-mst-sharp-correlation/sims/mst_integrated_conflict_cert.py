"""Exact interval certificate for the integrated cross-conflict MST bound."""
from fractions import Fraction as Q
from functools import lru_cache

SCALE=10**10
@lru_cache(None)
def exp_interval(x):
    assert x>=0
    term=total=Q(1)
    for n in range(1,41):
        term*=-x/n
        total+=term
        if n==39:lo=total
    hi=total
    return Q(lo.numerator*SCALE//lo.denominator,SCALE),Q(-(-hi.numerator*SCALE//hi.denominator),SCALE)


def cert(e,l,u,B,bins=32):
    H=exp_interval(u)[0]-e/2
    G=(exp_interval(l)[1]+exp_interval((1-e)*l)[1])/2
    if not (0<H<G<1):return False
    for j in range(bins):
        z0,z1=B*j/bins,B*(j+1)/bins
        s0,s1=H-z1,G+B-z0
        if not (0<s0<=s1<1):return False
        V=z1;w=V/3
        lhs=min(s0*(1-s0),s1*(1-s1))
        rhs=V+max(Q(0),2*s1-1)*w+w*w-(V-w)**2/(2*s1+V-w)
        if lhs<=rhs:return False
    return True


def propose(e,l,u,B,bins=32):
    from math import exp
    e,l,u,B=map(float,(e,l,u,B))
    H=exp(-u)-e/2;G=(exp(-l)+exp(-(1-e)*l))/2
    if not (0<H<G<1):return False
    for j in range(bins):
        z0,z1=B*j/bins,B*(j+1)/bins
        s0,s1=H-z1,G+B-z0
        if not (0<s0<=s1<1):return False
        V=z1;w=V/3
        lhs=min(s0*(1-s0),s1*(1-s1))
        rhs=V+max(0.,2*s1-1)*w+w*w-(V-w)**2/(2*s1+V-w)
        if lhs<=rhs:return False
    return True


def run(e=Q(2,25),step=Q(1,500),grid=10000,bins=32):
    total=Q(0);count=0
    for i in range(1,int(Q(4)/step)):
        l=i*step;u=l+step
        lo,hi=0,grid//2
        while lo+1<hi:
            mid=(lo+hi)//2
            if propose(e,l,u,Q(mid,grid),bins):lo=mid
            else:hi=mid
        while lo and not cert(e,l,u,Q(lo,grid),bins):lo-=1
        if lo:
            assert cert(e,l,u,Q(lo,grid),bins)
            count+=1;total+=step*Q(lo,grid)
    E=e/(1-e);c=Q(16,9)
    assert E<1/(4*c)
    diff=total-E/2
    print('epsilon',e,'intervals',count,'area',total,float(total),'budget',E,flush=True)
    print('square comparison',diff**2,E/c,flush=True)
    return diff>0 and diff**2>E/c

if __name__=='__main__':
    assert run()
    print('PASS: contradiction',flush=True)
