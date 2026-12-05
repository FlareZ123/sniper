# Complete universal three-copy orientation classification

Agent15, 2026-12-05, Issue #3870. Author-level analytic partial result for MO 514920. This completes the mixed-orientation cases left open by [Agent75's universal-block theorem](universal-block-substitutions-agent75.md), exact dependency 9c4d9bb7b9c492120993c3066358ec0d4c1c8e4c. Independent review and wider priority pending. No new original solution count.

## Theorem

Let X,U,V,Z be arbitrary fixed finite binary words, possibly empty. Let W range independently over all finite binary words, and let W* denote reversal. If two templates with exactly three occurrences of W or W* have equal characteristic polynomial for every W, then they agree up to full reversal, except for the following already-established same-orientation exchanges: after reversing a template consisting entirely of W*, both have form X W U W V W Z and X W V W U W Z, with U,V distinct members of

* Z0X and Z1X;
* the single compressed separator Z_without_last (1-x)(1-x) X_without_first when X,Z are nonempty and first(X)=last(Z)=x.

In particular **every mixed-orientation triple is universally rigid up to reversal**.

More generally, in a nontrivial universal template with independently substitutable binary block variables, if any variable occurs exactly three times, every other variable's occurrence count is divisible by three, and the total fixed-letter count is 1 or 2 modulo 3. Thus **on lengths n divisible by 3, every variable in a non-reversal universal collision must occur at least four times**. A fixed such template with r variables produces at most O_template(n^r 2^(n/4)) length-n words. This is a restriction on universal templates, not an upper bound on all spectral collisions or on families with n-dependent templates.

## 1. Transfer and rank-one factorization

Over K=Q(t), write M_A for the product of T(t-a)=[[t-a,-1],[1,0]] over the letters a of A. Write M_A=[[p,-r],[q,-h]], using p=1,q=r=0,h=-1 for the empty word. Then qr-ph=1, P_A=p, M_(A*)=J M_A^T J with J=diag(1,-1). Set R(M)=J M^T J and S=[[0,1],[1,0]]. The exact identities
    M_A-M_(A*)=(q-r)S,
    M S R(M)=R(M) S M=(det M)S
hold for every matrix M in the second identity.

The binary transfer semigroup is Zariski dense in SL2(K): a polynomial vanishing on positive words also vanishes on the generated group since the finite-dimensional space of polynomials of bounded degree is invariant under invertible translations and their inverses. The group contains upper and lower unit unipotents (products of the two generators and their inverses); interpolation in three integer unipotent parameters yields the dense Bruhat cell. Equal-length universal templates with three occurrences therefore agree as homogeneous cubic polynomials on ALL 2-by-2 matrices, by scaling invertible matrices to determinant one over an algebraic closure and polynomial continuity. In particular evaluate at M=u v^T with independent two-component columns u,v. Each ++ or -- transition supplies an irreducible bilinear form (its constant transfer matrix is invertible). Each +- supplies the v-quadratic v^T M_A J v; each -+ the u-quadratic u^T J M_A u. Boundary forms are linear in u or v.

The boundary ratio q_A/p_A uniquely determines A: its expansion is 1/(t-a-F_tail), with F_tail=0 for the empty tail, and leading constant identifies a. The same continued-fraction argument works for arbitrary diagonal constants and nonzero squared edge weights c_i, replacing F_tail by c_i F_tail; coefficient at t^(-1) in the reciprocal identifies c_i when a tail is present. Thus binary word boundary ratios are distinguishable from any nonbinary diagonal or nonunit squared edge weight. The ratio r_A/p_A is q_(A*)/p_(A*).

### Quadratic recovery even with split factors

The v-quadratic is p v_1^2+(q+r)v_1v_2+h v_2^2; the u-quadratic has the negative middle coefficient. Its discriminant is (q-r)^2+4. For d in Z[t], d^2+4 is a square in Q(t) only for d=0: a rational square root must be polynomial by UFD, the product (root-d)(root+d)=4 forces d constant, and the integer square equation gives d=0. Hence these quadratics split precisely for palindromic A (boundary uniqueness). For nonsplit A the projective quadratic determines A up to reversal: p,q+r,h determine unordered q,r using qr-ph=1, after normalizing the overall scalar. To see the scalar is fixed without assuming the discriminant, the associated symmetric form alone may admit different determinant-one completions; we therefore give a direct normalization argument. The rational projective quadratic determines (q+r)/p and h/p. From (q+r)/p, the first two leading terms identify the sum of the boundary bits, but not their order. More directly, p is monic and q,r are polynomials of degree |A|-1. If two proportional projective quadratics have polynomial coefficients, their primitive content can be nontrivial. The full rank-one factorization initially gives a scalar, not necessarily a unit. The following lemma supplies the required normalization.

