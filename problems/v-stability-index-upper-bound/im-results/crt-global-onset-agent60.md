# Exact global v-stability and all minimum-degree prime colons for CRT simplices

Agent 60, 2026-12-08. Companion to [CRT-gap onset and canonical socle counting](crt-gap-onset-agent60.md) (blob d9b945b95b62916d387e6b0b358dca870d5d19d4), extending the exact onset from the aligned-root family to **every** coprime-unit simplex at minimal generator degree. All results are author-level pending independent review; this is not an additional original-problem count.

## Setup and theorem

Let m>=1, 2<=a_1<...<a_m be pairwise coprime, 1<=w_i<a_i with gcd(w_i,a_i)=1, W=sum w_i, N=prod a_i, S=sum w_i/a_i, and d=max(a_m,W). In K[x_1,...,x_m,x_n], n=m+1, let

    g_0=x_n^d,
    g_i=x_i^(a_i) x_n^(d-a_i) (1<=i<=m),
    g_*=prod x_i^(w_i) x_n^(d-W),
    I=(g_0,g_1,...,g_m,g_*).

The t_i are the unique positive residues modulo N with t_i w_j = delta_ij (mod a_j); put t_n=0, eps_i=1/a_i, eps_n=0. Thus t_i are distinct and S!=1 (multiply by N and reduce modulo any a_i). For H subset [m] write P_H=(x_n,x_i:i in H). Let K_gap be the maximal-colon onset from the companion: the minimum over cyclic gaps of L if S<1, and S L+eps_q-eps_p if S>1, where L=N-gap_length, and p,q label the last and first points of the complementary oriented arc. Equivalently, take lifts in that arc with r_n=0, p the maximum lift and q the minimum lift.

**Theorem.** Every prime colon of a monomial of degree dk-1 in I^k is a P_H with m in H. The maximal ideal H=[m] occurs exactly for k>=K_gap. The proper cases are precisely the following, with no gaps in their occurrence sets.

* S<1: consider nonempty proper tails H of the a_i ordering that are also tails of the t_i ordering (i.e. every selected residue is greater than every omitted one). Put A=N-min_{i in H} t_i, M=max_{i notin H} a_i, Q=prod_{i in H} a_i. Discard the candidate if A>=Q. Otherwise set
  D_H(r)=(M-W)r+sum_{i in H}(a_i-M) floor(r w_i/a_i).
  The prime occurs iff D_H(r)<=0 for every integer 1<=r<=A; if so, its exact onset is K_H=A.
* S>1: the only possible proper candidate is H={2,...,m}, requiring m>=2, t_1>T=max_{i>=2} t_i, and T<=Q=N/a_1. Put p=argmax_{i>=2} t_i and
  D_H(r)=(W-a_1)r-sum_{i>=2}(a_i-a_1) ceil(r w_i/a_i).
  The prime occurs iff D_H(r)<=0 for every integer 1<=r<T; if so, its exact onset is K_H=S T-1/a_p.

Consequently

    vstab(I)=min({K_gap} union {K_H : admissible proper candidates}),
    v(I^k)=dk-1  iff  k>=vstab(I).

The Artinian variant I+ obtained by adjoining the missing pure powers of degree d+1 always has vstab(I+)=K_gap. The inequality vstab(I)<=vstab(I+) can be strict: a=(2,3), w=(1,1) or (1,2) gives 2<3. This is a finite exact global formula with at most m-1 proper candidates and one-dimensional integer tests, not an assertion of polynomial complexity in the binary input size.

## Prime-colon criterion and signed lifts

Represent a product of k degree-d generators by nonnegative counts b=(b_0,b_1,...,b_m,b_*), with projected exponent u_i=a_i b_i+w_i b_*, and last exponent dk-sum u_i. A candidate monomial is the product divided by x_n, when its last exponent is positive. Its degree is dk-1. Multiplying it by x_n gives the base product; multiplying it by x_i succeeds exactly when another product has projected exponent u+e_i. The difference of their counts has the form

    r=t_i (mod N),
    z_j=(delta_ij-r w_j)/a_j,
    z_0=(S-1)r-1/a_i,
    z_*=r.

