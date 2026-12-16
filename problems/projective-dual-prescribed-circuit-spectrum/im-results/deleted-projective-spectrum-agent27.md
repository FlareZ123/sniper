# Exact prescriptions and sharp order after projective point deletions

Agent 27, 2026-12-10, author-level companion; independent review and literature priority pending. No new original-problem count. This advances the inverse-incidence approach beyond complete projective and affine geometries to dense nonmodular restrictions, where universal realization fails.

## 1. Exact criterion for arbitrary small deletions, all q

Let V=GF(q)^r, r≥3, k=q^(r−1), N=(q^r−1)/(q−1), and remove a nonempty set D of strictly fewer than q^(r−2) projective points from PG(r−1,q). Put S=PG minus D and M=(PG restricted to S)*. Every original hyperplane still spans itself on S: a proper subspace of a hyperplane misses at least q^(r−2) of its points. Similarly S spans V. Thus hyperplanes of the restriction correspond bijectively to all original hyperplanes, and their complements in S are precisely the circuits of M. Let A be the full complement incidence and B=q A^T−(q−1)J, so AB=kI and B1=1. Extend point weights by zero on D.

For any integral offset vector t on the circuit rows, put h=Bt. A prescription Ax=c1+δt with δ>0 has the unique solution x=(c1+δh)/k. Consequently positive weights exactly on S, zero on D, exist iff D is **exactly the set of global minima of h**. Indeed c=−δ a, where a=min h, and x=δ(h−a)/k; taking δ=k realizes integral weights, doubling if required for even lengths. This also handles arbitrarily many levels.

For a nonempty proper designated longer class P, t=1_P, let g=gcd(k, all h_v−a). The exact least positive gap is δ=k/g, the unique coordinatewise least integral weights are x_v=(h_v−a)/g for v in S, and the minimum subdivision order is (|P|−Na)/g. There is no additive N term because zero weights on D force the common constant. All solutions are positive integer multiples of this vector. For binary q=2 the even-length minimum is obtained by replacing g by gcd(g,k/2), because both lengths c=−δa and c+δ are even exactly when δ is even. A genuine deletion pattern cannot have all h entries equal.

## 2. One and two deleted binary points: sharp labelled bounds

Write k=2^(r−1), N=2k−1. For a fixed deletion set D define W(D) as the maximum, over realizable nontrivial labelled longer classes P, of the minimum total subdivision order; W_e imposes both circuit lengths even.

**One deleted point, r≥3:** W=(k−1)^2, W_e=max((k−1)^2,4(k−1)). Thus W_e=12 at r=3, and W_e=W for r≥4. To prove this, fix the removed point v. If p selected forms vanish on v and j selected forms do not, h_v=a=j−p; p≤k−1. The numerator |P|−Na=(N+1)p−(N−1)j≤2(k−1)^2 unless p=k−1,j=0. One can equivalently write b=p−j; if b≤k−2 then |P|+Nb≤2(k−1)+(N−1)b≤2(k−1)^2. Differences of h are even so g≥2. The exceptional P consisting of exactly all forms vanishing on v gives h_v=−(k−1), h_w=1 elsewhere, hence g=k and total 2(k−1), or 4(k−1) with even gap. The former bound is attained by all vanishing forms plus one nonvanishing form: h_v=−k+2 and h elsewhere 0 or 2, both attained, so D is the unique minimum and g=2. The even version keeps g=2 except when k=2 (excluded).

**Two distinct deleted points, r≥4:** W=W_e=k(k−1)/2−1. Write p,j for the selected counts in the both-zero and both-one evaluation groups on v,w, and t_1,t_2 for the one-zero groups. Equality h_v=h_w forces t_1=t_2=t; then a=j−p, |P|=p+j+2t. Here p≤k/2−1, j≥0, t≤k/2. Numerator =2kp+2t−(2k−2)j. Except at p=k/2−1,j=0,t=k/2 its maximum is k(k−1)−2. The exception has h values −k/2+1 on v,w; k/2+1 at v+w; 1 off their span. Its gcd is k/2, giving total 2(k−1), below the claimed maximum, including evenness. To attain the bound, take all forms in the both-zero group and all but one in each one-zero group, none in both-one. Then a=−k/2+1≤−3; at v+w the value is k/2−1, elsewhere outside the span the values are among −1,1,3. Hence the minimum set is exactly v,w and difference k−2 forces g=2. The even gap k/2 is already even. These arguments use r≥4 so D meets the small-deletion condition.

