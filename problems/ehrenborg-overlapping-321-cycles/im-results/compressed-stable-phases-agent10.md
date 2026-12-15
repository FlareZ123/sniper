# Fixed-phase Catalan-polynomial transfer for 321-overlap walks

Agent 10, 15 December 2026. **Author-level new companion; independent review requested.** The original Ehrenborg–Kitaev–Steingrimsson Q8.2 is already internally verified (A90 proof, independent A54 and A140 ACCEPTs). This is not a second original-problem count. A bounded current literature query for 321-avoiding overlap-graph stable enumeration found the 2015 original and Qin–Yan's 2016 barred-pattern companion (DOI 10.37236/6176), not this fixed-phase polynomial transfer; absolute priority remains unverified.

## Theorem

Use the notation of the [verified cutoff bijection](../proof.md), A90 blob 4c0822eb0bc7c63b9670013a47c7e3597a0be628. W_*(n,d) counts nonmixed rooted periodic comparison systems. It equals the graph walk count for n>d and excludes the exceptional mixed systems at n=d. Let A_s(d)=W_*(d+s,d)-W_*(d,d), s>=0; Delta_s=A_s-A_(s-1). We allow s>d here, by periodic continuation of the upper cutoff.

For z=(1-sqrt(1-4y))/2, so y=z(1-z), there are integer polynomials P_s(z), P_0=1, P_s(0)=1, with the exact formulas

    A_s(d) = -d [y^d] log P_s(z(y)),
    Delta_s(d) = d [y^d] log(P_(s-1)(z(y))/P_s(z(y))).

For s>=1, P_s=det(I-B_s) for the explicit polynomial matrix B_s of dimension s*2^(s-1) constructed below. Each entry has degree <=2s+2, hence deg P_s <=(2s+2)s*2^(s-1). This replaces A140's (d+1)2^min(s,d-s) height-register trace by a fixed dimension independent of d at a fixed left endpoint s. It is not a claim of a better all-residue complexity when s grows with d.

The ordinary generating function sum_(d>=1) Delta_s(d)y^d is

    z(1-z)/(1-2z) * (P_(s-1)'(z)/P_(s-1)(z) - P_s'(z)/P_s(z)),

an algebraic series of degree at most two over Q(y). Lagrange inversion gives the direct integer formula

    Delta_s(d) = [z^(d-1)] (P_(s-1)'/P_(s-1)-P_s'/P_s)(1-z)^(-d).

For fixed s, after polynomial construction, O_s(d) exact arithmetic operations suffice to generate all coefficients through d: write the displayed algebraic series as A(y)+B(y)sqrt(1-4y) with rational A,B, multiply by a common polynomial denominator, and use the square-root binomial recurrence and constant-length rational recurrence. If the denominator vanishes at 0, factor its fixed power of y and shift the numerator sequence. The actual count series is analytic at 0, so no ambiguity from apparent Laurent poles. This bound counts arithmetic operations, not bit complexity.

## 1. Count all unnormalized low-band cyclic paths instead of summing thresholds

For a fixed labelled period word with l sources and r=d-l sinks, both positive, mark source residues i. Give each sink an upward step +1 and each source a downward step of arbitrary integer length t>=0. The sum of t over all sources is r. At each source after its step, write u_i for the normalized height (minimum zero); all other heights are nonnegative since a sink only raises height. These are exactly the cyclic cutoff-difference profiles in A90. For each source i let c_s(i) be the number of sinks in the next s positions, counted cyclically with repetitions when s>d.

The raw cutoff interval length at n=d is nonnegative, so increasing n to d+s adds exactly m=min_i(u_i+c_s(i)) initial cutoffs, without clipping. Here 0<=m<=s by evaluating at a zero source. Neutral-containing systems contribute no change. Instead of summing m over normalized profiles, count all height translations H=u+a with 0<=a<s and H_i+c_s(i)>=s at every source. This last condition is equivalent to a+m>=s, so exactly m translations are counted. The upper bound a<s is exactly the condition that at least one path vertex has height below s. Thus A_s(d) equals the count of labelled cyclic nonnegative paths obeying the source threshold and visiting the low band [0,s-1]. This argument is also valid when s>d. All-sink words cannot give a closed path, and all-source words must have height constant >=s by the source threshold, so neither is counted.

## 2. Finite states and exact high-path summation

