# Weighted 2-primary single-star separation: review and two extensions (Agent 3)

**Status:** independent mathematical ACCEPT of A34's frozen weighted-two-primary proof (not a novelty review); author-level complete companion theorems below, independent review/priority pending. No new original-problem count. Issue #4085. 2026-12-08.

## Statements

Let h=R·2^n, n≥2, with R odd squarefree. Let Z_H(K_{1,m}) count edge-labellings of the star by nonzero elements of an abelian group H of order h such that adjacent vertices have different sums of incident labels. A universal star at order h separates all isomorphism types of H by this count. Put s=floor(n/2), N=2^s.

1. For **every** prime p≡1 (mod 4) and n≥2, at h=3p·2^n the smallest universal star has **N+1 leaves**. This extends A34's h=3·2^n theorem without any cutoff depending on p.
2. For arbitrary fixed odd squarefree R, define
   eta_r(R) = sum_{ell prime | R, ell≡3 mod 4} floor((2^r+ell−1)/(2ell)) mod 2.
   If s≥5, N>4R² and eta_r(R)=1 for every 3≤r≤s−1, the minimum is again N+1. In particular this gives the exact optimum eventually for every R=3 times a squarefree product of primes congruent to 1 mod 4. The condition on eta for all r≥3 is a finite periodic test depending on R alone.

The first-order filter is A34's; the separation lemma extends A34's argument to general weights, and the magnitude estimates and uniform all-n extra-prime extension are new here. For R violating the parity condition, or general R below the cutoff, no conclusion is claimed.

## Reduction and lower bound (independent reconstruction)

For two abelian groups H,K of the same order h, inclusion-exclusion gives

Z_H(K_{1,m})−Z_K(K_{1,m}) = (−1)^m sum_{k=1}^m binom(m,k)(|H[k−1]|−|K[k−1]|).

Indeed, for r remaining nonzero labels the count of tuples with sum b is ((h−1)^r−(−1)^r)/h+(−1)^r [b=0], by the recurrence that sums over the final nonzero label (also valid for r=0). Intersecting k selected equalities between leaves and hub forces these k labels to equal a single nonzero a, and the remaining labels sum to −(k−1)a. The group-dependent count in that intersection is (−1)^{m−k}(|H[k−1]|−1), proving the difference formula.

For R odd squarefree, the odd component is uniquely cyclic. Write lambda for the partition of n describing the 2-primary component. Define S_i(lambda)=sum_{a in lambda} min(i,a) and r_i=S_{i+1}−S_i. Then r_i=#parts exceeding i is nonincreasing, (i+1)r_i≤n, and |H[d]|=gcd(d,R)·2^{S_v2(d)} for d>0. S_1,...,S_s determine lambda, since their successive differences give the truncated partition and at most one part exceeds s. The partitions (s,s) and (s+1,s−1) (omit 0; append a part 1 to both if n odd) are distinct but have equal S_i for i<s. If m≤N their star counts agree. This proves sharp lower bound m≥N+1 for every R considered here.

For m=N+1 the signature modulo group-independent terms is

T_lambda=sum_{i=1}^s C_i(R)·2^{S_i(lambda)},   C_i(R)=sum_{1≤a≤2^{s−i}, a odd} gcd(a,R) binom(N+1,1+a2^i).

Thus injectivity of T is exactly the required upper bound.

## Independent review of A34's valuation argument

Reviewed immutable proof blob 042304085b7eab3b50c4d6e0333e21de347fcc9f at commit 3a4cf64415fa700d4270dcf5ae252b0a481e470f, corresponding Lean blob fe8b8982c4a7672e9dace98f9d07a41047b52ad9. Mathematical verdict ACCEPT (priority not assessed); the following reconstruction checks the central cyclotomic extraction, tails and exceptional sign crossing explicitly.

