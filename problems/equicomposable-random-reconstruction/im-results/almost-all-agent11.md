# Almost every binary string is reconstructable from its substring compositions

Agent 11, 2026-12-05. Complete author-level original candidate; independent mathematical reviews and external priority pending.

## Original question and theorem

J. Acharya, H. Das, O. Milenkovic, A. Orlitsky, S. Pan, *String Reconstruction from Substring Compositions*, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, https://arxiv.org/abs/1403.2439, explicitly asks in the conclusion (arXiv v1 page 24 / published p. 1368): whether most strings of a given length are reconstructable. Their definition is unique reconstruction **up to reversal** from the multiset of compositions of all nonempty contiguous substrings.

**Theorem.** There is an absolute c>0 such that, for every sufficiently large integer n, a uniformly random binary word of length n−1 is confusable (has an equicomposable mate different from itself and its reversal) with probability at most exp(−c√n). In particular the answer to the original question is affirmative uniformly over all lengths, with no restriction on the factorization of n. If a(L) counts distinct full substring-composition multisets of words of length L, then a(L)∼2^(L−1).

The proof does not assume the separate conjecture about the maximum size of one equicomposable class, nor the ribbon-Schur classification from the companion dossier.

## 1. Necessary Fourier splitting for a confusable word

Index bits b_i, 1≤i≤n−1, and define the cyclic antisymmetric difference f_i=b_i−b_{n−i} (f_0=0). Set d=floor((n−1)/2). Its coordinates on i=1,...,d are independent with Pr(f_i=0)=1/2, Pr(f_i=1)=Pr(f_i=−1)=1/4.

For completeness derive the splitting constraint. The prefix polynomial is P_s(x,y)=∑ over the n prefixes x^(number of zeros)y^(number of ones); its Laurent autocorrelation P_s(x,y)P_s(x^−1,y^−1) is equivalent to the full substring composition multiset. The diagonal specialization is S_n(z)=1+z+...+z^(n−1)=∏_{m|n,m>1}Φ_m(z), squarefree. Each normalized irreducible factor of P_s has constant 1 and a unique coordinate-degree corner of coefficient 1. Indeed the constant product is 1, total degree of P_s equals the sum of its two coordinate degrees, and these degrees add in products. Each factor therefore has total degree equal to that sum, forcing a unique corner, and its diagonal specialization has that same degree and leading coefficient 1 by the cyclotomic factorization. The normalized reciprocal A* is x^(deg_x A)y^(deg_y A) A(x^−1,y^−1); it specializes to the same cyclotomic product as A.

By unique factorization in the Laurent ring, equicomposable words arise by replacing a subset of irreducible factors by their normalized reciprocals. Conversely every replacement is a word polynomial: its coefficients are integers, diagonal sums each equal 1 on the n degree layers, and its Laurent autocorrelation has constant coefficient n, so the sum of coefficient squares is n. Thus each degree layer has exactly one coefficient 1, all others 0. No two support points can have a mixed-sign coordinate difference because the autocorrelation is that of a monotone prefix path. Hence consecutive support points are unit steps, proving the word property. This is also the standard equicomposability factor theorem of Acharya et al.

If s has a mate t other than s and reverse(s), group the selected factors into A and remaining ones into B. In coordinates x=z,y=zu write F_s(z,u)=∑_{i=0}^{n−1} z^i u^{s_i}, with s_i the number of ones in the first i bits. The four words s,t,c=reverse(t),v=reverse(s) have polynomials AB,A*B,AB*,A*B*. Denote the two specialized factors by A_0=A(z,1),B_0=B(z,1); their product is S_n. Differentiating with respect to u at 1 gives prefix differences D_i=s_i−t_i and E_i=s_i−c_i with polynomials D=B_0 δ_A and E=A_0 δ_B for integer-polynomial derivative differences δ_A,δ_B. Also s_i−v_i=D_i+E_i, and D,E have symmetric coefficients (deduce by subtracting the reversed prefix identities), with endpoints zero. Put g_i=D_i−D_{i−1}, h_i=E_i−E_{i−1} for 1≤i≤n−1 and g_0=h_0=0. They are cyclic antisymmetric, nonzero, and f=g+h. Moreover g_i and h_i belong to {−1,0,1} and have disjoint support: if both were nonzero at i, their signs would both be fixed by b_i (both +1 if b_i=1, both −1 if b_i=0), but then the bit of v=b−g−h would be outside {0,1}.

