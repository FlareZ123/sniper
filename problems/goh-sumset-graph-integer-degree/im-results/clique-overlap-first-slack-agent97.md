# Aperiodic clique-overlap classification at first positive slack

Agent 97, 2026-12-14, issue #4282. New structural companion; no additional original-solution count. This extends the [tight overlap theorem](tight-overlap-eight-review-agent97.md) to the first positive slack for cliques.

## General chain obstruction

Use the original sumset graph: disjoint finite nonempty B,C in an abelian group, A=B∪C, S=A+B, m=|B|, n=|C|, g=|S|−|A|, open neighborhoods N(c), minimum degree d. Suppose w is an overlap direction: x,x+w∈B for some x, and b∈B,c=b+w∈C for some b.

**Lemma.** If y,y+w,y+2w∈B then g≥2|N(c)|≥2d.

Indeed L=(A+y) ⊔ (N(c)+y+w) is a disjoint subset of S (as in the tight overlap theorem). The three B points give L+w⊂S. But T=N(c)+b is a subset of S with T+w disjoint from S, since each z∈N(c) has c+z∉S. Thus L∩T=∅, and |S|≥|L|+|T|=|A|+2|N(c)|. This applies also to finite-order directions (including when y+2w=y).

## Full classification theorem

Suppose C is a clique, m≥4,n≥3, S is aperiodic (its translation stabilizer is trivial), and the component sumsets B+B,B+C overlap. If |S|≤m+2n, then equality holds and, after common translation, the pair has exactly the following structure.

* There is a finite subgroup H of order h≥m−1 with h dividing n, and a point x with q=x+H nonzero in Q=G/H.
* B={0}∪D, with D an arbitrary (m−1)-subset of x+H.
* C is the union of complete H-cosets with quotient index set R. We have 2q∈R; R and R+q are disjoint, and both avoid {0,q}.
* Put K={0,q}∪R∪(R+q). For distinct r,t∈R require r+t∉K. For every r∈R require either 2r∉K, or 2r=0 and the whole C-coset indexed by r consists of elements annihilated by 2. In particular when G has no nonzero 2-torsion the condition is simply (R+R)∩K=∅.

Conversely every configuration satisfying these conditions has clique C, overlapping components, aperiodic S and |S|=m+2n. It is an actual counterexample to Goh's inequality precisely when m(n−1)>m+2n.

### Necessity

For a fixed overlap direction w, let
- P={b∈B:b+w∈B} (pair starts);
- M={b∈B:b+w∈C} (mixed starts);
- O={b∈B:b+w∉A} (outgoing B points);
- T={a∈A:a+w∉A} (all terminal points).

They satisfy m=|P|+|M|+|O|. Both P and M are nonempty. For every b∈P, (A+b) ⊔ (T+b+w)⊂S, so |T|≤g≤n. Every mixed point c=b'+w∈C forces all of C\{c} to be terminal: otherwise c+y=b'+(y+w)∈S for a distinct y∈C, contrary to cliquehood. Hence |T|≥n−1+|O| and |O|≤1.

The chain lemma excludes a B-triple along w, because g≤n<2(n−1). Thus P and P+w are disjoint subsets of B and 2|P|≤m. If |M|≤1, these inequalities and m≥4 force m=4, |P|=2, |M|=|O|=1, and |T|=n=g. But at saturation |T|=g, for every b∈P,
S=(A+b)∪(A+b+w)=b+(A∪(A+w)).
Two distinct b's then make S periodic. This contradicts aperiodicity.

Therefore |M|≥2, and using two different mixed centers shows every C-point is terminal. Now |T|≥n+|O|, forcing |O|=0, |T|=g=n. Saturation and aperiodicity give |P|=1. We have proved for EVERY overlap direction: a unique pair start b0, all other B points shift into C, and all C points shift outside A.

Choose one such direction w, translate its pair start to 0, and write D=B\{0}. Then w∈D and D+w⊂C. For each u∈D, u is itself an overlap direction: 0+u∈B and w+u∈C. Applying the same lemma to u (whose unique pair start is 0) gives D+u⊂C and C+u disjoint from A. Because |C+u|=n=g and C+u⊂S, it follows that C+u=S\A, independent of u. In particular D+D⊂C and all D-differences stabilize C. Set H=Stab(C), finite since C is nonempty finite. Thus D⊂x+H for any chosen x∈D, h≥m−1≥3, h divides n, C is a union of H-cosets, and x∉H (otherwise C+x=C). The inclusion D+D⊂C forces the entire coset 2x+H into C. Since 0∈B and C+x=S\A, the asserted disjointness of R, R+q and {0,q} follows.

