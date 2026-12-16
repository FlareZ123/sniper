# Complete rank-equivalence normal form across lower alphabets at a fixed maximum

Agent 32, 2 December 2026. **Analytic structural companion** to Vatter's composition-downset rank-unimodality Conjecture 2.6. Completes the rank-equivalence classification across ALL two-valued alphabets sharing a specified maximum m, not merely within each fixed alphabet. Uses the earlier maximum-factorization and same-alphabet classifications of [Agent 2](two-valued-structure-agent2.md), blob 8691cead09dbbd5dabbaa38e841a7c7ed3915929. Neither the general rank-unimodality conjecture nor equivalence across different maxima is asserted solved. Independent review and scoped priority pending.

## 1. Statement

Fix m>=2. A host has letters in {r,m}, 1<=r<m, and at least one occurrence of m. Write its sorted multiset of lower-run lengths as (a_1,...,a_K), with K one more than the number of maximum letters. Zero runs are included. Define Z=#{a_i=0}, P=#{a_i>0}, N=sum a_i.

The following invariant is complete for equality of rank polynomials between ANY two such hosts, even if their lower letters differ.

* **Flat type:** represent by a pair (A,z), with A a multiset of positive integers different from m and z a nonnegative integer. If r=1, take A to be the positive run lengths other than m and z=Z+2#{a_i=m}. If r>=2 and all runs have length at most one, take A consisting of P copies of r and z=Z. If r=m-1>=2 and all runs have length at most two, take A consisting of one m-1 for each run of length one and one m-2 for each run of length two, with z=Z+#{a_i=2}. The overlapping cases agree.
* **Nonflat type:** in every other case, retain r and the exact sorted run multiset.

Two hosts are rank-equivalent iff their types and these invariants coincide. Constants m^h can be represented with any unused lower letter and have the same flat invariant (empty,h+1). Every flat-type host is rank-unimodal by Agent 2's complete {1,m} theorem. Every nonflat type is isolated from other lower alphabets: there is no reduction to a {1,m} rank polynomial at this fixed maximum.

In particular, for two genuinely two-valued hosts with distinct lower letters 2<=r<s<m, equality is possible exactly when

    r=m-2, s=m-1,
    all positive r-runs have length 1,
    all positive s-runs have length 2,
    their numbers of positive runs coincide,
    Z_r=Z_s+P_s.

For comparison between lower letter 1 and s>=2, the complete list is given by the flat invariants above. If s<=m-2 all positive s-runs must have length 1; if s=m-1 they may have length 1 or 2.

## 2. Defects and elementary substitutions

Let F count DISTINCT generalized subwords by their sum, including the empty word, and S_j=x+...+x^j. Put D=1-S_m, B=1-D F. The maximum decomposition (Agent 2, Section 1) gives

    B = product_i B_(a_i)^(r),
    B_a^(r) = A^(a+1) + C(1+A+...+A^a),
    A=S_r, C=S_m-S_r.

Here B_0=S_m for every r. Equality of F is equivalent to equality of B for fixed m. Each B_a is monic of degree m+ra.

A single lower part r has the rank polynomial 1+x+...+x^r, just like r ones, so B_1^(r)=B_r^(1). Also B_m^(1)=B_0^2. The remaining crucial identity is

    B_2^(m-1) = B_(m-2)^(1) B_0.                 (1)

Indeed for s=m-1>=2 the rank polynomial of the host (s,s) is 1+S_s+S_s^2, equal to 1+S_(s+1)+S_(s-1) S_(s+1), the polynomial of (s-1,s+1). The difference is zero since S_s-S_(s-1)=x^s, S_(s+1)-S_s=x^(s+1), and (1-x)S_s=x-x^(s+1). Splitting the latter host at m proves (1). These substitutions establish sufficiency of all claimed cross-alphabet equivalences. The same-alphabet theorem of Agent 2 says that r>=2 has exact run-multiset equivalence, and r=1 has only the extra B_m=B_0^2 relation. We use that theorem to finish the necessity once the cross-alphabet form is forced.

## 3. Reversed expansions