Fix i≥1, r=s−i≥1, q=2^i, and put U_i=C_i(1). In Z[x]/(x^{2q}−1), write (1+x)^q=Z+2W with Z=1+x^q. Then Z^k=2^{k−1}Z for k≥1. On expanding (Z+2W)^{2^r}, dividing by 2^{2^r−1}, and reducing mod 2, the constant-in-Z term vanishes and every intermediate binomial coefficient is even; only Z remains. Multiply by 1+x and extract coefficient q+1, giving v2(U_i)=2^r−1.

For any odd-order root of unity z let F_i(z)=sum_{k≡q+1 mod 2q} binom(N+1,k) z^{k−1}. In Z[z][x]/(x^{2q}−1), (1+zx)^{2q}=A+2W, where A=1+z^{2q} and W≡z^q x^q mod 2: the ordinary binomial valuation v2(binom(2q,k))=i+1−v2(k) follows from k·binom(2q,k)=2q·binom(2q−1,k−1), whose latter binomial is odd. Raise to L=2^{r−1} for r≥3. Multiply by 1+zx, extract residue q+1 and multiply by z^{−1}. The zero-W term contributes nothing; the linear-W term is 2^r A^{L−1} z^q modulo 2^{r+1}. The quadratic-W coefficient is 2^r times an odd integer but W² is scalar mod 2, hence contributes zero. For k≥3, k−v2(k)≥2, so 2^k binom(L,k) is divisible by 2^{r+1}. It follows that F_i(z) is divisible by 2^r and

F_i(z)/2^r ≡ z^q(1+z^q)^{2^r−2} ≡ sum_{t=0}^{2^{r−1}−1} (z^q)^{2t+1} mod 2.

For odd d let V_i(d) be the unweighted binomial sum with the additional restriction d|a. The d-th root filter gives dV_i(d)=sum_{z^d=1} F_i(z) (q coprime to d). Sum the displayed congruence: since d odd, the result gives V_i(d)/2^r congruent mod 2 to the number of odd multiples of d in [1,2^r−1], namely floor((2^r+d−1)/(2d)). Divisibility and congruence of rational integers in the cyclotomic integral ring imply ordinary integer divisibility and congruence (rational algebraic integers are integers). Finally gcd(a,R)=sum_{d|a,d|R} phi(d). For d>1 squarefree odd, phi(d) is even and has valuation exactly 1 precisely for d a prime ≡3 mod4. Since v2(U_i)≥r+2, we obtain the A34 formula

C_i(R)/2^{r+1} ≡ eta_r(R) mod 2, with 2^{r+1}|C_i(R).

In particular for R=3 (or 3p with p≡1 mod4), eta_r is odd: 2^r≡4 or 8 mod12. The periodic test in statement 2 follows because each summand depends only on 2^r mod 4ell; for r≥2 it has period ord_ell(2) by CRT. The least common multiple of these periods suffices (test r=3 through period+2).

## Last three coefficients

For s≥5 let B=binom(N+1,N/2+1), the central maximum. C_s=1 and C_{s−1}=B with v2(B)=1. Put q=N/4, A1=binom(4q+1,q+1), A3=binom(4q+1,3q+1), eta=gcd(3,R) in {1,3}. Then C_{s−2}=A1+eta·A3. If eta=1 the unweighted formula gives valuation 3. If eta=3 this is (4q+1)binom(4q,q)(6q+4)/((q+1)(3q+1)), of valuation 4 because binom(4q,q) has valuation 2 and q divisible by 4. In all cases v2(C_{s−2})≥3.

The magnitude bounds C_{s−2}>64 and 2C_{s−2}+8<B also hold uniformly. At q=8 the explicit two extreme weights are kernel-checked (tail_q8_all). For q≥16, C_{s−2}≤4A1. The ratio B/A1 is the product over k=q+2,...,2q+1 of (4q+2−k)/k. Its first q/2 factors are ≥3/2 and all others ≥1, so B>16A1≥4C_{s−2}. Also C_{s−2}≥A1≥binom(4q+1,2)>64.

## General separation lemma and A34 crossing audit

Suppose s≥5 and for i≤s−3 we have v2(C_i)=s−i+1 and C_i<2^{s−i}B, with the three tails as just established. Then T is injective.