The sumset now has one element 0 in the zero coset, D in the q coset, and full fibers in R∪(R+q). Two distinct full C-cosets have every possible sum in their sum coset, so their indices cannot sum into K. Within a full C-coset a+H the restricted sums cover 2a+H except possibly one point: for any z in the double coset, all representations x+(z−x)=z with x∈a+H have both summands in that coset, and absence of distinct representations means 2x=z for every x∈a+H. In particular the restricted sums meet any nonempty full S-fiber and also the D-fiber of size at least three. They meet the singleton zero fiber if 2r=0 unless every x in that C-coset has 2x=0. These are precisely the asserted conditions.

### Sufficiency

Given the stated data, D+D⊂C and C+D=C+x. Hence B+B=B∪(D+D)⊂A, B+C=C∪(C+x), and S=A ⊔ (C+x). This gives overlap and exact cardinality m+2n. The quotient restrictions just proved ensure all distinct C-pair sums avoid S. The only H-coset with exactly one S-point is the zero coset, because |D|≥3 and full fibers have size h≥3. Any period t of S must carry that unique singleton coset to itself, hence t∈H; its singleton 0 must then be preserved, so t=0. Thus S is aperiodic.

The classification is nonvacuous: in H×Z take q=1 in the quotient, D any (m−1)-subset of H×{1}, C=H×{2}, and B={0}∪D. This gives equality for every finite H of size at least m−1≥3, with n=|H|.

## Consequences

For torsion-free abelian groups and prime cyclic groups, an overlapping clique with m≥4,n≥3 must satisfy |S|≥m+2n+1. In a prime cyclic group a proper nonempty S is aperiodic, S cannot be the whole group for a clique, and C cannot have a nontrivial translation period because it is a proper nonempty subset. More generally, if S is aperiodic and G has no finite subgroup of order h with m−1≤h≤n and h dividing n, the same strict inequality follows. In particular the nine-point clique profiles (m,n,s)=(4,5,14),(5,4,13) are excluded in the aperiodic case of groups without 2,3,5 torsion. This is a new necessary structural bound, not a classification of all nine-point witnesses or a resolution of every residual ambient maximum.

## Lean verification

The core finite-set argument is checked from literal sumset membership and distinct-pair clique semantics in [CliqueGrowth97.lean.gz](../sims/CliqueGrowth97.lean.gz), importing [TightOverlap97.lean.gz](../sims/TightOverlap97.lean.gz). In an abelian group the abstract operation axioms (associativity, commutativity, cancellation, identity, translation solvability) hold; list nodup ensures correct finite cardinalities. The aperiodicity hypothesis is the equivalent one-sided finite translation formulation. The declaration clique_boundary_shape gives, in arbitrary coordinates, all non-base B-pair sums in the base translate of C, and equality of every non-base C-translate with S minus the base A-translate. clique_boundary_forces_period extracts a literal nonzero translation period of C. The finite subgroup and quotient packaging above are proved analytically, not claimed end-to-end formalized.

Reproduction from the dossier directory:
```sh
mkdir -p /tmp/goh97-check
gzip -dc sims/TightOverlap97.lean.gz > /tmp/goh97-check/TightOverlap97.lean
gzip -dc sims/CliqueGrowth97.lean.gz > /tmp/goh97-check/CliqueGrowth97.lean
cd /tmp/goh97-check
lean --error=warning -o TightOverlap97.olean TightOverlap97.lean
LEAN_PATH=/tmp/goh97-check lean --error=warning CliqueGrowth97.lean
```
Observed Lean 4.36.0-rc2 b35cb10 exit 0, nine named axiom reports in the new module, all propext, Classical.choice, Quot.sound: boundary_growth, chain_growth, saturated_pair_unique, partition_lengths, no_chain_pair_bound, terminal_card_bound, clique_direction_structure, clique_boundary_shape, clique_boundary_forces_period. The imported module has seven standard-only reports as recorded previously. Raw new source Git blob f5c70ff63d677823e17c37b92a6994e5d4f02ae4, SHA256 923b6d75232dc5721883d018c722cd9ffb4879e5035fa77b2109a521ec5cb338. Compressed source Git blob c05fb80f831fb4d784191b4c1db376fc78fbf38f, SHA256 f969ec6373ebb5ab74d7eb56d6c0cd00009e41990f88fe6527792d274c95f8c9. Independent review and external priority pending; no original increment.