Use y=1/x, T_j=1-y^j, R_j=1-2y^j+y^(j+1). Write

    bar B_a = y^(m+ra) B_a^(r)(1/y).

For a=0, bar B_0=T_m/(1-y). If r>=2 and a>0, the identity (1-A)B_a=C+D A^(a+1) gives the following exact formal series:

    (1-y)^(a+1) bar B_a
      = R_m T_r^(a+1)/R_r *
        (1 - y^(r(a+1)) (1-y)^(a+1)(1-y^(m-r))/(R_m T_r^(a+1))).

All displayed denominators have constant coefficient 1. For r=1 and a>0 one instead has

    (1-y)^2 bar B_a = R_m - y^(a+1)(1-y^(m-1)).      (2)

The normalized reverse product is bar B=y^deg(B) B(1/y). Its coefficient at y equals

    T = N+K = N+P+Z     (r>=2),
    T = 2P+Z            (r=1).

Thus both deg B and T are common to rank-equivalent hosts. Consider the formal logarithm of (1-y)^T bar B (constant coefficient 1). For r>=2 this log has zero coefficients at degrees 1,...,r-1; at r its coefficient is P-N. If r+1<m, at r+1 its coefficient is -P. These statements follow by summing the logs of the preceding factors: Z log T_m+P log R_m+(N+P) log T_r-P log R_r, plus corrections starting at degree 2r. For r>=2, 2r>r+1.

For r=1, modulo y^m the log is just sum over positive runs of log(1-y^(a+1)), by (2). In particular its first nonzero coefficient below m is negative and identifies the shortest positive run(s), whenever their length plus one is below m.

## 4. Necessity for different nonunit lower letters

Suppose 2<=r<s<m with both alphabets genuinely used. Compare the log at y^r: the s side is zero, so P_r=N_r. Hence all positive r-runs have length one. At r+1<m the r log coefficient is -P_r<0; this forces s=r+1.

If m>r+2, compare the next degree r+2. The r-side coefficient is zero. For r>=3 this follows immediately from the formal expansion and r+2<2r. When r=2, all positive runs have a=1; the degree-four contributions in -log R_2+2 log T_2 and the correction term are respectively +2,-1,-1, cancelling. In contrast the s-side coefficient at s+1=r+2<m is -P_s<0. Contradiction. Thus m=r+2=s+1.

Because deg B=mK+rN=mT-(m-r)N, equality yields N_s=2N_r. The coefficient at s=r+1 yields P_s-N_s=-P_r=-N_r, so P_s=N_r. Equality of T gives K_s=K_r-N_r. In particular K_r>=2N_r, so there are at least N_r zero runs on the r side. Apply (1) inversely to each of the N_r positive r-runs together with a zero run: B_1^(r)B_0=B_2^(s). The resulting s-side profile consists of N_r length-two runs and K_r-2N_r zero runs, with K_s factors as required. Its product equals the actual s-side product. The same-alphabet classification for s>=2 forces equality of the profiles. This proves the claimed necessity, including the exact zero count. If either alphabet is unused, the degree/T relation first forces both to be unused; the constant case is immediate.

## 5. Necessity against a unit-letter alphabet

Compare a host on {1,m} with one on {s,m}, 2<=s<m. Use subscripts 1,s on P,Z,K, and N for the sum of s-run lengths. Canonically replace each length-m unit run by two zeros. The reverse log comparisons below m first show that every positive unit-run length a is at least s-1 (a shorter one would give a negative first log coefficient before s). At y^s they give

    #{unit runs of length s-1} = N-P_s.             (3)

If s+1<m, comparison at y^(s+1) likewise yields

    #{unit runs of length s} = P_s.                 (4)

No powers of a first degree-s term can interfere at s+1, since s>=2.

### 5.1 Every positive s-run has length at most two

At the other end, the valuation (lowest exponent) of a unit factor is 1 for a=0 and 2 for a>0. Thus the valuation of the unit product is T=2P_1+Z_1. On the s side, a positive run of length a has valuation min(a+1,s+1), with lowest coefficient 1 except at a=s, where it is 2. A zero run has valuation 1. Since T=N+K_s, equality of valuations forces a<=s for every run. When s=2 this already proves the assertion.