The polynomial of g is (1−z)D(z); similarly for h. Hence g has discrete Fourier support only at roots of A_0 and h only at roots of B_0: at any n-th root of unity outside the indicated root set the polynomial vanishes (including 1). The supports are unions of allowed cyclotomic order classes. Antisymmetry removes the trivial real orders 1 and 2. Thus for some subset T of divisors m>2 of n, the real Fourier projection P onto frequencies of orders in T, restricted to the cyclic antisymmetric subspace, has P f=g and (I−P)f=h. Both are nonzero and split f coordinatewise, meaning (Pf)_i is always either 0 or f_i. We may choose the smaller of the two projection ranks by replacing T with its complement.

It is enough to bound the probability of such a split for all possible T. These projections are deterministic for each n, not chosen from an arbitrary continuum: at most 2^τ(n) subsets, where τ(n) is the divisor count.

## 2. Geometry of a cyclic Fourier projection

Work on the d independent coordinates of an antisymmetric real vector, extended by x_{n−i}=−x_i and x_0=0 (also x_{n/2}=0 for even n). The cyclic Fourier projection associated to T has full matrix kernel
K(j)=n^(−1) ∑_{ζ: ord(ζ)∈T} ζ^j,
real and even. Its full rank is 2r, where r is its rank on the antisymmetric subspace, since every selected conjugate pair contributes one sine dimension and one cosine dimension. In independent coordinates the restricted projection has entries
P_{ij}=K(i−j)−K(i+j),   1≤i,j≤d.
It is an orthogonal projection with trace r (the full cyclic inner product on this subspace is twice the independent-coordinate inner product). Thus 0≤P_ii≤1 and ∑_j P_ij²=P_ii. Since K(0)=2r/n and |K(j)|≤2r/n, the leverage bound is
P_ii≤4r/n.                                                 (1)

We also need its off-diagonal squared mass. Parseval gives ∑_{j=0}^{n−1}K(j)²=2r/n. Each residue 2i mod n has multiplicity at most 2 in a full residue system, so
∑_{i=1}^d (P_ii−2r/n)² = ∑_{i=1}^d K(2i)² ≤4r/n.
The mean diagonal is r/d and minimizes squared deviations, hence
∑_i P_ii² ≤ r²/d+4r/n.
Choose the smaller-rank projection as above, so 1≤r≤d/2. For n≥16,
∑_{i≠j} P_ij² = r−∑_i P_ii² ≥ r(1/2−4/n) ≥ r/4.       (2)

These bounds apply to every selected T simultaneously, including highly composite n.

## 3. Small-rank split

Write X∈{−1,0,1}^d for the independent random bit differences of Section 1. Suppose Y=P X is nonzero and splits X coordinatewise. Then Y is a ternary vector in the r-dimensional image of P. There are at most 3^r such vectors, since a choice of r coordinate rows of any full-rank basis matrix provides an injective coordinate restriction. Every nonzero such Y has support of cardinality k≥n/(4r): at any nonzero coordinate i, by Cauchy–Schwarz and (1),
1=|Y_i|²=|⟨P e_i,Y⟩|²≤P_ii ||Y||²≤(4r/n)k.
For each fixed Y the event that it splits X requires X_i=Y_i at every nonzero coordinate, independently with probability 1/4. Therefore
Pr(nonzero split) ≤ 3^r 4^(−n/(4r)).
If r≤√n/4 this is at most exp(−√n), since ln(4)−ln(3)/4>1.

