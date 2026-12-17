"""Sufficient odd-degree symbolic obstruction; no probabilistic acceptance.
Input signed integer linear forms (coefficient tuple -> multiplicity).
See matched-path-highest-jet-agent66.md, section 3. Large-height,
coprime-leading rational irreducible cubic only, not a general all-height test.
"""
from itertools import combinations_with_replacement
from random import Random

def moments(fs,z,j,p=None):
    a=sum(c*sum(x*y for x,y in zip(v,z))**j for v,c in fs.items())
    return a if p is None else a%p

def restrict_s1(fs):
    d=len(next(iter(fs)));a=[sum(c*v[i]for v,c in fs.items())for i in range(d)]
    if not any(a):return None
    j=next(i for i,v in enumerate(a)if v);out={}
    for v,c in fs.items():
        u=tuple(a[j]*v[i]-v[j]*a[i]for i in range(d)if i!=j)
        out[u]=out.get(u,0)+c
    return {v:c for v,c in out.items()if c}

def cubic_zero(fs,p=None):
    if not fs:return True
    d=len(next(iter(fs)))
    for i,j,k in combinations_with_replacement(range(d),3):
        a=sum(c*v[i]*v[j]*v[k]for v,c in fs.items())
        if a if p is None else a%p:return False
    return True

def projective_points(p):
    return [(1,a,b)for a in range(p)for b in range(p)]+[(0,1,a)for a in range(p)]+[(0,0,1)]

def ternary(fs,w,p):
    out={}
    for v,c in fs.items():
        u=tuple(sum(x*y for x,y in zip(v,a))%p for a in w)
        out[u]=(out.get(u,0)+c)%p
    return {v:c for v,c in out.items()if c}

def certificate(fs,tries=80):
    """Return exact witness information, or None (inconclusive)."""
    h=restrict_s1(fs);rng=Random(6613)
    if h is not None:
        if cubic_zero(h):return ('S3_identically_zero_on_H',)
        d=len(next(iter(h)))
        for p in (7,11,13,17,19,23,29,31):
            if cubic_zero(h,p):continue
            for _ in range(tries):
                v=tuple(rng.randrange(p)for i in range(d))
                if moments(h,v,3,p)==0 and moments(h,v,5,p)!=0:return ('S3_not_divides_S5_on_H',p,v)
        return None
    d=len(next(iter(fs)))
    for p in (7,11,13,17):
        pts=projective_points(p)
        for _ in range(min(tries,12)):
            w=[tuple(rng.randrange(p)for i in range(d))for j in range(3)]
            t=ternary(fs,w,p);zeros={v for v in pts if moments(t,v,3,p)==0}
            # A nonzero homogeneous binary degree-three restriction vanishes at
            # at most three projective points. Thus a whole F_p-line is exactly
            # the obstruction to rational irreducibility of this ternary cubic.
            if any(sum(sum(x*y for x,y in zip(l,v))%p==0 for v in zeros)==p+1 for l in pts):continue
            for v in sorted(zeros):
                if moments(t,v,5,p)!=0:return ('S3_irreducible_not_divides_S5',p,w,v)
    return None

def self_test():
    # Four independent powers: on sum=0, the third moment divides the fifth.
    diag=lambda d:{tuple(int(i==j)for j in range(d)):1 for i in range(d)}
    assert certificate(diag(4)) is None
    assert certificate(diag(5))[0]=='S3_not_divides_S5_on_H'
    assert certificate({(1,0):1})==('S3_identically_zero_on_H',)
    f={(1,0,0):1,(0,1,0):1,(0,0,1):1,(2,3,5):1,(3,4,6):-1}
    assert restrict_s1(f) is None
    v=certificate(f);assert v and v[0]=='S3_irreducible_not_divides_S5',v
    print('odd symbolic moment controls PASS',v)
if __name__=='__main__':self_test()
