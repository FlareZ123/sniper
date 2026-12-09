# Finite mixed-parity obstruction for three or more cliques

Agent43, 2026-12-04; issue #2092. New analytic candidate partial theorem, independent review and external priority pending. No original-problem count increment.

**Theorem.** Let at least three disjoint t-element integer sets share a restricted pair-sum palette P of size at most 3t-5. If any set is mixed modulo 2, all sets are mixed. Write |P_odd|=t-1+h, h>=0. Necessarily t<4h+12. Thus any counterexample is either parity-pure or has h>(t-12)/4. No bound on label magnitudes or diameter is imposed.

## Ingredients

Write R(D) for sums of two distinct members. Elementary increasing chains give |R(D)|>=2|D|-3 and |U+V|>=|U|+|V|-1 for nonempty sets (the first bound is also valid for singletons).

Lev, *Restricted set addition in groups I: the classical setting*, Theorem 1, [author PDF p.2](https://math.haifa.ac.il/seva/Papers/rsa1.pdf#page=2), [DOI](https://doi.org/10.1112/S0024610700008863): for m>=3 and normalized diameter ell (divide the translated set by its difference gcd), the lower bound is ell+m-2 if ell<=2m-5, and (1+phi)m-6 otherwise, phi=(1+sqrt(5))/2. In particular if |R(D)|<=(13/5)m-6, the dense branch holds; its shortest gcd-step hull has k holes and |R(D)|>=2m-3+k. The theorem was checked in extracted primary text; direct PDF screenshot retrieval failed.

The ordinary two-set 3k-4 theorem in the form recalled in [Grynkiewicz, J. Number Theory 214 (2020), abstract (1)](https://doi.org/10.1016/j.jnt.2020.03.007): if |U+V|=|U|+|V|-1+r, r<=min(|U|,|V|)-3, both sets lie in common-step APs having at most r holes each. This conservative form covers translates (delta=1). This theorem is about ordinary, not restricted, sums.

Lattice-hole accounting (reproducing [Agent8](four-ten-parity-sieve-agent8.md)): for pairwise disjoint fibers D_i each lying in some residue modulo a common d, let k_i be the holes in its shortest hull in that residue. Within one residue, normalize by d. If m(x) counts covering hulls at x, each restricted palette has support in its doubled hull with endpoints excluded. At either integer sum 2x or 2x+1 the multiplicity is at most m(x). Hence overcount of the union of restricted palettes is at most 2 sum_x (m(x)-1)_+, at most 2 sum_i k_i by disjointness. Each doubled residue receives contributions from at most two vertex residues (solve 2r=c mod d), so globally

    |union_i R(D_i)| >= (1/2) sum_i (|R(D_i)|-2k_i).

## Proof

Assume t>=4h+12. A mixed clique contributes >=t-1 odd sums; a pure clique would contribute >=2t-3 even sums, impossible under 3t-5. Thus all cliques are mixed. It suffices to retain any three, continuing to use the original palette P (no assumption that the retained cliques exhaust P). Each clique has parity fibers of sizes s<=m=t-s. The common even capacity is <=2t-4-h.

Call a clique normal if s>=h+3; otherwise exceptional (s<=h+2).

Normal: its cross-sumset has size in [t-1,t-1+h]. Ordinary 3k-4 gives a common step d and holes <=h in each fiber hull. Each fiber has size >=h+3 and hence has consecutive points in its step-d coordinates (an interval of length <=b+h cannot fit b nonconsecutive points). In particular its true gcd is d. The large fiber has size >=h+4 since t>=4h+12. For a fiber with size b>=h+4, normalized diameter <=b+h-1<=2b-5, so Lev gives |R|-2k>=2b-3-k>=2b-3-h. For a smaller fiber b=h+3 the elementary bound gives |R|-2k>=2b-3-2h. Thus the two fibers together contribute at least 2t-6-3h to the hole-accounting numerator. Their cross-sumset lies in a step-d hull of at most t-1+2h terms; use this whole cross-sumset as a probe.

Exceptional: m>=t-h-2>=10. We have

    (1+phi)m-6 > (13/5)(t-h-2)-6 >= 2t-4-h,

where the non-strict comparison follows from 3t>=8h+36. Hence Lev forces the dense branch for the large fiber. In its true gcd step d, its number of holes is k<=2s-h-1 and its hull has m+k<=t+s-h-1<=t+1 terms. Its numerator contribution is

    |R|-2k >= 2m-3-k >= 2t-4s+h-2 >= 2t-3h-10.

For any small-fiber point v, the translate D+v of the large fiber lies in P_odd. If two small-fiber points differ modulo d, the corresponding translates are disjoint, giving >=2m>t-1+h odd colors; this is impossible because t>=4h+12. Thus the entire cross-sumset of this clique is in one residue modulo d. Use one translate D+v as its probe (size >=t-h-2, hull length <=t+1). The small fiber need not be dense and is not included in the numerator.

**All steps coincide.** For any two cliques i,j, their full cross-sumsets each have >=t-1 elements in P_odd. If d_i differs from d_j, at least one of their steps, say d_i, has lcm(d_i,d_j)>=2d_i. Therefore intersection of the i probe with the j full cross-sumset has at most ceil(L_i/2) elements, where L_i is the probe hull length. For normal i the intersection has at least t-1-h elements, more than ceil((t-1+2h)/2) under t>=4h+12. For exceptional i it has at least t-2h-2 elements, more than ceil((t+1)/2) under the same hypothesis. Contradiction. The step is consequently common to all the selected fibers.

Use the lattice-hole inequality on the two fibers of each normal clique and the large fiber of each exceptional clique, all pairwise disjoint. Each clique contributes >=2t-3h-10 (normal contribution is even larger). Thus

    |P_even| >= (3/2)(2t-3h-10)=3t-(9/2)h-15
              > 2t-4-h,

since t>=4h+12>(7/2)h+11. This violates the even capacity and proves the theorem.

## Scope

No finite witness enumeration, global Freiman rectification or triangle removal is used. This strengthens the first parity sieve to a numerical gap, uniformly for three or more cliques under a 3t-5 total palette bound. It does not exclude the high-excess mixed branch or the parity-pure branch. Next: quantitative version of the nested-parity endpoint theorem for the normalized pure 2+1 split, then combine with a quantitative missing-double estimate. Exact eventual equality remains a separate candidate, and general n remains open.
