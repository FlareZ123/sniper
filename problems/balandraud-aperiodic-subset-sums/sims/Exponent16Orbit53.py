#!/usr/bin/env python3
"""Exact author-level necessary-condition sieve for BGGH exponent 16.
Uses A11 quotient saturation and A87 involution rigidity for M>=100.
All exclusions use upward-rounded integer Fourier bounds.
"""
from itertools import permutations, product
from functools import lru_cache
from math import isqrt
from collections import Counter

DEN=10**6
SCALE=1<<80
CMAX=900
COS16=(DEN,980786,923880,831470,707107,555571,382684,195092)
# Exact elementary half-angle upper/lower certificates.
assert 2*707106**2<DEN**2<2*707107**2
assert 2*923879**2 < DEN*(DEN+707106)
assert 2*923880**2 > DEN*(DEN+707107)
assert 2*382683**2 < DEN*(DEN-707107)
assert 2*382684**2 > DEN*(DEN-707106)
for r,j,s in [(1,923880,1),(3,382684,1),(5,382683,-1),(7,923879,-1)]:
    assert 2*COS16[r]**2>DEN*(DEN+s*j)
assert COS16[1]<981000
assert 923880*DEN<981000**2 and 707107*DEN<981000**2

def F(m): return ((m+1)**2)//4+1

