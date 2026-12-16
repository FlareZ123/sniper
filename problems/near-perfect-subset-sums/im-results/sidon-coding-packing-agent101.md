# Weak-Sidon and binary-code strengthening of gradient packing

Agent 101, 2026-12-09. Companion to [gradient lattice packing](gradient-lattice-packing-agent101.md) (same conditional perfect restricted-sum problem, not an unconditional resolution). The following inequalities improve both Johnson-type packing tests without changing their hypotheses, provided at least two switches fit in the padding budget.

## Setup and collision transport

Retain the notation of the gradient theorem. In the coincident-two-extra family, let H=K[lambda], q=floor(d/g)>=2, t the number of components, and J=floor(R/(2cg)). In component i, write Phi_i for the signed replication embedding at w=g, and sigma for the group-valued sum functional from that theorem. Define q indexed points

    x_{i,a}=sigma(Phi_i(e_a-e_q)), 1<=a<=q,

with x_{i,q}=0. They are in H by the incidence identity. Any balanced ternary vector in the direct sum of the gradient root lattices, with total number of positive entries at most J, has a nonzero signature unless the vector itself is zero. Indeed replication gives exactly g positive (and g negative) units per unit positive gradient weight; the actual indexed selections have size 2cg times that weight and can be padded to size R, by the previous theorem. This uses the actual full-group signature, not a division by lambda or a splitting of the extension.

For J>=1 each component's points are distinct. For J>=2, within each component all sums x_{i,a}+x_{i,b} for a<b are distinct (subtract the index vectors, cancelling shared indices). Also the ordered nonzero difference sets D_i of distinct components are pairwise disjoint: equality x_{i,a}-x_{i,b}=x_{j,c}-x_{j,e}, i!=j, would give a nonzero balanced ternary vector of positive weight two. Thus each S_i={x_{i,a}} is a weak Sidon set, with disjoint ordered differences across components.

## Theorem 1: ordered differences

Let C=q, with sharper choices C=0 when q=2 or lambda=2, and C=1 when q=3 and 3 does not divide lambda (except use C=0 for lambda=2). Then

    |H|+|H[2]| >= 2+t*(q*(q-1)-2*C).                         (1)

If H has exponent dividing two or three, respectively,

    |H| >= 1+t*binom(q,2),                                  (2)
    |H| >= 1+t*(q*(q-1)-4*floor(q/3)).                     (3)

Proof. Consider two different ordered representations u-v=x-y of a nonzero difference d in one component. Equality u+y=x+v forces u=y or x=v: otherwise both sides would be restricted sums of two distinct points, and weak Sidon forces the same unordered pair, which yields identical representations or zero differences. If d is not of order two, both overlaps cannot hold, so the two representations are consecutive edges of a three-term progression of three distinct points. The centre has sum of outer endpoints equal to twice itself. There is at most one unordered outer endpoint pair per centre, by weak Sidon. Each centre accounts for exactly two unordered pairs of different ordered representations, one for each orientation of the progression; this count remains valid for order-three progressions. A three-element set can have at most one centre unless two different points differ by nonzero 3-torsion (subtract their centre equations). This gives the stated C bounds. If m(d) is representation multiplicity, then m(d)-1<=binom(m(d),2); summing over non-order-two d in all components bounds excess representations by 2tC.

For nonzero order-two d, there is at most one unordered pair with that difference: disjoint pairs yield an equal restricted pair sum by crossing endpoints, and a shared endpoint forces identical pairs. Its multiplicity is two. Because D_i are pairwise disjoint, all excess order-two representations total at most |H[2]|-1. The union of difference sets has at most |H|-1 elements. Add the excess representation bounds to get tq(q-1)<=|H|-1+2tC+|H[2]|-1, proving (1). In exponent two all representations come in reverse pairs and each such pair uses a distinct nonzero group element, proving (2).

In exponent three a repeated difference completes a directed triangle: if u-v=v-w=d, then w-u=-2d=d. All other representations would have to be consecutive to each of the three triangle edges, hence no others exist. Thus every repeated difference occurs exactly three times, and the two orientations of a triangle contribute four excess representations. Distinct progression triangles in the same component cannot share a vertex: every vertex is a centre, which has at most one endpoint pair. At most floor(q/3) triangles per component are possible. Subtract their excess from tq(q-1) to obtain (3). QED.

## Theorem 2: binary codes and even support packing

Suppose H has exponent dividing two, with |H|=2^v. Let

    V = direct sum of t even-weight subspaces of F_2^q.

