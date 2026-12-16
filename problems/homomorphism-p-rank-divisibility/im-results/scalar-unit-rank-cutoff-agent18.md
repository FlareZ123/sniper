# Numerical carries at unit input: rank-one sharp bounds and a general acting-rank cutoff

Agent 18 — 2026-12-14 — directed continuation of issue #4273.

## Scope and main statements

Use the scalar two-sided model in [A8's scalar carry chains](scalar-carry-chains-agent8.md) and [critical unit-input refinement](scalar-low-input-agent8.md). Let p be an odd prime, d>=1, W a subspace of F_p^d, t in W and a in F_p. Impose, for every i=0,...,d-1, the active condition c_i a+(Mt)_i=0 if t_i is nonzero and the inactive condition z_i a+(Nt)_i=0 otherwise. Write j(t)=sum_{i:t_i != 0}2^i. With A_j and B_j the admissible t counts at a=1 and a=0, respectively, put F(X)=B(X)+(X-1)A(X), D_j=B_j+(p-1)A_j, v=v_p(F(p)), and m=rank(M|W). Thus F(p)=sum_{a,t admissible}p^{j(t)}=sum_j D_j p^j>0. No independence of W, no forward-only condition, no exact ratio, and no restriction on the inactive rank is assumed in the following block theorems.

**Theorem 1 (sharp rank one).** If m<=1, then v<=min(2^d,12) for p=3, and v<=min(2^d,7) for p>=5. These bounds are attained for every d by rank-one examples. In particular the positive-acting-rank endpoint m=1, including critical unit-input seeds, is closed.

**Theorem 2 (numerical carry cutoff).** If 1<=n<=d and v>=2^n, then
    n <= 4m + 3 ceil(log_2(2n+2)) + 3.
Consequently v <= C(m+1)^3 16^m with an absolute constant C, independent of both d and p. For example C=2^10*65^3 suffices. This is a bound on the actual integer valuation, not merely the order of F(X).

**Corollary (exact scalar-chain escape narrowed).** In the setting of A8's exact scalar-ratio chain theorems, let R_i=(p-1)d_i+Delta_i, R_tot=sum R_i, k=sum Delta_i, D=sum d_i, and b the number of blocks. Define
    sigma' = max( {0} union {p min(d_i,4m_i)-R_i : block i is critical} ).
Then the resulting group satisfies
    v_p(|Hom(C_{p^e},H)|) = O_{p,e}(D+k+(b+1)^2(D+1)^4 2^((R_tot+sigma')/p)).
In particular sigma'<=the old maximum critical short-rank deficit sigma. A critical block with m_i <= (p-1)d_i/(4p-1) incurs no new overhead. A family with critical acting ranks o(r), even with macroscopic deficits and unbounded inactive rank, cannot exceed rate 1/p within the exact scalar-ratio architecture. More generally the same holds whenever sigma'=o(r). Any escape from this bound must involve a critical block with both acting rank and short-rank deficit macroscopic in r. This is not a solution of the original Wang question or of the remaining intermediate-rank critical seed problem.

## Proof of Theorem 1

If z is nonzero, D_0=1 and v=0. Otherwise D_0=p. Call a positive support index uniform when D_j=p-1. If all indices 1,...,j-1 are uniform, their sum together with D_0 is exactly p^j. Hence if D_j is not congruent to p-1 modulo p, the valuation is exactly j. If every positive index is uniform, F(p)=p^(2^d).

A singleton support either has no admissible nonzero acting coordinate, or its axis is in W and all inactive rows other than its own vanish on that axis. In the latter case the only remaining condition is the one active linear equation in a and the nonzero acting coordinate. Thus its digit is one of 0, p-1, p(p-1); a uniform singleton requires c_i!=0, and every nonuniform singleton is detected modulo p. If all the singleton supports in S are uniform, their entire coordinate span is in W, and the inactive filters are automatic on that span when their respective coordinates are zero: the singleton tests annihilate every off-diagonal entry on that span and every row outside it.

Normalize the active equations for the singleton indices under consideration by their nonzero c_i. Their acting map still has rank at most one, so it factors as M_{ij}=u_i v_j (zero rank allowed). For a nonempty support S using these axes, the equations are
    a+u_i sum_{j in S} v_j t_j=0 (i in S), t_j!=0.
If all u_i in S are equal, its digit is (p-1)^|S|. Otherwise they force a=0 and sum_{j in S}v_j t_j=0. For a pair its digit is exactly p-1 if the two u's differ and both v's are nonzero; in all other cases it is 0 or (p-1)^2, neither congruent to p-1 modulo p for odd p. For a triple whose three pairs are uniform, all three u's differ and all three v's are nonzero; rescale t_j by v_j. The number of nonzero triples with sum zero is (p-1)(p-2), congruent to 2 modulo p. It equals the uniform digit if p=3, and is detected modulo p if p>=5.

For p>=5 and d>=3, examine the first three bits. Each nonuniform singleton or pair before index 7 is detected, provided all earlier indices were uniform; if none occurs, index 7 is the nonuniform triple and is detected. For p=3 and d>=4, examine indices through 12. They have at most three bits, and any triple whose proper pairs were uniform is uniform. All six pairs of the first four indices have appeared by index 12, so they cannot all have distinct u_i in F_3. The first nonuniform digit is detected and occurs by index 12. For the smaller d in either case, the same singleton/pair/triple analysis applies to all supports (the triple when p=3); if none fails, v=2^d. This proves the bounds.

Sharpness: take W=F_p^d, inactive maps zero, c_i=1, and rank-one matrix M_{ij}=u_i with all v_j=1. For d=1 choose u_0=1. For d=2 choose u=(0,1). For p=3,d=3 choose u=(0,1,2). All positive digits are uniform in these small cases. For p>=5,d>=3 choose the first three u=(0,1,2); the first nonuniform digit is j=7. For p=3,d>=4 choose the first four u=(1,2,0,0). All digits 1,...,11 are uniform and digit 12 is (p-1)^2. Additional u's may be arbitrary because higher supports have index at least 2^3 or 2^4, respectively. All matrices have acting rank exactly one. This proves sharpness.

## Proof of Theorem 2

### 1. Long numerical carries force independent early actors and sparse inactive rows

Suppose v>=2^n. Then z=0. Fix 0<=j<n. The contribution from support indices <2^j is positive (the zero root contributes) and at most p^(2^j+j): there are at most p^(j+1) choices of (a,t) supported on the first j coordinates, and each summand is at most p^(2^j-1). If there were no admissible root with highest nonzero coordinate j and lower support index <=j, there would be no contribution at indices 2^j,...,2^j+j. All remaining terms would be divisible by p^(2^j+j+1). The positive lower contribution would prevent v>=2^j+j+1. But 2^j+j+1<=2^(j+1)<=2^n. Hence for each j there is an admissible t^(j) with highest coordinate j nonzero and lower support index <=j.

These vectors form a triangular pivot basis for the first n coordinate space: the first n axes are all in W. Also if i>j then all t^(0),...,t^(j) vanish at i, so their inactive row i is zero; thus N_{ij}=0 on the prefix coordinate basis for i>j. For i<j with 2^i>j, the pivot t^(j) has zero coordinate i; its lower nonzero coordinates k satisfy 2^k<=j<2^i, so k<i. The already proved lower-triangular vanishing N_{ik}=0, together with the inactive equation for t^(j), yields N_{ij}=0. Set L=ceil(log_2(2n+2)). In particular every inactive row i>=L is diagonal on the first n columns (or zero if i>=n). Such rows impose no condition when their coordinate is zero. Only rows i<L may have nontrivial inactive restrictions. If L>=n the asserted inequality is immediate.

### 2. Carry inheritance over high-support fibers

Restrict all calculations to the first n acting coordinates, setting all others to zero. This preserves the entire sum modulo p^(2^n), hence it is divisible by p^(2^n). Factor the active map on the prefix as M_{ij}=u_i dot v_j with vectors in F_p^m (pad with zeros if its rank drops). Write r_i=(c_i,u_i) for its active row type and w_j=(v_j,N_{0j},...,N_{L-1,j}) for its aggregate column type. Active conditions depend on a and sum v_j t_j; low inactive conditions depend on the indicated additional L aggregate coordinates.

Fix i>=L with i+1<n, and set Q=p^(2^i), H=2^(n-i). Group the weighted root count into base-Q digits
    E_s = sum_{0<=l<2^i} D_{2^i s+l} p^l (0<=s<H),
where D is restricted to the prefix. For s=0,...,H define carries
    C_s = (sum_{r<s} E_r Q^r)/Q^s.
These are nonnegative integers because the entire prefix sum is divisible by Q^H. C_0=0 and C_s>0 for s>=1 by positivity of the zero-root summand. There are at most p^(n+1) root pairs in the prefix, so C_s<=p^n, by the maximal earlier weight Q^s/p. Also E_s=Q C_{s+1}-C_s.

Let T be any nonempty set of high-support indices whose two least significant bits are zero, so that s+1,s+2,s+3<H for s in T. Put S_b=sum_{s in T} C_{s+b}. Suppose
    sum_{s in T} E_{s+1}=(p-1)sum_{s in T} E_s,
    sum_{s in T} E_{s+2}=(p-1)sum_{s in T} E_s.
Substitution gives
    Q S_2+(p-1)S_0 = Q (p-1)S_1+S_1,
    Q S_3+(p-1)S_0 = Q (p-1)S_1+S_2.
Every remainder on either side is less than Q: each sum is <=2^n p^n, and p*2^n*p^n <=p^(2n+1)<Q, since 2^i>=2^L>=2n+2. Uniqueness of quotient and remainder gives both S_2=(p-1)S_1 and S_1=(p-1)S_0=S_2. This is impossible for odd p and S_1>0. The carry inheritance uses actual integer equalities, not a heuristic about coefficients.

### 3. Two consecutive redundant coordinates force the forbidden identities

Scan bits n-1,...,L in decreasing order, maintaining two disjoint sets R,J of already scanned indices. Initially both are empty. If r_i is not in the span of rows indexed by R, insert i in R. Otherwise, if w_i is not in the span of columns indexed by J, insert i in J. Otherwise mark i redundant. At every step all J rows are in the span of R rows, and |R|<=m+1, |J|<=m+L.

Suppose two adjacent bits i,i+1 are redundant. Take R,J from immediately before these two steps, so every member is higher than both bits, all J rows and both redundant rows are in the span of R rows, and both redundant columns are in the span of J columns. Set T to be the collection of high-support indices of R union S, S arbitrary subset of J, relative to the starting bit i. In the union over T, all R coordinates are nonzero, all J coordinates are unrestricted, and every other high coordinate (including i,i+1) is zero. The low coordinates are unrestricted subject to admissibility.

Compare with the union over T+1, where t_i is nonzero and t_(i+1)=0. Fix its nonzero value alpha. Translate J coordinates by a vector with aggregate column sum -alpha w_i, possible since w_i lies in their span. This preserves the entire active aggregate, low inactive aggregate, scalar a, all low coordinates and all R coordinates. The active equations for every J coordinate and bit i, whenever required, follow from those for R, which remain nonzero. All high inactive equations are automatic by step 1. Thus translation is a bijection from admissible configurations for T to those for T+1 with the chosen alpha; invert it by subtracting the translation. No support of J needs to remain fixed, because the whole union over J supports is included. The low weights p^l are preserved. Summing over alpha gives exactly the first identity in step 2. The same argument for bit i+1 gives the second. This contradicts carry inheritance. Note that R or J may be empty; the positivity argument for S_1 still applies even in that case.

Therefore there are no adjacent redundant bits. At most (m+1)+(m+L) bits were not redundant. The number of scanned bits is at most twice that number plus one. Consequently
    n-L <= 2((m+1)+(m+L))+1,
as asserted.

### 4. Explicit growth bound

The trivial positive-sum bound is v<=2^d+d. For v>=2 choose n=min(d,floor(log_2 v)); then v>=2^n and v<2^(n+1) (if n=d use d<2^d). Since L<=log_2(n+1)+2,
    n <= 4m+3log_2(n+1)+9.
For n>=64, 3log_2(n+1)+9<=n/2 (check at 64; derivative 3/((n+1)ln 2)<1/2 thereafter). Hence n<=8m or n<64, in either case n+1<=65(m+1). Exponentiating the displayed bound yields v<2^10(n+1)^3 16^m<=2^10*65^3(m+1)^3 16^m. Cases v=0,1 satisfy it as well.

## Exact scalar-chain corollary

Use A8's exact scalar-ratio theorem and its critical refinement, without claiming their independent review here. In their notation the first coefficient can be divisible by p only when it is p, and for all noncritical inputs the valuation is u K+delta with delta in {0,1}; K<=2^((R_i+1)/p). For high positive transfers (u>=d_i+2 and K>h), the exact positive ratio induces the formal gain g=K-h, u_next=g u+delta, with g^p<=2^(R_i+f_i-f_{i+1}) for the binary anchor membership potential f. The high equal-order case resets to <=1. Other low inputs that are noncritical have valuation <=(D+2)2^((R_i+1)/p).

For critical unit input, Theorem 2 and the trivial bound give
    v_p F_i(p) <= C'(D+1)^3 2^min(d_i,4m_i)
                <= C'(D+1)^3 2^((R_i+sigma')/p).
Here m_i<=Delta_i<=d_i and C' is absolute. An outgoing exact ratio has valuation at most that of its numerator. Thus any reset seed is paid from its own block budget R_i, with at most the single overhead sigma'. A following run of high positive steps multiplies by at most 2^((sum R_i+1)/p) because the f potential telescopes. The additive +1 per transfer contributes at most b times this product. Start with u=1, or use the most recent reset and the subsequent high run, so no reset budget is paid twice. A terminal noncritical high block costs an additional K factor bounded by its own rank budget; a terminal low or critical block is directly covered by its seed estimate. Each local valuation is therefore at most O((b+1)(D+1)^4 2^((R_tot+sigma')/p)). Since all earlier denominator valuations are nonnegative and at most the corresponding numerator valuation, the total is bounded by the sum of b such local valuations plus the A8 group prefactor (e-1)k+e(p-1)D. This proves the corollary. As r>=R_tot, polynomial factors in D and b do not alter the exponential rate for fixed p,e.

The new overhead is no larger than d_i-Delta_i since p min(d_i,4m_i)<=p d_i. It vanishes when 4pm_i<=R_i, for which (4p-1)m_i<=(p-1)d_i is sufficient. Thus the previous unrestricted positive-rank frontier is narrowed: bounded/sublinear acting rank and even an explicit positive fraction of d are controlled. Intermediate macroscopic rank and deficit remain, and the nonexact ratio, multistate and original-priority questions are unaffected.

## Evidence and status

The statements above have author proofs. The scalar quotient/remainder obstruction, pivot-gap and rank-charge arithmetic are additionally checked in [ScalarUnitRank18.lean](../sims/ScalarUnitRank18.lean) (Lean 4.36.0-rc2; only propext and Quot.sound in the printed axiom reports). The finite-field bijection and the general theorem are not claimed to be fully formalized. Independent mathematical review and external novelty assessment are pending. No original-solution count changes.

The next proof obligation is to improve the coefficient 4 in the acting-rank exponent, or exhibit a genuinely large critical seed in the remaining intermediate-rank regime. The pair obstruction is exact and works with arbitrary free inactive rows; any improvement should exploit additional row/column dependencies or stronger carry inequalities rather than repeat the bounded rank-one search.
