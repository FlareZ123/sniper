"""Unrestricted fixed-16 rooted-cap dual: complete exact scalar certificate.
Run: python metric16_complete117.py
Only Python's standard library. The analytic proofs are in the manuscript.
"""
from metric16_balanced117 import *
from metric16_profiles117 import sweep
from metric16_refine117 import refine_profiles, refined_Q, qlarge, small, better_Q, partition_min, leaf_data

# Single subdivided edge of K17. Convert the canonical-bead reserve
# to an original-path reserve and use w in [0,1/16].
cc=1-w0+R0/2
lin=b1-cc-1/R0-F(1,2)
quad=b2+1/R0
assert quad>=0 and lin+2*quad/16<0
one_path_margin=bead0+cc+lin/16+quad/16**2-(3*Rroot[2]-(3-A0))
assert one_path_margin>0

# t=18,p=1,J=q=0: unit complement consists of matching edges plus
# either P4 or two P3.  Use the exact unit Laplacian spectra and
# exact terminal resistance, not a generic spectral norm estimate.
HH=F(16,17)+F(2,16)
U1=F(7,18**2)+F(8,16**2)+F(2*(16**2+2),(16**2-2)**2)
U2=F(7,18**2)+F(6,16**2)+F(2,17**2)+F(2,15**2)
margin18=[]
for R,U in [(F(17,127),U1),(F(17,135),U2)]:
    w=R/(2+a+R)
    # The virtual adjustment is decreasing on 0<=z<=w.
    # (1-z)*(w0+(R*(1-z)-3*z)/2)-e(4)*z
    slope=-(w0+R+F(3,2)+e(4));quad=R/2+F(3,2)
    assert slope+2*quad*w<0
    virt=(1-w)*(w0+(R*(1-w)-3*w)/2)-e(4)*w
    margin18.append(3*18*h[16]-(3-A0)-3*(HH+U)+virt-alpha)
assert min(margin18)>0

# Exact 2-vertex shore bound for one virtual edge, all branch degrees 16.
# Apart from its two terminals, every pair's cut has size 30 if it
# contains an internal unit edge. With exactly one terminal the cut
# contains one virtual edge; with both, a possible parallel unit edge
# yields cut size 28. Each exceptional internal edge is counted once.
def prob(c,nonunit_cross,unit_internal):
    mu=max(F(1),(c-nonunit_cross)*w0-1+(w0 if unit_internal else 0))
    return ((c-mu)/(c-1))**(c-1)
a0=prob(30,0,True);a1=prob(30,1,True);a2=prob(28,0,True);a3=max(prob(28,0,False),prob(30,0,False))
def pair_special(t,K):
    if K<28:return F(0)
    if K<30:return F(1)
    excess=t-1-w0*(8*t-1)
    incw=min(F(t-1),30*w0+excess)
    return (t-1)*a0+incw*max(F(0),a1-a0)+max(F(0),a2-a1)+max(F(0),a3-a0)

P=coefficients(30)
@lru_cache(None)
def special_cut(B,t):
    intercept=F(0); slope=F(0)
    for K in range(4,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K);ak=W(K)-d
        if not d:
            Q=refined_Q(t,K,0,1)
            if K>=30:
                Q=min(Q,qlarge(t,K,0,1)+pair_special(t,K)+sum(t//r for r in range(3,min(small(K+2),t//2)+1)))
            elif K>=16:
                Q=min(Q,max(0,((P['rho'][K]*t+2*P['chi'][K](16,1)-P['C'][K])/W(K)).__floor__()))
            intercept+=W(K)*Q
            continue
        Q=better_Q(t,K,0,1)
        if not Q:continue
        A=max(ak*q0-2*d-d/2*max(0,partition_min(t,q0+1)-2) for q0 in range(1,Q+1))
        # Full omitted-edge reserve bound from the all-order lemma.
        A=min(A,P['rho'][K]*t+2*P['chi'][K](16,1)-P['C'][K])
        intercept+=max(F(0),A);slope+=max(F(0),A+d)-max(F(0),A)
    return intercept,slope

def special_reserve(t,B):
    A,z=special_cut(B,t);H,I,theta=leaf_data(B,0,1)
    assert 0<=z<=e(4)
    # At t<=38, the connected unit graph of min degree 15 has
    # diameter <=5 (three disjoint closed neighborhoods along any
    # geodesic of length >=6). Rayleigh then gives w<=40/57.
    vpen=e(4) if t>38 else z+(e(4)-z)*F(40,57)
    return t*H[16]-(F(1,2)-F(2,B)+theta+A+2*I)-vpen

special_t=[33,34,35,36,37,38,85,102,103]
special_margins={t:max((special_reserve(t,B),B) for B in range(24,62,2)) for t in special_t}
assert all(v>alpha for v,B in special_margins.values())
covered={(17,0,2,0,1),(18,1,None,0,0)}|{(t,1,None,0,0) for t in special_t}

if __name__=='__main__':
    checked,first,rows=sweep()
    second,remaining=refine_profiles(rows)
    assert set(remaining)<=covered and len(remaining)==len(set(remaining))
    assert checked==sum(first.values())-first['residual']+sum(second.values())+len(remaining)
    print('one-path margin',one_path_margin,'t18 min margin',min(margin18),flush=True)
    for t,(v,B) in special_margins.items():
        print('single-virtual',t,'B',B,'margin',float(v-alpha),flush=True)
    print('UNRESTRICTED d=16 LOCAL DUAL: every scalar certificate PASS',checked,
          'first-stage',checked-len(rows),'refined',sum(second.values()),'special',len(remaining),flush=True)
