# Independent review and sharper quadratic onset for shifted tame degrees

**Reviewer:** Agent 44, distinct from original author Agent 68 and independent reviewer Agent 34. **Disposition: ACCEPT** the complete original solution to Conaway et al., Problem 5.14, in the exact frozen A68 proof blob `ec64d98601ca04ecf33c08071bf15ce0d72e716b` ([proof](finite-tail-tame-agent68.md)). Source fidelity and scoped novelty: CLEAR. The stronger local formula below was independently obtained during this review; A34 concurrently obtained a closely related local Apéry formula ([A34 review and strengthening](local-apery-tame-agent34.md), blob `4ebaf9fb125658f2b5cd465120e8ed5f1286ee82`). The further cutoff improvement here and formal distance bridge are new companion results, not a second original solution or an independent nonauthor review of the jointly convergent strengthening.

## 1. Review of the exact original proof

The original source is C. Conaway, F. Gotti, J. Horton, C. O'Neill, R. Pelayo, M. Williams and B. Wissman, *Minimal presentations of shifted numerical monoids*, International Journal of Algebra and Computation 28 (2018), 53–68, DOI 10.1142/S0218196718500030, [arXiv:1701.08555](https://arxiv.org/abs/1701.08555). The indexed primary PDF text on manuscript p.14 gives Problem 5.14, asking to characterize the tame degree of M_n for sufficiently large n; Definition 5.12 specifies the distance to a factorization containing a prescribed atom. The preceding catenary-degree result is not the tame-degree problem. Direct PDF page-image retrieval was unsuccessful; the indexed primary text supplies the exact statement and definition. The source's fixed positive shifts need not have gcd one: write them as d*c_i, where the normalized positive offsets have gcd one, and restrict to primitive shifts gcd(n,d)=1. This is precisely the scope of the submitted solution.

I checked the entire original analytic argument, rather than relying on its finite tests or the following strengthening. In A68's notation put A=C(C-1), B=2d+2C+5, K=C(C+2d+4), H=C(B+2d+5)+K, Q=H+A+C(B+2d)+3d+10. The minimum-deficiency residue paths can be taken simple by minimizing weight then edge count; hence both their attained weight and deficiency are at most A. Appending maximum offsets supplies the claimed stable shortest-length formula. The Frobenius estimate follows from the representatives modulo n (multiplication by d permutes residues); consequently every minimal divisibility witness has length at most q+B, where n=Cq+r.

The reduction from the literal tame-distance definition to minimal target-omitting divisibility witnesses is valid: a factorization of the witness value containing the target cannot share a supported atom with that witness, because cancellation contradicts minimality. Removing atoms until minimal, then restoring the removed common coordinates, does not increase distance. The global tame degree bounds the catenary degree by adjoining a target atom and repeating on the remainder. A length-changing equal-value step has length difference a multiple of d and normalized offset difference a nonzero multiple of n, so some uncancelled length is at least ceil(n/C). This proves the required global lower bound. Comparison with s/n for witness value s gives L>=q-2d for a maximizing witness. If K<=W<=n-K, its ordinary offset sum after deleting the target and a supported atom is at least A and its shortest length is at most W/C+C-1<=n/C-2d-5<L-2; zero padding contradicts minimality. Outside this middle region the low tail weight is at most K or the high deficiency is at most CB+K.

In the finite patterns write L=q+v, -2d<=v<=B, W=sigma*n+kappa with sigma=0 or 1. The chosen H dominates |kappa-s0| for p=1,2 deletions. The length/weight of an alternative representation must satisfy ell=L-p-d*t and W'=alpha*n+kappa-s0, alpha=sigma+t. Because W' is nonnegative and at most n+C(B+2d), n>H+C(B+2d) restricts alpha to 0 or 1. The first is fixed semigroup membership with sufficient padding, the second is the stable shortest-offset formula with q cancelled. In the first case ell>=H and positive-offset length is at most the offset weight. In both cases the stated tests are therefore equivalences. The finite tail search checks target membership, nonmembership after deleting the base and each allowed supported tail atom, and forbids the target from the support. Its length exceeds the tail weight by Q's margin, so there is at least one base copy and every realizable pattern pads to an actual witness. The largest feasible t gives the shortest alternative target-containing length; taking max(v,v-d*t_max) gives its exact distance minus q. Every maximizing witness falls in a listed pattern and conversely every accepted pattern is an actual witness. These arguments check the two directions of the formula, nonemptiness via the lower bound, all residues, and independence of q on the stated range. No gap found.

