"""Exact low-bound order equality certificate, extending all_bound_order_agent19.
Run from any directory: python3 path/to/sims/all_bound_order_classification_agent19.py
"""
from collections import defaultdict
from all_bound_order_agent19 import (
    N,QPF,STEPS,ENDS,BEST,FIRST,rest_cap,log_lower,value,dp_cap,
    enum_setup,necessary,over_upper,
)

def examine_equality(x,target):
    # Same complete finite recursion, retaining >= target rather than >.
    failures=defaultdict(int);survivors=[]
    for o in FIRST:
        c=o[0];g=value(o)
        if 6*c>x:continue
        cap=rest_cap(c,x)
        budget=log_lower(x)+1-log_lower(c)
        if g*dp_cap(cap)[budget][4]<target:continue
        opts,costs,vs,ub=enum_setup(cap)
        def rec(i,b,v,prev,dep):
            if v*ub(i,b)<target:return
            if v>=target and len(prev)>=2 and dep:
                os=(o,)+tuple(prev)
                why=necessary(os,x)
                if why is None:survivors.append(os)
                else:failures[why]+=1
            for k in range(i,len(opts)):
                if costs[k]>b:continue
                if v*vs[k]*ub(k,b-costs[k])<target:continue
                rec(k,b-costs[k],v*vs[k],prev+[opts[k]],
                    dep or opts[k][1]!=opts[k][2])
        rec(0,budget,g,[],False)
    return dict(failures),survivors

def all_types():
    ans=[]
    for q in QPF:
        j,c=1,q
        while c<=N:
            g=(q-1)*q**(j+j*j//4)
            ans.append((c,g,q,j))
            j+=1;c*=q
    return tuple(sorted(ans))

TYPES=all_types()
def equal_products(x,target):
    # All local block multisets with product order exactly target,
    # including non-envelope/dominated local types. Exact divisibility.
    opts=[o for o in TYPES if o[0]<=x and target%o[1]==0]
    out=[]
    def rec(i,left,budget,seq,cs):
        if left==1:
            out.append((cs,tuple(seq)));return
        for k in range(i,len(opts)):
            c,g,q,j=opts[k]
            if c>budget:break
            if left%g==0:
                rec(k,left//g,budget//c,seq+[(q,j)],cs*c)
    rec(0,target,x,[],1)
    return sorted(out)

if __name__=="__main__":
    total=0;direct=0;rejected=defaultdict(int)
    for a,x in zip(STEPS,ENDS):
        target=BEST[a][0];upper=over_upper(x)
        if upper<target:
            direct+=1
        else:
            fail,surv=examine_equality(x,target)
            assert not surv,(a,x,target,surv)
            total+=sum(fail.values())
            for key,count in fail.items():rejected[key]+=count
            print(a,x,target,upper,fail)
        choices=equal_products(x,target)
        # Unique optimal multiset at each plateau, attained already at a.
        assert len(choices)==1 and choices[0][0]==a,(a,x,target,choices)
        assert sorted(choices[0][1])==sorted(BEST[a][1])
        assert all(j==1 or (j>=4 and q in (3,4,5)) for q,j in choices[0][1])
    assert direct==54 and total==59,(direct,total)
    assert dict(rejected)=={"conditional":52,"scalar-divisibility":3,"q3-distinct":4}
    print("plateaus",len(STEPS),"DP strict",direct,"enumerated >=target",total)
    print("rejected",dict(rejected))
    print("PASS: no coupled equality; unique optimal block multiset on every low plateau.")