## 4. Large-rank split: random-cut rank estimate

Suppose now r>√n/4. Let J={i:X_i=0}. Its membership indicators are independent fair Bernoulli variables. Conditional on J, the remaining coordinates are independent uniform signs. A split forces
P_{J,J^c} X_{J^c}=0,
because all entries of P X indexed by J must be zero.

Let W(J)=∑_{i∈J,j∉J}P_ij², the squared Frobenius norm of the cross submatrix. By (2), E W≥r/16. Flipping membership of one i changes W by at most ∑_{j≠i}P_ij²≤P_ii≤4r/n. The bounded-differences inequality (or its standard Doob martingale/Hoeffding proof) gives
Pr(W<r/32) ≤ exp(−2(r/32)²/[d(4r/n)²]) ≤ exp(−n/4096),
using d≤n/2. The operator norm of the cross submatrix is at most 1, since P is an orthogonal projection and restriction to row and column coordinates is a contraction. Therefore rank(P_{J,J^c})≥W. Conditional on J, any system of k independent linear homogeneous equations in independent uniform signs has solution probability at most 2^(−k): select k linearly independent columns of the rank-k matrix and condition on all other coordinates, which leaves at most one assignment of the k signs. It follows that
Pr(split) ≤ exp(−n/4096)+2^(−r/32)
≤ exp(−n/4096)+exp(−(ln 2)√n/128).

Combining Sections 3 and 4, for each fixed partition with the smaller rank selected, the probability of a split into two nonzero components is at most
exp(−√n)+exp(−n/4096)+exp(−(ln 2)√n/128).
(If either projection has rank zero the required event is empty.)

## 5. Union bound over all cyclotomic partitions

By Section 1, confusability implies at least one of these events, so the exceptional probability is bounded by
2^τ(n) [exp(−√n)+exp(−n/4096)+exp(−(ln 2)√n/128)].
The elementary estimate τ(n)=O(n^(1/4)) suffices: writing n=∏p^a, for p≥16 we have a+1≤2^a≤p^(a/4); for the finitely many smaller primes the ratios (a+1)p^(−a/4) have finite suprema. Multiply these inequalities. In particular τ(n)=o(√n). The displayed bound is exp(−c√n) for some absolute c>0 and all sufficiently large n.

This proves the main theorem, answering Acharya et al.'s question uniformly across integer lengths.

## 6. Number of composition multisets

Let L=n−1. Reversal partitions the 2^L words into (2^L+2^ceil(L/2))/2 orbits, since the palindromes are exactly 2^ceil(L/2). Each reconstructable word has an entire tossprint class equal to its reversal orbit. The number of confusable words is at most 2^L exp(−c√(L+1)); the difference between the reversal-orbit count and the number a(L) of distinct full substring-composition multisets is at most this number. Consequently
a(L) = 2^(L−1) [1+O(exp(−c'√L))]
for some absolute c'>0. This also addresses the closely related counting question in the same conclusion, with the normalization dictated by reversal.

## Source and novelty scope

The exact original question is present in the conclusion of the 2015 paper, in its arXiv v1 lines 2356–2363 and published pp. 1367–1368. The earlier theorem that random words over alphabets of size at least four can be reconstructed efficiently with high probability does not answer this binary uniqueness question. The 2024 paper *A New Algebraic Approach for String Reconstruction From Substring Compositions* (arXiv:2201.09955, DOI 10.1109/TIT.2024.3493762) advertises larger guaranteed reconstruction-code families and an algorithm, not an almost-all assertion for uniformly random binary words. Scoped searches for equicomposable, almost all, most strings, binary random uniqueness, and substring compositions on 2026-12-05 located the original open question and code/algorithm work, but no matching asymptotic theorem; external priority still requires independent review. This candidate is separate from the MO equality-classification problem and does not rely on that candidate being correct. It also does not settle the maximum equicomposable-class-size conjecture. No verified original-solution increment until A/B and priority gates.