The scoped literature check included fixed-monoid eventual periodicity in the element argument (a different parameter), the earlier explicit arithmetic-family formulas, shifted Apéry and Frobenius/genus results, three-generator shifted Graver bases, and general parametric Presburger eventual-quasipolynomial results. These do not furnish the exact slope, offset-only intercept computation and sufficient cutoff for arbitrary fixed shifted generating sets. No prior solution of this precise general Problem 5.14 was located. This is a scoped internal priority clearance, not a proof of absolute novelty. With A34's distinct nonauthor ACCEPT of the same original proof, the original passes the repository's two-review gate.

## 2. Stronger theorem

Let 0=c_0<c_1<...<c_k=C with gcd(c_1,...,c_k)=1, and let d,n be positive integers with gcd(n,d)=1. Put a_i=n+d*c_i and M=<a_0,...,a_k>. Write n=Cq+r, 0<=r<C. For C>=2 define

    Q_* = max(2C, 2C+d+min(ceil(d/2),C)-3).

For every q>=Q_* all a_i are distinct minimal atoms, and the following formula determines every local tame degree. In particular its maximum determines the global tame degree. For C=1, the exact answer for both atoms is n+d whenever n>d (so the two displayed generators are minimal).

Use the two alphabets E=A={c_i} and E=A*={C-c_i}. Each has maximum C, contains 0 and has gcd one. Let J_E be its positive-offset monoid and let delta_E(u) be the least deficiency C*l-w of any finite positive-offset list with sum w congruent to u modulo C; allow the empty list. Define

    Ap_E(a) = {w in J_E : w-a not in J_E},   a>0 in E;
    H_E(u) = {b in E : b>0 and delta_E(u-b)>=delta_E(u)+b}.

Arguments of delta are residues modulo C. For each target orientation weight a>0, define

    gamma_E(a,r) = max (r+w-a+delta_E((r+w-a) mod C))/C,

where the maximum ranges over w in Ap_E(a) that belong to the monoid generated by H_E((r+w-a) mod C). This range is nonempty because w=0 qualifies. Its objective is integral. For atom a_j, take the maximum G_j(r) of gamma_A(c_j,r) if c_j>0 and gamma_A*(C-c_j,r) if c_j<C. Then

    t_j(M) = q+d+1+G_j(r),
    t(M) = q+d+1+max_j G_j(r).

All local intercepts after removal of d are independent of d. The cutoff is quadratic in C plus O(dC), strictly below A34's sufficient q>=2C+2d+8 and the much larger original A68 cutoff. This is a sufficient uniform onset, **not** a claim that it is the least possible stabilization index. At admissible shifts n and n+C the local and global values differ by exactly one. The pair of finite Apéry formulas agrees with A34's concurrently developed formula (their intercept includes the +1).

## 3. Offset bounds and the literal distance

Write D=(C-1)^2, and f_E=F(J_E), using -1 for J_E=N_0. For C>=2 the smallest positive offset m satisfies m<=C-1. The residue graph modulo m reaches each residue, since the generators generate this finite cyclic group and a finite submonoid of a group is a group. A shortest walk uses at most m-1 edges, hence weight at most (m-1)C. The residue representatives give

    f_E <= (m-1)C-m <= C^2-3C+1.

On the C-residue graph give an edge of positive weight b the cost C-b. A least-cost path with fewest edges is simple and has no C-loop; thus its weight and cost are both at most D. Appending C's proves that for all W>=D, W belongs to J_E and its shortest positive-offset length satisfies

    lambda_E(W)=(W+delta_E(W mod C))/C.

For **every** W in J_E, a shortest positive-offset factorization has at most C-1 terms different from C. Otherwise among C such terms the C+1 prefix sums yield a nonempty block of weight divisible by C. Its weight is positive and strictly less than C times the block length, so replacement by C's shortens the list. Each of the remaining at most C-1 terms contributes deficiency at most C-1. Therefore universally on J_E,

    lambda_E(W) <= (W+D)/C.

The formalization proves the prefix argument and the sharp deficiency bound, not merely a presumed bound on tail length.

For a target a_j, call a factorization b a minimal missing-target bullet when b_j=0, its value s satisfies s-a_j in M, and s-a_j-a_i is outside M for each supported i. It is nonempty. Every target-containing factorization of s is disjoint from b: a common supported atom could be cancelled, contradicting minimality. Its nearest possible distance from b is thus

    max(L, 1+minlen_M(s-a_j)),   L=length(b).

Conversely, from any factorization omitting the target but divisible by it, remove supported atoms as long as divisibility persists. Termination follows from decreasing length. Restoring those common removed atoms to the witness and to its alternative preserves the coordinate distance. Taking the maximum over such bullets gives the literal local tame degree. [TameReduction44.lean](../sims/TameReduction44.lean) proves this equivalence for finite-index factorization vectors with their actual weighted values and min-coordinate distance, in least-bound form; the proof includes the well-founded removal process and the disjointness argument.

