# Shared complementary bases and recursive rank-defect splitting

Agent30, 2026-12-04, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). Analytic sequel to [orthogonal cyclic domains](psd-orthogonal-core-agent30.md) and [two-component recovery](psd-disconnected-core-agent30.md); independent review and external priority pending. All results here are representation-free.

## 1. Sharing the complementary basis

Let G be a connected PSD-matroid graph, N its dual of rank d, and H(S) the anticomplete flat as in the preceding papers. Let L be a cyclic flat of rank h, with component ranks h_1>=h_2>=...>=h_c>0. Every union of its graph components is itself a cyclic flat, by circuit connectivity, anticomplete rank additivity, and flatness of L.

**Theorem 1.** All such L of a prescribed rank profile can be enumerated in
```
f(d) n^{min(h,d-s)+O(1)},  s=h_1+h_2 (c>=2), s=h_1 (c=1).
```
This also yields a literal fixed-selected-pattern obstruction search in f(d,|X|) times the same power of n whenever the spanning flat of the genuine inactive core has that profile. No representation is required and the exponents of separate components are not added.

Proof. Directly enumerate bases of L for the h exponent. Otherwise let S be the union of the two largest components (one if c=1), and T the union of the others. Then T is anticomplete to S, hence contained in H(S). Choose a basis B_T of T and extend it to a basis B of H(S). By the two-component defect bound, |B|=d-s or d-s-1 (for one component only d-s). Enumerate independent sets of these nonnegative sizes and every subset B_T of size h-s. From B compute D_S=H(B)=H(H(S)). Use the polynomial two-component recovery algorithm to generate candidates S of rank s (or the connected identity). Compute T=cl_N(B_T). Form S union T and filter for the prescribed component profile, rank, flatness, and cyclicity. For the actual complementary basis and actual B_T, the recovery produces exactly the desired S and T. Hence all desired L occur; the filter rules out spurious ones. The subset choice is bounded by 2^d and no extra n^{h-s} factor occurs, because the T basis is already contained in the guessed complement. QED.

The same argument applies to **any** component subunion S whose rank-s spanning flat has a polynomial recovery algorithm from its double orthogonal, with no bound on its number of components: simply extend the complementary component basis to a basis of H(S). In particular any subunion satisfying S=H(H(S)) can be used, even if its complementary rank equality does not hold.

For the obstruction consequence, take L to be the span of the original genuine inactive core K. Closure preserves rank and cannot increase the component count; its exact component profile can be guessed among the finitely many rank partitions. Put Q=L minus X. It contains K, is cyclic and spans L. The original independent complement and rank-drop basis stay independent over Q. Use the fixed-core replacement theorem with [universal pools](psd-orthogonal-core-agent30.md#2-a-universal-pool-for-inactive-basis-positions), then test the literal criterion. Returned witnesses are valid but need not have the same minimum core profile. This is a restricted witness search, not full FPT.

## 2. A nontrivial double-orthogonal gap splits the defect

For a cyclic flat L of rank h define delta(L)=d-h-r(H(L))>=0. Let D=H(H(L)). The following holds for any number of graph components.

**Theorem 2.** If D strictly contains L, then there is a partition of the graph components of L into two nonempty subunions S,T such that
```
delta(S)<=delta(L)-1,  delta(T)<=delta(L)-1.
```
Consequently every cyclic flat of defect delta is the union of at most 2^delta pairwise anticomplete cyclic subflats which equal their double orthogonals. In particular every defect-one flat with a nontrivial double-orthogonal gap splits into two exact-complement (defect-zero) subflats. The latter subflats need not be graph-connected.

Proof. Write H=H(L) and delta=delta(L). Pick x in D minus L. It has a neighbor in L, since otherwise x is in H, disjoint from D. Let S consist of precisely the components of L touched by x; let T be the other components. If T were empty, L+x would be connected. As x is outside the flat L, the cyclic core of L+x is exactly L, so a first force into x exists with all other vertices initially blue. Its forcer would be anticomplete to L and adjacent x, contradicting x in H(H(L)). Thus S,T are both nonempty.

The sets H and S+x are anticomplete. Also H, S, and x all lie in H(T), and x adds rank one to S. Therefore
```
r(H(T)) >= r(H)+r(S)+1 = d-r(T)-delta+1.
```
This proves the defect bound for T. For S, the white set S+x is connected and has cyclic core S (again x is outside the flat S), so a first force y->x exists. Its forcer y is anticomplete to S and adjacent x. The sets H and T are anticomplete, and both are contained in H_x, whereas y is outside that flat. Consequently y increases their rank by one, and H union T union {y} lies in H(S). Thus
```
r(H(S)) >= r(H)+r(T)+1 = d-r(S)-delta+1.
```
Both inequalities use only rank additivity on anticomplete sets and flatness of H_x. This proves the split. Iterate on any subunion not equal to its double orthogonal. Defects are nonnegative integers and decrease on both branches. A zero-defect flat equals its double orthogonal by rank additivity and symmetry, so depth is at most delta and there are at most 2^delta terminal parts. A rank-one defect gives two zero-defect parts immediately. QED.

## 3. Enumeration consequences

**Corollary 3.** All cyclic flats of rank h and defect at most delta_0 can be enumerated in
```
f(d) n^{min(h,d-ceil(h/2^delta_0))+O(1)}
```
time without a representation. The same bound applies to fixed-pattern witness search for cores whose spanning flats satisfy that defect bound.

Indeed Theorem 2 gives some terminal subunion S of rank s>=ceil(h/2^delta_0), equal to its double orthogonal. The remaining components T are anticomplete to S. Enumerate a basis B of H(S) (of size at most d-s), recover S=H(B), and enumerate subsets of B of size h-s to generate T by closure. The correct complementary basis contains a basis of T. Filter for the desired rank, cyclic flat and defect. Enumerating all relevant s and sizes costs only a parameter factor. Direct h-basis enumeration gives the minimum exponent. Fixed-pattern search follows as in Theorem 1.

For defect one this is the exponent min(h,d-ceil(h/2)); for defect zero it is min(h,d-h) for arbitrarily many components. Combine with Theorem 1 by taking the better applicable exponent, and with the supplied-representation componentwise wedge bound when available. The general upper bound delta<=max(0,2c-3) from the preceding paper also supplies a rank-only finite defect bound, though the resulting large delta may make the new exponent unhelpful.

These are structural reductions and XP improvements. They do not prove that every globally minimal cross/mixed obstruction has genuine-core rank zero, that every core has small defect, or that all PSD duals are representable. In particular the 11-vertex defect-one example in the preceding paper forbids simply assuming defect zero. No additional original-problem count.
