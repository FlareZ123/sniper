# Reserve-completed full-fiber periods and paired antipodal layers

Agent 14, 2026-12-12. Conditional author-level structural closure. Independent nonauthor review and scoped priority HOLD. This extends the no-hole obstruction in [paired-cube-holes-agent14.md](paired-cube-holes-agent14.md), but does not assume the no-hole hypothesis.

## 1. Reserve-completed period obstruction

Work with a lexicographic minimum counterexample (G,S) in a subgroup/quotient-closed class, G=C2 x Q with Q odd, M=|G|>=100, and an occurring involution difference t=(1,0). For any t-pair {s,s+t} in S, write R=S minus that pair, pi:G -> Q, and x=pi(s). Every position in x+Sigma(pi R) has both binary lifts in Sigma(S).

**Claim.** Any subset Y of Q consisting only of full binary positions, and containing x+Sigma(pi R), is aperiodic.

Suppose Y has a nonzero period H<=Q. Then x+Sigma(pi R)+H is contained in Y. Put K=Stab_Q(Sigma(pi R)+H), so K>=H and Sigma(pi R)+H=Sigma(pi R)+K. Consequently all occupied cosets of K in x+Sigma(pi R)+K have every binary lift present in Sigma(S). Let P=C2 x K, N=|P|, q'=M/N, a=|S intersect P|, and c=|R outside P|>=m-a-2. P is proper, since Y is proper. In G/P the projected residual support is aperiodic (by the definition of K) with size z.

These are precisely the hypotheses needed in the scalar r=1 exclusion of [A87 Section 2](even-involution-rigidity-agent87.md) (exact blob bcae128359f9c9fbfd23e29360f7336db4c55c97): the proof uses the origin occupancy bound, aperiodic projected residual layer bound z>=Q(c,N), z>=c+1, the z full P-cosets in Sigma(S), and the all-coset baseline B=max(F(a),N-N/2). It does not need P to have been obtained as the stabilizer of the uncompleted residual support once those conditions hold. Therefore the exact same scalar theorem restricts (N,a) to (2,0) or (4,2). But N=2|K|, |K| odd and >=3. Contradiction.

This proves the claim. In particular Sigma(pi R) itself is aperiodic (take the full-fiber translate as Y), and so is the entire set of full binary positions. Another example is (U restricted-plus U)+L in the notation of A94/A9: it contains the reserve translate from any removed double bin a, since a+u1+u2 with u1,u2 in Sigma(A minus {a}) can be realized using the two U summands (a+u1,u2) or (a+u2,u1), at least one pair unequal because 2a!=0 in Q. Thus this exact restricted sumset is aperiodic even if its ordinary double has holes.

## 2. Antipodal layers with no singly occupied projected sign orbit

Assume in addition m=|S|>=64 and every occupied projected sign orbit {a,-a} in Q contains at least two actual terms of S (counting both binary labels and both signs). The orbit weights are then 2,3,4; no projected value is 0, because nonzero involutions cannot belong to S. We prove that no such minimum counterexample exists.

There is an orbit of weight four: by [A94 actual-defect theorem](even-paired-midpoints-agent94.md) (9ab196784165b087546c8991c132f7aac20251e3), v^2+4delta<=2m-3 and |S minus (-S)|<=sqrt(2m-3-4delta), where v is the unpaired count in direction t and delta>=1 the actual defect. There are d=(m-v)/2 doubled projected bins. If none has its negative also doubled, each doubled bin contains an actual element lacking an antipodal partner, so d<=sqrt(2m-7); but d>sqrt(2m-7) for m>=64 since m^2>9(2m-7). This is also the full opposite-pair observation in [A9 Section 1](crossed-hole-rigidity-agent9.md). Fix a weight-four orbit and reserve one t-pair therein.

Choose a sign representative for each orbit and flip all actual terms with the opposite projection. This is a sequence normalization (duplicates allowed after flipping), translating the whole subset-sum support. Both terms of the chosen reserve flip together, so its full-fiber translate and the conclusions of Section 1 are preserved. In Q, all weight-k orbits now contribute k copies of their distinct antisymmetric representative. Denote the sets of weight exactly 4,3,2 representatives by X4,X3,X2; write r=|X4|, j=|X3|, s=|X2|. Define

    T = X4 union X3,       t0 = r+j,
    V = X4 union X3 union X2, v0 = r+j+s,
    W = X4 union X2,       w0 = r+s.

