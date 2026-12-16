"""Finite diagnostics for the closed bounded-deficit endpoint theorem.
Run alongside bounded_hub18.py from the same directory.
"""
from itertools import combinations
from math import comb
from bounded_hub18 import forced_vec, excursions, anchors, full_vec


def q3_weight(y,z,e,f):
    if e==f:return 0
    E=set(e);F=set(f);both=E&F;U=E|F
    if not both:
        if {y,z}==E or {y,z}==F:return 0
        return 2**(2-int(y in U)-int(z in U))
    c=next(iter(both))
    if c in (y,z) or {y,z}==U-{c}:return 0
    return 2**(1-int(y in U)-int(z in U))


def pair_coeff(d,l1,l2):
    S=set(range(d));P=combinations(sorted(S-{l1}),2)
    Q=list(combinations(sorted(S-{l2}),2))
    return sum(q3_weight(0,z,e,f) for e in P for f in Q for z in range(1,d))


def spread_coeffs(q,d,a,n2):
    """Leading three coefficients at a double-omission anchor (label 0)."""
    loads=[2]*n2+[1]*(a-2*n2)+[0]*(d-a+n2)
    assert len(loads)==d and loads[0]==2 and all(0<=x<=2 for x in loads)
    S=set(range(d));neighbors=[S]*(q-a-1)+[S-{v} for v,c in enumerate(loads) for _ in range(c)]
    assert len(neighbors)==q-1
    p=[list(combinations(sorted(s),2)) for s in neighbors]
    q2=q3=0
    for z in range(1,d):
        for es in p:
            for e in es:
                q2+=2-int(0 in e)-int(z in e)
                if 0 not in e and z not in e:q3-=2
        for i,j in combinations(range(q-1),2):
            q3+=sum(q3_weight(0,z,e,f) for e in p[i] for f in p[j])
    return d-1,q2,q3


def check():
    checks=0
    # Compare specialized two-pair count against the generic forced forest evaluator.
    for d in range(4,9):
        es=list(combinations(range(d),2))
        for z in range(1,d):
            for e in es:
                for f in es:
                    assert q3_weight(0,z,e,f)==forced_vec(0,z,(e,f),5)[2]
                    checks+=1
    for d in range(4,15):
        assert pair_coeff(d,1,1)-pair_coeff(d,1,2)==-2*(d-2)*(d-3)**2
    print('two-pair forced forest checks:',checks,'star-difference checks:',11)
    # Full Q3 minimization over every allowed omission-load type for several
    # parameter choices with repeated omissions.
    for q,J in [(7,1),(9,1),(9,2),(11,1),(11,2),(11,3)]:
        B=J+comb(q+1,2);d=(B+q-1)//q;a=q*d-B
        if a<=d:continue
        vals=[(n,spread_coeffs(q,d,a,n)) for n in range(a-d,a//2+1)]
        for (n,x),(nn,y) in zip(vals,vals[1:]):
            assert nn==n+1 and y[:2]==x[:2] and y[2]-x[2]==-2*(d-2)*(d-3)**2
        print(q,J,'d,a',d,a,'coefficients',vals)
    # Newly resolved explicit d=4 instances, evaluated with the general algorithm.
    for q,J in [(4,3),(5,1),(5,2),(5,3),(5,4),(5,5)]:
        B=J+comb(q+1,2);d=(B+q-1)//q;a=q*d-B;F=();types=[(1<<q)-1]*d
        if a==1:F=((q+d,q+d+1),)
        else:
            for k in range(a):types[k]^=1<<(q-a+k)
        ex,es,aa,small=anchors(q,tuple(types),(),len(F),d-1);K=2*(q+len(F))+1
        vec=max(full_vec(ex,e,r,F,K,small) for e,r in aa.items())
        print(q,J,'exact cap vector',vec)


if __name__=='__main__':check()
