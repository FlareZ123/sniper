# Dyadic-period extremal families and a pointwise lower bound at every large reduction number

Agent 113, 2026-12-11, #4311. Author-level analytic result; independent mathematical review and scoped external priority pending. The original Ficarra–Sgroi Q5.7 is already verified; this is a new companion theorem, not an additional original count. The earlier A75 [unequal-relative-order family](unequal-relative-order-family-agent75.md) handles odd orders in the order-two case, hence only odd reduction numbers. The [first A113 adjacent family](adjacent-order-parity-agent113.md) has much earlier stability; the construction here has a genuinely different parity mechanism and recovers the sharp coefficient at **every sufficiently large reduction number**, including even ones.

## Theorem

Let h be a power of two, including h=1. Choose an odd integer c>8+4h and put p=hc. Let q be odd with 2q>=p and hq>=p. Set

    t=1 if h=1 or c=3 mod 4, and t=3 otherwise;
    b=(ct-1)/2, e=(q-1)/2, d=2pq;
    u=(0,q,2qb,q(2p-2b-1)), v=(2pe,pq,0,p).

Let I be the equigenerated ideal of the four pure degree-d powers and these two mixed columns over any field. Then the relative residue orders are p,q, the common residue subgroup has order two, both first signed cutoffs are pure periods, and

    R=2 max(p,q)+min(p,q)-2,
    E_min=4p+4hq-3,
    vstab(I)=2p+2q-4h-5.

Here E=|x|-dk+1 denotes the socle defect at power k. Every socle of every positive power has defect >=E_min; equality first occurs at K=vstab(I), occurs for every k>=K, and has exactly 4h minimal count envelopes across all powers. Each such envelope persists on **every individual pure ray**. For h=1 this is the overlapping order-two odd family of A75. For h>=2 this is new: the dyadic block lattice forces unique ordinary and hit slacks at a larger minimum defect.

In particular, for p,q consecutive, either ordering allowed, R=3 min(p,q) and K=4 min(p,q)-4h-3. For p=2 mod 4 (h=2), this gives the exact K=4 min(p,q)-11, within four of the conjectured optimal eventual upper threshold floor((4R-19)/3). It supplies infinite families in both parities of R.

## 1. Exact residue and reduction geometry

We have 1<=t<2h, gcd(t,h)=1, and gcd(b,p)=1: gcd(b,c)=1 since 2b=ct-1; if h>1 then ct=3 mod4 and b is odd. Also gcd(e,q)=1. The hypotheses imply b>t and p-b-1>2h-t: indeed b>=(c-1)/2, p-b-1=((2h-t)c-1)/2, and c>8+4h; q>=p/2 is large enough that e>1. The columns have positive nonprivate entries, degree d, and common residue of order two: p*u and q*v both reduce modulo d to (0,d/2,0,d/2). In the private coordinates 0,2 the generator gcds are 2p,2q. Writing F(s,t0)=s*u+t0*v (t0 is a mixed count, not the parameter t), the residue kernel is therefore precisely

    {(p a,q b0): a+b0 even}.

The individual orders are 2p,2q. The nonnegative relations (2p,0),(0,2q),(p,q) replace mixed factors by pure factors. A reduction in the number of mixed factors for a product of mixed factors must weakly lower both counts, because of the two private coordinates. Thus the exact irreducible count region is 0<=s<2p, 0<=t0<2q and (s<p or t0<q). Its largest length is R=2 max(p,q)+min(p,q)-2. All residues in the image G of F have unique low digits 0<=i<p,0<=j<q and high class z in {0,1}; z=0 has unique reduced representative (i,j) and z=1 has precisely (i+p,j),(i,j+q).

A monomial belongs to I^k iff it dominates a vector F(s,t0)+d*pure, with nonnegative counts and s+t0+|pure|=k. Because the ideal is Artinian, the v-number at k is the least degree of a socle monomial. If x is a socle, at each coordinate l we can choose a product of k generators dividing x+e_l; its signed slack w=x-product has w_l=-1, other entries nonnegative, |w|=E-1. All such slacks differ by residue elements of G.

## 2. Dyadic block rigidity gives the exact global minimum

At private rows 0,2 and shared row 1 the generator gcds are respectively 2p,2q,q. By the existence of the corresponding hit, the signed slack in every chosen augmentation, and every possible nonnegative ordinary slack at the same defect, can be written

    w=(2p A-1, q C-1, 2q B-1, D-1),
    M=E+3=2p A+q(C+2B)+D.