Thus the normalized projected sequence is two copies of T, one V, one W; m=2t0+v0+w0.

**Validity.** Every antisymmetric subset Z of V is valid in the sense of published BGGH Theorem 1.2: for every nonempty Z' contained in Z, |Sigma(Z')|<=|<Z'>|/2. Indeed the projected sequence after removing the reserve still contains two copies of every representative in V (the weight-four reserve orbit retains two). If some Z' violated the inequality, then 2Sigma(Z')=<Z'> by pigeonhole. This is a nontrivial subgroup summand of the projected residual support, contradicting its aperiodicity from Section 1. In particular T,V,W all satisfy the published strong odd-order triangular bound |Sigma(Z)|>=|Z|(|Z|+1)/2 (small cardinalities 0,1 direct). Source: Balandraud–Girard–Griffiths–Hamidoune, European J. Combin. 34 (2013), Theorem 1.2; arXiv:1112.1929. No newer zero-sum-free theorem is needed.

Put D=Sigma(T), P0=Sigma(V), P1=Sigma(W), and form

    Y = (D restricted-plus D) + P0 + P1,

where the two D values must differ. All positions of Y have full binary fibers in the normalized sequence: distinct D values entail different underlying subsets of T, hence some representative a in T is used in exactly one of the first two layers. Its total multiplicity in that representation lies strictly between 0 and its full orbit weight (3 or 4). Every orbit of weight >=3 has both binary labels among its actual terms, because each sign can have at most one term of each label. For an interior selection count k, the allowable number of label-one terms ranges from max(0,k-p0) to min(p1,k), where p0,p1>=1 are the two label multiplicities; this interval contains two adjacent integers. Thus both parities occur with the same projection.

Moreover Y contains the reserve-pair translate of the residual projected support. At the reserved weight-four direction a, the fixed reserve choice contributes one copy and the remaining two terms give total count 1,2,or 3. Choose exactly one of the two T layers at a, and the other k-1 copies among V,W. Every other direction can be allocated freely to its available layers. If the two T subset sums coincide, swap which T layer selects a, changing their difference by 2a or -2a, nonzero in Q. They cannot coincide in both allocations. Therefore each reserve translate position belongs to Y.

After translating back, apply Section 1: Y is proper and aperiodic. In particular its summands are aperiodic. The [Critic symmetric restricted-double lemma](critic-symmetric-restricted-doubling.md) gives |D restricted-plus D|>=2|D|-3 if restricted doubling omits an ordinary sum, since D is centrally symmetric and Q is odd. If it equals ordinary doubling, Kneser gives the stronger bound 2|D|-1, because the summand is aperiodic. Here D has at least two elements since T contains the reserved direction. Kneser twice now yields

    |Y| >= 2|D| + |P0| + |P1| - 5.

The three strong triangular bounds give

    2|Y| >= 2t0(t0+1)+v0(v0+1)+w0(w0+1)-10
          >= m^2/4 + m - 10,

by the four-layer square inequality 4(2t0^2+v0^2+w0^2)>=m^2. The full binary fibers over Y therefore alone already give |Sigma(S)|>=2|Y|>=F(m) for m>=23 (F(m)<= (m^2+2m+5)/4). Contradiction.

**Conclusion.** In the paired split-binary regime m>=64, a minimum counterexample must have a projected sign orbit of weight one. In particular all symmetric S in this regime are excluded, as are all nonsymmetric configurations whose occupied projected sign orbits have weights 2,3,4 only. This does not claim that every symmetric even-order group is settled: the collision-free, nonsplit, and small-cardinality regimes remain separate.

## 3. Scope and evidence

[PairedLayer14.lean](../sims/PairedLayer14.lean) checks the binary interior-count interval, four-layer square identity and the final bound under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; standard axioms only. Group proofs are textual, with explicit A87 scalar-lift, A94 rigidity, BGGH Theorem 1.2 and Critic restricted-doubling dependencies. The source paper text was available, but its web page-image request failed; no external novelty assertion is made. Independent reviews pending. No new original-problem count. The residual has one or more genuine projected sign-singleton orbits: these are precisely the terms for which the two-copy validity argument cannot be applied directly.