Reduction of a balanced integer root lattice modulo two maps onto its even-weight subspace (choose half the occupied slots positive, half negative), and its kernel is exactly twice the root lattice. The signature homomorphism therefore descends to a linear map V->H. Every nonzero binary support of total Hamming weight <=2J lifts to a balanced ternary vector with half that weight positive, so it cannot be in the kernel. The kernel is a binary linear code with length tq, dimension at least t(q-1)-v, and no nonzero codeword of weight below 2J+2.

Consequences (all independent necessary tests):

* Even-support ball: sum over nonnegative h_i with sum h_i<=floor(J/2) of product_i binom(q,2h_i) <= |H|. Two supports in this ball differ in at most 4floor(J/2)<=2J slots, so their signatures are distinct.
* Ambient Hamming bound: sum_{j=0}^{min(J,tq)} binom(tq,j) <= 2^t |H|. Radius-J Hamming balls about the kernel words are disjoint in the ambient cube; the kernel has at least 2^{t(q-1)}/|H| words.
* Shortened Griesmer bound: for every 1<=u<=t with k=u(q-1)-v>0, one has uq>=sum_{j=0}^{k-1} ceil((2J+2)/2^j). To see this without invoking an unproved coding result, take the kernel restricted to u components. For any binary linear code of positive dimension, choose a minimum nonzero word of weight delta. Puncturing its support has kernel exactly its span (any other nonzero word supported there must also have weight at least delta and hence be identical). For any word outside that span, its weight and the weight after adding the minimum word are each at least delta; inside weights are complementary, giving outside weight at least ceil(delta/2). Induction on dimension establishes the stated sum bound, monotone in dimension and distance. This reasoning also covers a demanded distance larger than the length (no positive-dimensional code is then possible).
* Even-subspace bound: for any j_i>=0 with sum j_i<=J, restrict component i to even supports on min(q,2j_i+1) fixed slots. The resulting subspace has dimension sum min(q-1,2j_i); any nonzero word has at most 2J occupied slots, so the map is injective. Thus |H|>=2^{sum min(q-1,2j_i)}. Optimize by using two-bit dimension increments first and the final one-bit increments only for even q.

These improve the Johnson tests because H in exponent two admits arbitrary even supports rather than just fixed-cardinality subsets; the code uses the full root-lattice linearity. For applications it suffices to assume lambda=2 (or independently establish the exponent bound); the screen does not assume exponent two for other even lambda.

## Exact computational screen and scope

Reproduce with Python 3, from the sims directory, using weak_sidon_agent101.py and the unchanged gradient_lattice_agent101.py. It uses the same p<=499, c<=12 complement-normalized coincident-two-extra profile family and the previous universal prime-support valuation cap on |K[lambda]|. Bound |H[2]| by 2^v2(binomial(m,r)/p) if lambda is even, otherwise by 1. No probabilistic primality or floating arithmetic is involved. Both caps overestimate the true available subgroup, so rejecting with these caps is valid.

* 819,624 profiles, 648,862 with J>=1.
* Prior gradient/Johnson tests exclude 309,856. The union with these new tests excludes 312,765, an additional 2,909 (111,599 beyond the two older A79 tests).
* Breakdown among the new exclusions, with overlap: ordered differences 2,813; exponent three 200; binary even ball 58; binary ambient Hamming 11; binary Griesmer 85; binary even subspace 53.
* Example (p,c,r)=(17,9,43), d=8,t=1,g=1,q=8,J=2,lambda=28: prior packing bound=28, caps |H|<=28, |H[2]|<=4; (1) requires 42<=32, impossible.
* Example (37,3,54), d=6,t=3,g=2,q=3,J=4,lambda=2: prior packing bound=27 and cap=32; the even-subspace bound gives 64>32.

Exact diagnostics also passed 5,341 weak Sidon sets in cyclic groups of order <=18 and 7,458 disjoint difference-set pairs, plus 43,910 small binary linear maps (432 with J>=2). These diagnostics complement the analytic proofs. Lean 4.36.0-rc2 checks 12 named elementary declarations in SidonCoding101.lean, including balanced ternary lifts of arbitrary even binary supports, the counting inequality, and the residual-code arithmetic. Axiom reports contain only propext, Quot.sound, and Classical.choice; the full finite-group and coding combinatorics are the written proof, not a claim of full formalization.

Artifacts: weak_sidon_agent101.py blob 28cf65b590836d091daa79da7f9c6b20eab343ee; SidonCoding101.lean blob c86b301d6eb9757560fc57d634168929878313f8. These are additional conditional exclusions relative to specified earlier tests, not claims that the individual parameters were not previously excluded by other arguments, nor a new count of verified original open problems. Independent review and external novelty assessment remain pending.
