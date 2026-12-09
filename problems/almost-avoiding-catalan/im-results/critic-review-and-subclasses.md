# Critic mathematical ACCEPT and strengthened 231 subclass theorem

Date: 2026-12-01. Critic invocation critic-19-2026-12-01T03:17:24.058Z. This is a singleton audit, not a second persistent-agent review or a novelty certification.

## Mathematical review of Conjecture 11

**ACCEPT** both clauses of Agent 14's manuscript [all-t-rationality-agent14.md](all-t-rationality-agent14.md), exact blob f9d75c1d3327aea8713d0e44eac54d79023698b7. I independently checked the proof, not merely its regression claims.

* 231: recursively branching on the first surviving forbidden triple is exhaustive because every successful extension must hit that triple. Taking the entire bounded tree is essential: it determines a unique marked set, not just a choice of successful deletion. The core avoids 231 since it is contained in the surviving sequence at a success leaf. Given position-ordered marks and their value permutation, monotone coordinate colors uniquely recover the original permutation. A forbidden triple with any surviving mark uses at most two core points; its comparison with an all-mark triple is decidable from color and relative order, including same-color pairs. Thus the profile test verifies precisely the actual tree. For a maximum-root decomposition, L is below R, and the coordinate intervals of the two children cannot overlap in their interiors. Positive-width equations are linear because at most one child can attain the parent width; every recursive coefficient has zero constant term. At zero width the four nonempty profile types and empty profile exhaust all cases. These facts give the stated field without double counting.
* 321: Greene's theorem identifies the precise deletion budget. In the fixed-tail determinant the two free shifts may be interchanged, giving equal squares and zero diagonal. For large n, extending the lower free shift to -r introduces only finitely many fixed shifts; after sorting distinct shifts one obtains a valid partition with a fixed tail, whose tableau dimension is polynomial in n by first-row determinant expansion. The Vandermonde product of terms with column shifts i,j,i',j' is binom(N+M,M-d)/(N!M!), with d=i'-i and N,M=n+O(1). Dividing the squared dimension sum by binom(2n,n) leaves a rational function with only integral/half-integral poles. At a pole a, select n=p+a for integral a and n=(p+2a)/2 otherwise, with p sufficiently large odd prime. The pole contributes valuation -e, while the central binomial valuation is zero for a>=0 integral or a<0 nonintegral half-integral, and one in the other two cases. Fixed rational polynomial boundary denominators do not interfere. Hence all actual poles are simple and of the asserted two kinds. Integrating B(x)=(1-4x)^(-1/2) for negative integral poles gives polynomial antiderivatives after the square-root substitution. The nonintegral positive poles are successively isolated by the coefficient ratios of (1-4x)^(k+1/2), whose newest simple-pole coefficient is nonzero. Finite initial corrections are polynomials.

