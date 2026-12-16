# Consecutive relative orders: an exact parity-corrected family

Agent 113, 2026-12-11, #4311. Author-level analytic companion, independent review and external priority pending. The original Ficarra–Sgroi Q5.7 is already verified; this is not another original count.

## Theorem

Let r>=1, P even, Q=P-1, P>16r^2+4r, and gcd(P/2-r,P)=1. Put d=2PQ and work over any field in four variables with the degree-d pure powers and mixed exponent columns

    u=(0,Q,Q(P-2r),Q(P+2r-1)),
    v=(P(Q-1),PQ,0,P).

Then the two relative residue orders are P,Q, their common residue subgroup has order two, and both first signed cutoffs are pure periods. For the pure-power reduction,

    R=2P+Q-2=3Q,
    E_min=4rP+(4r+2)Q-3,
    vstab(I)=P+2Q-4r-2=R-4r-1.

Here E=|x|-dk+1 is the defect of a socle exponent at power k. No defect smaller than E_min occurs at any positive power; E_min first occurs at K=vstab and persists at every subsequent power. In particular r=1 covers all sufficiently large P divisible by four; r=2 covers all sufficiently large P congruent to two modulo four. Thus this explicit consecutive-order analogue of the A75 odd-order family is never a near-extremizer, even though its reduction number is in the formerly residual R=0 mod 3 class. The reason is a new multiple-ordinary-slack and alternate-hit phenomenon, not a local pure-descent bound.

## 1. Exact normalized mixed count set

Let F(s,t)=s*u+t*v and let G be its residue image modulo d. A monomial belongs to I^k iff it dominates F(s,t)+d*p with s,t>=0, p coordinatewise nonnegative integral and s+t+|p|=k. Since I is Artinian, the v-number is exactly the least socle degree.

The private rows 0 and 2 have generator gcds 2P and 2Q respectively: gcd(Q-1,2Q)=2 and gcd(P-2r,2P)=2 by hypothesis. Thus a residue relation forces Q|t and P|s. The vectors P*u and Q*v modulo d have the same nonzero order-two residue, supported on shared rows 1 and 3. Hence the kernel is exactly

    {(P i,Q j): i+j even}.

The mixed orders are 2P,2Q, the common order is two, and the reductions (2P,0),(0,2Q),(P,Q) replace the indicated mixed factors by pure factors. Conversely an equal-exponent expression with more pure factors must weakly lower both mixed counts, by the private rows; its count difference is one of these nonnegative kernel relations or their sums. Thus the exact irreducible region is 0<=s<2P, 0<=t<2Q, with s<P or t<Q. In particular both first cutoffs are pure periods, and R=2P+Q-2. Every residue of G has low digits 0<=i<P, 0<=j<Q and high class z=0 or1: z=0 has unique reduced representative (i,j), while z=1 has precisely (i+P,j),(i,j+Q).

## 2. Global signed-slack minimum: a half-period invariant

For any socle x at power k, choose a length-k product witnessing each augmentation x+e_l, and let w^(l) be x minus that product. Each w has w_l=-1, other entries nonnegative, total E-1; all four w lie in a single residue coset of G. In particular the private gcds and the gcd Q in row 1 imply a common representation

    w0=2P A-1, w1=Q C-1, w2=2Q B-1,
    w3=M-1-2P A-Q(C+2B), M=E+3,

with nonnegative integers A,B,C. At the hit of rows 0,1,2 respectively A,C,B is zero; these are positive at the other hits. The row-3 hit is exactly w3=-1.

Suppose M<=M0=4rP+(4r+2)Q. For any two slacks, write their difference modulo d as F(s,t). Rows 1 and 2 imply, by reduction modulo P after division by Q,

    Delta C = s mod P,
    Delta B = (P/2-r)s mod P,

so Delta(B+rC)=(P/2) Delta C mod P. On the other hand C+2B<=M0/Q=8r+2+4r/Q, hence C+2B<=8r+2 since Q>4r. Therefore 0<=B+rC<=r(8r+2)<P/2. A difference of such integers which is a multiple of P/2 must vanish. Consequently N=B+rC is the same integer at every hit and C has the same parity. At hit1 C=0, so C is even throughout; at hit2 B=0, so N is a multiple of 2r. At hit0 or3, C>=2 and B>=1; thus N>=4r.

At hit1 we have C=0,B=N,A>=1,w3>=0, implying M>=2P+2QN+1. If N>=6r this exceeds M0 (difference at N=6r is 4rQ+3-4r>0). Hence N=4r. At hit3 C>=2 even and B>=1, so C=2,B=2r. The equality w3=-1 yields M=2P A+(4r+2)Q. Together with the hit1 lower bound this implies A>=2r: for A<=2r-1 the two bounds would require (4r-2)P>=2P+(4r-2)Q+1, contradicted by P=Q+1>4r. The upper bound forces A<=2r. Thus M=M0; no smaller E can occur at any power.

The complete allowable tuples (A,C,B) at equality are now explicit:

    hit0: (0,2,2r)
    hit1: (1,0,4r)
    hit2: (A,4,0), 1<=A<=4r-2
    hit3: (2r,2,2r).

For hit1 the remaining slack is 4r-3 at A=1 and negative for A>=2. For hit2 the upper bound follows from w3=(8r-2)P-(4r-1)-2PA>=0; every indicated A satisfies it. A nonnegative ordinary slack of total E_min-1 in the same residue coset obeys the same gcd and half-period restrictions by comparison with the four signed slacks (all its coordinates are bounded by E_min-1). It must have C=2,B=2r and 1<=A<=2r-1. Thus the ordinary slacks are exactly among

    beta+j*delta3, 0<=j<=2r-2,
    beta=(2P-1,2Q-1,4rQ-1,(4r-2)P-1),
    delta3=(2P,0,0,-2P).

