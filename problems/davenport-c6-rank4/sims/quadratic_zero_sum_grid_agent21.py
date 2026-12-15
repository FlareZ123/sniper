"""Exact finite residual for the quadratic zero-sum separator obstruction.
All ordered normalized scalar quadruples, sorted masses by permutation symmetry.
No total-projection hypothesis, no symbolic profile coefficients, no third-party deps.
"""
from itertools import product
from collections import Counter

def rank_update(basis, row, p):
    row = [x % p for x in row]
    for i, b in sorted(basis.items()):
        c = row[i]
        if c:
            row = [(u-c*v)%p for u,v in zip(row,b)]
    for i, x in enumerate(row):
        if x:
            inv=pow(x,-1,p)
            basis[i] = [v*inv%p for v in row]
            return i
    return None

def test(p, m, a):
    """True iff q(0)=1 and q(k)=0 on every other quotient-zero count point are inconsistent."""
    basis={};inv=pow(a[3],-1,p)
    for x,y,z in product(*(range(v+1) for v in m[:3])):
        if not (x or y or z):continue
        w=-(a[0]*x+a[1]*y+a[2]*z)*inv%p
        if w>m[3]:continue
        # On the quotient plane w is a linear function of x,y,z.
        # q=1+b1*x+...+b9*y*z, so all these equations have RHS -1.
        i=rank_update(basis,[x,y,z,x*x,y*y,z*z,x*y,x*z,y*z,-1],p)
        if i==9:return True
    return False

def masses(p,minmass=2):
    for a in range(minmass,p):
        for b in range(a,p):
            for c in range(b,p):
                d=p-a-b-c
                if d>=c:yield (a,b,c,d)

def check(p):
    counts=Counter()
    for m in masses(p):
        for x,y,z in product(range(2,p),repeat=3):
            if len({x,y,z})!=3:continue
            counts[m]+=1
            if not test(p,m,(1,x,y,z)):
                raise AssertionError((p,m,(1,x,y,z),'separator survives'))
    print('p=',p,'mass patterns',dict(counts),'total',sum(counts.values()),'PASS')
    assert all(n==(p-2)*(p-3)*(p-4) for n in counts.values())
    return sum(counts.values())

if __name__=='__main__':
    assert list(masses(11))==[(2,2,2,5),(2,2,3,4),(2,3,3,3)]
    assert check(11)==1512