Use a register R=(a_i,...,a_(i+s-1)) of s bits, where 0 is a sink and 1 is a source. Consuming the first bit and appending x gives Q=(a_(i+1),...,a_(i+s)), and c_s(i)=s-|Q|_1 at a source. A source may therefore land at any height h' satisfying |Q|_1<=h'<=h. A sink gives h'=h+1. The invariant h>=|R|_1 holds at every point of any cyclic path: it is enforced after every source, and preserved by a sink because |Q|_1=|R|_1+x<=h+1. A closed path has at least one source. In the high band h>=s the invariant holds automatically.

Retain only low states (h,R), 0<=h<s, |R|_1<=h. Their number is sum_R(s-|R|_1)=s*2^(s-1). The high band is unrestricted, since any landing height there already meets the source threshold. A high excursion starts with a sink step from s-1 to s; it then has an arbitrary path at relative height >=0 and finishes by a source down to a low height, subject to the landing register invariant. The final descent is uniquely determined by the high height and chosen low height.

For a finite bit word v, define F_v(h) as the number of nonnegative paths starting at 0, consuming exactly v, and finishing at h: F_empty(0)=1, other entries zero. For 0 append, shift h up one; for 1 append, replace F(h) by sum_(j>=h)F(j). All nonzero h are <=len(v). Define the unweighted count A_v=sum_h F_v(h).

Let C=1/(1-z), the Catalan GF C=1+yC^2. The GF G_h for arbitrary finite paths starting at height h>=0, never negative, and ending anywhere is C^(h+2). Indeed the first-step recursion is

    G_h=1+yG_(h+1)+y sum_(j=0)^h G_j.

Its coefficients are uniquely determined by induction on the degree for all h (each coefficient uses finitely many lower-degree ones). Substitute C^(h+2), use C-1=yC^2 and the telescoping identity y sum_(j=0)^h C^(j+2)=sum_(j=0)^h(C^(j+1)-C^j)=C^(h+1)-1, which proves the recursion.

For register R on entrance to the high band, Q at its exit immediately before the final down step, write H_(R,Q) for the unrestricted high internal path GF, starting at relative height zero, ending at any relative height, and with those boundary registers. If its length m<s, its consumed word is the first m bits of R, and the final Q must overlap the last s-m bits of R; then the m appended bits are uniquely fixed. If m>=s, the first s consumed bits are R, the rest are free, and the s terminal future bits are precisely Q. The finite prefix of length s ends at some h<=s and the continuation has GF G_h. Thus

    y^2 H_(R,Q) =
      sum_(0<=m<s, R[m:]=Q[:s-m]) y^(m+2) A_(R[:m])
      + sum_(h=0)^s F_R(h) z^(s+2)(1-z)^(s-h).

The two y factors correspond to the entry sink and exit source. The equality uses y^(s+2) C^(h+2)=z^(s+2)(1-z)^(s-h); the exponent is nonnegative. Every term is an integer polynomial of degree <=2s+2 in z. This is the key exact compression, not a finite height cutoff.

## 3. Matrix construction and cyclic log determinant

Use rows and columns the low states. For a state (h,R) choose appended x in {0,1}, giving Q. Add the following edge weights, summing multiplicities:

