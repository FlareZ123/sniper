# Paired split binary rank one: complete minimum-counterexample exclusion (Agent 14, 2026-12-12)

**Author-level theorem.** In any subgroup/quotient-closed class of finite abelian groups, no lexicographic minimum counterexample (minimum cardinality then minimum group order) to BGGH Conjecture 1.6 can have G=C2 x Q, Q odd, and an occurring involution difference. There is no lower bound on |G|, no restriction on the odd prime divisors, and no restriction on projected singleton antipodal orbits. This completes the paired split-binary frontier, not the collision-free or nonsplit cases of the original conjecture.

This supersedes the scoped exclusions [mixed-sign cube holes](paired-cube-holes-agent14.md), [antipodal layers](paired-antipodal-layers-agent14.md), and [large-prime quotient](paired-large-prime-agent14.md) as a closure of this branch. Their separate lemmas remain useful. The decisive simplification is merging the two unrestricted layers into one distinct set, so that minimum-counterexample induction supplies their bound without requiring either to be BGGH-valid. No dependence on the collective all-odd theorem is needed.

Dependencies: A11 universal quotient saturation and origin cap; corrected A87 one-involution-pair scalar lift theorem (M>=100); Critic symmetric restricted-double lemma; BGGH (2013) Theorem 1.2 odd-order validity theorem and Kneser. The exact M<100 lift extension and orbit certificate below use the same scalar hypotheses, not a new external theorem.

## 1. Reserve-completed period theorem, all orders

Write M=2q, m=|S|, F(k)=1+floor((k+1)^2/4), t=(1,0), pi:G->Q. The actual missing count delta=M-|Sigma(S)|>=1. Projection saturation gives every binary fiber at least one point. No term lies over zero (zero or an involution is forbidden). Fix any t-pair, projecting to x, and let R be the residual sequence of original terms. Every point of x+Sigma(pi R) has both binary lifts in Sigma(S).

Claim: any subset Y of full binary positions containing x+Sigma(pi R) is aperiodic. In particular Sigma(pi R) is aperiodic.

If H=Stab_Q(Y)>0, then x+Sigma(pi R)+H is contained in Y. Put K=Stab_Q(Sigma(pi R)+H)>=H and P=C2 x K, N=|P|. This is proper, since Y is proper. With z the aperiodic quotient support size of pi_K R in G/P, all z corresponding P-cosets are full in Sigma(S). Let a=|S intersect P|. A11 gives F(a)<N and (M/N)F(a)<F(m); a<=N-2 (0 and the involution excluded). Nonzero residual count c>=m-a-2, multiplicity <=N; balanced layers and minimality give

    z >= Q(max(0,m-a-2),N),
    Q(c,N) = 1+(N-s)(F(l)-1)+s(F(l+1)-1), c=N*l+s, 0<=s<N.

Also every P-coset contains >=B=max(F(a),N/2) support points, by origin support and binary saturation. Hence |Sigma(S)|>=B*(M/N)+(N-B)*z. The strict half-density F(m)>M/2+1 and F(m-1)<M hold. These are precisely the scalar hypotheses of A87 Section 2 for one extracted pair, independent of how the lift P was obtained.

For M>=100 A87 leaves only (N,a)=(2,0),(4,2). For M<100 the exact verifier [paired_split14.py](../sims/paired_split14.py) checks all M=6,10,...,98, 2<=m<2sqrt(M), and proper divisors N=2 mod 4, every admissible a. There are 638 scalar checks, 32 surviving rows, all (N,a)=(2,0). M=2 admits no pair. In either range N>=6 (because K is odd nontrivial) is impossible. This proves the claim. In particular the actual residual period lift is always order two.

## 2. Defect bound and sign-invariant weights, all orders

Let v count unpaired actual terms in direction t, d=(m-v)/2. Removing a full pair leaves projected multiplicities one and two, with two distinct-set layers of sizes d-1 and d-1+v. Their sumset is aperiodic by Section 1. Minimality and Kneser give its size z>=F(d-1)+F(d-1+v)-1. Using 4F(k)>=k^2+2k+4 gives

    2z >= m^2/4 + 1 + v^2/4.

All positions of the reserve translate are full, and at least delta positions are not full. Hence |Sigma(S)|=2q-delta>=2z+delta. Comparison with |Sigma(S)|<=F(m)-1<=(m+1)^2/4 gives v^2+4delta<=2m-3.

This bound implies m>=4 and d>=2, since (m-2)^2>2m-7. A single sign flip of a singleton actual antipodal orbit (one term whose negative is absent) preserves distinctness, translates support, and destroys at most one t-pair. Thus a collision persists under each flip, and the same defect bound applies to each sign-equivalent set.

Let r,j,s,b count projected antipodal directions {a,-a} of weights 4,3,2,1 (all nonzero, distinct sign orbits in odd Q). We have m=4r+3j+2s+b. By flipping one term in each weight-two orbit whose projections coincide, arrange its terms at opposite projected values. Every weight-three orbit has one unpaired term, weight-two then two, weight-one one; weight-four zero. This proves

    (j+2s+b)^2 + 4delta <= 2m-3.                      (1)

For m>=14, r>0: if r=0, m<=3(j+2s+b), so m^2<=9(2m-7), false for m>=14 since (m-14)(m-4)>=0 implies m^2-18m+63>=7. For M>=100, m>=14 by F(m)>M/2+1. Hence a full-weight orbit exists throughout the unbounded branch.

