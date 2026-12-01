"""Independent constructive replay for the full linear-regime capacity theorem.
Each radius in [0,t) is assigned exactly once, and actual graph balls are checked.
"""
from math import isqrt, ceil, sqrt
from comb_sharp_agent46 import check_cover


def equal_groups(L,n,A):
    """n disjoint sets of indices r in [0,L), each sum(2*r+1)=A.
    A positive multiple of 4, A>=4*n, n*A<=L*L.
    Explicit recursive special case of Enomoto--Kano (1995).
    """
    assert n>=0 and A%4==0 and A>=4*n and n*A<=L*L
    if n==0: return []
    if A<=2*L:
        q=A//4
        return [[i,2*q-1-i] for i in range(n)]
    if A>=4*L:
        old_L=L
        groups=equal_groups(L-2*n,n,A-4*(L-n))
        for i,g in enumerate(groups):
            g.extend((old_L-2*n+i,old_L-1-i))
        return groups
    q=A//4
    p=L-q
    h=min(p,n)
    groups=[[L-2*p+i,L-1-i] for i in range(h)]
    return groups+equal_groups(L-2*p,n-h,A) if h<n else groups


def balls_from_groups(n,t,m,spines,groups):
    balls=dict(spines)
    c=[max([0]+[r+1-abs(j-p) for r,(p,d) in spines.items()]) for j in range(n)]
    assert all(d==0 for p,d in spines.values())
    assert len(groups)==n
    for j,g in enumerate(groups):
        end=c[j]
        for r in g:
            assert r not in balls and 0<=r<t
            balls[r]=(j,min(end+r,m-1))
            end+=2*r+1
        assert end>=m,(n,t,m,j,end)
    for r in range(t): balls.setdefault(r,(0,0))
    check_cover(n,m,t,balls)


def pair_zone(n,t,h=None):
    s=t-n
    assert 2<=s<=n
    if h is None: h=max(1,isqrt(s)//3)
    a=s-h
    assert 1<=h<=a
    B=max(h-1,(a+h*h-2*h+2*h-1)//(2*h))
    lengths=[1]*h
    rem=a-h
    for i in range(h):
        e=min(rem,2*(B-i))
        lengths[i]+=e
        rem-=e
    assert rem==0
    spines={}
    pos=0
    for i,k in enumerate(lengths):
        spines[t-1-i]=(pos+(k-1)//2,0)
        pos+=k
    assert pos==a
    groups=[(r,2*a-1-r) for r in range(a)] + [(r,) for r in range(2*a,t-h)]
    m=t+4*a-B
    assert m==5*t-4*n-4*h-B and m>=n
    balls_from_groups(n,t,m,spines,groups)
    return m,4*h+B


def even_tail(n,t,h=None):
    assert t>=2*n+1
    if h is None: h=min(t-2*n,max(1,int(sqrt(n/(2*(2*t/n+1))))))
    L=t-h
    assert 1<=h<=n and L>=2*n
    A=4*(L*L//(4*n))
    D=((n+h-1)//h)//2
    spines={t-1-i:((i*n//h+((i+1)*n//h-1))//2,0) for i in range(h)}
    m=t-h+1-D+A
    balls_from_groups(n,t,m,spines,equal_groups(L,n,A))
    return m,t*t+n*t-n*m


if __name__=='__main__':
    k=0
    for L in range(2,121):
        for n in range(1,L//2+1):
            for A in range(4*n,L*L//n+1,4):
                g=equal_groups(L,n,A)
                flat=[r for group in g for r in group]
                assert len(g)==n and len(flat)==len(set(flat))
                assert all(0<=r<L for r in flat)
                assert all(sum(2*r+1 for r in group)==A for group in g)
                k+=1
    p=e=0
    for n in range(2,71):
        for t in range(n+2,2*n+1):
            pair_zone(n,t);p+=1
        for t in range(2*n+1,5*n+1,3):
            even_tail(n,t);e+=1
    for n in (100,400,1600):
        m,d=pair_zone(n,19*n//10)
        print('pair',n,m,d)
        m,d=even_tail(n,3*n)
        print('equal',n,m,d/n)
    print('PASS partitions',k,'pair covers',p+3,'equal covers',e+3)