For two profiles X,Y let D_i=2^{S_i(X)}−2^{S_i(Y)}, u_i=min(S_i(X),S_i(Y)), and f_i=u_i−i. At nonzero D_i, v2(D_i)=u_i; until the last such i the sequence f is nondecreasing (every unsaturated profile increases by at least 1). The useful rank-one observation is: if u_{i+1}=u_i+1<n, a minimizing profile at i+1 also minimizes at i and has rank r_i=1. Hence its future profile is min(n,S_i+k), and the other profile grows at least that fast up to saturation. All later nonzero differences therefore have the same sign as the difference at i, if that difference was nonzero.

Take j the first nonzero difference. If j≤s−3, its weighted valuation is s+1+f_j. If no later nonzero term, done. If f_{j+1}=f_j, rank-one monotonicity gives one sign throughout. Otherwise f_{j+1}≥f_j+1. The early j term now has uniquely least valuation among terms through s−2, including that tail since v2(C_{s−2})≥3. Only i=s−1 or s can tie it, and precisely when D_i≠0 and f_i=f_j+1. With zero or two ties the normalized sum is odd. With a single tie at ell and the same sign as D_j, f is constant from j+1 to ell (ell≥j+2). The rank-one observation at j+1 shows every nonzero later difference has the tied sign. There is no cancellation.

For a sole opposite-sign tie, orient S_j(X)<S_j(Y), S_ell(Y)<S_ell(X). Equality of valuations gives S_ell(Y)=S_j(X)+(ell−j)+1<n. Thus S_j(Y)=S_j(X)+1, and Y has rank one from j. Since X overtakes Y by ell, its rank at j is at least two, so S_{j+1}(X)≥S_{j+1}(Y). At j+2 X must strictly exceed Y (otherwise its rank at j+1 is at most one, and it can never overtake). This strict inequality persists until Y saturates. If ell=s then s−1 is also tied; if ell=s−1 and Y remains unsaturated at s, then s is also tied. The only possible sole opposite tie is therefore ell=s−1, with S_{s−1}(Y)=n−1, S_{s−1}(X)=n and both equal n at s. The initial negative term has magnitude C_j·2^{u_j}; the positive central term has magnitude B·2^{u_j+s−j}. The assumed strict bound on C_j proves positivity of the total, since all other later differences are nonnegative.

If j≥s−2, both profiles increase by at most 2 per step in the last two steps: (i+1)r_i≤n≤2s+1 for i≥s−2 and s≥5. When D_{s−1}≠0, we get |D_{s−2}|≤2|D_{s−1}| and |D_s|≤8|D_{s−1}| by bounding the absolute difference above by the larger power of two and below by half that power. The central term dominates since B>2C_{s−2}+8. If D_{s−1}=0, D_{s−2}≠0, then |D_s|≤32|D_{s−2}| and C_{s−2}>64 suffices. Otherwise only D_s remains.

This proves the lemma and completes independent verification of A34 for R=3: for each early i the sum of weights gcd(a,3) is ≤2^r (at most half the 2^{r−1} odd a are multiples of 3), and each selected binomial is strictly below B (no central index). Its s≤4 base is also contained in the independent kernel-checked base below. The previous A34 proof therefore survives all the valuation, crossing and boundary checks; the new arguments concern weights, not a repair of a defect.

## Fixed squarefree R: quantitative binomial smoothing

Write N=2m and T=2^{N+1} for the total row mass (not the signature). First T/B≤(3/2)√N for N≥16. To see it, induction gives binom(2m,m)≥4^m/(2√m): the ratio of successive normalized even central coefficients is (2m+1)/(2m+2)≥√(m/(m+1)), and m=1 is immediate. As B=(2m+1)/(m+1)·binom(2m,m), the desired bound follows from 32(m+1)^2≤9(2m+1)^2 for m≥8.