def ceildiv(a,b): return -(-a//b)

def mul(a,b): return ceildiv(a*b,SCALE)

# For m>=900, (M-1) <= 2F(m)-3 < (m+2)^2/2,
# and each active nontrivial character has magnitude <=(.981)^floor(3m/4).
# Check the four base values and step m -> m+4.
for m in range(900,904):
    k=3*m//4
    assert (m+2)**2*981**k < 2*1000**k
# (m+6)^2/(m+2)^2 decreases in m.
assert (906**2)*981**3 < (902**2)*1000**3

# Powers of certified upper bounds. Upward rounding preserves all inequalities.
POW=[]
for num in COS16:
    p=[SCALE]
    for _ in range(2*CMAX): p.append(ceildiv(p[-1]*num,DEN))
    POW.append(p)

@lru_cache(None)
def cap(M,m,j):
    q=1<<j
    # F(k) <= min(M/q-1, floor((F(m)-1)/q))
    H=min(M//q-1,(F(m)-1)//q)
    if H<1:return -1
    return isqrt(4*H-1)-1

def rank_count(ranks,j):
    return 1<<sum(ranks[:j])

def v2(x):
    return (x&-x).bit_length()-1

@lru_cache(None)
def group_data(M,h,e,q,killK):
    # K-cosets lie in the same residue mod q if chi kills K,
    # and otherwise in a common residue mod q/2.
    Q=q if killK else q//2
    B=e*M//(Q*h)
    if M%(Q*h):
        raise ValueError((M,h,e,q,killK))
    L=q.bit_length()-1
    gs=[(max(0,B-e),(0,),L)]
    # r modulo Q, collapse r and -r into one orbit.
    for r in range(1,Q//2+1):
        if killK and r==q//2: continue # active excludes -1
        mult=1 if 2*r==Q else 2
        opts=(r,) if killK or 2*r==Q else (r,Q-r)
        gs.append((mult*B,opts,v2(r)))
    return tuple(gs)

@lru_cache(None)
def orbit_bound(M,m,h,e,q,killK):
    """Maximise a convex Galois-orbit moment over laminar occupancy caps.
    Each possible vertex is a greedy group ordering; each split radius
    can be taken entirely at either endpoint by convexity.
    """
    gs=group_data(M,h,e,q,killK)
    L=q.bit_length()-1
    caps=tuple(cap(M,m,j) for j in range(1,L+1))
    if min(caps)<0:return (0,0)
    # Distinct greedy mass vectors, valid even when group capacities are zero.
    vertices=set()
    for perm in permutations(range(len(gs))):
        rem=m; left=list(caps); ns=[0]*len(gs)
        for i in perm:
            C,_,val=gs[i]
            z=min([rem,C]+left[:val]); ns[i]=z;rem-=z
            for j in range(val):left[j]-=z
        if rem==0: vertices.add(tuple(ns))
    if not vertices:return (0,0)
    # j and -j have the same cosine magnitudes; take one representative.
    units=tuple(range(1,q//2,2))
    mx1=mx2=0
    for ns in vertices:
        choices=[opts if n else opts[:1] for n,(_,opts,_) in zip(ns,gs)]
        for rr in product(*choices):
            # Moment bounds for all representatives of the unit orbit.
            tot1=tot2=0
            for j in units:
                z1=z2=SCALE
                for n,r in zip(ns,rr):
                    if not n or not r:continue
                    k=(j*r)%q;k=min(k,q-k)*(16//q)
                    z1=mul(z1,POW[k][n]);z2=mul(z2,POW[k][2*n])
                tot1+=z1;tot2+=z2
            mx1=max(mx1,ceildiv(tot1,len(units)))
            mx2=max(mx2,ceildiv(tot2,len(units)))
    return mx1,mx2


def involution_profiles(ranks,m,M):
    """Enumerate all possible E intersections with 2^jG, j=0..4.
    ranks=(d,c,b,a). E can be a subgroup of dimension 0,1,2 (A87).
    """
    h=1<<ranks[0]
    D=M-min(F(m),M)+1
    d0=sum((1<<j)*r for j,r in enumerate(ranks))
    # e=1, no involution differences
    if m<=M//h-1:yield (0,0,0,0,0),0
    # e=2 or e=4: near-invariance and relative zero-sum-free bound.
    if 2*m-3-4*D<0:return
    v=isqrt(2*m-3-4*D)
    v-=((v-m)&1)
    if v<0:return
    pairs=(m-v)//2
    layers=tuple(ranks[j]-(ranks[j+1] if j<3 else 0) for j in range(4))
    for r in (1,2):
        e=1<<r
        if m>e*(M//h-1):continue
        if r==2 and 12*D>2*m+1:continue
        for k in product(*(range(min(r,dim)+1) for dim in layers)):
            if sum(k)!=r:continue
            f=tuple(sum(k[j:]) for j in range(4))+(0,)
            height=max(j for j in range(4) if k[j])
            if pairs>d0-(1<<height):continue
            yield f,pairs


def candidate_rows():
    for d in range(1,19):
        for c in range(1,d+1):
            for b in range(1,c+1):
                for a in range(1,b+1):
                    M=1<<(a+b+c+d);h=1<<d
                    if M<100 or M>2*F(CMAX):continue
                    # F(m) > M-M/h and F(m-1)<M.
                    for m in range(max(1,isqrt(4*(M-M//h))-1),min(CMAX-1,isqrt(4*M-5))+1):
                        if not (F(m)>M-M//h and F(m-1)<M and F(m)>M//2+1):continue
                        if m>M-h:continue
                        yield (a,b,c,d,m,M)



# Ratio bounds: high/low phase pairs in exact order 16 or 8.
# Lower bounds via half-angle inequalities.
assert 2*980700**2 < DEN*(DEN+923879)
assert 2*831400**2 < DEN*(DEN+382683)
assert 555571*DEN < 670000*831400
assert 195092*DEN < 670000*980700
assert 382684*DEN < 415000*923879
assert 415000<670000
assert 831470*DEN < 850000*980700
assert 707107<850000
RATIO=[]
for num in (670000,850000,415000):
    p=[SCALE]
    for _ in range(2*CMAX):p.append(ceildiv(p[-1]*num,DEN))
    RATIO.append(p)

@lru_cache(None)
def dist_bound(N,delta,L,ratio,t):
    """Sum bound for N words of min distance delta, min weight L.
    Uses the minimum-weight word and convexity on either side of delta/2.
    Returns SCALE times an upper bound.
    """
    pp=RATIO[ratio]
    if N==1 or delta<=0:return N*pp[t*L]
    candidates={L,max(L,delta//2),max(L,(delta+1)//2)}
    return max(pp[t*w]+(N-1)*pp[t*max(w,delta-w)] for w in candidates)

@lru_cache(None)
def layer_rank_min(M,m,d,k):
    if k==0:return 0
    for l in range(d):
        if k<=cap(M,m,d-l):return l
    return d


assert 707107*DEN < 850000**2

def mean_envelope(vals,N,T):
    """Bound sum of N values with integer abscissae, sum abscissae <=T.
    Exact upper convex-hull segment test; all arithmetic integral.
    vals is list (u, bound), includes every possible u (zero if inactive).
    """
    if N==0:return 0
    low=[(u,v) for u,v in vals if N*u<=T]
    high=[(u,v) for u,v in vals if N*u>T]
    if not low:return 0 # impossible class-count profile
    mx=N*max(v for u,v in low)
    # The upper concave envelope. All extreme solutions use <=2 abscissae.
    for i,x in low:
        for j,y in high:
            if y<=x:continue
            z=ceildiv(x*(N*j-T)+y*(T-N*i),j-i)
            if z>mx:mx=z
    return mx

@lru_cache(None)
def capacity_nested(a,b,c,d,m,M,e,t,weighted=False):
    A=cap(M,m,1); umin=m-A
    C2,C3,C4=(cap(M,m,j) for j in (2,3,4))
    h=1<<d
    # For exact order 4: eta has 2 cells, each of capacity e M/(2h).
    B=e*M//(2*h); vals4=[]
    for u in range(umin,m+1):
        k=m-u; z=0
        if u<=B and k<=min(C2,B-e):
            l=layer_rank_min(M,m,d,k)
            z=(1<<(d-l))*POW[4][t*u]
        vals4.append((u,z))
    T4=mean_envelope(vals4,(1<<c)-1,m*(1<<(c-1)))
    # Order 8: theta=chi^2 kills K; odd category +/-1, even nonzero 2.
    B=e*M//(4*h); vals8=[]
    for u in range(umin,m+1):
        z=0
        if u<=2*B:
            for v in range(max(0,m-u-min(C2,C3,B-e)),min(B,m-u)+1):
                k=m-u-v
                l=layer_rank_min(M,m,d,k)
                hh=mul(POW[2][t*u],POW[4][t*v])
                D=dist_bound(1<<(d-l),m-A-v,0,2,t)
                z=max(z,mul(hh,D))
        vals8.append((u,(1<<c)*z))
    T8=mean_envelope(vals8,(1<<b)-1,m*(1<<(b-1)))
    # Order 16: theta=chi^2 kills K; odd +/-1 and +/-3, v=+/-2, w=4.
    B=e*M//(8*h); vals16=[]
    P=1<<(b-1)
    for u in range(umin,m+1):
        z=0
        if u<=4*B:
            K=max(0,2*m-u-2*C2)
            if not weighted or P==1:
                want={0}; cuts=[0]
            else:
                step=max(1,(K+15)//16)
                cuts=list(range(0,(K+1)//2+1,step))
                if cuts[-1]!=(K+1)//2:cuts.append((K+1)//2)
                want={0,K}
                for lo,hi in zip(cuts,cuts[1:]):want.update((lo,max(hi,K-hi)))
                want.add(cuts[-1]);want.add(max(cuts[-1],K-cuts[-1]))
            Bs={E:0 for E in want}
            for v in range(max(0,m-u-C2),min(2*B,m-u)+1):
                r=m-u-v
                kmax=min(r,C3,C4,B-e)
                kmin=max(0,r-B)
                if kmax<kmin:continue
                wmin=r-kmax;wmax=r-kmin
                l=layer_rank_min(M,m,d,kmin)
                D1=dist_bound(1<<(d-l),m-A-wmax,0,0,t)
                hh=mul(mul(POW[1][t*u],POW[2][t*v]),D1)
                for E in want:
                    L=max(2*wmin+max(0,u-2*B),E-2*v)
                    D2=dist_bound(1<<c,m-A-v,L,1,t)
                    Bs[E]=max(Bs[E],mul(hh,D2))
            if not weighted or P==1:z=2*P*Bs[0]
            else:
                z=2*max([Bs[lo]+(P-1)*Bs[max(hi,K-hi)] for lo,hi in zip(cuts,cuts[1:])]+[Bs[cuts[-1]]+(P-1)*Bs[max(cuts[-1],K-cuts[-1])]])
        vals16.append((u,z))
    T16=mean_envelope(vals16,(1<<a)-1,m*(1<<(a-1)))
    return T4,T8,T16

def run_capacity():
    counts=Counter(); survivors=[]; base_rows=list(candidate_rows())
    print('base scalar rows',len(base_rows),flush=True)
    for a,b,c,d,m,M in base_rows:
        ranks=(d,c,b,a);h=1<<d;D=M-min(F(m),M)+1
        for f,pairs in involution_profiles(ranks,m,M):
            e=1<<f[0];counts['profiles']+=1
            totals=[]
            for j in (2,3,4):
                q=1<<j
                N=rank_count(ranks,j)-rank_count(ranks,j-1)
                K=rank_count(ranks[1:],j)-rank_count(ranks[1:],j-1)
                E=rank_count(ranks,j)//(1<<(f[0]-f[j]))-rank_count(ranks,j-1)//(1<<(f[0]-f[j-1]))
                A1=A2=0
                if K:
                    A,B=orbit_bound(M,m,h,e,q,True)
                    A1+=K*A;A2+=K*B
                if N>K:
                    A,B=orbit_bound(M,m,h,e,q,False)
                    A1+=(E-K)*A+(N-E)*min(A,ceildiv(SCALE,1<<pairs))
                    A2+=(E-K)*B+(N-E)*min(B,ceildiv(SCALE,1<<(2*pairs)))
                totals.append((A1,A2))
            tot1=sum(x[0] for x in totals);tot2=sum(x[1] for x in totals)
            if tot1<SCALE:counts['orbit_inversion']+=1;continue
            if min(F(m)-1,M-1)*(SCALE+tot2)<M*SCALE:
                counts['orbit_parseval']+=1;continue
            nb1=capacity_nested(a,b,c,d,m,M,e,1)
            nb2=capacity_nested(a,b,c,d,m,M,e,2)
            tot1=sum(min(x[0],y) for x,y in zip(totals,nb1));tot2=sum(min(x[1],y) for x,y in zip(totals,nb2))
            if tot1<SCALE:counts['capacity_inversion']+=1;continue
            if min(F(m)-1,M-1)*(SCALE+tot2)<M*SCALE:
                counts['capacity_parseval']+=1;continue
            w1=capacity_nested(a,b,c,d,m,M,e,1,True)
            w2=capacity_nested(a,b,c,d,m,M,e,2,True)
            nb1=tuple(min(x,y) for x,y in zip(nb1,w1));nb2=tuple(min(x,y) for x,y in zip(nb2,w2))
            tot1=sum(min(x[0],y) for x,y in zip(totals,nb1));tot2=sum(min(x[1],y) for x,y in zip(totals,nb2))
            if tot1<SCALE:counts['weighted_inversion']+=1;continue
            if min(F(m)-1,M-1)*(SCALE+tot2)<M*SCALE:
                counts['weighted_parseval']+=1;continue
            survivors.append((a,b,c,d,m,M,f,pairs,tot1/SCALE,tot2/SCALE))
    print('counts',counts,flush=True)
    assert len(base_rows)==665 and counts==Counter({'profiles':539,'orbit_inversion':236,'orbit_parseval':68,'capacity_inversion':63,'capacity_parseval':22,'weighted_parseval':14})
    assert len(survivors)==136 and len(set(x[:6] for x in survivors))==82
    print('surviving profiles',len(survivors),'rows',len(set(x[:6] for x in survivors)),flush=True)
    assert max(x[4] for x in survivors)==255 and max(x[5] for x in survivors)==16384 and max(x[3] for x in survivors)==5
    print('m max',max(x[4] for x in survivors),'M max',max(x[5] for x in survivors),'d max',max(x[3] for x in survivors),flush=True)
    print('by M',Counter(x[5] for x in survivors),flush=True)
    print('by e',Counter(1<<x[6][0] for x in survivors),flush=True)
    for x in survivors:print(*x)
    return survivors

if __name__=='__main__':run_capacity()