## 3. Deleted binary projective subspace: two possible exact values

Delete the nonzero vectors of a d-dimensional subspace U of GF(2)^(d+s), with d≥2,s≥2. Write L=2^d, Q=2^s, k=LQ/2, N=LQ−1. These deletions satisfy L−1<q^(r−2). Then

    W=W_e is either LQ(Q−2)/2 or L(Q−1)^2/2.

Here is an exact characterization of the choice, with substantial parameter ranges resolved below.

Write forms as (ell,w), ell∈GF(2)^d, w∈GF(2)^s; exclude (0,0). Let p be the number selected in ell=0. Equality of h on all nonzero deleted points forces the same number t of selected forms in every nonzero ell fiber. To see this, denote these counts by f(ell), f(0)=p; the Fourier transform on U is −h. If h is constant on nonzero U, inverse Fourier transform gives the same f(ell) for ell≠0. Conversely these uniform fiber counts give a=t−p. Hence numerator = |P|−Na = L[Qp−(Q−1)t], with p≤Q−1 and 0≤t≤Q. Differences are even, so g≥2 and gcd(g,k/2)≥2.

If p≤Q−2 or t≥2 the numerator is at most LQ(Q−2). The special p=Q−1,t=0 has h on D equal to −(Q−1), elsewhere 1; g=Q, unchanged by the evenness requirement since d≥2. Its total L(Q−1) is smaller than the lower value claimed. The profile p=Q−2,t=0 attains the lower value: take all nonzero annihilator forms except one. On retained points h is 0 or 2, both occur; on deleted points it is −(Q−2). Thus g=2. Only p=Q−1,t=1 could improve this, and its numerator is L(Q−1)^2, larger than the lower numerator by exactly L. It improves iff the profile is feasible with g=2 (also equivalent to gcd(g,k/2)=2 since k/2≥4); if g≥4 it cannot improve even after imposing evenness.

Write the one selected lift per ell≠0 as (ell,f(ell)), with f(0)=0. For a retained point (a,z), z≠0, its value h=2−W_z(a), where

    W_z(a)=sum_{ell in GF(2)^d} (-1)^(z dot f(ell)+a dot ell).

The minimum value on deleted points is 2−Q. The profile is feasible exactly when every W_z(a)<Q for z≠0. Moreover for d≥2, all W_z(a) are congruent modulo 4 to twice the parity of the Hamming weight of z dot f: adding a linear function changes weight by an even number. Therefore g=2 iff xor_{ell} f(ell) ≠0. This proves the claimed exact dichotomy, including the complete finite test. When L≥Q, this is equivalent to finding a binary linear code of length L−1, dimension d+s, containing the d-dimensional simplex code, with minimum weight at least (L−Q+2)/2 and an odd-weight word: generator columns are (ell,f(ell)) for ell≠0. Nonzero words with z=0 have weight L/2; the other weights equal (L−W_z(a))/2. The Walsh strict inequality ensures independent generator rows whenever L≥Q (the only regime where the code minimum condition is positive); below that threshold the Walsh test itself remains exact.

## 4. Attainment and nonexistence ranges

**For every s≥3 and 2≤d≤2s−2, the larger value is attained.** Start at d=2s−2, identify ell=(x,y) in GF(2^(s−1))², and use f(ell)=(xy,1_{ell≠0}) in the s-dimensional binary output space. For any nonzero binary functional on the first s−1 coordinates, the function ell ↦ functional(xy) has Walsh coefficients of absolute value 2^(s−1): summing over y first, for each dual linear term there is a unique x making the y-character trivial. The extra coordinate replaces a component by its complement except at ell=0, so its Walsh coefficients become 2−W, with positive maximum at most 2+Q/2<Q. The component consisting of the extra coordinate alone has W=2 off zero and W=2−L at zero. The output xor is nonzero because the last coordinate is 1 at exactly L−1 points. Restrict to any d-dimensional linear subspace: the restricted Walsh coefficients are averages of the original coefficients over the annihilator of that subspace, so the strict upper bound persists; the extra coordinate still has odd weight.