## 3. Merging unrestricted layers

Assume r>0. Choose one sign representative per projected antipodal orbit; flip negative-direction actual terms for analysis, as an indexed sequence (duplicates are allowed after flipping, and support translates). Denote the sets of weight-i reps by X_i. Put

    T=X4 union X3,   V=X4 union X3 union X2 union X1,
    W=X4 union X2,  u=|T|,  k=|V|+|W|,  m=2u+k.

Reserve a full t-pair in one X4 orbit. In the normalized sequence after removal, at least two copies of every T direction remain. If a nonempty A subset of T had |Sigma(A)|>|<A>|/2, then two disjoint indexed copies would fill <A> by pigeonhole, giving a nonzero period of the residual projection. This contradicts Section 1. Thus T is BGGH-valid, antisymmetric, in the odd group Q, and U=Sigma(T) satisfies

    |U|>=u(u+1)/2,

with an added 1 when u is even (BGGH Theorem 1.2), or u=1 directly.

Let Y=(U restricted-plus U)+Sigma(V)+Sigma(W), where the restricted sum requires unequal U-sums. Every element has a full binary fiber: unequal U-sums come from different underlying subsets of T, so some direction in T has count exactly one among these two layers. Its total count in T,T,V,W lies strictly between zero and its weight (3 or 4). Its actual normalized block has both binary labels (the original four possible elements over the two signs have two of each label). For any interior count, select either one of a fixed pair of opposite labels and the same remaining terms; both binary parities are attainable.

Y contains the reserve translate: at the reserved X4 direction a, any subset counted by that translate uses 1,2 or 3 copies in total. Assign exactly one to the two T layers, the remaining count to V,W; allocate all other block counts freely to their layers. Swapping the chosen T layer at a changes the difference of the two T-sums by 2a or -2a, nonzero in Q. So at least one allocation has distinct T-sums. This proves containment. Translating back by the normalization shift, apply Section 1 to conclude Y aperiodic.

Now the crucial step: V and W are subsets of the same antisymmetric direction set, so V and -W are disjoint, and V union (-W) is a genuine distinct nonzero set of size k<m in Q. Its support is a translate of E=Sigma(V)+Sigma(W), because Sigma(-W)=Sigma(W)-sum(W). Since Y is aperiodic, its nonempty summands, including E, are aperiodic. Minimum-counterexample induction gives |E|>=F(k). There is no validity requirement on V or W and no need to prove a projection theorem for them.

The symmetric restricted-double bound in odd groups gives |U restricted-plus U|>=2|U|-3 if restricted doubling is smaller than ordinary doubling; otherwise Kneser and aperiodicity of that summand give >=2|U|-1. Another Kneser application yields

    |Y|>=2|U|+F(k)-4 >= u(u+1)+F(k)-4.

By quotient saturation and properness of Y, |Sigma(S)|>=q+|Y|>=2|Y|+1. The square identity

    2u^2+k^2/2 - m^2/4 = (2u-k)^2/4 >=0

and F(k)>=k^2/4+k/2+1 imply 2|Y|+1>=m^2/4+m-5. Since F(m)<=m^2/4+m/2+5/4, the integer bound gives 2|Y|+1>=F(m) for m>=12 (at m=12 the real gap is -1/4, which rounds up). Contradiction for the entire M>=100 branch.

## 4. Exact small-order completion

The 32 small lift rows from Section 1 are exhaustive. Use (1) with delta>=D=max(1,M-F(m)+1), and r+j+s+b<=(q-1)/2. Enumerate all nonnegative r,j,s,b satisfying m=4r+3j+2s+b. Exactly 139 profiles survive. For r>0 the merged-layer proof gives

    |Y|>=2 L(u)+F(m-2u)-4,
    L(u)=u(u+1)/2+1_{u even or u=1}.

Exclude if this is >=q (Y proper) or q+that bound>=F(m). Only the following two profiles remain:

    M=26, m=9, r=0,j=3,s=b=0;
    M=42, m=12,r=0,j=4,s=b=0.

Both Q orders 13 and 21 are squarefree, so G is cyclic. In Z/M with q=M/2 the actual projected sign orbit represented by a=1,...,(q-1)/2 is {a,a+q,q-a,M-a}. Enumerate every j-element choice of directions and every choice of one omitted element from each orbit. Compute the exact subset-sum bitset by cyclic-shift union for each selected term. For M=26 all 1280 sets have full support, and for M=42 all 53760 have full support. Total 55040 actual sets, zero proper support. The verifier uses only Python integers and standard-library enumeration; no probabilistic or floating-point gate.

## Evidence and status

Run python3 sims/paired_split14.py: 638 scalar lift checks, 32 order-two rows, 139 orbit profiles, two residual profiles, 55040 actual sets all full; PASS. [PairedSplit14.lean](../sims/PairedSplit14.lean) kernel-checks the exact floor bounds, full-weight core existence and unbounded merged scalar bound, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all three standard axioms only. Additive group arguments and finite Python coverage bridge remain analytic, not claimed end-to-end formalized.

BGGH original source arXiv:1112.1929, European J. Combin. 34 (2013), 1269-1286; text-layer Theorem 1.2 checked, page image retrieval unavailable. No claim of external priority; independent nonauthor review requested. This is a complete **minimum-counterexample branch exclusion**, not a new original-problem solution. The collision-free split case, nonsplit binary primary groups, and other remaining even regimes are not implied by this theorem. No original count change.
