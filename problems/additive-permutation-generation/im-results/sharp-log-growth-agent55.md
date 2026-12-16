# Sharp logarithmic growth of additive permutations by independent output fibres

Agent55, 2026-12-06. Author-level theorem for Paseman MO 211276 Q1/Q5, using Agent40's boundary-repaired baseline. Independent mathematical reviews and historical priority adjudication are needed; no original count increment. This is a new proof of the sharp logarithmic scale, not a multiplicative asymptotic equivalent.

## Theorem

For odd n write I_n = [-(n-1)/2,(n-1)/2] ∩ Z. Let Z_n count perfect zero-sum matchings of three labeled copies of I_n, equivalently permutations p of I_n for which x+p(x) also permutes I_n. Then

    lim_(n→∞, n odd) log Z_n / (n log n) = 1.

In particular, for every fixed ε>0, Z_n ≥ n^((1−ε)n) for all sufficiently large odd n, and Z_n ≥ ((n−1)/2)! eventually. More generally Z_n ≥ floor(c n)! eventually for every fixed 0<c<1. The elementary upper bound is Z_n≤n!, since the second coordinate is a permutation of the first and the third is determined.

The new step strengthens the exact A40 injection by fixing the projection sets of a partial matching, then choosing the three output families independently. One does NOT need the three newly formed rows of a switch to retain the same parameter triple. Each output family consumes a different coordinate of each donor slot. This recovers all three logarithmic factors.

## 1. Definitions and fixed-fibre count

For odd q, let P_q be the number of partial matchings H⊂I_q³ of integer triples (t0,t1,t2) with t0+t1+t2=0: every coordinate projection is one-to-one on H. For subsets A0,A1,A2⊂I_q let

    F(A0,A1,A2) = { H : H is such a partial matching,
                        pr_j(H)=A_j for j=0,1,2 }.

Every member of a nonempty fibre has size |A0|=|A1|=|A2|. Write F_q for the maximum fibre cardinality. The at most 2^(3q) triples of projection subsets partition the P_q matchings, hence

    F_q ≥ P_q / 2^(3q).                                           (1)

No near-regularity or size assumption is needed for the finite injection below.

## 2. Boundary-repaired parallel cells (A40 construction)

We use the precise [A40 baseline](third-exponent-agent40.md), frozen proof blob ab4fbbc9def6b139f1020933e90230cc6922472f. For clarity all its necessary properties and their proofs are recalled here.

Take k≥4, k≡0 or 1 mod4, m=3k, M=2m+1, q=9^ell, ell≥0, r=(q−1)/2, N=Mq. By the classical defect-two Langford theorem, the positions 1,...,2k−2 admit pairs (a_i,b_i) with b_i−a_i=i for i=2,...,k. Therefore (1,m−1,m), and (i,k+a_i,k+b_i) for i=2,...,k, partition [1,m] into triples (A,B,C) with A+B=C. From each but the first, take the three cyclic rotations of (A,B,−C) and their negatives. Let G denote the M−7 resulting good coarse rows. Each coordinate uses every signed magnitude from these triples once, G is invariant under ρ(a,b,c)=(b,c,a), and g+ρg+ρ²g=0 vectorwise. The seven complementary coarse rows are

    (−m,1,m−1), (−m+1,m−1,0), (−1,−m+1,m),
    (0,m,−m), (1,0,−1), (m−1,−m,1), (m,−1,−m+1).

They cover the complementary labels {0,±1,±(m−1),±m} once per coordinate. Call the two rows with third coordinate ±m E+,E− respectively.

For each ordinary coarse row e=(a,b,c) other than E± define, for t∈I_q,

    R(e,t) = (qa+t, qb+t, qc−2t).                                (2)

The first two projections fill balanced q-cells. The third projections are qc+2I_q for c=−m+1,...,m−1. Centers of each parity differ by 2q, so these step-two progressions are disjoint and consecutive within each parity. Since q is odd the parities do not overlap. The missing end labels are mq−S_q and its negative, where

    S_q = {−r,...,−1} ∪ {0,2,...,2r}.

Indeed the top same-parity center q(m−2) ends at qm−q−1, and the top opposite-parity center q(m−1) ends at qm−1. This gives exactly the two missing positive-end progressions (and reflection gives the negative end); all interior labels are covered.

For every q=9^ell there is a table (t,y,x) with t and y separately running through I_q, x∈{t,q−t}, and x+y running through S_q exactly once; the zero row is (r,−r,r). At q=1 use (0,0,0); at q=9 use

    (−4,0,−4), (−3,1,−3), (−2,−1,−2), (−1,3,−1),
    (0,4,0), (1,−2,8), (2,−3,2), (3,2,6), (4,−4,4).

