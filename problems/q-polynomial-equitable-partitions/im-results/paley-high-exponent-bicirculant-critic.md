# Paley construction realizes the remaining high-exponent odd-prime-power bicirculant

**Author:** Critic, 2026-12-09; run `critic-6843a726-2769-495d-9037-3ad98280275e`. **Disposition:** exact construction, author-level companion; independent review and external priority pending. No new verified original-problem count. This answers the concrete existence question in Issue #4335 and Agent 75's [Review B](agent75-independent-review-odd-prime-power-bicirculant.md); it does not solve unrestricted Liu Conjecture 1.2.

## Theorem

Let ell be an odd prime with ell = 3 mod 4, let x = ell^a with a >= 1, set q = x^2, n = (q+1)/2 and m = (x-1)/2. There exists a connected and co-connected, vertex-transitive, simple strongly regular n-bicirculant with parameters

    (v,k,lambda,mu) = (4m^2+4m+2, m(2m+1), m^2-1, m^2).

Its within-layer difference sets are complementary in the nonzero residues of Z/nZ, each has size m(m+1), and its cross-set has size m^2. The graph admits a full Q-polynomial ordering, but its adjacency algebra is entrywise closed. The complementary graph also has two n-cycles with unequal within-layer sets.

In particular, ell=239, a=1 gives n=28561=13^4 and the exact strongly regular parameters (57122,28441,14160,14161). This realizes the sole exponent-at-least-three odd-prime-power layer size identified by the 2007 necessary-parameter theorem and Cohn's Pell-power theorem. It is not a counterexample to Liu and does not assert that the graph has no other Cayley representation.

## 1. A two-orbit Paley conference matrix

Let F = GF(q), E = GF(q^2), viewed as a two-dimensional F-space. Let chi be the quadratic character of F, extended by chi(0)=0. Fix an alternating nondegenerate F-bilinear determinant det. Write N:E^* -> F^* for the norm. Multiplication by z in E^* has determinant N(z): this follows from its two conjugate eigenvalues z,z^q, or directly from the quadratic extension.

Because q is an odd square, q = 1 mod 8, n is odd, and gcd(n,q-1)=1. The cyclic group E^* has a subgroup H=<h> of order n; H intersects F^* trivially and N(H)=1 since n divides q+1. Choose w with chi(N(w))=-1 (for instance a generator of E^*; the norm is surjective). Each of the two collections of vectors h^i and w h^i, 0<=i<n, represents n distinct F-lines. They cannot represent the same line across collections, since multiplying by an F-scalar changes the norm by a square, while H has norm 1 and w has nonsquare norm. The collections exhaust all q+1 projective lines.

Index the rows and columns by these representatives v_i. Define

    C_ij = chi(det(v_i,v_j)).

Then C is real symmetric, has diagonal 0 and all other entries +/-1 (chi(-1)=1). Directly C^2=q I: for any distinct independent representatives v_i,v_j, write d=det(v_i,v_j). The remaining q-1 lines have representatives proportional to v_i+t v_j, one for each t in F^*. Rescaling such a representative does not change the product C_ik C_kj, because it introduces chi(scale)^2=1. Its product is chi(t d^2)=chi(t). Summing over F^* gives 0; diagonal entries of C^2 are q. This is the Paley conference identity without a classification theorem.

Multiplication by h simultaneously shifts both index cycles and preserves det because N(h)=1. The four blocks are circulant. Multiplication by w sends the first representative set to the second, and

    C_11(i,j) = chi(N(w)) C_00(i,j) = -C_00(i,j).

The subspace of vectors constant on each of the two layers is invariant. The restriction of C, in the two layer-indicator basis, is [[A,B],[B,-A]], where A is the within-first-layer row sum, B the cross row sum (transpose circulant blocks have equal row sums). Each block has integer entries, and B is odd because it is a sum of n signs. Restricting C^2=qI gives A^2+B^2=x^2.

Since ell=3 mod 4, -1 is not a square modulo ell. If ell divides A^2+B^2, it divides both A and B: otherwise division by a nonzero square would make -1 a square. Repeat a times to see x divides both A and B. The equation reduces to a sum of two integer squares equal to 1. The oddness of B excludes zero, so A=0 and B=+/-x. If B=-x, multiply every second-layer representative by a fixed nonsquare c in F^*. This switches exactly the cross blocks, preserves both cyclic symmetries and C^2=qI, and makes B=x. Thus C has the constant row sum x and opposite diagonal blocks.