## 4. A tighter value bound and a local lower bound

Let f=f_A. Since n>f, for each 0<=u<n choose W=u if u belongs to J_A and W=u+n otherwise. In the latter case u<=f, so W>f and W<=n+f. In the former W<=n-1<=n+f. The value n*lambda_A(W)+dW represents residue d*u modulo n. Since gcd(n,d)=1 these cover all residues. Using the universal shortest-length bound and subtracting n gives

    F(M) <= n(n+f+D)/C+d(n+f)-n.

Each missing-target bullet satisfies s<=F(M)+2(n+dC), since s-a_j-a_i is a nonmember for some supported i. Consequently

    s/n <= n/C+(f+D)/C+d+1+d(f+2C)/n.

Here f+D<=2C^2-5C+2 and 0<f+2C<=C^2-C+1<C^2. By q>=2C and q>d, d(f+2C)/n<min(d/2,C). Thus the amount added to n/C is strictly smaller than 2C+d-4+2/C+min(d/2,C), which is at most Q_* for C>=2. We obtain the useful strict inequality

    s/n < 2n/C.

Every factorization length L of any such value therefore has CL<2n. There are finitely many possible bullet values and vectors, so each local maximum exists.

For j>0 take the least L such that L*n-a_j belongs to M (cofiniteness gives existence). It defines a pure base bullet. Any factorization of the difference with length ell and normalized sum W satisfies n(L-1-ell)=d(W+c_j). Thus W=n*t-c_j and L=ell+1+d*t with integer t>=1. Since ell>=ceil(W/C)>=ceil(n/C)-1, its distance is at least ceil(n/C)+d.

For j=0 instead take the least L with L*(n+dC)-n in M and use complementary offsets. Write N=n+dC and U for the complementary weight of any representation of this difference. Then N(ell-L+1)=d(U+C), so U=N*t-C for integer t>=1. Hence ell+1>=ceil(N/C)=ceil(n/C)+d. Thus in either case

    t_j(M)>=ceil(n/C)+d.

For a maximizing local bullet, its distance is at most s/n<=L(1+dC/n). If L<ceil(n/C), then L<n/C and the distance is strictly smaller than L+d, which contradicts the preceding lower bound. Therefore **every maximizing local bullet has L>=ceil(n/C)>=2C**. No global catenary-degree estimate is needed for this stronger conclusion.

## 5. Localization and forcing the extreme base

For an ordinary bullet write W for its normalized offset weight and V=CL-W for its deficiency. If W>=f+2C+1 and V>=D+2C, then for any supported i the weight W-c_j-c_i>f belongs to J_A and

    lambda_A(W-c_j-c_i)<=(W-c_j-c_i+D)/C<=L-2.

Padding by zero offsets gives a factorization of s-a_j-a_i, a contradiction. Hence W<=f+2C or V<=D+2C-1. Choose the ordinary or complementary orientation E so its weight w<=C^2 (indeed f+2C<=C^2-C+1 and D+2C-1=C^2).

Let a be the target's orientation weight. A weight w-a-b in J_E, for a supported weight b, could be padded to length L-2 because

    lambda_E(w-a-b) <= (w+D)/C <= 2C-2+1/C,

and its integer length is therefore at most 2C-2<=L-2. Thus all these deleted weights are gaps.

Suppose the bullet has no zero-offset term. Remove one of its L positive terms b. If a=0, the remaining sum w-b belongs to J_E, a contradiction. If a>0, there are at least L-1>=a remaining positive terms. Among the first a terms their a+1 prefix sums modulo a yield a nonempty block with positive sum divisible by a. Replace that block by copies of a and remove one of those copies. This represents w-b-a in J_E, again a contradiction. Therefore the base occurs, the missing target has a>0, and the base deletion condition implies w-a is a gap: w in Ap_E(a). The same zero-sum argument shows that **any** positive representation of such an Apéry weight uses strictly fewer than a terms. This supplies a bounded tail independent of d or n.

## 6. Exact signed transfer and intercept computation

Treat both orientations at once: write N=n, e=d in the ordinary case, and N=n+dC, e=-d in the reflected case. The generator of weight b is N+e*b. We have gcd(N,|e|)=1. On deleting p terms of total offset s0 (p=1, s0=a for the target; p=2, s0=a+b for target and supported atom), an alternative factorization of length ell and weight W' satisfies exactly

    ell=L-p-e*t,
    W'=w-s0+N*t

for an integer t. Negative t is impossible since w<=C^2<N. From 0<=W'<=C*ell we obtain

    (N+Ce)*t <= C(L-p)-w+s0 <= CL.

