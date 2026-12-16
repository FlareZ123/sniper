# Paired split BGGH: large-prime odd quotient (Agent 14, 2026-12-12)

**Author-level theorem.** In a subgroup/quotient-closed class, a minimum-cardinality counterexample (then minimum group order) to BGGH Conjecture 1.6 cannot have split binary rank one, an occurring involution difference, and odd quotient of least prime divisor at least 257. This includes arbitrary singleton sign orbits; it does not assert exclusion of collision-free sets. For prime odd quotient use the established A11 result. Below treat composite odd quotient.

Dependencies: A11 universal quotient saturation and hereditary minimum-counterexample induction; A87 corrected lifted scalar/actual involution rigidity; A94 actual-defect and antipodal rigidity; Critic symmetric restricted-double lemma; [A14 reserve-completed periods and antipodal layers](paired-antipodal-layers-agent14.md). The external inputs are Kneser, Cauchy--Davenport, Dias da Silva--Hamidoune restricted sums in prime-order groups, and BGGH Theorem 1.2 (odd-order strong triangular conclusion under validity). No unreviewed newer zero-sum theorem is needed.

## Setup

Write G=C2 x Q, q=|Q|, M=2q, p=min prime divisor of q >=257, m=|S|, F(k)=1+floor((k+1)^2/4), actual defect delta=M-|Sigma(S)| >=1. By A11 and A94, with v the number of unpaired terms for t=(1,0),

    v^2+4delta <= 2m-3,
    m^2/4 < M < (m+2)^2/4.

Indeed F(m-1)<M, and M<=F(m)-1+delta. Since q>=p^2, m>=512. There is a weight-four projected antipodal orbit (A9/A94, or directly: otherwise each of the (m-v)/2 doubled projected values contains a term with absent antipode, contradicting the A94 bound sqrt(2m-7) on unpaired antipodes). There are no terms over zero in Q.

Let r,j,s,b denote numbers of sign orbits {a,-a} of weights 4,3,2,1. Thus m=4r+3j+2s+b. By flipping appropriate actual singleton antipodal orbits (no duplication in the actual set), arrange both terms of each weight-two projected orbit at opposite projected values. A weight-two actual antipodal pair already has that property. Every weight-three projected orbit has exactly one unpaired term for t, every weight-two orbit now two, every weight-one orbit one. Weight-four orbits retain the collision. Consequently j+2s+b<=sqrt(2m-7)<=m/16. Hence

    r>=13m/64,  r+j+s+b<=19m/64.                     (1)

These inequalities depend only on weights and apply without choosing a particular sign normalization thereafter.

## Signed prime-coset sparsity

Let E be the signed envelope of all occupied projected antipodal directions (both signs). For each prime-order subgroup J<=Q, |J|=ell, and every nonzero J-coset C, we prove |E intersect C|<2 sqrt(ell).

If at least k=ceil(2 sqrt(ell-1)) such signed directions are present, choose one actual term from each corresponding sign orbit, flipping its sign for extraction if necessary. The coset and its negative are distinct (odd quotient Q/J), so these are distinct original sign orbits. The floor(k/2)-term restricted sums of these k projected values fill an affine J-coset by the prime restricted-sum theorem: their lower bound is min(ell, floor(k^2/4)+1)=ell. Choose also one full t-pair from a weight-four orbit, disjoint from the chosen terms (at most one term from that orbit was chosen). Including exactly one member of this reserve pair fills both binary lifts. Thus the original selected subset, after undoing sign flips by translation, contains a full affine C2 x J coset in its support.

Lift the period of the remaining projected support modulo C2 x J to P=C2 x K, N=|P|, where K>=J. P=G would fill all G, impossible. Write a=|S intersect P| and d=a+k+2. A11 gives a+1<2 sqrt(N); hence d<(7/2)sqrt(N)+2 using ell<=N/2 and 2sqrt(2)<3. Since N>=2p>=512, sqrt(N)>=16, we have d<=N/4. Since N<=M/p, sqrt(N)<(m+2)/32, we also have d<=m/4 for m>=512. These deliberately loose inequalities suffice.