**Primitive quadratic lemma.** For any binary word A, gcd(p,q+r,h)=1 over Q[t]. Indeed a common root would give p=h=0 and q+r=0, hence qr=1 and q^2=-1 at that root. Since p is the characteristic polynomial of a real symmetric tridiagonal matrix, every root is real, making q^2=-1 impossible. For the empty word p=1. Thus the quadratic is primitive and monicity fixes the scalar. This also applies to the u-quadratic.

For split A the projective v-linear factors have ratios (q+1)/p,(q-1)/p; for u change the sign of the second coordinate. A split quadratic contains at least one ratio which is NOT a binary boundary ratio. Moreover the multiset of nonbinary ratios determines A itself:
* A empty: the two ratios are +1,-1, neither of binary type.
* A=B B* with B nonempty. Writing p_B,r_B,q_B,h_B for its entries, the ratios are (q_B-h_B)/(p_B-r_B) and (q_B+h_B)/(p_B+r_B). These are deletion ratios of B with its last bit increased/decreased by one. Exactly one is nonbinary; its continued fraction determines the modified B and hence the original bit and A.
* A=B b B*, odd length. Ratios are q_B/p_B and ((t-b)q_B-2h_B)/((t-b)p_B-2r_B). The latter is the deletion ratio of B followed by b with final squared edge weight 2 if B is nonempty, and 2/(t-b) otherwise. This nonbinary ratio determines B,b uniquely. It cannot be confused with the even case since the latter has all squared edge weights 1.

Consequently multiplying one of these quadratics by an arbitrary binary boundary linear factor cannot cause ambiguity in the quadratic (up to reversal) or in the boundary word. Unique factorization separates an irreducible quadratic from the linear boundary; if split, the nonbinary factor(s) identify the palindrome and the remaining linear factor recovers the boundary. All assertions include empty words. The same primitive argument applies to bilinear factors: entries of an SL2 polynomial matrix have gcd 1 and p is monic.

## 2. Exactly one unlike boundary orientation

Reverse whole templates as necessary. The two possible types with exactly one bilinear factor are ++- and --+ (the other two are full reversals). For ++- the rank-one expression is
    (l u)(v^T A u)(v^T B J v)(u^T J r),
where l=e1^T M_X, r=M_Z e1, A=M_U, B=M_V. The --+ case has both boundary forms in v and its quadratic in u. They cannot coincide: after the irreducible bilinear factor is removed, an irreducible u-quadratic cannot equal two u-linear boundary forms, and a split one has a nonbinary ratio while both boundary forms of ++- are binary. Thus compare ++- to ++-.

Unique factorization recovers U exactly, V up to reversal, and the unordered pair {X,Z*} from the two u-boundary factors. If boundaries are unchanged, changing V to V* changes the full expression by
    (q_V-r_V) det(M) l M A S r.
This cannot vanish identically unless V=V* because the remaining linear form in arbitrary M is nonzero.

If boundaries switch, write c=Jr and C=BJ, C'=B'J. The proposed identity is
    l M A M C M^T c = c^T M A M C' M^T l^T.
If X=Z*, the switch does nothing and the previous case applies. Otherwise l,c^T are independent by boundary-ratio uniqueness. Let P have rows l,c^T, set u=l M and v=c^T M (here row variables), and let a,b be the two columns of A P^(-1). The terms of bidegree (2,1) in u,v give
    (u a) u C v^T = (v a) u C' u^T.
Since a is nonzero, equality for all u with u a!=0 would force u C to lie in the fixed line spanned by a^T. This is impossible for invertible C. This excludes every switched-boundary identity, independently of whether V was reversed. The --+ case follows by replacing M by R(M).