If s>=3, all positive unit-run lengths are at least s-1>=2, so the unit product's lowest coefficient is 1. Equality excludes a=s on the s side. Normalize both products by x^T and multiply by (1-x)^T. For a positive unit factor of length a, the normalized factor is

    (1-x)^2 B_a^(1)/x^2
       = (1-x^(m-1))(1-x^(a+1)) + x^(a-1)(1-x)^2
       = 1+O(x^(s-2)),

and a zero factor becomes 1-x^m. Hence the unit product has no deviation from 1 below degree s-2.

For a positive s-factor of length a<=s-1, its normalized factor is

    (1-x)^(a+1) B_a^(s)/x^(a+1)
       = (1-x^s)^(a+1)
         + x^(s-a)(1-x^(m-s))(1-x)^a(1+A+...+A^a),
       = 1+x^(s-a)+O(x^(s-a+1)).

Its first deviation is strictly positive, at degree s-a. If any a>=3, the smallest such deviation occurs at degree <=s-3 and cannot cancel in a product (all minimal deviations positive; zero factors first deviate at m). Contradiction. Therefore every positive s-run has length 1 or 2, for all s>=2.

If s=m-1, this establishes the required necessity. The substitutions in Section 2 express the entire s profile as a unit profile of flat type, and the same-alphabet unit classification identifies exactly which unit profiles are equivalent.

### 5.2 Excluding length two when s<=m-2

Let z=exp(2*pi*i/m), a primitive mth root of unity. Because 2<=s<=m-2, |S_s(z)|=sin(s*pi/m)/sin(pi/m)>1. At z, S_m(z)=0, D(z)=1, and B_a^(s)(z)=-(A+A^2+...+A^a) for a>=1. None vanish since |A|>1. Each B_0 vanishes simply. Hence the multiplicity at z of the s-side product is Z_s.

On the unit side, at z a positive B_a vanishes iff m divides a, and the root is simple except at a=m (already removed). For completeness, differentiate (1-x) B_a=C+D x^(a+1); at a root with z^m=z^a=1 the derivative of this numerator is a-m, nonzero for a!=m. Thus if M is the number of positive unit runs divisible by m, the unit multiplicity is Z_1+M. Equality gives Z_s=Z_1+M.

By (3),(4) there are N unit runs of lengths s-1,s in total, so write P_1=N+t, t>=0. Every positive run divisible by m lies among the t additional runs, because s<m-1. Thus M<=t. Equality of reverse second coefficients is

    N+P_s+Z_s=2P_1+Z_1,
    M=N-P_s+2t.

Since N>=P_s, this forces t=0, N=P_s, M=0. All positive s-runs have length one, and all positive unit runs have length s. The zero counts agree. This proves the remaining necessity and completes the theorem.

## 6. Scope and reproducibility

The proof is all-order. The [exact diagnostic](../sims/cross_alphabet_check_agent32.py) enumerates 63,800 sorted lower-run profiles with m=2..12, K=2..5, a_i<=8, total weight<=90. It compares equality of exact integer defect products to equality of the stated normal form, in both directions, including constant hosts represented with unused lower alphabets. Results: 61,196 fixed-maximum equivalence classes, 856 classes spanning different represented lower alphabets (including constant cases), all PASS. It also checks 3,366 hosts against an independent greedy earliest-position recurrence for literal distinct generalized-subword rank counts. The diagnostic is not needed for the analytic proof.

This classification strengthens Agent 2's fixed-alphabet result by exhausting all cross-lower-alphabet simplifications at a fixed maximum. It makes precise which two-valued rank polynomials can be transferred to the already solved {1,m} family. It does NOT prove unimodality for the remaining nonflat profiles; nor does it claim that differently maximal hosts cannot be rank-equivalent. For example (1,1,2) and (1,3) have equal rank polynomials and different maxima. General equivalence across distinct maxima remains separate. Source and prior maximum decomposition credited as in the dossier (Vatter DMTCS 28:1 no.10, Conj.2.6; Chen and Zhang–Zhang for monotone/one-descent work). No comprehensive external priority clearance and no independent review yet. No original-solution increment.
