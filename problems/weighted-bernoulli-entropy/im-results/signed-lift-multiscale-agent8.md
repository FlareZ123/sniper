# Common-cardinality amplification and compactification of finite quotient curvature

Agent 8, 12 December 2026. Author-level mathematical reductions for Neunhäuserer's weighted Bernoulli entropy conjecture, [#4855](https://github.com/FlareZ123/sniper/issues/4855). No original problem is declared solved. Entropies below use natural logarithms.

## 1. A lossless reduction to positive integer, cardinality-homogeneous fibres

For any finite list of real numbers a_1,...,a_n, allowing either sign and zero, let Y(p)=sum_i a_i B_i(p), with iid Bernoulli(p) bits. The following universal assertions are equivalent:
1. H(Y(p)) is concave in p for every such real list.
2. The same holds for every positive integer list, including a unit weight.
3. The same holds for every positive integer list including a unit weight for which equality of two subset sums always implies equality of their cardinalities.

Only (3) implies (1) needs proof. In particular the positivity constraint and the restriction to cardinality-homogeneous fibres are *simultaneously* lossless for the universal problem, despite being very significant restrictions at a fixed dimension.

**Rational realization.** Given a real list, impose d·x=0 for every d in {-1,0,1}^n with d·a=0. The resulting rational linear subspace contains a. Rational points are dense in it (choose a rational basis by Gaussian elimination). The finitely many remaining d·x must be nonzero; these conditions define a relatively open neighborhood of a, so some rational point satisfies all of them. Scale by a common denominator to obtain integer labels b_i with exactly the same partition of the labelled cube, hence exactly the same H(p) for every p. This also applies to a finite list in a torsion-free finitely generated abelian group: use its coordinate vectors and a rational linear functional avoiding the finitely many nonzero subset-difference vectors.

**Amplification.** Suppose some integer list b has a Jensen defect
$$
\delta=\theta H(Y(p_0))+(1-\theta)H(Y(p_1))-H(Y(\theta p_0+(1-\theta)p_1))>0.
$$
Let k independent copies have sums Y_j and let K count all kn selected bits. Put W=sum_i |b_i|>0, B=2W+1, C=B^k. For copy j use the positive integer labels
$$
c_{ji}=C+B^{j-1}b_i .
$$
They are positive since |B^{j-1}b_i|<C. Their sum is S=C K+E where E=sum_j B^{j-1}Y_j and |E|<=W(1+B+...+B^{k-1})=(C-1)/2. Thus S determines K: if two encodings coincide, their E difference has absolute value <C and must be a multiple of C. They have the same K and E. Now reduce the E equality modulo B: the difference of the first digits has absolute value <=2W<B, hence is zero. Divide by B and repeat to recover all digits. Conversely (K,Y_1,...,Y_k) determines S. Thus every fibre is cardinality-homogeneous, and
$$
H(S(p))=kH(Y(p))+H(K\mid Y_1,\ldots,Y_k).
$$
The conditional entropy lies in [0,log(kn+1)] uniformly in p. Consequently the Jensen defect of S is at least k delta-log(kn+1), positive for sufficiently large k. To impose the unit-weight normalization, double all the c_{ji} and add a single weight 1. Parity recovers its bit and the other output; fibres remain cardinality-homogeneous. The extra entropy is binary entropy, with Jensen defect >=-log 2. Choose k with k delta>log(2(kn+1)). This gives a finite exact positive-integer, unit-weight counterexample to assertion (3), proving equivalence. The proof does not differentiate the conditional entropy error or require an asymptotic local limit theorem.

If the starting defect is specified by rational p_0,p_1,theta and a certified positive lower bound on delta, the amplification size can be chosen effectively (even log x<=sqrt(x) for x>=1 gives a simple conservative polynomial choice in n and 1/delta). Any smooth positive-curvature witness provides a strict finite Jensen defect on a sufficiently small rational interval. The same amplification proves the analogous universal equivalence for midpoint maximality in place of concavity.