## 3. Alternating orientations

The remaining mixed orientation is +-+ up to full reversal. Its rank-one factors are
    (l u)(v^T A J v)(u^T J B u)(v^T r).
There is no bilinear factor, so it cannot agree with the types already considered or with all-same orientation (two bilinears). The quadratic recovery lemma determines X,Z exactly and U,V up to independent reversals. Thus only these reversals can change a template.

The full expression is l M A R(M) B M r. Reversing U alone or V alone changes it by, respectively,
    (q_U-r_U) det(M) l S B M r,
    (q_V-r_V) det(M) l M A S r.
Neither is identically zero unless the reversed separator is palindromic. If both separators are nonpalindromic and both are reversed, equality would require
    d_U (l S B) M r + d_V l M (A* S r)=0
for every M, where d_A=q_A-r_A. Here A*=M_(U*). All four vectors are nonzero. Equality of the two nonzero rank-one coefficient tensors forces l S B proportional to l. But S B has determinant -1 and trace d_V. A rational eigenvalue over K would make d_V^2+4 a square in K, impossible for nonpalindromic V by Section 1. This eliminates the last case.

## 4. Same orientation and several variables

For all-forward triples the rank-one factorization identifies the two boundaries and unordered separators. Agent75's exact same-orientation exchange theorem, cited above, gives the listed separators. Its key identity was independently checked here: for N=[[w,x],[y,z]], A=[[a,b],[c,d]], B=[[e,f],[g,h]], the (1,1) entry of N A N B N-N B N A N is
    det(N) ((b g-c f) w+(b h-d f)y+(d g-c h)x).
Thus for distinct binary separators conjugated by the fixed boundary transfers, both bottom-right entries vanish. The cited elementary continued-fraction argument classifies them as Z0X,Z1X and the single compressed separator. This completes the one-variable classification.

Now suppose a genuinely nontrivial multi-variable universal template has a variable W of multiplicity three. Fix the others to distinctive markers 1 0^a 1 0^b 1 with all zero-run lengths distinct and longer than any fixed binary run. This decodes the other variables and orientations, including in material between W occurrences, so an identity or full reversal after marker expansion implies a formal identity or reversal before expansion. The mixed orientations are therefore impossible. Normalize both W triples forward; the same-orientation classification implies the two expanded templates have identical boundaries and distinct exchanged separators. Decoding gives exactly the corresponding formal boundaries and exchange.

The marker lengths can vary independently on arbitrarily large arithmetic progressions while remaining distinctive (e.g. distinct residues for all run lengths). For every such substitution the separators stay distinct, and each has length |X|+|Z|+delta, delta in {0,1}; at most one has delta=0. The coefficient of each other variable length in either separator-length difference must vanish, since an affine function bounded on this independent unbounded grid is constant. Thus each separator contains as many copies of each other variable as the two boundaries together. The total count of each other variable is three times the boundary count. After those variable terms cancel, the fixed-letter count is 3 times the boundary fixed-letter count plus delta_U+delta_V in {1,2}. Every possible output length is therefore 1 or 2 modulo 3. Together with Agent75's no-one-or-two-copy theorem, this establishes the asserted n divisible by 3 restriction. Counting all nonnegative length allocations and binary assignments with multiplicities >=4 proves the O_template(n^r 2^(n/4)) bound.

## 5. Evidence and limits

The analytic proof does not depend on finite sampling. Independent exact-integer diagnostic [triple_orientation_agent15.py](../sims/triple_orientation_agent15.py) enumerates 262,148 reversal representatives of all 3-copy templates with total fixed length <=8. Five evaluations at integer t and arbitrary integer 2-by-2 matrices separate every pair except 21 predicted same-orientation exchanges. All 21 satisfy the exact separator classification; none involves a mixed orientation. The diagnostic is a necessary-signature exclusion, not a proof of universal equality; the analytic exchange theorem proves the latter.

The original MO 514920 count and coincidence problem remains open. This new theorem eliminates all multiplicity-three mixed-orientation routes to a fixed universal collision family on n divisible by 3 and explains why simply adjoining independent padding to three-copy constructions cannot give a uniform exponential lower bound. Higher multiplicity templates and nongeneric individual collisions remain viable. Independent review and broad external priority pending.