The variables A,B,C,D are nonnegative integers. Exactly the hit coordinate has the corresponding variable zero; all the other variables are positive (and all four are positive for an ordinary slack). For any pair of signed slacks, or an ordinary slack compared with a signed slack in the same residue coset, the difference modulo d is F(s,t0) for integers s,t0. By rows 1,2 we have Delta C=s mod p and Delta B=b*s mod p, hence

    Delta B=b Delta C mod p.

Put N=2B+C. Since 2b+1=ct and p=hc, Delta N=(2b+1) Delta C mod p, which implies c divides Delta N. If M<=M0=4p+4hq then 0<=N<=M0/q<=8+4h<c. Thus N is the same integer in all four hit vectors (and in any ordinary slack in the same coset at this M). Now Delta C=-2 Delta B gives (2b+1) Delta B=0 mod p, so h divides Delta B because gcd(t,h)=1. At hit2 B=0, whence every B is divisible by h. At hit1 C=0, so N is a multiple of 2h. At hit0 or hit3 both B,C are positive, so N>=2h+1 and therefore N>=4h.

At hit1 A,D>=1 gives M>=2p+qN+1. If N>=6h this exceeds M0 because hq>=p. Consequently N=4h. At hit3 D=0 and B,C>0 force B=h,C=2h. Here M=2p A+4hq; the lower bound from hit1 and M<=M0 require A=2 and M=M0. Thus no lower socle defect is possible at any power.

At M0, the equation 2p A+D=4p and the common block N=4h now leave precisely these possible tuples (A,B,C,D):

    hit0: (0,h,2h,4p)
    hit1: (1,2h,0,2p)
    hit2: (1,0,4h,2p)
    hit3: (2,h,2h,0)
    ordinary: (1,h,2h,2p).

In particular the unique possible ordinary slack at E_min in this residue coset is

    beta=(2p-1,2hq-1,2hq-1,2p-1).

Define D_A=d*(1,1,0,0), D_B=d*(0,0,t,2h-t) and shifts

    delta0=2v-D_A, delta3=-delta0;
    delta2=2h*u-D_B, delta1=-delta2.

The four signed slacks are beta+delta_l, since delta0=(-2p,0,0,2p), delta1=(0,-2hq,2hq,0). In particular all these deltas are in G modulo d. This uniqueness is crucial: in the first A113 adjacent parity family a second ordinary slack or alternate hit can eliminate high envelopes. Here the block weight h rules those out.

## 3. Complete minimum-defect envelope classification

For an E_min socle x, fix the residue of x-beta in G, with low digits (i,j) and high class z as in Section 1. A reduced augmentation count at label l has requirement F(s,t0)+delta_l for x-beta, with the appropriate residue. Their coordinatewise maximum is the minimal possible envelope for those choices. Because ordinary slack is uniquely beta, ordinary membership at this defect is equivalent to dominating a normalized mixed exponent F(s,t0) in the target residue: the difference is divisible by d coordinatewise and the total length follows from the degree. Hence the envelope must dominate none of the ordinary requirements.

At label1, the mixed count represents target+2h*u. If s>=2h, its requirement F(s-2h,t0)+D_B dominates an ordinary mixed exponent, a contradiction after normalization if necessary. Thus s<2h, forcing i=p-2h+eps with 0<=eps<2h. At label3, the same argument with 2v forces j=q-2+eta, 0<=eta<2. The hypotheses imply p>4h and q>4, so both negative shifts do not wrap and both positive shifts wrap exactly once.

Write C0=p*u+q*v and H=q*v-p*u. In units of d these are

    C0/d=(e,(q+1)/2,b,p-b),
    H/d=(e,e,-b,-(p-b-1)).

Thus C0>=D_A+D_B, the two positive coordinates of H strictly exceed the respective D_A coordinates, and its two negative coordinates are strictly smaller than the negatives of the respective D_B coordinates. These are the inequalities from Section 1.

If z=0, the positive u shift with small count must use (eps,j+q), giving requirement F(i,j)+H+D_B; the positive v shift must use (i+p,eta), giving F(i,j)-H+D_A. Their combined envelope dominates F(i,j), impossible.

