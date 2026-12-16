"""Exact (rank, polar radical, right nullity, common nullity) matching bins.

Every count is before the independent Hamiltonian feasibility cap. The
compatible low-rank radical/orientation and odd-common events are jointly
counted; no marginal independence or worst-case mixing is used.
"""
from functools import lru_cache as cache
from marked_inactive117 import distribution,special_distribution
from odd_eligible117 import eligible_distribution
from compatible_orientation117 import low_a1_distribution
from radical_full117 import radical_full_distribution
from tight import rank_even_kernel

def get(xs,j):return xs[j] if j<len(xs) else 0

@cache(None)
def records(N,l,o,cat,C,cross,d,max_l=32):
    n=N//2;a0=n-C//2
    compatible=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if d not in ((N-l,N-l+1) if compatible else (N-l+2,)):
        return ()
    out=[]
    for q in range(3):
        kind='cross' if cross else 'same'
        totals=distribution(N,l,o,cat,C,q,kind,max_l)
        if not totals:continue
        specials=special_distribution(N,l,o,cat,C,q,max_l) if cross else ()
        favored=low_a1_distribution(N,l,cat,C,'cross',max_l) if compatible and cross else ()
        favored_special=low_a1_distribution(N,l,cat,C,'special',max_l) if compatible and cross else ()
        low=compatible and d==N-l
        full=radical_full_distribution(N,l,cat,C,q,kind,max_l) if low else ()
        full_favored=radical_full_distribution(N,l,cat,C,q,'cross',max_l,True) if low and cross else ()
        full_special=radical_full_distribution(N,l,cat,C,q,'special',max_l) if low and cross else ()
        eligible=eligible_distribution(N,l,cat,C,q,kind,max_l) if low else ()
        eligible_special=eligible_distribution(N,l,cat,C,q,'special',max_l) if low and cross else ()
        for j,T in enumerate(totals):
            if not T:continue
            S=get(specials,j);A=get(favored,j);AS=get(favored_special,j)
            R=get(full,j);AR=get(full_favored,j);RS=get(full_special,j)
            E=get(eligible,j);ES=get(eligible_special,j);base=j-q
            assert base>=0
            cells=[]
            # Cell format: unconditioned count, right nullity, radical,
            # exact common nullity. Invalid ambient metadata are dropped
            # only by the graph counter, after checking matching totals.
            if not compatible:
                r=N-d-rank_even_kernel(o,cat)
                if cross:
                    cells=[(T,a0,r,base),(T-S,a0+1,r,base),(S,a0+1,r,base+1)]
                else:cells=[(2*T,a0,r,base)]
                expected=2*T
            elif not low:
                r=N-d
                if cross:
                    # The high-rank orientation has the other right nullity.
                    cells=[(A,a0,r,base),(S-AS,a0+1,r,base+1),
                           (T-A-S+AS,a0+1,r,base)]
                else:cells=[(T,a0,r,base)]
                expected=T
            elif not cross:
                cells=[(E,a0,l,base+1),(R-E,a0,l,base),(T-R,a0,l-2,base)]
                expected=T
            else:
                # Full-radical special objects are always favored; all
                # eligible objects are favored and have full radical.
                cells=[
                    (ES,a0+1,l,base+2),
                    (RS-ES,a0+1,l,base+1),
                    (E-ES,a0+1,l,base+1),
                    (AR-RS-E+ES,a0+1,l,base),
                    (R-AR,a0,l,base),
                    (AS-RS,a0+1,l-2,base+1),
                    (S-AS,a0,l-2,base),
                    (A-AR-AS+RS,a0+1,l-2,base),
                    (T-A-R-S+AR+AS,a0,l-2,base)]
                expected=T
            assert all(num>=0 for num,_,_,_ in cells),(N,l,o,cat,C,cross,d,q,j,T,S,A,AS,R,AR,RS,E,ES,cells)
            assert sum(v[0] for v in cells)==expected
            out.extend((a,r,s,num,j,q) for num,a,r,s in cells if num)
    return tuple(out)
