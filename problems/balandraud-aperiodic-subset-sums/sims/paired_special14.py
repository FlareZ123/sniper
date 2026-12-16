#!/usr/bin/env python3
"""Exact small-cardinality certificate for the cyclic-four special-pair theorem."""
from math import isqrt

def F(m): return 1+(m+1)**2//4
def Q(c,N):
    d,r=divmod(c,N)
    return 1+(N-r)*(F(d)-1)+r*(F(d+1)-1)

# All scalar rows of the one-pair lift in groups of order 4 mod 8 below 100.
rows=[]; nchecks=0
for M in range(4,100,8):
    for m in range(2,2*isqrt(M)+3):
        if F(m)<=M//2+1 or F(m-1)>=M:continue
        for N in range(2,M,2):
            if M%N:continue
            q=M//N
            for a in range(min(m,N-2)+1):
                if F(a)>=N or q*F(a)>=F(m):continue
                nchecks+=1
                c=max(0,m-a-2); z=Q(c,N);B=max(F(a),N//2)
                if z>=q or B*q+(N-B)*z>=F(m):continue
                rows.append((M,m,N,a))
print('small scalar checks',nchecks,'survivors',len(rows))
print('lift pairs',sorted(set((N,a) for M,m,N,a in rows)))
assert nchecks == 936 and len(rows) == 20
assert {(N,a) for M,m,N,a in rows} == {(2,0),(4,2)}
# For a special origin pair, the lift of any outside reserve completed by it must be N=4,a=2.
# For tiny M, only scalar rows with 4,2 survive; ensure special pair removed by t-reserve yields N=2.
# Enumerate M,m < 26 with special pair and outside reserve.  Full Q/P projection has at most (q-1)//2 sign directions.
# All m with possible density and origin occupancy. If no scalar row N=4,a=2, outside reserve contradicts.
# Count weights w1..w8: sum i*w_i = m-2; l_i residual transposed unknown; maximize full-bin capacity;
# exact lower bound on |Y| using three balanced pairs and one repeated layer, plus strong triangular.
profiles=[]; remains=[]

def parts(n,k=8):
    if k==1:
        yield (n,);return
    for a in range(n//k+1):
        for p in parts(n-k*a,k-1):yield p+(a,)

for m in range(4,26):
    for M in range(4,2*F(m),8):
        if F(m)<=M//2+1 or F(m-1)>=M:continue
        q=M//4
        if q*F(2)>=F(m) or q<=1:continue
        # outside reserve lift needed: P itself, origin=2
        if M<100 and (M,m,4,2) not in rows:continue
        D=max(1,M-F(m)+1)
        # z lower with m-4 remaining, 4-layer bound
        if Q(m-4,4)>=q or 4*Q(m-4,4)+3*D>=F(m):continue
        for w in parts(m-2):
            if sum(w)>(q-1)//2:continue
            # if no weight>=4, max bin weight3; reserve could be chosen inside a weight2/3 bin
            if not any(w[3:]):
                if 4*Q(m-4,3)+3*D>=F(m):continue
            # Balance each sign orbit by flipping actual singleton antipodes.
            # Each genuine antipodal pair contributes one element on each side.
            # Choose any nonorigin bin with >=2 distinct actual terms for a reserve;
            # use the strongest certified lower bound among these choices.
            bins=[]
            for i,z in enumerate(w,1):
                for _ in range(z):bins += [i//2,(i+1)//2]
            # For balanced orientation, projected support residual actual sequence has four layers. Choose a P-bin with >=2, delete two.
            # At least one such bin must exist by t-pair persistence; if none, impossible.
            cand=[]
            for i,bi in enumerate(bins):
                if bi<2:continue
                rest=bins.copy();rest[i]-=2
                counts=[sum(x>=l for x in rest) for l in range(1,5)]
                z=1+sum(F(k)-1 for k in counts)
                cand.append(z)
            if not cand:continue
            z=max(cand)
            if z>=q or 4*z+3*D>=F(m):continue
            profiles.append((M,m,w,D))
            if any(w[3:]):
                u=sum(w[2:]);K=m-2-2*u; d,r=divmod(K,3)
                L=u*(u+1)//2+int(u==1 or u%2==0)
                Y=2*L+(3-r)*F(d)+r*F(d+1)-6
                if Y>=q or 4*Y+3*D>=F(m):continue
            remains.append((M,m,w,D))
print('profiles',len(profiles),'remain',len(remains))
assert len(profiles) == 6 and not remains
print('PASS: all special-pair cyclic-four-primary profiles excluded')