The residual has at least m-d nonzero projected terms modulo P, with multiplicity at most N. Its support z is aperiodic in G/P by construction. Partition into N balanced distinct-value layers (distribute each value across different layers, always choosing currently shortest layers). Each layer has aperiodic support and satisfies F by minimality. Kneser and convexity give

    4 N z >= 4N + (m-d)^2 + 2N(m-d) > m^2+2m+5 >=4F(m).

The strict inequality follows by expanding the difference as 2mN-2md-2Nd-2m+d^2+4N-5 and using d<=N/4,m/4. All z cosets are full in Sigma(S), contradiction. This proves the claimed cap (if k is not attained, k-1<2sqrt(ell)). Notice no false assumption that sign-flipped entire S remains distinct was used; only the selected subset support translates, and the residual is the original set.

## Every layer containing the full-weight core projects surjectively

Let Z be any antisymmetric layer containing one representative of every weight-four direction and at most one representative of each other direction. Suppose its projected subset-sum support modulo a nontrivial proper H<=Q is not all. Lift its period to K>=H, |K|=h<q. Choose J of prime order in K. Each nonzero K-coset consists of h/ell nonzero J-cosets, hence its signed envelope occupancy is <2h/sqrt(p)<=h/8. Since opposite nonzero K-cosets differ, independently choose signs of Z to balance their occupancies, at most h/16+1<=17h/256<=h/15 in each nonzero coset (h>=p>=257). This translates the support and preserves the period. Put a=|S intersect (C2 x K)|. A11 origin cap and h<=q/p imply

    a+1<2sqrt(2h)<(m+2)/sqrt(p)<=(m+2)/16,
    a<m/16.

Each core direction in K consumes four actual terms in C2 x K. Thus the nonzero projected count c satisfies c>=r-a/4>=3m/16 by (1). Let B be its maximum multiplicity; B<=h/15, and c>0. The projected support size z is aperiodic modulo K; balanced layers and Kneser yield z>=c^2/(4B). Therefore

    h z >= 135m^2/1024 > (m+2)^2/8 > q

for m>=512, impossible. We have proved full projection for every such Z modulo every nontrivial proper H.

## Triangular bounds even for invalid layers

For any such Z, write k=|Z|<=19m/64. Since q>m^2/8, m>=512 gives k(k+1)<q. If Z is valid (each nonempty T subset of Z has |Sigma(T)|<=|<T>|/2), the odd-order BGGH Theorem 1.2 yields |Sigma(Z)|>=k(k+1)/2. Otherwise choose a violating nonempty T, H=<T>. If H=Q then |Sigma(Z)|>q/2. If H<Q, the preceding full projection theorem and T projecting to zero show that each H-coset of Sigma(Z) contains a translate of Sigma(T). Thus again |Sigma(Z)|>q/2>k(k+1)/2. In both cases the requisite strong triangle holds.

## Final four-layer contradiction

Orient projected sign orbits as sequences (support translation, binary labels retained). Let X_i be the weight-i directions. Set T=X4 union X3, V=X4 union X3 union X2 union X1, W=X4 union X2. Then m=2|T|+|V|+|W|. All three layers contain X4, so satisfy the triangle just proved. Exactly as in A14's [reserve-completed layer argument](paired-antipodal-layers-agent14.md), Y=(Sigma(T) restricted-plus Sigma(T))+Sigma(V)+Sigma(W) has full binary fibers and contains the projection of all remaining subset sums translated by a fixed one-member choice of a t-pair in X4. It is proper and aperiodic by the reserve-completed period lemma. The symmetric restricted-double lemma and Kneser give

    2|Y| >= 4|Sigma(T)|+2|Sigma(V)|+2|Sigma(W)|-10
          >= 2t(t+1)+v(v+1)+w(w+1)-10
          >= m^2/4+m-10 >= F(m),

where t,v,w are the three layer cardinalities, by Cauchy--Schwarz and m>=512. Since Sigma(S) contains both lifts above Y, contradiction.

## Status and reproducibility

This is a new conditional author-level exclusion of the paired split minimum-counterexample branch, not a solution of all even BGGH. The threshold 257 is conservative. The exact four unbounded arithmetic obligations are kernel checked in [PairedPrime14.lean](../sims/PairedPrime14.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The additive-combinatorial reductions are analytic, not claimed formalized. Independent review, exact-source/priority audit remain pending. No original count change. Next target is triangle payment directly from the invalid subgroup and a stronger four-copy core-coset cap, rather than demanding full projection.