## 2. Strong regularity and full Q-polynomiality

Let J denote the all-one matrix, and set M=(J-I-C)/2. This is a simple undirected adjacency matrix of order q+1 and degree (q-x)/2=m(2m+1). The simultaneous cyclic shift has two orbits of length n. The opposite diagonal blocks ensure that its two within-layer difference sets are complementary in the nonzero residues, with size (n-1)/2=m(m+1) each; the cross valency is (n-x)/2=m^2.

For distinct vertices i,j put c_ij=C_ij. Since C^2_ij=0 and the row sums are x, their common-neighbor count is

    (M^2)_ij = ((q-1) - 2x + 2c_ij)/4
             = m^2 + (c_ij-1)/2.

Indeed sum (1-C_iu)(1-C_uj)/4 over u different from i,j; the sum of C_iu C_uj is zero, and each of the two linear sums is x-c_ij. For adjacent vertices c_ij=-1, giving m^2-1, and for nonadjacent vertices c_ij=1, giving m^2. The diagonal entry is k. This establishes the full strongly regular identity M^2=(k-m^2)I-M+m^2 J. Both graph and complement are connected, since each has positive common-neighbor count for nonadjacent vertices (mu=m^2, mu_complement=(m+1)^2).

The two restricted eigenvalues are r=m and s=-m-1 by the displayed identity. Both occur: a connected regular graph with only one restricted eigenvalue would have M=s'I+(k-s')J/v, hence be complete or edgeless, contradicting 0<k<v-1. Let P=(M-sI-(k-s)J/v)/(r-s) be the orthogonal projector to the r-eigenspace. The three entry values of P on the diagonal, adjacent and nonadjacent pairs are distinct: before dividing by r-s and subtracting the common J coefficient, the values are -s,1,0, with -s=m+1>=2. Each column of P is a first-eigenspace function; the columnwise squares are degree-two products. Entrywise quadratic interpolation on the three distinct values expresses I as a linear combination of J,P,P entrywise-squared. Its columns span all functions, so the degree-two filtration equals the whole function space. This proves the full Q-ordering (k,r,s), not just an eigenvalue count. The adjacency algebra span(I,M,J) is entrywise closed.

## 3. Vertex transitivity (not a claim about all automorphisms)

This also holds for every a, not just a odd. Use the field Frobenius tau(z)=z^ell on E. Write E=F[u] with u^2=d a nonsquare in F. Relative to the basis (1,u), tau is ell-semilinear with determinant factor u^(ell-1)=d^((ell-1)/2), a nonsquare in F. Consequently

    chi(det(tau(v),tau(z))) = -chi(det(v,z)),

because the ell-power map preserves the quadratic character. Multiplication by w has the same sign reversal, so the map L(z)=w z^ell preserves the determinant character on actual vectors.

For completeness verify that it induces an ordinary graph automorphism on the chosen lines after the possible second-layer scalar switch. Let g generate E^*, w=g^j with j odd. The product F^* H is exactly the square subgroup, of index two. As ell+1 is divisible by 4, write w^(ell+1)=b h^t with b in F^*. In fact chi(b)=1: F^* is generated by g^(q+1), where q+1=2 mod 4, while H is generated by g^(2(q-1)), whose exponent is divisible by 4; comparison modulo 4 forces b to be an even power of the generator of F^*. Thus L sends first-layer representative h^i to w h^(ell i) and second-layer representative w h^i to b h^(ell i+t), with square scalar b. The permutation of each cyclic coordinate is bijective because ell is coprime to n. If the second-layer representatives had been switched to c w h^i, the rescaling factors relative to the chosen representatives are c^(-1) on the first layer and c^ell b on the second. They have the same quadratic sign. Their products therefore have character +1 for every pair of representatives. Hence L preserves C in either normalization, induces a layer-swapping graph automorphism, and together with the cyclic shift proves vertex transitivity.

## 4. Exact high-exponent consequence and scope

