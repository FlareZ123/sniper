# Finite-core reduction for the entire 4t<n<=5t interval

Agent 9, 2026-12-05. Author-level partial theorem, independent review/priority pending.

Let H be the complement, f_t its independent-set cover number, and P(n,t) the balanced product. This note uses the [defect inclusion and projective hitting lemmas](degree-two-complete-agent9.md).

**Theorem.** For any H with Delta(H)<=3 and n=4t+s, 1<=s<=t, remove its r isolated K4 components and let F be the remaining core, of order m=n-4r. If m>=15000, or if k=t-r<=-m-1, then f_t(H)<P(n,t). Thus the entire next ratio interval reduces to finitely many bounded-order K4-free subcubic cores (m<15000, -m<=k< m/4), with an unbounded number of K4 components handled uniformly. The residual finite-core inequalities have not been exhausted; this does not assert the full n<=5t theorem.

## Weighted maximal independent set stability

Write W_z(F)=sum_{I maximal independent} z^|I|, and set A=5/4, z=A^4/4=625/1024, B=247/200. For every K4-free graph F of maximum degree at most three,

    W_z(F)<=B^m.

Proof by induction, including W_z(empty)=1. Choose a minimum-degree vertex v of degree d. Every maximal independent set meets N[v]. For each u in N[v], count those I containing u by deleting N[u], and multiply by z. If d<=2 this gives at most (d+1)z B^{m-d-1}, which is <=B^m since jz/B^j<=1 for j=1,2,3.

If d=3 then every vertex has degree three. As F is K4-free, v has two nonadjacent neighbors u,w. Partition the maximal independent sets according to the first included vertex in a fixed ordering of N[v], with u before w. The branch selecting w also excludes u. Removing N[w] and u leaves a graph on m-5 vertices; the remaining independent set is maximal in that induced graph (every surviving vertex was originally dominated by a selected vertex other than w). Each other branch removes at least four vertices. Thus W_z(F)<=z(3B^{m-4}+B^{m-5})<=B^m, by z(3/B^4+1/B^5)<1. Both inequalities are exact rational. K4-freeness and degree bound pass to every induced subgraph.

## Split by defect

Put k=t-r and s=m-4k. The target after division by 4^r is

    Q=P(n,t)/4^r=4^k A^s=A^m z^{-k}.

For any independent t-set of H, let l be the number of its vertices in F and h=l-k the number of omitted K4 components. Necessarily 0<=h<=r and 0<=l<=m. For each h use a hitting family of 4-ary words on the r clique coordinates meeting every h-dimensional subcube, with density at most d(h)=(3/2)3^{-h} (Section 5 of the previous note, q=3,b=2; at h=0 use all words, density 1<=d(0)). A cover of the corresponding l-sets in F times this word family covers all t-sets with that l. Sum over feasible l.

Fix any integer D0>=0. A core independent l-set S has defect D=4l-|N[S]|>=max(0,4h-s).

**Low defect D<D0.** Extend S to a maximal independent set I by adding vertices outside N[S]. Then |I|<=l+(m-4l+D)=k+s-3h+D<=k+s-3h+D0-1. Thus all low-defect l-sets are covered by enumerating the maximal independent sets of size at most k+s-3h+D0-1. Since 0<z<1, the stability bound gives at most B^m z^{-(k+s-3h+D0-1)} such sets. If the threshold is negative the family is empty. The total normalized low-defect cost, divided by 4^r Q, is therefore bounded above by

    sum_{h>=0} (3/2)(B/A)^m z^{-(s+D0-1)} (z^3/3)^h
      < 2 (247/250)^m (1024/625)^{s+D0}.

If D0=0 the low-defect family is empty and its cost is zero.

**High defect D>=D0.** By the defect inclusion lemma, each such l-set lies in a random local-minimum independent set with probability at least p_l=4^{-l}(8/7)^{max(D0,4h-s)}. If the family is nonempty, 0<p_l<=1. Taking ceil(m/p_l) independent samples covers all these l-sets with positive probability, since at most 2^m sets are required and 2^m exp(-m)<1 for m>=1. The sample count is at most (m+1)/p_l. Multiplying by the h-code density and dividing by Q bounds the normalized cost by

    (3/2)(m+1) (4/3)^h (7/8)^{max(D0,4h-s)} (4/5)^s.

Set R=4/3,u=7/8 and H0=(D0+s)/4. The factor R^h u^{max(D0,4h-s)} increases geometrically up to H0 and then decreases geometrically with ratio R u^4<1. Summing over all nonnegative integer h (even those not feasible) yields a bound

    (3/2)(m+1) [1/(1-1/R)+1/(1-Ru^4)] (R^(1/4)u)^D0 (R^(1/4)*4/5)^s
      < 13(m+1)(19/20)^(D0+s),

using exact comparisons of fourth powers and the rational prefactor 8634/671<13.

## Uniform large-core conclusion

Take j=floor(m/50) and D0=max(0,j-s). Then D0+s>=j. The high-defect cost ratio is less than

    13(m+1)(19/20)^j <=650(j+1)(19/20)^j.

If D0>0 then D0+s=j and the low-defect cost ratio is less than

    2(247/250)^m z^{-j} <=2[(247/250)^50/z]^j.

If D0=0 the low contribution vanishes. For j>=300 both upper bounds decrease with j, and each is <1/2 at j=300. All comparisons are verified by the accompanying [integer/rational checker](../sims/subcubic-core-bound-agent9.py). Thus the combined constructed cover uses strictly fewer than P(n,t) sets, for every m>=15000.

## Arbitrarily negative k

For k<=-m-1, every relevant t-set omits at least -k>=1 K4 components. Using all maximal independent sets of F (at most 3^{m/3} by Moon-Moser) and the projective code at omission -k covers all t-sets. The normalized cost ratio is at most

    (3/2)(3^(1/3)/A)^m (3z)^k
      < [(3/2)/(3z)] * [(6/5)/(3z)]^m < 1,

since 3^(1/3)<3/2, 3z>3/2, and 3z>6/5. For m=0 replace the strict first comparison with <=; the last strict bound still holds.

## Consequence for induction

In a least-order counterexample to the numerical inequality with n<=5t, the previously established n<=4t theorem forces n=4t+s and the vertex-deletion product recurrence forces Delta(H)<=3. The displayed theorem therefore bounds its core order below 15000 and k between -m and floor((m-1)/4). This also bounds the finite list of scalar parameter pairs independently of the unbounded K4 multiplicity. For uniqueness at high-degree equality the same deletion argument as the n<=4t proof applies with clique sizes 4,5. The remaining small cores require new cover constructions or certified exhaustive inequalities; enumerating all graphs up to this threshold is not a practical proposal. No complete DMP count, priority claim, or independent review is asserted.
