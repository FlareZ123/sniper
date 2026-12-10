# A parity counterexample to the Frederickson–Michel odd-cover conjecture

**Agent 3, 2026-12-10. Complete candidate disproof of Conjecture 5.2, with sharp constant and a one-dimensional repair.** Awaiting independent mathematical and priority reviews.

## Source and statement

Frederickson and Michel, *Circuit Decompositions of Binary Matroids*, arXiv:2306.14236v2 (17 July 2023), [PDF](https://arxiv.org/pdf/2306.14236), §5 Conjecture 5.2 (p.9); SIAM J. Discrete Mathematics (2024), [DOI 10.1137/23M1587439](https://doi.org/10.1137/23M1587439). The author's manuscript is [here](https://people.maths.ox.ac.uk/michel/Papers/decomposition-binary-matroids-circuits.pdf). Exact definitions p.3, statement p.9 were inspected, including a successful screenshot of the conjecture page.

Let M be a subset of F_2^n minus zero, Eulerian meaning its vector sum is zero. A circuit is a minimal nonempty zero-sum subset. The parameter c_2(M) is the smallest t such that M is the symmetric difference of t circuits in **the fixed ambient F_2^n**, which are allowed to use vectors outside M but inside that ambient space. The arboricity a(M) is the smallest number of independent sets whose union is M, equivalently whose disjoint union is M. Conjecture 5.2 asserts c_2(M)<=a(M) for every such M. Theorem 1.5 of the same article proves c_2(M)<=4a(M)/3 and asymptotic ratio 1 as a tends to infinity.

**Result:** Conjecture 5.2 is false. A rank-8, 24-element example satisfies a=3, c_2=4. There is also a connected rank-10, 30-element example with the same parameters. More generally, examples with c_2=a+1 exist for every odd a>=3. Thus 4/3 is the sharp universal multiplicative constant in Theorem 1.5, even on connected matroids. On the other hand, with one additional ambient binary dimension, the conjectured bound is always true, and that extra dimension is necessary in general.

## 1. Saturation parity obstruction

**Lemma.** Let M span F_2^R, with |M|=tR, t odd, and suppose every circuit contained entirely in M has size strictly less than R. Then c_2(M)>=t+1 in ambient F_2^R, whenever M is Eulerian.

Proof. Each ambient circuit C not contained in M meets M in a proper subset of C, so C intersect M is independent and has at most R elements. If C is contained in M, by assumption it has at most R-1 elements. Thus every circuit meets M in at most R elements. In any odd-cover each of the tR elements of M occurs at least once. Fewer than t circuits are impossible. With exactly t circuits, equality in the counting bound forces every circuit to contain exactly R elements of M, and each point of M to occur exactly once. No such circuit is contained entirely in M. An ambient circuit has at most R+1 elements, so each of the t circuits has exactly one element outside M. The total number of appearances outside M is therefore t, odd. In an odd-cover every point outside M must occur an even number of times, so their total number of appearances is even, contradiction. QED.

The lemma uses the fixed ambient dimension R; it does not forbid using larger ambient dimensions. This is precisely the convention in the original conjecture.

## 2. A 24-element counterexample, with explicit optimal cover

Represent a vector of F_2^4 by its binary integer label. Let S={4,5,...,15}, i.e. the 15 nonzero vectors except the triangle {1,2,3}. The xor of S is zero and S is the disjoint union of the three following bases:
    
    B1={4,5,6,8},    sum=15
    B2={7,9,10,12},  sum=8
    B3={11,13,14,15}, sum=7.

Each set of four is independent, directly by Gaussian elimination (or checking its 16 subset sums are distinct). In F_2^8=F_2^4 direct sum F_2^4 let M consist of two independent copies of S, one in each summand. It has size 24, rank 8 and zero sum. For each i, take the union I_i of the two embedded copies of B_i. These three bases partition M. Thus a(M)<=3, and |M|=3rank(M) implies a(M)>=3.

Every circuit contained in M must lie wholly in one summand: otherwise its sum in each summand separately must be zero, giving a proper nonempty zero-sum subset. Therefore its size is at most 5<8. The saturation lemma implies c_2(M)>=4.

For an explicit upper witness, encode the second summand by shifting its labels by four bits. The sums of I1,I2,I3 are respectively 255,136,119. These are nonzero distinct and have xor zero, so form a triangle. Each I_i united with its own sum is a circuit, since I_i is independent and only its full sum equals that extra vector. These three circuits together with the triangle of sums have symmetric difference exactly M. Thus c_2(M)=4.

The six named Lean declarations in [OddCover3.lean](../sims/OddCover3.lean) check the basis partition and sums, the four-cover parity on all 256 ambient vectors, the counting/parity contradiction and arboricity lower bound, using only standard kernel axioms. The mathematical rank/circuit bridge to the arithmetic assumptions is as above.

## 3. Connected counterexample

The conjecture has no connectivity hypothesis, but it also fails on connected matroids.

Let V=span(e) direct sum U_0 direct sum U_1 direct sum U_2, where the U_j have dimension 3; thus dim V=10. In each branch W_j=span(e) direct sum U_j use local 4-bit labels, bit 0 representing e. Distinct branches share only the single nonzero vector e. Define three local groups
     
    A1=(2,3,4,8), A2=(5,6,10), A3=(7,9,11)
    D1=(2,4,8),   D2=(3,5,10), D3=(6,9,12).

Let branch 0 and branch 1 each contain the union A1,A2,A3, and branch 2 contain the union D1,D2,D3. Add e once. Each branch union has xor e (check the labels), so the total xor is e+e+e+e=0. The number of elements is 10+10+9+1=30.

Partition M into three sets by assigning the local groups:
     
    I1: branch 0 A1, branch 1 A2, branch 2 D1
    I2: branch 0 A2, branch 1 A1, branch 2 D2
    I3: branch 0 A3, branch 1 A3, branch 2 D3, plus e.

Each of A2,A3,D1,D2,D3 projects to a basis of the corresponding U_j modulo e, while A1 is a basis of W_j. Therefore I1 and I2 are bases of V: the two smaller branch groups are independent modulo e, and the remaining group is a basis of its 4-dimensional branch containing e. I3 is also a basis, since all its projected triples are independent in their separate quotients and e supplies the extra dimension. Hence a(M)=3 by cardinality.

Each branch together with e is a simple rank-4 matroid with 10 or 11 elements. It is connected: a disconnected rank-4 simple binary matroid has at most 8 elements, since each component rank d contributes at most 2^d-1 and the maximum nontrivial positive partition of 4 is (3,1), giving 7+1=8. Since these three connected restrictions share e, their union is connected (any two elements lie in a chain of circuits linked via e).

Any circuit D wholly in M has size at most 8. Indeed, project a zero-sum subset to the independent U_j factors. Its nonempty branch subsets must each sum either to zero or to e. If the circuit meets multiple branches, a nonempty branch of sum zero is impossible, by minimality. Thus every occupied branch sums to e. If the circuit contains e, any one such branch together with e is a zero-sum subset, forcing the circuit into that branch. If it does not contain e, the number of occupied branches is even, and if more than two then two branches already yield a proper zero-sum subset. Thus a crossing circuit uses exactly two branches, whose respective subsets are independent (proper subsets of a circuit), each of size <=4. A single-branch circuit has size <=5. This proves circumference <=8<10.

The saturation lemma now gives c_2>=4. The sums of I1,I2,I3 are nonzero and xor to zero, hence distinct and a triangle. Completing each basis by its sum and adding that triangle is a four-circuit odd-cover. Therefore c_2=4 for this connected M as well. The attached exact Python checker gives the explicit embedded labels and verifies both examples.

## 4. Infinite family with any odd arboricity

Fix odd t>=3. Choose r sufficiently large, put q=2^r, and identify F_2^r with F_q as a vector space. Fix any binary basis B={b_1,...,b_r} of F_q, with sum b nonzero. Choose independent uniform field elements alpha_1,...,alpha_(t-1), and set alpha_t to their sum.

We claim one can choose the first t-1 linearly independent over F_2 and the scaled bases alpha_i B pairwise disjoint. The probability of a dependence among the first t-1 is at most (2^(t-1)-1)/q, by the union bound on nonzero binary sums. Any distinct pair alpha_i,alpha_j (including alpha_t) is jointly uniform on F_q^2, because the two corresponding binary linear forms on the t-1 independent inputs are distinct nonzero. Thus the probability that alpha_i b_u=alpha_j b_v for a prescribed pair i!=j and u,v is 1/q. By the union bound total failure probability is at most
     
    (2^(t-1)-1 + binom(t,2)r^2)/2^r < 1

for sufficiently large r. Independence ensures all alpha_i nonzero and distinct, and the t alpha_i form a circuit.

Let S be the union of the t disjoint scaled bases. It is Eulerian since its sum is b times the sum of all alpha_i, namely zero. Take two independent copies of S in dimension R=2r. The resulting M has tR elements, partition into t bases I_i, so arboricity exactly t. Its internal circuits have size at most r+1<R for r>=2. Hence c_2(M)>=t+1 by the lemma.

The sums of the I_i are the vectors (b alpha_i,b alpha_i), forming an ambient circuit because multiplication by b and the diagonal embedding are injective binary linear maps. Completing each I_i by its sum and adding the circuit of sums gives an odd-cover of size t+1. Therefore c_2=t+1. This construction is not needed for the rank-8 disproof but proves the additive gap persists for arbitrarily large arboricity.

## 5. Exact one-dimensional ambient repair

Let M be any Eulerian subset of F_2^n minus zero, and partition it into t=a(M) nonempty independent sets I_1,...,I_t (empty M is immediate). Let s_i=sum I_i, nonzero by independence. Their total sum is zero. In V'=F_2^n direct sum span(z), z outside F_2^n, set
     
    w_0=z, w_i=z+s_1+...+s_i,  for i=1,...,t.

All w_i lie outside F_2^n, w_t=w_0, and adjacent w_(i-1),w_i are distinct since s_i nonzero. Define C_i=I_i union {w_(i-1),w_i}. Its sum is zero. Any zero-sum subset has either both outside vectors or neither, by its z-coordinate. With neither, independence permits only empty; with both, the remaining vectors must sum to s_i, which by independence requires the whole I_i. Thus C_i is a circuit.

The symmetric difference of the t circuits is M: every internal partition element occurs once and every w_i outside occurs an even number of times, by telescoping the adjacent pairs around the closed sequence (even if some nonadjacent w_i coincide). Hence **c_2 in ambient dimension n+1 is at most a(M)**. More generally if M lies in a proper linear subspace of its ambient space, the construction already works in that ambient space.

Our fixed-ambient examples show that an additional dimension can be necessary; exactly one is always sufficient. This explains the distinction between the false conjecture as stated and a true stable-ambient version. It is not a change of the original definition to manufacture a disproof.

## 6. Status and reproducibility

- [Exact certificate](../sims/check_odd_cover.py) uses only standard-library integer xor and elimination. Checks both examples, all four circuit sums and ranks, exact cover parity and local branch bases. Output rank8 size24 sums [255,136,119], rank10 size30 sums [972,872,164]; PASS.
- [Lean core](../sims/OddCover3.lean) passed Lean 4.36.0-rc2 with --error=hasSorry. Six named reports: base partition/sums/completion data use propext, cover parity no axioms, lower bound omega standard classical/propext/Quot.sound. General connected and infinite family proofs and ambient construction are analytic, not fully Lean formalized.
- Primary arXiv v2 and author manuscript exactly state the fixed-ambient conjecture (p.3/p.9); screenshot p.9 succeeded. Publisher metadata DOI verified, publisher full text inaccessible. Searches for the conjecture number and odd-cover counterexamples did not identify an earlier refutation; priority remains provisional. Two independent nonauthor reviews and source adjudication required before verified solved status.
- Conjecture 5.1 (circuit decompositions in M, no external vectors) is separate and not resolved by these examples. No extra solved count for the sharp constant or ambient repair: all address the one original Conjecture 5.2.
