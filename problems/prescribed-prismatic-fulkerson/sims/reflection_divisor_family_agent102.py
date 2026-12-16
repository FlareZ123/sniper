"""Divisor shifts: doubled modular support bound and constructive positive witness."""
from pentagon_phase_reflection_mix_agent102 import path
from reflection_sharp_criterion_agent102 import aggregate,circulation
from reflection_support_four_split_agent102 import check

def cover(g,q):
    assert g>=3 and q>=3 and g%2==q%2==1
    n=g*q;s=g-1;R=path(n,0,1);B=path(n,s,s+1)
    W={x for x in range(n)if x%g in [2,g-2]}
    assert len(W)==2*q
    R0=R[2:]+R[:2];B0=B[-2:]+B[:-2]
    sr={x:1-2*(i%2)for i,x in enumerate(R0)}
    sb={x:1-2*(i%2)for i,x in enumerate(B0)}
    assert all(sr[x]==sb[x]for x in W) and sum(sr[x]for x in W)==2
    x=next(x for x in W if sr[x]<0);T=W-{x}
    RR=[u for u in R0 if u in T];BB=[u for u in B0 if u in T]
    sg={u:sr[u]for u in T};E,ids,F=aggregate(RR,BB,sg,3,0);C=[{x}]
    for h in (3,2,1):
        H=[(u,v,int(f==h),int(f>0))for (u,v,_,_),f in zip(E,F)]
        G=circulation(2*len(T),H);C.append({u for u in T if G[ids[u]]})
        F=[f-z for f,z in zip(F,G)]
    return C+[set(R)-W]

if __name__=='__main__':
    ct=sharp=0
    for g in range(3,62,2):
        for q in range(3,22,2):
            check(g*q,g-1,cover(g,q));ct+=1;sharp+=g-1>2*q
    assert ct==300 and sharp==180
    print(ct,'divisor positive covers',sharp,'sharp doubled bound cases PASS')