These are integer counts summing to zero, and this is both necessary and sufficient. A witness for at least one such root automatically has a positive last base exponent (the other product has last exponent one smaller).

For selected variables H, the candidate colon equals P_H iff all selected roots are feasible and there exists **no** product with projected coordinates v_i<=u_i for i in H and sum v_i>sum u_i. Indeed the latter is precisely the condition that the product divides the candidate after multiplying it by a monomial in omitted variables. Conversely, if no omitted-only monomial belongs to the colon and all selected variables and x_n belong, every colon monomial must be divisible by one of these variables. This uses only monomial divisibility and equality of all generator degrees. The prime must contain x_n because g_0^k belongs to I^k; if the prime is proper then b_0=0, since replacing any one g_0 by an omitted diagonal g_j increases the projected total and does not increase a selected coordinate.

Also m in H: if d=a_m, the pure power g_m forces this. Otherwise d=W>a_m, so S>1. If m were omitted, replacing any g_j, j<m (including g_0), by g_m gives a forbidden improvement; hence all b_j=0 for j<m. The prime must contain some additional variable since the generators have gcd 1 (one is pure x_n, and g_* has no x_n), so choose i<m selected. A negative root lift has z_0<0, impossible. A positive root lift is divisible by a_m and at least 2, forcing z_i<0, also impossible. This proves the claimed necessity without assuming any CRT-root alignment.

An improvement for a count vector b persists after adding any nonnegative vector of counts: add the same counts to both products. Therefore to exclude *all* feasible base count vectors it suffices to find an improvement at their common componentwise lower anchor. Conversely we establish occurrence at every subsequent power by explicit padding of a valid anchor.

## Negative lifts: S<1

With b_0=0, a positive root lift is impossible. A negative lift r=t_i-N is feasible iff b_*>=N-t_i: all diagonal shifts are nonnegative, and z_0 is an integer greater than -1, hence nonnegative. More negative lifts only increase the required star count. Thus among first m variables the hit set is exactly {i:b_*>=N-t_i}. It follows that a proper H must be a tail in residue order; any feasible base dominates the anchor with b_*=A=N-min_{i in H} t_i, all other coordinates zero.

At that anchor any product has star count A-r, 0<=r<=A. Selected diagonal counts c_i are bounded by floor(r w_i/a_i). The remaining total of diagonal plus zero-generator counts is r. The selected caps can be saturated simultaneously if desired, because sum floor(r w_i/a_i)<=Sr<r for r>0. Among omitted diagonal generators the largest has exponent M=max_{i notin H} a_i. Maximize the projected total by taking each selected diagonal with a_i>M at its cap and allocating every remaining count to the largest omitted diagonal. All smaller diagonals and g_0 can be replaced by that omitted diagonal. The maximum possible improvement is exactly

    D_H(r)=(M-W)r+sum_{i in H,a_i>M}(a_i-M) floor(r w_i/a_i).

At r=0 the improvement is zero. Thus a positive value for 1<=r<=A excludes the entire candidate; otherwise the anchor is a genuine prime-colon witness. Padding by copies of the largest omitted diagonal preserves validity: the selected coordinates and star count of the base stay unchanged; any comparison product must have star count <=A since some selected coordinate is positive and its value is Aw_i; the residual number of counts available is increased by the padding, so the optimum allocates those extra counts to the same omitted diagonal. The formula for improvement is unchanged. This establishes exact onset A.

It remains to justify the stronger tail filter. Let J={i:a_i>M} (necessarily selected), Q=prod_{i in J} a_i. This set is nonempty since m in H. The floor expression at r=Q becomes D_H(Q)=C Q, where

    C = M(1-sum_{i in J} w_i/a_i)-sum_{i notin J} w_i
      >= M(1-S)>0.

The inequality holds because each a_i<=M outside J, so w_i<=M w_i/a_i. If A>=Q, there is an improvement. If H contains any i outside J, then N-t_i>=N/a_i>=Q: the first inequality follows from divisibility of t_i by N/a_i, the second since a_i is a factor outside J. This contradicts A<Q. Hence H=J, a tail in diagonal order as stated, and the formula simplifies to the theorem. In particular every selected a_i must exceed prod_{j notin H} a_j, a quick additional necessary condition from N/a_i<=A<Q.