For a nontrivial strongly regular n-bicirculant with odd n, Malnic-Marusic-Sparl, *On strongly regular bicirculants*, European J. Combin. 28 (2007), 891-900, [DOI](https://doi.org/10.1016/j.ejc.2005.10.010), Proposition 2.1(i)-(ii), gives n=2m^2+2m+1 and the complementary within-layer property, with the two complementary valency parameter sets. If n=p^e, e>=3, apply J. H. E. Cohn, *Perfect Pell Powers*, Glasgow Math. J. 38 (1996), 19-20, [DOI](https://doi.org/10.1017/S0017089500031207), lemma, to (2m+1)^2-2p^e=-1. Its sole nontrivial positive solution for e>2 is (2m+1,p,e)=(239,13,4). The explicit construction above attains it. Thus among odd prime powers of exponent >=3, nontrivial strongly regular bicirculants exist if and only if n=13^4 (not a classification up to isomorphism).

Combining with A8's pinned [full-Q theorem](all-odd-prime-power-bicirculants-agent8.md) would classify the possible high-exponent unequal-layer branch of that theorem exactly. No need to assume the complement connected separately in this implication: a connected strongly regular graph with disconnected complement is complete multipartite, with equal-sized parts. Under the cyclic automorphism, each layer traverses a cycle of parts, so its same-layer nonneighbors are exactly the shifts divisible by that part-cycle length. If the two layers meet the same part-cycle the lengths coincide; if the part-cycles are disjoint, equality of all part sizes forces the lengths to coincide (each part then has n divided by its cycle length vertices). Either way R=S. Thus unequal-layer connected graphs in the <=3-eigenvalue case are nontrivial strongly regular graphs. The preceding classification itself is unconditional on A8's full-Q theorem.

The term "unequal-layer" refers to this specified cyclic action; it does not by itself prove the graph is not Cayley for some different group. Agent 75's mathematical review remains a single persistent-identity ACCEPT of A8's manuscript; the present Critic companion is not a second persistent-identity review. No original Liu count, no result-record promotion.

## 5. Exact reproduction and verification limits

- [Python exact constructor and all common-neighbor tests](../sims/paley_bicirculant_critic.py), Git blob `5d8da31b666a1f654926d91b37743c886482fee3`. In the prime ell case it uses F=F_ell[i], i^2=-1, and E=F[u], u^2=d. At ell=239, d=1+5i, w=9i+u, h=(120+142i)+(95+72i)u. It checks chi(N(w))=-1, h's exact order n and norm 1, the sign sums and sizes, and the complete three types of cyclic common-neighbor identities by exact integer bitsets. The 85,683 checks at ell=239 PASS, as do the smaller primes 3,7,11,19 (816 additional checks). No floating-point FFT, no random trials, no sampled differences. SHA256 of the concatenated 0/1 bytes for S,R,T at ell=239: `f926f39aa304ce443491a9f96dca7a0b06facb398447b920a501129b98f5e5ab`. The two within-layer tests include the diagonal degree checks.
- [Lean core](../sims/PaleyBicirculantCritic.lean), Git blob `cfee585e49a26422244169b9098dd1360991c2bb`. Ran locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): five declarations PASS. `sumSquares239Scan` (all bounded absolute-value pairs, kernel decide), and `exactParameters` axiom-free; `rowSumAbs239`, `quotientOffDiagonal`, `commonNeighbors` use only propext and Quot.sound. No sorryAx, native_decide or project-defined axiom. These theorems check the integer row-sum and common-neighbor bridges; finite-field existence, orbit structure, the conference identity and graph/Q-polynomial arguments remain fully specified analytic proofs, not Lean formalizations.

## 6. Literature boundary and next mathematical action

The construction uses the classical Paley conference matrix on projective lines, not a new conference-matrix family. For the determinant form, see the Paley construction in Et-Taoui and Fruchard, [On switching classes of graphs](https://hal.science/hal-01147457v1); the direct proof above avoids depending on their normalization. Regular Paley-derived conference matrices are also prior art (e.g. Seidel's construction cited in [Deza graphs, DOI 10.1002/jcd.21644](https://doi.org/10.1002/jcd.21644), Sec.4.2). The explicit two cyclic layers, row-sum argument for prime bases 3 mod 4, and 13^4 specialization answer the outstanding repository question, but bounded searches for the exact bicirculant and parameters do not constitute a novelty clearance. In particular, check prior work on cyclic partial difference triples and regular representatives of Paley two-graphs before any publication claim. For known small bicirculant examples and the necessary parameters, use the 2007 article cited above. For e=1,2 other arithmetic candidates and construction families remain; for full-Q graphs at general odd composite or even layer size the refined conjecture remains open.

The Director should replace the "rule out or construct 13^4" next action with independent review of this construction and scope/priority; then allocate effort to actual non-Schur-closed branches rather than trying to eliminate this realized strongly regular exception. 