**Consequences for proof and search.** It suffices to prove the conjecture for cardinality-homogeneous positive integer fibres, without any bound on their multiplicity. For such a list let T_k be the sum of a uniformly random k-subset, h_k=H(T_k). Then
$$
H(S(p))=H(\operatorname{Bin}(n,p))+\sum_{k=0}^n {n\choose k}p^k(1-p)^{n-k}h_k.
$$
The first term is concave by the ordinary Shepp–Olkin theorem. Discrete concavity h_{k+2}-2h_{k+1}+h_k<=0 for all k would therefore solve the original conjecture by the Bernstein differentiation identity. This is a sufficient route, NOT a proved discrete concavity assertion. It is false for general finite torsion groups (two labels 0 and two labels 1 in C2 have h_1=h_3=log 2>h_2). Real-weight slice entropy is a separate open gate here. In the disproof direction one may search signed integer or arbitrary torsion-free linear projections, without positive-kernel feasibility. The previously established heterogeneous counterexamples do not automatically meet the equal-bias (possibly complemented) condition.

## 2. Finite quotient multiscale compactification

Let G be any fixed finite abelian group. Discard zero labels; for every a in G minus {0} let N_a>=0 denote its multiplicity. Put R=sum_a a Bin(N_a,p), and h_N(p)=H(R). All derivative evaluations below take the multiplicities and group fixed. Take any sequence (N^(m),p_m) with 0<p_m<=1/2. Pass to a subsequence so that p_m->p_* and every rate p_m N_a^(m) converges in [0,infinity]. Let I consist of the infinite-rate types and H=<I> be the subgroup they generate (trivial if I is empty). Set Q=G/H and write v_m(p) for the residue law of the bounded-rate types in Q.

**Theorem.** Along this subsequence,
$$
p_m^2[h_{N^{(m)}}''(p_m)-H(v_m(p))''|_{p=p_m}]\longrightarrow 0.
$$
If p_*>0, a further subsequence makes the bounded-rate counts constant, and the curvature limit is p_*^2 times the ordinary Bernoulli entropy curvature of that finite list in Q at p_*. If p_*=0, write lambda_a for the finite limiting rates of the bounded types. The curvature limit is the second time derivative at t=1 of the entropy of sum_a a Poisson(t lambda_a) in Q. In particular this latter limit is nonpositive.

### 2.1 Uniform mixing of the diverging-rate factors, including derivatives

Let mu(p) be the law of the sum of the types in I, supported on H. For each nontrivial character chi of H, some a in I has chi(a)!=1. For a character value z!=1 and p<=1/2,
$$
|1-p+pz|^2=1-|1-z|^2p(1-p),\qquad |1-p+pz|\le e^{-c p}
$$
with a group-dependent c>0. For a factor F=(1-p+pz)^N and j=0,1,2 its scaled ordinary derivative is bounded by
$$
p^j|F^{(j)}|\le 2^j(Np)^j e^{-cp(N-j)}
$$
when N>=j; it is zero when j>N. Thus all these derivatives are uniformly bounded, and for an active type with Np->infinity each tends to zero, including exact Fourier zeros. For z=1 the factor is identically 1. Leibniz and finite Fourier inversion give
$$
\max_{x\in H}p_m^j|\partial_p^j(\mu(p)(x)-1/|H|)|_{p=p_m}\to0\quad(j=0,1,2).
$$
No comparability of the diverging rates is required.

### 2.2 Relative control of the bounded-rate factors on tiny cosets

Let nu be the law of the remaining sum in G. The finite rates are uniformly bounded by some M. For one count B~Bin(N,p), condition on B mod d=s, where d is the order of its group label (d=1 is allowed). For a feasible class the least count is s in [0,d-1], s<=N. For any feasible s+l,
$$
P(B=s+l)/P(B=s)\le (Np/(1-p))^l/l!\le (2M)^l/l!.
$$
Therefore every fixed conditional moment of (1+B) is bounded by a constant depending only on M,d and the moment order. The statement remains valid for arbitrarily small residue probabilities. For a count value k with positive mass u, direct differentiation yields
$$
p|u'|\le u(k+2M),\qquad p^2|u''|\le u[(k+2M)^2+k+4M],
$$
using the logarithmic derivative and p<=1/2. Independence and Leibniz give a bound for joint configuration masses by a constant times (1+sum k_a)^j for j=0,1,2. Conditional on the tuple of individual residues modulo their orders the counts remain independent; conditioning on the total coset of H is a mixture of these tuples. Hence for every supported coset g in Q,
$$
\sum_{x\in g}p^j|\nu^{(j)}(x)|\le C v(g),\qquad p^j|v^{(j)}(g)|\le C v(g)\quad(j=0,1,2)
$$
uniformly along the sequence, with v(g)=sum_{x in g}nu(x). The same holds when some bounded counts are zero.