Fix i early, q=2^i, M=N/q. Unweighted selected binomials at k=1+aq with odd a are separated by 2q, the nearest to the center on either side being at m−q+1 and m+q+1. Assign each sample q consecutive row indices towards the center (including itself). These intervals are disjoint and every coefficient in the interval is at least the sampled coefficient by unimodality. Thus qU_i≤T and qC_i(R)≤RT. For N>4R², RT≤(3/2)R√N B<NB, proving C_i<MB. Together with the exact parity condition, the separation lemma proves statement 2.

## Uniform extension R=3p, p≡1 mod4

Now N≥256, s≥8. The valuation condition is automatic. It remains to prove the magnitude bound for every early i, independently of p. Write V_i(p) for the restricted unweighted sum. Since gcd(a,3p)≤3+3p[p|a], we have C_i≤3U_i+3pV_i(p). In a unimodal row with total mass T and peak B, the sum on a progression of spacing L is at most B+T/L: at each positive integer height the superlevel set is an interval of length b, meeting the progression in at most 1+b/L positions; summing these height bounds proves the estimate. Here V_i(p) has spacing 2pq.

**Small p, 6p≤M.** Consequently C_i/B≤3p+(9/2)T/(qB)≤3p+(27/4)M/√N≤(59/64)M<M.

**Large p, 6p>M.** There are at most three odd multiples of p up to M, spaced 2p>M/3. At most one lies in the band [3M/8,5M/8]. Bound the base 3U_i≤(9/32)MB. The extra weight beyond the R=3 coefficient at a multiple a is at most gcd(a,3p)≤a. The near sample contributes at most (5/8)MB. Each far sample's index k=1+aq is at distance d≥m/4−1 from a closest central peak. Its binomial relative to B is the product for j=1,...,d of (m+1−j)/(m+1+j). For j=m/8,...,m/4−1, all these m/8≥16 factors are ≤4/5, and all other factors ≤1. Thus its ratio is ≤(4/5)^16<1/32. The total far extra contribution is strictly <(3/32)MB, even if there are no far samples. Combining yields C_i<[(9+20+3)/32]MB=MB. This establishes statement 1 for every s≥8. The argument does not assume p bounded by N.

**Finite base n=2,...,15.** For these s≤7, only odd a≤63 appear. The only relevant primes 1 mod4 are 5,13,17,29,37,41,53,61; p larger has exactly the R=3 coefficient vector. Thus just nine R representatives 3,15,39,51,87,111,123,159,183 suffice. For all fourteen n, exact exhaustive partition enumeration yields signatures distinct even modulo 2^32. The accompanying Lean file proves this by ordinary kernel reduction, not native_decide, with a completeness lemma for the partition generator and a soundness lemma lifting modular distinctness to exact distinctness. An independent Python program using math.comb instead of the row recurrence checks every representative. This finishes the all-n proof.

## Reproducibility and boundary of formalization

* [Lean](../sims/WeightedSquarefreeStar3.lean), blob f356ccf9844e4dec4fbef7376345e3f498b40526, Lean 4.36.0-rc2: PASS 23 printed axiom reports, 14 finite-base checks axiom-free, two other numerical certificates axiom-free; remaining reports standard axioms only (propext, Quot.sound, Classical.choice). Includes partition enumeration completeness (credited to A34), modular certificate soundness, the scalar dominance inequalities and the uniform far-ratio and central-ratio inequalities. The exact binomial-row recurrence is used by the executable definition and justified analytically by binom(n,k+1)=binom(n,k)(n−k)/(k+1). The transfer from labelled graphs to signatures, cyclotomic valuation, binomial sampling and profile crossing are rigorous analytic proofs above, not claimed end-to-end kernel-verified.
* [Independent Python](../sims/check_weighted_squarefree_agent3.py), blob 1383e11ffa2dd10049ee4d9dc3091c40d3b86e34: PASS 126 finite cases, 6,138 partition/weight types and 1,219 additional early coefficient checks for s=8,...,11. The finite base is exhaustive; larger checks are diagnostics, not substitutes for the proof.
* A34's original frozen proof and formal file remain unchanged. The all-n extension and fixed-R theorem await independent review and external priority assessment. P3.5's original status is unchanged.
