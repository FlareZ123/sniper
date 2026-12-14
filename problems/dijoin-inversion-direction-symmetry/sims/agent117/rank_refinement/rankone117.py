"""Exact rank-one symmetric-update nullity/common-radical distributions.

For arbitrary binary h whose alternating polar form has rank 2m, let a be
right nullity and s common left/right nullity. Enumerate at most three
possible distributions under h -> h + phi phi^T for uniform phi.
The options encode the linear radical restriction and the two Arf signs.
"""
from functools import lru_cache as cache
from collections import defaultdict

@cache(None)
def distributions(d,r,a,s):
    assert 0<=r<=d and (d-r)%2==0
    m=(d-r)//2
    assert 0<=s<=min(r,a) and 0<=a-s<=m
    z=a-s
    k=r-s
    ell=m-a+s
    D=1<<(k+2*ell)
    common=defaultdict(int)
    if s:common[a-1,s-1]+=((1<<s)-1)*(1<<(d-s))
    if z:
        common[a-1,s]+=((1<<z)-1)**2*D
        common[a,s]+=2*((1<<z)-1)*D
    out=[]
    def add(extra):
        v=common.copy()
        for key,count in extra.items():v[key]+=count
        assert all(count>=0 for count in v.values())
        assert sum(v.values())==1<<d
        item=tuple(sorted((aa,ss,count) for (aa,ss),count in v.items() if count))
        if item not in out:out.append(item)
    # q descends to a nonsingular 2*ell-dimensional quadratic form.
    if ell:
        delta=1<<(k+ell)
        for ones in ((D-delta)//2,(D+delta)//2):
            add({(a,s):D-ones,(a+1,s):ones})
    else:
        add({(a,s):D})
    # q is a nonzero linear functional on its radical J, and hence balanced.
    if k:
        radical_ones=1<<(k-1)
        add({(a,s):D//2,(a+1,s):D//2-radical_ones,(a+1,s+1):radical_ones})
    return tuple(out)

def upper(d,r,a,s,value):
    return max(sum(count*value(aa,ss) for aa,ss,count in option) for option in distributions(d,r,a,s))

def install():
    """Install before first bound calls; retain all inherited formulas by min."""
    import radical143,update143,section143,invariant61
    old_correction=radical143.correction_sum
    old_update=update143.rank_update_total
    old_section=section143.rankcorr_expect
    old_rank_correction=update143.correction
    old_smallrank=radical143.smallrank_graph_at

    @cache(None)
    def iterate_invariant(m,a,j):
        if j==0:return invariant61.invariant(m,a)
        return upper(2*m,0,a,0,lambda aa,ss:iterate_invariant(m,aa,j-1))

    @cache(None)
    def iterate_restriction(m,cap,a,j):
        if j==0:return update143.restriction(m,cap,a,a)
        return upper(2*m,0,a,0,lambda aa,ss:iterate_restriction(m,cap,aa,j-1))

    @cache(None)
    def iterate_null(n,d,r,t,a,s,j):
        if j==0:return radical143.null_graph_fixed(n,d,r,t,a,s)
        return upper(d,r,a,s,lambda aa,ss:iterate_null(n,d,r,t,aa,ss,j-1))

    @cache(None)
    def correction_sum(n,d,r,t,a,s,j):
        inherited=old_correction(n,d,r,t,a,s,j)
        if j!=1:return inherited
        val=upper(d,r,a,s,lambda aa,ss:radical143.null_graph_fixed(n,d,r,t,aa,ss))
        return min(inherited,val)

    @cache(None)
    def rank_update_total(m,a,j):
        inherited=old_update(m,a,j)
        if j!=1:return inherited
        val=upper(2*m,0,a,0,lambda aa,ss:invariant61.invariant(m,aa))
        return min(inherited,val)

    @cache(None)
    def rankcorr_expect(m,cap,a,c):
        inherited=old_section(m,cap,a,c)
        # Odd-dimensional nonsingular symmetric forms have only the
        # nonalternating class. Even c may also be alternating: retain old.
        if c%2==0:return inherited
        val=iterate_restriction(m,cap,a,c)
        den=1<<(2*m*c)
        return min(inherited,(val+den-1)//den)

    @cache(None)
    def correction(m,a,j):
        inherited=old_rank_correction(m,a,j)
        total=old_update(m,a,j)
        nonalternating=min(total,iterate_invariant(m,a,j))
        den=1<<(m*j)
        result=nonalternating//(den*invariant61.orth_order(j))
        if j%2==0:
            result+=total//(den*invariant61.sp_order(j))
        return min(inherited,result)

    @cache(None)
    def smallrank_graph_at(n,d,r,t,c,lo,hi):
        inherited=old_smallrank(n,d,r,t,c,lo,hi)
        m=(d-r)//2;best=0
        for a in range(max(0,lo),min(hi,m+r)+1):
            for s in range(max(0,a-m),min(a,r)+1):
                result=radical143.null_graph_fixed(n,d,r,t,a,s)
                for j in range(1,c+1):
                    total=old_correction(n,d,r,t,a,s,j)
                    nonalternating=min(total,iterate_null(n,d,r,t,a,s,j))
                    den=1<<((d-t)*j)
                    result+=nonalternating//(den*invariant61.orth_order(j))
                    if j%2==0:
                        result+=total//(den*invariant61.sp_order(j))
                best=max(best,result)
        return min(inherited,best)

    radical143.correction_sum=correction_sum
    update143.rank_update_total=rank_update_total
    section143.rankcorr_expect=rankcorr_expect
    update143.correction=correction
    radical143.smallrank_graph_at=smallrank_graph_at
    return {'iterate_invariant':iterate_invariant,'iterate_restriction':iterate_restriction,'iterate_null':iterate_null}