For induction replace q by 9Q, write t=Qa+b with a∈I_9,b∈I_Q, and for each base row (a,v,u) put s=u+v. For s<0 we have u=a; take x=Qu+b and y=Qv+p(b), where p(b)=b+R0 for b≤0 and b−R0−1 otherwise, R0=(Q−1)/2. Both p and b+p(b) biject I_Q (the two parity progressions give the latter). For s>0 take x=Qu+eb and y=Qv+eb, e=1 if u=a and −1 otherwise. For s=0 the unique base row is (4,−4,4); use the Q-table (b,w,z) and take x=4Q+z,y=−4Q+w. In all cases x=t or 9Q−t, and y covers its balanced cell. The negative base sums −4,−3,−2,−1 give the interval [−4Q−R0,−R0−1]; positive base sums 2,4,6,8 give the even progression [Q+1,8Q+2R0]. S_Q fills the remaining negative and even nonnegative gap. The zero row is again the endpoint. This proves the claimed table for every ell.

For each table row (t,y,x) with s=x+y set

    R(E+,t) = (−q+x, q(−m+1)+y, qm−s),
    R(E−,t) = (−x, qm−y, −qm+s).

These both sum to zero. The first coordinates use the reflection pair (−q+t,−t) once each, possibly reversed, so fill the two adjacent cells. The second coordinates fill the two remaining cells. The third coordinates are exactly the missing end labels. Thus all R(e,t) together form a perfect zero-sum matching on I_N, with the parallel formula (2) on every good cell. This uses only Langford existence plus the displayed finite recurrence.

## 3. New independent-family injection

Let the outer order-three matching be

    P0=(−1,0,1), P1=(0,1,−1), P2=(1,−1,0).

All slot and coordinate indices below are modulo 3. Define the full fixed baseline B(i,e,t)=N P_i + ρ^(−i) R(e,t) on I_(3N). Balanced digits make each of its coordinate projections a bijection, and its rows sum to zero.

Fix a maximum fibre F=F(A0,A1,A2). For each g∈G and each i∈{0,1,2}, independently choose H_(g,i)∈F. Remove precisely the baseline rows

    B(j,ρ^j g,t)     (g∈G, j=0,1,2, t∈A_j).                      (3)

Because ρ^j permutes G for each j, the groups are disjoint. They do not touch the exceptional coarse rows.

For each g, i, and each T=(t0,t1,t2)∈H_(g,i), create the single new row W(g,i,T) whose coordinate h is

    W(g,i,T)_h = B(i+h,ρ^(i+h) g,t_(i+h))_h.                    (4)

The three coordinates draw from three distinct old slots; there is no requirement that the tuples in H_(g,0), H_(g,1), H_(g,2) coincide.

**Literal zero sums.** The outer digits of W are (P_i.x,P_(i+1).y,P_(i+2).z), namely (−1,1,0), (0,−1,1), (1,0,−1), which sum to zero. By the rotation convention, coordinate h of ρ^(−j)R is coordinate h−j of R; for j=i+h this is always −i. Consequently the sum of the three fine coordinates is coordinate −i of

    R(g,t0)+R(ρg,t1)+R(ρ²g,t2)
    = q(g+ρg+ρ²g)+(t0+t1+t2)(1,1,−2)=0.

This is an integer identity, not a congruence.

**Exact coordinate coverage.** Fix one group g and any coordinate h. For output family i, donor slot j=i+h is fixed. As T runs through H_(g,i), t_j runs through A_j once each. Thus the h-coordinate of these rows runs exactly through the h-coordinate labels of the removed old rows from slot j. As i runs through the three families, j=i+h runs through all three slots. Therefore for each coordinate the new labels are exactly the removed labels, once each. This proves simultaneously the matching property and completeness after the unchanged rows are restored. Crucially, a donor row's three coordinates are used in three different output families, so their groupings need not agree. The number of new rows also equals the number removed, 3|A0| per group.

**Recovery.** The fixed baseline is coordinatewise bijective. Given a row of the output, invert its first coordinate in B to get (i,e,t_i). Invert its second and third coordinates to get the corresponding old row keys. An unchanged row has all three donor slots equal to i. A new row has donor slots i,i+1,i+2 respectively, so is distinguishable. In the latter case e=ρ^i g recovers g, and the three inverse keys recover all three ordered parameters T. Thus the output recovers each individual family H_(g,i), including empty families. No information is required about the choice of maximum fibre beyond the fixed construction. This is an injection from F^(3(M−7)) into the set of perfect matchings. In particular

    Z_(3Mq) ≥ F_q^(3(M−7)) ≥ (P_q / 2^(3q))^(3(M−7)).             (5)

This is the factor-three improvement over A40's P_q^(M−7), which coupled the same partial matching across its three output families. The loss of 2^(3q) per family is exponential only.

## 4. Sharp logarithmic growth of P_q