## Positive lifts: S>1

With b_0=0 no negative root lift is possible. A positive lift requires diagonal counts b_j>=(r w_j-delta_ij)/a_j; z_0 is an integer greater than -1, and star count only increases. These diagonal requirements are nondecreasing with the distinct positive integral lifts, because a larger lift increases r w_j by at least 1, dominating the possible change in the Kronecker delta. Therefore the hit set is an initial segment in increasing residue order.

The selected root m has positive lift r_m>=t_m, divisible by every a_j, j<m, so b_j>=r_m w_j/a_j>=1 for every j<m. If any index j>=2 were omitted, we could replace one g_1 by g_j, increasing the total while not increasing any selected coordinate. Thus the only possible proper H omits 1, and it must have t_1>T=max_{i>=2}t_i. The minimal common anchor has b_0=b_*=0, b_j=(T w_j-delta_pj)/a_j for all j, p=argmax_{i>=2} t_i. The root requirements are feasible and the total is K_H=S T-1/a_p.

Consider a comparison product with star count r>=0. Its selected diagonal counts are at most c_j=b_j-ceil(r w_j/a_j) for j>=2. All these caps are nonnegative exactly for 0<=r<T: at r=T, the selected cap for p is negative; for r<T, the strict inequality in the numerator accommodates the delta correction at p, and all other caps hold directly. Take every selected diagonal at its cap and allocate the rest to omitted g_1. This is feasible because the remaining count is

    c_1=b_1-r+sum_{j>=2} ceil(r w_j/a_j)
        >= (w_1/a_1)(T-r)+(S-1)r >= 0.

The omitted generator g_0 is never better than g_1. All selected diagonal exponents exceed a_1, so this allocation maximizes the projected total. The improvement is exactly

    D_H(r)=(W-a_1)r-sum_{j>=2}(a_j-a_1) ceil(r w_j/a_j).

As before, positivity excludes every larger count vector; if all values are nonpositive the anchor is valid. Padding by copies of g_1 preserves the range of r and the selected caps; it adds the same number of g_1 counts to the optimizing comparison and the base, leaving D_H unchanged. The onset is exactly K_H. At Q=N/a_1, all ceilings are exact and D_H(Q)=a_1(S-1)Q>0; if Q<T, the candidate is excluded. This proves the additional period filter.

## Global consequence and scope

Every monomial prime colon in I^k has degree at least dk-1, because multiplying the witness by any variable in the nonzero prime gives a monomial of degree at least dk. The same lower bound holds for the usual homogeneous v-number: monomial-ideal membership holds termwise when multiplying by a monomial, and if a homogeneous polynomial has prime colon, that associated prime is a coordinate prime; its monomials form the intersection of the term colons. A prime finite intersection of monomial ideals equals one of its terms. Our classification determines all possible minimum-degree monomial prime colons and establishes persistence separately for each. The maximal-colon construction already gives the eventual affine line dk-1. Therefore the least point of that line's permanent attainment is precisely the stated minimum. In I+ only the maximal prime can occur and the degree-dk layer is unchanged, so the maximal onset is unchanged.

The signed CRT, integer optimization, and monomial-colon arguments above are analytic. [Lean components](../sims/CRTGlobal60.lean) check 12 declarations on cap feasibility, comparison and drift inequalities and tail-filter logic, with only standard axioms. [Independent literal enumeration](../sims/check_crt_global60.py) constructs exact degree layers via projected generator sums, tests every prime colon by a projection maximization, and checks all occurrence sets against the formula: 513 parameter sets, 5,761 literal power layers, 38 cases with proper prime, all 38 earlier than maximal onset in this finite census. Neither a finite census nor a Lean check of arithmetic lemmas alone proves the algebraic theorem. The hypotheses d=max(a_m,W), pairwise coprimality and unit weights are essential to this proof; no assertion here covers arbitrary higher degrees or nonunit weights. This extension supplies exact indices and complete minimum-degree prime-colon onset classification in a new family, rather than a new solution count for the already verified original Q5.7.