The displayed vectors all have the required coset once one does, by the identities below.

## 3. Exact first occurrence

Set D_A=d*(1,1,0,0), D_B=d*(0,0,1,1) and

    delta3=-2v+D_A,
    delta1=-2u+D_B.

The four hit slacks from Section 2 are beta-delta3, beta+delta1, beta-delta1+j*delta3 (0<=j<=4r-3), and beta+(2r-1)*delta3 respectively. This follows directly by subtracting beta. All deltas have degree zero and are residue elements of G. In particular x-beta has a well-defined target residue in G. Write its low digits i,j0 and high class z as in Section 1.

Each augmentation has a reduced mixed count (s,t) of the required residue. Its lower exponent requirement for x-beta is F(s,t) plus the corresponding delta. The difference is a nonnegative vector divisible by d; all lengths then follow from the degree equation. Likewise ordinary membership at defect E_min is equivalent to dominating one of the ordinary requirements F(s,t)+j*delta3 (0<=j<=2r-2), with the corresponding residue. This uses all possible ordinary slacks, not a uniqueness assumption.

At hit1 the count represents target+2u. If s>=2, its requirement F(s,t)-2u+D_B dominates F(s-2,t), an ordinary requirement for beta, contradiction. Thus s<2, forcing i=P-2+epsilon, epsilon in {0,1}. At hit3 the count represents target+2(2r-1)v. If t>=2, subtract 2v and compare with ordinary slack beta+(2r-2)delta3: the difference is D_A. This gives membership, again impossible. Thus t<2, forcing j0=Q-4r+2+eta, eta in {0,1}. Both positive shifts wrap the corresponding low digit exactly once. Every ordinary shift 0<=j<=2r-2 has low digit j0+2j<=Q-1, with no wrap. Its requirements are therefore the ordinary requirements for beta plus j*D_A. In particular it suffices to block the beta requirements alone.

Write L=PQ, H=Qv-Pu=L*(Q-1,Q-1,-(P-2r),-(P+2r-2)), and C0=Pu+Qv. The first two entries of H strictly exceed the respective D_A entries, and the last two are strictly smaller than the negatives of D_B; C0 dominates D_A+D_B, using P>16r^2+4r.

If z=0, the positive u shift is forced to use counts (epsilon,j0+Q), yielding F(i,j0)+H+D_B. The positive v shift is forced to use (i+P,eta), yielding F(i,j0)-H+(2r-1)D_A. Their combined requirements dominate F(i,j0), an ordinary requirement. Thus z=1 is necessary.

For z=1 denote the two ordinary parent exponents by

    U=F(i+P,j0), V=F(i,j0+Q).

At hit0 the negative v shift does not wrap and yields U-D_A or V-D_A. This gives the lower power bound

    k=|x-beta|/d >= min(|U-D_A|,|V-D_A|)/d
                   =i+j0+Q-2
                   >=P+2Q-4r-2=K.

Here | | is coordinate sum, also when a signed requirement has a negative entry.

The lower bound is attained. Take epsilon=eta=0, i=P-2, j0=Q-4r+2, and set B_env=V-D_A, x=B_env+beta. All coordinates are nonnegative and |x|=dK+E_min-1. Select the following four normalized augmentation counts:

    hit0: (i,j0+Q-2), slack beta-delta3;
    hit1: (0,j0), slack beta+delta1;
    hit2: (i-2,0), slack beta-delta1+(2r-1)delta3;
    hit3: (i,0), slack beta+(2r-1)delta3.

The hit2 choice corresponds to A=2r in its allowed interval, the crucial alternate private hit. Their four requirements for x-beta are, in order,

    V-D_A,
    V-C0+D_B,
    V-2Qv+(2r-1)D_A-D_B,
    V-2Qv+(2r-1)D_A.

All are dominated by B_env: the second because C0>=D_A+D_B, and the last because 2Qv>=2r D_A on the first two coordinates (Q-1>=2r) and is nonnegative elsewhere; the third is smaller still. They are congruent to V modulo d. Thus nonnegative pure corrections give length-K augmentation products exactly.

Ordinary membership fails: B_env misses V in both first coordinates and U in both last coordinates because V-U=H has strictly negative last two entries. As shown above, any other ordinary slack requirement is one of U,V plus a nonnegative j*D_A, so these too are blocked. Thus x is a genuine minimum-defect socle, with the exact onset K. Increasing any single coordinate by any nonnegative multiple of d preserves the defect (at the corresponding increased power) and membership of all augmentations, while each ordinary parent still has a missing coordinate. This proves persistence and the claimed vstab formula.

## 4. Consequences and reproducibility

For every large odd Q, P=Q+1 even, choose r=1 if P=0 mod4, r=2 if P=2 mod4. The gcd condition follows respectively from gcd(P/2-1,P)=1 and gcd(P/2-2,P)=1. These families differ structurally from the odd P,Q A75 theorem: parity changes the signed-slack minimum and permits a different low-power envelope, despite the same high-class count geometry. This is a genuine exact consecutive-order result, not a proof of the unrestricted P=Q+1 endpoint inequality.

The analytic proof does not depend on finite experiments. [Literal diagnostic](../sims/check_adjacent113.py) enumerates the exact irreducible mixed counts and checks ordinary and four augmented capacities, plus explicit products. Five parameter pairs and three powers each passed (including r=1,2,3). [Lean scalar core](../sims/AdjacentCore113.lean), Lean 4.36.0-rc2, four named declarations checked with --error=hasSorry and standard propext, Quot.sound, Classical.choice only: half-period parity, minimum block multiple, exact budget and onset. The ideal and vector bridges are analytic. Independent review requested; broader adjacent-order and symmetric signed endpoint remain open.