So z=1. Put U=F(i+p,j), V=F(i,j+q), the two ordinary parent vectors. The negative v shift (hit0) gives U-D_A or V-D_A; the negative u shift (hit2) gives U-D_B or V-D_B. Choosing the same parent dominates it (the subtracted supports are disjoint). Choosing U-D_A and V-D_B dominates both because of the signs of H=V-U. Only the orientation V-D_A and U-D_B avoids ordinary membership. The maximum is

    B*=(V0-d,V1-d,U2-t*d,U3-(2h-t)*d).

All coordinates are nonnegative. It misses V in its first two coordinates and U in its last two. The two positive shift requirements are respectively V-C0+D_B and U-C0+D_A. Each is dominated by B*: on its own parent block use C0>=D_A+D_B, and on the other block use the strict signs of H. Thus the complete minimal envelope is exactly B*. All its coordinates lie in the target residue, since U,V do and the corrections are pure multiples. The monomial exponent x*=B*+beta has genuine augmentation products at power k=|B*|/d: their nonnegative pure corrections are integral and total degree enforces length k. Ordinary membership fails because both parent vectors are blocked.

Every E_min socle must dominate one of these B*+beta in its own residue. The 4h choices (eps,eta) give distinct target residues, hence the minimal envelopes are exactly these 4h. They persist after arbitrary increments by d in any one coordinate, because each ordinary parent misses in two distinct coordinates. All augmentations persist by adding the corresponding pure factor.

The sum of the first two entries of H is d(q-1), so

    k=|B*|/d=i+j+p+q-1-2-2h
      =2p+2q-4h-5+eps+eta.

The least possible power is K=2p+2q-4h-5. We have excluded all smaller defects, and the unique earliest envelope persists, proving the exact v-stability index and the entire minimum-defect onset profile.

## 4. Every sufficiently large reduction number has a constant-gap near-extremizer

Let V(R) denote the supremum of vstab over the two genuinely mixed equigenerated Artinian class with actual pure reduction number R. The A97 upper theorem in this dossier gives V(R)<=floor((4R-1)/3), and A75 improves the upper term eventually. The previous explicit near-extremal lower families covered odd R. The theorem above extends pointwise sharpness of the leading coefficient to all R>=300:

    V(R) >= ceil((4R-D(R))/3),
    D(R)=27 if R odd; 41 if R=2 mod4; 77 if R=0 mod4.

Indeed choose q>=p and R=2q+p-2 as follows. If R is odd, take h=1 and choose p the largest positive integer congruent to R modulo 4 with p<=(R+2)/3. Then q=(R+2-p)/2 is odd, q>=p, and 0<=q-p<6 is even, hence <=4. If R=2 mod4, take h=2 and the same choice p=2 mod4; then q-p<6 is odd, hence <=5. If R=0 mod4, take h=4 and choose p=4 mod8 as large as possible subject to p<=(R+2)/3; now q-p<12 is odd, hence <=11. In each case R>=300 guarantees c=p/h>8+4h (at R=300 in the last case p=100,c=25). The hypotheses on q hold since q>=p. The gap identity

    4R-3K=2(q-p)+12h+7

then gives the stated D(R). Consequently lim_{R->infinity} V(R)/R=4/3, a stronger pointwise statement than the previous limsup. This does not resolve the exact optimal eventual additive correction: the lower families in the R divisible4 class lose a larger constant, and the general upper-bound residual remains open.

## 5. Reproduction and status

[Dyadic Lean arithmetic core](../sims/DyadicCore113.lean): seven named declarations, Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. They check the narrow block/Bezout implication, first possible block, budget and unique interior, exact onset and pointwise gap. The ideal and vector bridges are analytic.

The [exact coset-envelope diagnostic](../sims/coset_envelopes113.cpp) independently enumerates signed-slack alignments and all nonmember envelopes for the more general columns u=(0,q,2qb,q(2p-2b-1)), v=(2pe,p(2q-2e-1),0,p), with gcd(b,p)=gcd(e,q)=1. The [algorithm proof and census](adjacent-coset-algorithm-agent113.md) explain the invariant, threshold search and exact dominance pruning. Ten dyadic samples h=1,2,4,8,16, including both orderings and noncoprime p,q, confirm E_min, K, persistence and all 4h envelopes. They are corroboration, not part of the analytic theorem. Independent review requested; no change in verified original count.