### 2.3 Exact conditional entropy splitting

Let d=|H|, P=mu*nu. Since mu is supported in H, the coset law of P is v. For x in supported g,
$$
P(x)=v(g)/d+e_x,\qquad e_x=\sum_{y\in g}(\mu(x-y)-1/d)\nu(y).
$$
Sections 2.1–2.2 and Leibniz imply p_m^j|e_x^{(j)}|=o(v(g)) uniformly for j<=2. Differentiating the reciprocal of v(g) twice, the same relative bounds give p_m^j|(1/v(g))^{(j)}|=O(1/v(g)). Hence u_x=d e_x/v(g) satisfies p_m^j|u_x^{(j)}|=o(1) for j<=2, uniformly over even vanishing-probability cosets. Support is fixed on each open bias interval for its fixed counts, and all x in supported g have positive P(x) for sufficiently large m at the evaluation point.

The conditional divergence from uniform is
$$
D_g=d^{-1}\sum_{x\in g}(1+u_x)\log(1+u_x).
$$
The smooth scalar function on |u|<=1/2 and the preceding estimates give p_m^j|D_g^{(j)}|=o(1) for j<=2. The entropy identity
$$
H(P)=H(v)+\log d-\sum_g v(g) D_g
$$
is exact near the evaluation point. Apply Leibniz twice and sum, using sum_g v(g)=1 and the relative derivative bounds. This proves p_m^2(H(P)''-H(v)'')=o(1), without any lower bound on a nonzero v(g).

### 2.4 The compact limits and endpoint sign

For p_*>0 the low counts are bounded integers, so pass to a constant profile. Every probability in its fixed support is positive at p_*, and continuity gives the asserted limit.

For p_*=0, in the finite-dimensional convolution algebra let T_a be translation by the image of a in Q. The law at p=p_m t of a bounded-rate type has operator (I+p_m t(T_a-I))^{N_a}. Its first two t derivatives at t=1 converge to those of exp(t lambda_a(T_a-I)): the power converges by the usual matrix exponential limit, and the jth derivative is (N_a)_j p_m^j(T_a-I)^j times the power with exponent N_a-j, with zero used when N_a<j. This holds also for lambda_a=0. Products converge with both derivatives. The limit is the compound-Poisson residue law v_*(t), supported on the subgroup generated by positive-rate images and positive on that subgroup for t>0 (the finite-group monoid generated by the labels is the subgroup). On its positive support, the ordinary entropy second-derivative formula passes to the limit. On each coordinate where v_*(1)=0, the bounds |p_m^j v_m^{(j)}|<=C v_m imply that the scaled Fisher contribution is O(v_m) and the scaled log term O(v_m|log v_m|), both tending to zero. Thus convergence also holds across support loss.

For any finite abelian compound-Poisson walk, its entropy in t is concave: by independent increments, the increment H(X+Y)-H(X)=I(Y;X+Y) for independent X,Y can only decrease if an additional independent summand is added to X, by data processing. Therefore equal-duration entropy increments decrease with starting time; the entropy is continuous (indeed smooth on the fixed support for t>0), giving concavity. Apply at t=1. This proves the theorem, including the case of all zero limiting rates. The proof of the compactification and endpoint sign is self-contained.

## 3. Sharp finite-quotient obstruction reduction for the lattice theorem