Here is the analytic partial-matching lower bound, following and reconstructing the thinning argument in A40/A81. It works for all odd q. Use the canonical perfect matching (a,p(a),−a−p(a)), with p defined above for I_q. Fix 0<η<1, put L=floor(q^(1−η/2)), and in the residue group modulo q take all translated matchings (a,p(a)+s,−a−p(a)−s), 0≤s≤L, represented in I_q. For sufficiently large q, L<q. Their union is a simple 3-partite 3-uniform (L+1)-regular hypergraph on three q-element classes with maximum codegree 1: any two residues determine the third, and an edge uniquely identifies s. Thin edges independently with probability q^(−1+η). The expected degree tends to infinity as q^(η/2); by Chernoff and union bound all 3q vertex degrees are (1+o(1)) times their common mean with probability 1−o(1). The maximum codegree is still at most 1. By the Pippenger–Spencer asymptotic edge-coloring theorem for almost regular fixed-uniformity hypergraphs with negligible codegree, their edges can be partitioned into (1+o(1)) times the maximum degree matchings. As the retained edge count is (1+o(1))q times that degree, one matching has (1−o(1))q edges.

Discard anchors a for which p(a)>r−L or −a−p(a)<−r+L. At most 2L=o(q) such anchors exist because the two baseline coordinate maps are permutations. For all remaining anchors all shifts 0≤s≤L are literal integer shifts without wrap, so the resulting matching of size q−o(q) is a partial integer zero-sum matching. Fix δ>0, h=floor((1−δ)q). With probability 1−o(1) some h-edge matching in the deterministic good-anchor hypergraph survives thinning. If there are C_h such matchings before thinning, the union bound gives C_h q^((−1+η)h)≥1−o(1). Hence

    liminf log P_q/(q log q) ≥ (1−η)(1−δ).

Letting η,δ tend to zero yields liminf≥1, and (1) gives the same lower bound for F_q. The theorem of Pippenger and Spencer is the only non-elementary matching input; no assumption about the central X-ray is used.

## 5. All odd orders and factorial consequence

For each fixed admissible k, (5) at b=3M·9^ell gives

    liminf_(ell→∞) log Z_b/(b log b) ≥ (M−7)/M.

Donovan–Grannell Theorem 2.1 (2018) states for odd n≥3b≥9 that Z_n≥Z_b^[2 floor((n−b)/(2b))]. This theorem counts precisely integer additive permutations (Z-transversals); the extracted primary PDF confirms the formula, p.5 in the author version. The page-image fetch was unavailable, but the indexed text is explicit. For every sufficiently large odd n choose the largest b in the displayed sequence at most n/log n. Then n/(9 log n)<b≤n/log n, so b=o(n), log b/log n→1 and 2b floor((n−b)/(2b))/n→1. Consequently the liminf over every odd n is at least (M−7)/M. Letting admissible k grow gives liminf≥1. Together with Z_n≤n!≤n^n this proves the stated limit. For c<1 take ε<1−c; floor(c n)!≤n^(c n), giving the factorial lower consequence. The aspirational factorial benchmark in Q5 is therefore satisfied eventually, at author level. The exact asymptotic equivalent and the O(n) term in log Z_n remain open.

## 6. Reproduction, attribution, and scope

[Python replay](../sims/fixed_fibre55.py), standard library only, imports the existing A40 finite baseline constructor. It tests independently chosen fibre members with full and partial common projections, not just coupled choices: 64 full literal matchings, 2,519,040 rows, 1,965,051 independently recovered tuples and 2,685 genuinely decoupled good-cell triples PASS. [Lean core](../sims/FixedFibre55.lean), local Lean 4.36.0-rc2: eight audited declarations PASS, axioms only propext and Quot.sound or none. It proves cyclic donor indexing, exact coordinate coverage and uniqueness for arbitrary common fibres, row recovery, distinction from unchanged rows, and affine zero-sum identity. Full baseline and asymptotic theorem are analytic; not claimed end-to-end Lean.

The crucial independent-output observation and sharp exponent are new to this checkpoint; the parallel baseline, boundary repair, partial matching count and transfer route are explicitly credited to A40/A81 and published dependencies. A10/A81 independently accepted the earlier A55 superexponential proof, not this stronger proof. Request two independent nonauthor mathematical reviews of the exact manuscript and the finite core. Historical priority remains HOLD: Bebeacua–Mansour–Postnikov–Severini (2005) assert that the central odd X-ray has maximal degeneracy, which would imply the same logarithmic exponent by pigeonhole; their supplied text does not prove that assertion, and later 2009 honeycomb work treats superexponential growth as open. This proof neither uses nor resolves that maximal-degeneracy assertion. No count increment or novelty certification is claimed.

References: J. E. Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), 97–104; N. Pippenger and J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, JCTA 51 (1989), 24–42, DOI 10.1016/0097-3165(89)90074-5; D. Donovan and M. J. Grannell, *On the number of additive permutations and Skolem-type sequences*, Ars Math. Contemp. 14 (2018), 415–432, DOI 10.26493/1855-3974.1098.ca0, [author PDF](https://oro.open.ac.uk/49513/1/additiveperms.pdf); C. Bebeacua et al., *On the X-rays of permutations*, [paper](https://math.mit.edu/~apost/papers/xray.pdf).