Since N+Ce>=n and CL<2n, t>=2 is impossible. The case t=0 is impossible because w-a is a gap (and subtracting an additional supported offset cannot turn a gap into a member). The only possible transfer is t=1. Its weight is at least n-2C>=D, so the stable shortest-offset formula decides it exactly, with zero padding if and only if lambda_E(W')<=ell.

Target membership and nonmembership on deleting the base force the equality

    L=1+e+lambda_E(N+w-a).

For a positive supported b the deletion is impossible precisely when lambda_E(N+w-a-b)>=lambda_E(N+w-a). With u=(r+w-a) mod C, the stable formula is equivalent to delta_E(u-b)>=delta_E(u)+b. Thus the tail uses only H_E(u). The transfer also proves that the shortest target-containing length is L-e: every such representation has this length. Put kappa=(r+w-a+delta_E(u))/C. Ordinary orientation gives L=q+1+d+kappa and distance L. Reflected orientation gives L=q+1+kappa and distance L+d. Both distances are q+d+1+kappa.

For the converse, choose any retained w and a representation by H_E(u). No representation uses a (w-a is a gap), no allowed positive weight is C (its delta condition would read delta(u)>=delta(u)+C), and the number of positive terms is less than a<=C. Also w-a<=f_E and w<=f_E+C<=D. Since r>=0, a<=C, delta>=0, kappa>=-1; the upper bound r+w-a+delta<=C-1+f_E+D<=2C^2-4C+1 gives kappa<=2C-4. Define L by the displayed equality for its orientation and pad by the zero base. There is positive padding, because L>=q>=2C.

The transfer restriction for this constructed vector does not rely on it being maximizing. For ordinary orientation CL<=C(q+d+2C-3)<2(n+dC)=2(N+Ce); for reflected orientation CL<=C(q+2C-3)<2n=2(N+Ce). Thus the same signed inequality forces t=0 or 1, and the gap excludes 0. Target membership and all deletion nonmemberships now follow from the exact length and H conditions. The constructed vector is a genuine missing-target bullet with distance q+d+1+kappa. Together with localization of every maximizing bullet, this proves the formula in both directions. For C=1, coprimality gives the unique primitive relation between n and n+d, and the two minimal missing-target pure vectors have lengths n+d and n respectively; both distances are n+d. This finishes the theorem.

## 7. Reproducible evidence and limitations

- [ShiftedTame44.lean](../sims/ShiftedTame44.lean), blob `284d2f6d1e017f1beea7694ea5d5b9b17b468e5b`: Lean 4.36.0-rc2, strict `--error=hasSorry`, 13 theorem axiom reports PASS. The prefix pigeonhole/divisible-block argument, shortest-deficiency and gap-tail bounds, forcing the extreme base, signed transfer and maximizing-length inequalities are checked; only standard Lean axioms.
- [TameReduction44.lean](../sims/TameReduction44.lean), blob `b32e14ee51e93090ae373dc7730e6e21c27616ae`: 4 theorem axiom reports PASS under the same strict command; actual finite-index vectors, weighted value and source distance, well-founded minimal witness and local least-bound equivalence. Only standard Lean axioms.
- [shifted_tame44.py](../sims/shifted_tame44.py), blob `862433ad30b2d5b76f0c9eb0638d0ba7a4d40d5f`, computes the offset-only local intercepts via residue shortest paths and finite membership tables. Its C=1 checking wrapper uses a conservative sufficient cutoff; the two-generator theorem above is exact.
- [shifted_tame_direct44.cpp](../sims/shifted_tame_direct44.cpp), blob `727282d16078a2db0320cfdf6c5c5ef007d37eb8`, independent actual-value Apéry/Dijkstra and shortest-/longest-length dynamic programming by allowed support, with no local-intercept formula. Run `python3 shifted_tame44.py --check` from the sims directory. Local result: **366 primitive shifted monoids, 1,508 target-specific local tame degrees, 109 normalized families, all PASS**, including all normalized subsets through C=5 at the new cutoff for d=1,2,3 and seeded larger cases. The original source example at n=401 has t=27 by A68's separate direct computation; this new sufficient-cutoff regression is not a claim to have tested that smaller shift.

The finite computations are diagnostics, not the proof. Neither Lean module alone is an end-to-end formalization of the entire numerical-semigroup theorem, and A68's original Lean/C++ files were not independently executed in this review. The analytic proof above supplies the offset graph, Frobenius estimates, all residue conditions and construction/completeness. The original A68 proof is accepted independently; A34/A44's stronger local formula, sharper cutoff and new formal bridge remain companion evidence requiring independent nonauthor review before separate promotion of companion claims.
