"""Exact diagnostics for A28's local-independence and cut-expansion theorem.

The column-cut DP exhausts all minority-column partitions up to plane
symmetry, not a census of saturated hosts. The graph theorem is analytic.
"""
from itertools import product

def local_profiles():
    profiles=set()
    for mask in range(64):
        counts=[0]*4
        for a,b in product(range(2),repeat=2):
            bits=(a,b,a^b)
            k=sum((mask>>(2*j+(1^v)))&1 for j,v in enumerate(bits))
            counts[k]+=1
        profiles.add((mask.bit_count(),tuple(counts)))
    return profiles

def convolve(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return tuple(out)

def check_cut_profiles(max_t=6):
    local=local_profiles()
    assert len(local)==11
    states={(0,(1,))}
    total=0
    for p in range(1,2*max_t+1):
        states={(c+d,convolve(a,b)) for c,a in states for d,b in local}
        if p%2: continue
        t=p//2
        q=3*p
        N=4**p
        minima=[q*N+1]*(q+1)
        for c,dist in states:
            assert sum(dist)==N
            assert 2*sum(j*x for j,x in enumerate(dist))==N*c
            # min crossing edges over all assignments of the X rows
            cost=sum(min(j,q-j)*x for j,x in enumerate(dist))
            minority=min(c,2*q-c)
            if minority<=q//2:
                assert 2*cost==minority*N
            if t>=2 and minority>=q//2:
                assert 4*cost>=q*N
            minima[minority]=min(minima[minority],cost)
        total+=len(states)
        print(f"t={t}: {len(states)} exact column-distribution profiles; min split={min(minima[1:])}; half-column threshold={q*N//4}")
    return total

def check_parameters():
    # Exact finite regression of the inequalities used in the proof.
    # The manuscript establishes them for every t>=2 by induction.
    for t in range(2,101):
        q=6*t
        k=q//2
        N=16**t
        d0=2*q-2
        assert N>=16*q
        assert N>=2*(k+1)**2
        assert N//4-1>=q-2
        assert N>4*(q+1)
        assert (N//2-q-1)*(N//2-q)>q*N//4
        assert 10*(N//2-2*q+1)>=3*N
        assert q*N//4-1>=2*d0
        # The exact high/low summation identity.
        for a,h in ((0,0),(1,0),(1,1),(q,2),(N//2-2*q+1,q)):
            assert (a-h)*(d0-h)+h*(N//2-1-h)==d0*a+h*(N//2-1-d0-a)

if __name__=="__main__":
    total=check_cut_profiles()
    check_parameters()
    print(f"PASS {total} exact plane-convolution profiles and 99 scalar parameter cases")
    print("Finite diagnostics only; see all-order analytic graph proof.")