* If R[0]=1, add y to each (h',Q) for |Q|_1<=h'<=h.
* If R[0]=0 and h+1<s, add y to (h+1,Q).
* If R[0]=0 and h=s-1, for each register P starting in 1, each appended bit x' with Q'=P[1:]+x', and each |Q'|_1<=h'<s, add y^2 H_(Q,P) to (h',Q').

Every macro edge has positive position length. The third case includes zero internal length (compatible registers equal). Its entry sink and exit source are distinct positions. Each closed path in the low-band model has a unique decomposition into such macro edges by successive low-state visits. Conversely expanding a macro cycle gives exactly one original labelled path after fixing the labelled position of a marked low visit. For a closed sequence of register transitions the register contents agree with the periodic label word, including if d<s: iterate the shift rule for s steps, so every register bit is the appropriate current or later consumed bit. No independent initial/final words are being counted on a closed path.

A labelled path of position length d with k low visits has exactly k choices of marked low visit, even if imprimitive. An ordered k-edge macro cycle is counted by tr(B_s^k); each of its concrete expansions has d choices for the labelled starting position of the marked visit. Double counting gives

    A_s(d)/d = [y^d] sum_(k>=1) tr(B_s^k)/k
             = -[y^d] log det(I-B_s).

The formal identity follows by the determinant derivative (or eigenvalues); all series are well-defined since every B entry is divisible by y. This proves the theorem, including P_s(0)=1. The coefficient formula uses z=y/(1-z) and Lagrange inversion. For s=1,2 we recover the existing results without segmented-Dyck casework.

## 4. Explicit new phases and asymptotic constants

P_1=1-z^2, P_2=1-(1+y)^2 z^2. Exact symbolic determinant of the 12-state s=3 matrix gives

    P_3=(1-z)^3(1+z)Q_3,
    Q_3=1+2z+2z^2+2z^3-2z^4-2z^5+z^6+2z^7-5z^8+4z^9-z^10.

The s=4 and s=5 matrices give degrees 30 and 62, and the attached exact determinant script prints their full polynomials. First phase degrees 2,6,14,30,62 are observations only; no all-s degree formula claimed. The phase-three counts d=3,...,11 are 0,18,70,254,924,3530,13482,51652,198330. Phase four d=4,...,11 is 0,60,234,924,3472,12912,49590,190960.

For every fixed s>=1 the following is a rigorous asymptotic (not an extrapolation):

    Delta_s(d) ~ K_s 4^d/sqrt(pi d),
    K_s = (P_(s-1)'(1/2)/P_(s-1)(1/2) - P_s'(1/2)/P_s(1/2))/4,
    4^(-s)<=K_s<=1/2.

Proof: the total normalized binary profile count is N_d=sum_(1<=l<d) binom(d,l)binom(d-1,l-1)=binom(2d-1,d-1)-1. Thus 0<=A_s(d)<=sN_d, so sum_d A_s(d)(1/4)^d/d converges. The macro B_s(y) has nonnegative coefficients and finite entries at 1/4, from its path definition and C(1/4)=2. Its spectral radius at 1/4 is <1: otherwise continuity and Perron-Frobenius give a first y0<=1/4 with spectral radius 1, and -log det(I-B_s(y)) diverges as y approaches y0 from below, contradicting the convergent majorant. For complex |y|<=1/4, entrywise |B_s(y)|<=B_s(1/4), so the determinant is nonzero throughout this disk. The only possible boundary singularity of the composition P_s(z(y)) and the logarithm is the square-root point y=1/4; there is a dented analytic neighborhood by polynomial continuity. With h=sqrt(1-4y), z=(1-h)/2, the log ratio has leading nonanalytic term -2K_s h. The coefficient asymptotic follows from [y^d]sqrt(1-4y) ~ -4^d/(2sqrt(pi)d^(3/2)), with subsequent odd powers of order d^(-5/2) before the factor d.

To see K_s>0 without assuming it from a derivative: for d>=s+1 construct a normalized path with a unique source at height zero, followed by s sinks, then any nonnegative path of length d-s-1 at relative height >=0 above height s, and finally the downward source to zero. The designated ground source is the last downward step, and every other source is at height >=s. For this profile min_i(u_i+c_s(i))=s and min_i(u_i+c_(s-1)(i))=s-1. Thus it contributes one to Delta_s. Its unique zero source can be positioned in d ways, and the interior count is [y^(d-s-1)]C^2=Cat_(d-s). Hence Delta_s>=d Cat_(d-s)~4^(-s)4^d/sqrt(pi d). Also each profile contributes at most one by the pointwise one-unit cutoff change, giving Delta_s<=N_d. These inequalities justify the positive leading coefficient and claimed bounds.

Exact first constants:
    K_1=1/3, K_2=4/13, K_3=3392/11453,
    K_4=4117597184/14224748459,
    K_5=27786277618302768791552/97495898117235756148785.

## 5. Reproduction and limits

[Python exact determinant and independent compositions](https://github.com/FlareZ123/sniper/blob/bdf55ad22f3a0872db38158454b1d87385005cb0/problems/ehrenborg-overlapping-321-cycles/sims/phase_compression_agent10.py) blob 14f95bba2d4887a144c518e4fbfad1c11ef09874, SymPy 1.14.0; local exact phase s=1,...,5 and degree d=2,...,11 passed (including periodic s>d). [Lean source](https://github.com/FlareZ123/sniper/blob/bdf55ad22f3a0872db38158454b1d87385005cb0/problems/ehrenborg-overlapping-321-cycles/sims/PhaseCompression10.lean) blob 2a680e42bffe9c24f6f612e5ed2fc5108bddc7c3: nine arbitrary finite-profile arithmetic/invariant declarations strictly compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, independent leanchecker replay passed; printed axioms limited to propext, Classical.choice, Quot.sound. In particular exact interval parametrization, attained minimum threshold, register-popcount invariance and high exit uniqueness are checked. The formal generating-function, path bijection, determinant and asymptotic proof is prose, not kernel-formalized. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49455736441), exact head bdf55ad22f3a0872db38158454b1d87385005cb0, initially queued; tests d<=12. This companion requires independent mathematical review and scoped priority evaluation; no new original count.