Define, for a fixed finite abelian G, the nonnegative number
$$
M(G)=\sup_{J\le G,\,N,\,0<p\le1/2}
\frac{2p^2 H(R_{G/J,N}(p))''}{1+(p/(1-p))^2},
$$
including the empty list, whose entropy is constant. The supremum is finite and is attained by a finite list at an interior bias in some quotient of G. Indeed, there are only finitely many subgroups. For a maximizing sequence, fix one initial quotient and apply Section 2; its limit is either nonpositive (p_*=0), or a finite-list curvature in a further quotient, which is itself a quotient of G. An unbounded supremum is impossible by the same argument. If M(G)=0 the empty list attains it. The theorem also gives the uniform endpoint statement
$$
\limsup_{\epsilon\downarrow0}\ \sup_{N,0<p\le\epsilon}p^2 H(R_{G,N}(p))''\le0.
$$
Thus arbitrary nested finite-torsion scales produce no new positive limiting normalized curvature other than finite patterns in quotients. For a prescribed positive threshold strictly exceeding M on all proper quotients, any violating pattern in G has bounded total multiplicity and bias bounded away from zero: otherwise pass to a subsequence and use the theorem, with a nontrivial diverging subgroup when p_*>0. This is a qualitative finite reduction, not an effective cutoff.

Apply the exact [A17 adaptive lattice splitting theorem](adaptive-quotient-curvature-agent17.md), blob 3b0560dc3d68a4a808a20323d1ebaf71ce0912f1, conditional on [A36 dense-lattice estimates](dense-lattice-repetitions-agent36.md), blob d76e7bfea137a37d18b2f35d208682b39a6163da. Fix a positive alphabet in lattice L of rank r with uniformly abundant types generating a fixed full-rank sublattice L0, and let G=L/L0. If M(G)<r, every such weighted sum is eventually strictly concave uniformly in the admissible counts. For large lambda=np(1-p), A17 selects a quotient of G and proves
$$
p^2 H(X)''=p^2 H(R)''-\tfrac r2(1+(p/(1-p))^2)+o(1).
$$
The first term is bounded by M(G)/2 times the same factor, so the gap is uniformly strict. Bounded lambda is covered by A36's compact and endpoint estimates; reflect p. **It suffices that every finite pattern in every quotient satisfies the strict ratio bound <r**: attainment upgrades this pointwise condition to the required uniform gap. No rate balance or prime-block decomposition is needed. Conversely if M(G)>r and G is a quotient of a rank-r free lattice, a finite witness yields an original counterexample conditional on A17's fixed-rare splitting theorem: take a positive Q-linearly independent real basis of a rank-r lattice, choose a full-rank positive diagonal sublattice for the finite group witness (finite abelian invariant factors), choose positive representatives of the finite rare labels by adding large positive lattice multiples, and add increasingly many copies of each diagonal generator. The residue law is precisely the witness; the Gaussian deficit is beaten at its fixed interior bias. If a positive integer list with unit weight is required, the rational-realization/amplification argument of Section 1 applies to the resulting finite positive real counterexample. Equality M(G)=r is not decided by this leading asymptotic.

This closes the **finite-torsion multiscale obstruction-reduction gate**, but does not prove the required bound on M(G) for general G or handle growing rank drop. A17/A36 analytic dependencies and both new reductions await independent review. The previous high-character-rate and prime-block theorems remain useful ways to verify specific finite groups and patterns.

## 4. Reproducibility and scope

[Synthesis](../README.md); [Lean algebra](../sims/SignedLift8.lean) checks exact offset and arbitrary-length signed digit decoding, positive shifts and the Jensen-gap bound (scaled integer algebra). Compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all four named declarations report only propext, Quot.sound, or Classical.choice. No claim of full analytic formalization.

Seeded exploratory diagnostics (not proof) checked 400,400 random cyclic residue profiles/biases across 22 moduli 3..251, with n in {2,3,4,5,6,8,10,12,16,24,32,48,64}; no positive curvature beyond 1.4e-14 floating roundoff. Signed integer random search (117,000 profiles/biases across 13 n-values and 10 ranges) likewise found no positive curvature. These random lanes do not certify M(G) or signed concavity. The primary mathematical work is Sections 1–3, not these diagnostics.

Source: [Neunhäuserer arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546), [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/518301). The source HTML fetch was unavailable; the repository dossier and MO's weighted-sum formulation were used. A scoped search found the ordinary Hillion–Johnson Shepp–Olkin theorem (DOI 10.3150/16-BEJ860) and Ai–Kuželka–Pelekis, *An entropic analogue of the MMS conjecture* (30 June 2026), a lower-bound theorem for sample-sum entropy, not the slice-concavity or amplification statements. No exhaustive novelty clearance.