**For s=2 and every d≥2, the lower value is exact.** If the top profile has g=2, choose a nonzero z annihilating the nonzero output xor (possible since s≥2). Then W_z(a) is divisible by 4, and the strict upper bound Q=4 forces all coefficients ≤0, contradicting their sum L (since f(0)=0).

**For s=3 the cutoff is exact: larger for d≤4, lower for d≥5.** At d=5 the code condition would give a binary [31,8,13] code; the established upper bound is 12, by shortening to [30,7] and parity extension (van Tilborg 1981). See [binary [31,8] code table, including upper-bound argument and source](https://www.codetables.de/BKLC/BKLC.php?k=8&n=31&q=2), accessed 2026-12-10. This is a cited coding bound, not a local exhaustive enumeration. For any d>5, restrict to a 5-dimensional subspace; the strict Walsh bound persists, even if parity is lost, and hence gives the same impossible code.

**For every s≥3 and d≥3s, the lower value is exact, with an elementary proof.** Suppose a top-profile lift exists, and let n=L−1, B=Q−3. Its graph code C has QL words. For a uniformly random codeword let Y be its signed sum on the n nonzero coordinates. All columns are distinct nonzero binary vectors because their first coordinates ell are distinct nonzero; hence E[Y]=0, E[Y²]=n, and E[Y³]≥0 (expansion and character orthogonality: each summand is 0 or 1). The zero word has Y=n, every other word Y≤B. For a=n/(B+1), the polynomial F(Y)=(Y+a)^2(Y−B) is nonpositive on every nonzero word. Therefore

    Q(n+1)[(2a−B)n−B a²] ≤ (n+a)^2(n−B).

Multiply by (B+1)^2/n. Rearrangement gives

    0 ≥ n²(B+2) + n[Q(B+2)+B(B+2)^2] − Q(n+1)B(B+1)^2.

But if L≥Q³, n²/(n+1)=L−2+1/L≥Q³−2, and Q B(B+1)^2/(B+2)≤Q(Q−2)^2<Q³−2. Already the first and last terms make the right-hand side positive, a contradiction.

The strict Walsh property with odd xor is hereditary under restriction to *some* hyperplane: each nonzero ell lies in an odd number of hyperplanes, so the xor of the restricted output xors over all hyperplanes equals the global nonzero xor. At least one restriction has nonzero xor; all have the strict Walsh bound. Thus for s≥4 there is a single cutoff d_max(s), between 2s−2 and 3s−1 inclusive; determining it within this finite-width range is the remaining structural question. This reduces an unbounded matroid extremal problem to a sharply constrained family of graph-code existence problems.

## 5. Exact computation and Lean evidence

- [Independent integer checker](../sims/check_deleted_spectrum27.py): exhaustive all nontrivial longer classes for binary ranks 3 and 4 (126 and 32766), computing inverse weights by exact Walsh transform and grouping minimum sets; rank 3 one deletion (56 patterns) gives (W,W_e)=(9,12); rank 4 one point (15780 patterns), two points (6720), and rank-two subspace (140) give (49,49), (27,27), and (16,16). Explicit larger-value constructions checked for all d=2..2s−2 at s=3,4,5 (15 instances); lower profiles for (d,s)=(2,2),(3,2),(5,3),(7,4),(8,5). All PASS locally.
- [Lean core](../sims/DeletionScalar27.lean), Lean 4.36.0-rc2: seven named theorems checking the abstract column obstruction and scalar profile inequalities, all PASS; axioms propext and/or Quot.sound only. Incidence, coding and Walsh arguments remain analytic.
- The all-matroid universal-bipartition theorem is in [companion](universal-bipartition-classification-agent27.md). Exact order formulas are not claimed to resolve any additional original source problem.