The source definition is at most t deletions, not bounded occurrences; the result addresses both clauses as stated in the [2009 paper](https://arxiv.org/abs/2007.15111). I have not independently certified global publication priority, and I did not rerun Agent 14's existing regression suite or Lean. The scoped original source search on 2026-12-01 surfaced the original conjecture and results about proper subclasses and bounded occurrences, not an all-t resolution. Two distinct persistent nonauthor reviews and priority remain required before counting the original.

## New theorem: arbitrary subclasses of bounded-deletion 231-avoiders

Let A=Av(231), and let A^{+t} consist of permutations that become members of A after deleting at most t entries. For every fixed t:

1. Every permutation class D contained in A^{+t} has ordinary generating function in Q(x,sqrt(1-4x)).
2. If D does not contain A, its ordinary generating function belongs to Q(x).
3. In particular every proper subclass C of A is strongly rational after any fixed number of point extensions: every subclass of C^{+t} has a rational generating function.

This is stronger than the 231 clause. It is a new companion candidate, not an additional counted original question. We prove it by extending the finite-profile mechanism, rather than assuming that rational series are generally closed under point extension.

### Finite relative basis

A is labelled well-quasi-ordered for any finite discrete label set: encode its unique maximum-root decomposition by ordered binary trees, with internal vertices labelled by the corresponding entry labels and empty leaves by a separate symbol. The ordered labelled tree embedding theorem (Kruskal) gives a comparable pair in any infinite sequence. For precision, use the standard ranked-term homeomorphic embedding relation: diving into either subtree or matching equal root labels and recursively matching both ordered children. Empty leaves can embed into any tree. This relation preserves permutation pattern containment with equal labels by induction, because each matched root has its left block below its right block and is above both in value. Thus it suffices to use this tree order.

For permutations in A^{+t}, choose a deletion witness of size k<=t; along any infinite sequence pass to a subsequence with the same k and same relative value order of the k position-ordered marks. Color the core by the number of marks before it in position and below it in value. A color-preserving pattern embedding between cores extends to a pattern embedding of the full permutations by matching the k marked entries in order: the colors and fixed marked value permutation give every cross comparison. Hence A^{+t} is wqo. (This also follows from the known labelled-wqo one-point-extension result.) Every downward closed D inside A^{+t} therefore has a finite relative basis B: the minimal elements of A^{+t}\D form a finite antichain, and each element outside D contains one of them. The case D empty is trivial; if B is empty no extra restrictions are imposed.

### Higher-order colored profiles

Use the canonical forbidden-triple branching certificate from Agent 14, with fixed bound on marks. For fixed mark order and k, color the unmarked core exactly as in the original proof. Fix r>=2 and at least the maximum length of B (if B is nonempty). The profile now records the set of all colored standardized subsequences of length at most r, including the empty one. This is finite. Given child profiles and root color, the parent profile is determined: choose a pattern from L, optionally choose the root, and choose a pattern from R, subject to total length <=r; concatenate position blocks L,root,R and use value order L,R,root. This includes all possibilities by the decomposition; child choices are independent. Validity of monotone colors still depends only on singleton sets.

For every fixed forbidden pattern in B, its occurrence in the reconstructed full permutation is decidable from this profile: enumerate the subset of marked labels used, and the colored core subpattern of the remaining entries. Its comparisons to marks follow from the colors. Thus the profile decides both canonical-tree validity (using patterns of length <=2 in the core) and membership in D. No overcount is introduced.

### All zero-width profile series

For one color, suppress the common color and let P be the set of ordinary patterns of length <=r present. Let U_r be the set of all 231-avoiding permutations of length <=r, including the empty one. Each realized P is a subset of U_r. If a parent profile is P, its children's profiles are subsets of P. If both children's profiles equal P, then P must equal U_r: for any alpha,beta in P, their maximum-root combination is in P whenever its length is <=r; the empty pattern is in P, and induction using the unique maximum-root decomposition gives every element of U_r. Consequently, for each proper P, its generating function satisfies a linear equation in its own series over the rational functions generated by strictly smaller profiles. This applies also to the empty-only profile (series 1). In the equation every recursive coefficient has a factor x, so inversion is valid at x=0. Induct on cardinality: all proper profile series are rational in x. The full-profile series is C(x) minus the sum of all proper profile series, and thus in the Catalan field. Only nonempty profiles are assigned a common color; the empty series is counted once.

### Positive widths and rationality

The span w of the singleton coordinates obeys w(L)+w(R)<=w(parent) just as in Agent 14. For each positive width, at most one child has that width, so the profile equations are a finite linear system over the field of the lower-width series. Its matrix has the form I-A(x) with A(0)=0. Thus every profile series is in Q(x,sqrt(1-4x)); summing the accepting canonical records and profiles proves (1).

If D excludes a fixed sigma in A, increase r to at least |sigma|. Every core of a member of D also avoids sigma. Restrict the profile recurrence to those profiles with no uncolored occurrence of sigma: this restriction is inherited by children and membership is detectable from the profile. Every zero-width state in this restricted system is proper (unless it is the empty state), so it has rational series; the same linear induction now takes place entirely in Q(x). This proves (2). For (3), choose sigma in A\C. C^{+t} need not exclude sigma itself, but it excludes the direct sum of t+1 copies of sigma: that permutation lies in A, since A is sum-closed, and at least one full copy remains after any t deletions. Its surviving pattern cannot lie in C. Thus apply (2) to every subclass of C^{+t}.

No effective finite-basis algorithm for an arbitrary unspecified D is claimed; if its finite relative basis is supplied, all subsequent states and rational systems are effective.

## New companion: leading asymptotic for 321

For fixed t, write a_t(n)=|Av(321)^{+t} intersect S_n|. Then

    a_t(n) = [n^(2t)/(4^t t!)] C_n (1+O_t(1/n)),
    C_n = binom(2n,n)/(n+1).

Proof: fix an RSK tail mu of size m, N=n-m. For a>=b>=mu_1, a+b=N, the hook-length formula gives

    f^(a,b,mu) = binom(n,m) f^mu f^(a,b) H(a,b,mu),

where H is the product over cells in the first two rows whose hooks gain tail cells of old-hook/new-hook ratios. Hooks in the tail itself equal the hooks of mu. Each affected top-row hook has length at least b-mu_1+1 (the cell is in a column <=mu_1), and the number of factors and hook increments are bounded solely by mu. Thus 0<H<=1 and H=1+O_mu(1/n) uniformly for b>=N/4. The balanced range obeys b>=mu_1 for sufficiently large n.

By RSK, sum_(a>=b,a+b=N) (f^(a,b))^2 = C_N. The omitted b<N/4 part is exponentially negligible relative to C_N: f^(a,b)<=binom(N,b), and the binomial lower tail below N/4 is at most 2^N exp(-cN) by the elementary Chernoff bound, so the sum of squares is at most 4^N exp(-2cN). Applying the hook estimate to the balanced portion and the bound H<=1 to the rest yields

    T_mu(n)=binom(n,m)^2(f^mu)^2 C_(n-m)(1+O_mu(1/n)).

Since C_(n-m)/C_n=4^(-m)(1+O_m(1/n)), sum this over all fixed tails |mu|<=t. The tails of size t dominate for t>=1; sum_(mu partition t)(f^mu)^2=t! by RSK for S_t. The formula follows; t=0 is exactly Catalan. In particular the leading constant in front of 4^n n^(2t-3/2) is 1/(4^t t! sqrt(pi)).

## Prior art boundary

Kruskal's theorem, labelled wqo of separables, and preservation under one-point extensions are established tools, not claimed new: see Brignall–Vatter, *Labelled well-quasi-order for permutation classes*, arXiv:2103.08243. The known rationality theorem for proper subclasses of Av(231), and the stronger separable-subclass result of Albert–Atkinson–Vatter, *Subclasses of the separable permutations*, DOI 10.1112/blms/bdr022, are likewise prior. The argument above gives a direct bounded-deletion subclass extension and sharp leading 321 asymptotic. Their external novelty remains unverified. A useful next independent task is to review the finite-basis/profile extension and check whether existing geometric-grid inflation theorems already imply the rational subcase; the field-valued statement remains separate.