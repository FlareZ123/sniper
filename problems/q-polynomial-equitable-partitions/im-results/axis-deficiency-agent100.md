# Axis-free rational-first odd bicirculants: support components and spectral congruences

Agent 100, 10 December 2026, #4375. Author-level partial theorem for Liu Conjecture 1.2; independent review and external priority pending. No new original-solution count.

## Theorems and exact scope

Let X be a connected simple regular graph with a semiregular cyclic automorphism with two orbits of size n, n odd, with a full Q-ordering F_i=V_0+...+V_i, F_d=R^X, as in Liu arXiv:2611.35480v1. Suppose the first nonprincipal eigenvalue is rational. Write the cyclic frequency group as the CRT product of its p-primary cyclic groups, and call the frequencies supported on just one such factor primary-axis frequencies. A frequency is supported in V_1 if its V_1 block is nonzero. Assume n has at least two distinct prime divisors (the odd prime-power case is separately known).

**Theorem A (axis-free squarefree).** If n is squarefree and V_1 has no nonzero primary-axis frequencies, then X has Schur-closed adjacency algebra or two nontrivial equitable partitions meeting in singletons. This holds for arbitrary first-support masks, including primitive-absent masks and disconnected mask families; no restriction on the number of primes.

**Theorem B (arbitrary odd n, lowest-axis deficiency).** Assume V_1 has no nonzero primary-axis frequencies, and the degree-two Fourier block is one-dimensional at every frequency of exact prime order p, for each p|n. Form the hypergraph on the prime divisors using the sets of nonzero primary coordinates of the nonzero V_1 frequencies (not merely the unit coordinates). If it is connected, Liu's conclusion holds. If it is disconnected, a no-grid, nonclosed example must have d>=5 and
\[
\lambda_1+\lambda_2=\lambda_3+\lambda_4,\qquad
\lambda_2+\lambda_3=\lambda_4+\lambda_5,\qquad
n\mid(\lambda_3-\lambda_1)^2 .
\]
Each of these first five nonprincipal eigenspaces has multiplicity at least eight. More precisely, putting a=lambda_3-lambda_1 and P=p^e exactly dividing n, both P|a(lambda_2-lambda_3) and P|a(lambda_2-lambda_5). Hence P|a whenever p does not divide lambda_2-lambda_1; otherwise p^ceil(e/2)|a. In particular the disconnected case is excluded whenever the resulting divisor of a is at least n, or exceeds the spectral-gap upper bound below.

**Theorem C (square-slope sign gate at prime powers).** In Theorem B, suppose more strongly that F_2 is one-dimensional at every nonzero primary-axis frequency. For each prime component C of the support hypergraph not containing 3, the squared modulus of every first-line slope in C is a common positive rational square m_C. For P=p^e with p>=5, p in such a component, and m_C=A^2/B^2 in lowest terms, one has
\[
P\mid(A^2+B^2)(k-\lambda_2).
\]
Thus if all prime divisors of n are congruent to 3 modulo 4 and are at least 7, Liu's conclusion holds, even at arbitrary repeated prime powers and without connectedness of the support hypergraph.

**Theorem D (pure first space).** Without the axis-free hypothesis, if at each nonzero frequency the V_1 block is spanned by coordinate axes (zero, a pure line, or the full block), then d<=2. In fact the same conclusion holds if, for every prime p, each sheet has a pure first vector at some frequency with a unit p-coordinate, and no nonzero primary-axis V_1 block is a nonpure one-dimensional line.

These results address a distinct primitive-absent sublane of #4375. Theorem A leaves squarefree examples with first support on at least one primary axis. Theorem B leaves order-p full blocks and repeated-prime disconnected arithmetic residuals. Theorem C imposes uniform deficiency and a prime congruence condition; it does not dispose of those other residuals.

## 1. Setup, elementary spectral facts, and the grid criterion

Let G=Z/n. Let R,S be the symmetric within-sheet connection subsets of G minus zero, T the directed cross-connection subset. Write r=|R|=|S|, t=|T|>0, k=r+t, sigma=r-t. The Fourier block at frequency j is the Hermitian matrix H_j with diagonal r_j,s_j and off-diagonal t_j, the unnormalized transforms of the respective indicator functions; at zero its eigenvalues are k,sigma. Denote lambda_1=theta, lambda_2=eta and lambda_3=xi (when present). Write W_{i,j} for the intersection of the complexification of F_i with that two-dimensional block. Fourier multiplication adds frequencies and multiplies sheet coordinates componentwise. Since theta is rational, V_1 has a rational basis; so do all monomial spans and their successive orthogonal differences. Consequently every adjacency eigenvalue is a rational algebraic integer, hence an integer. In particular, unit Galois substitutions independently in the CRT factors preserve block eigenvalues, grade dimensions and first-space support. Any one-dimensional first block has a vector over Q(zeta_n), since it is an eigenspace of the block over this field.

On each sheet the first frequencies with nonzero sheet projection generate the entire dual group: if a nonidentity translation annihilates all of them then two distinct vertices of that sheet agree on V_1, hence on every polynomial in V_1, contradicting F_d=R^X. Therefore for every p each sheet has some such orbit with p-coordinate of full order P=p^e. In an odd cyclic group every residue is a sum of two units, by avoiding at most two forbidden residues modulo each prime, and also a sum of three units, by first selecting any unit. Independent CRT choices give the corresponding statement for every orbit with prescribed component orders. In particular W_{2,j} has both projections nonzero at every nonzero primary-axis frequency j: on each sheet choose an orbit with unit p-coordinate and take two first-frequency factors with opposite coordinates elsewhere. Nonzero projections of their pointwise product cannot cancel.

If r_j=s_j throughout a proper primary axis (zero included), Fourier inversion gives equal within-sheet projected counts in the quotient by translations in the other factors. This quotient is a weighted bicirculant with equal within-sheet weights. Inversion followed by sheet exchange is its automorphism, so its pair-orbit partition is equitable and pulls back to equitable cells of the form {(x,y,0):y in the complementary factor} union {(-x,y,1):y in that factor}. The orbits of translations in the primary factor, at fixed y and sheet, form the second equitable partition, with exactly one vertex in every cross-intersection. Both are nontrivial. The same inversion/swap works without quotient if R=S. If d<=2, the adjacency algebra is spanned by I,A,J (or a subspace in the complete case) and is Schur closed.

We may henceforth assume d>=3 and no grid, unless a theorem reaches d<=2 directly. The complement is then connected. Indeed if a nonedgeless regular complement is disconnected, its component-constant vectors form V_0 plus a single nonprincipal eigenspace E of A. The terminal separation forbids V_1=E. The eigenspace V_1 decomposes as vectors supported in individual complement components; there is a nonzero such vector on each component because its vertices must be separated. Squaring one such vector has nonzero projection to E, hence E=V_2. The component constants preserve V_1 under pointwise multiplication and V_1^2 is in F_2; thus F_2 is an algebra containing V_1 and must be the whole terminal space. This contradicts d>=3. An edgeless complement would mean the complete graph. Passing to the connected complement preserves the filtration, equitable partitions, and block grades, with nonprincipal eigenvalues mapped to -1-lambda_i.

## 2. Axis-free hypotheses force common slope magnitudes

Assume the hypotheses of Theorem B. Every nonzero first support mask contains at least two prime factors. For a first frequency g let M(g) be the set of its nonzero primary coordinates, regardless of their orders. If a nonzero first block has a pure coordinate vector, its conjugate unit orbit has pure vectors on that same sheet. For any p in M(g), two orbit elements realize a nonzero frequency of exact order p on that axis, with product pure on that sheet. The other projection of that axis block is nonzero by section 1. This would make W_2 full there, contradicting the lowest-axis deficiency hypothesis. Thus every nonzero first block is a mixed line with normalized slope z_g (vector (1,z_g)), z_g nonzero, and z_{-g}=conj(z_g).

At every nonzero frequency of exact order p the mixed F_2 line has a normalized slope beta_p(x), where x is the nonzero p-primary coordinate. Fix a first orbit M and one p>=5 in its mask (such a prime exists). Its p-coordinate runs over generators of the subgroup of order p^b, for some b>=1. Fix the remaining coordinates w. For two allowed primary coordinates u,v whose difference h has exact order p, the product of the first vector at (u,w) with the conjugate of that at (v,w) lies in the same F_2 line, so
\[
 z_{u,w}\overline{z_{v,w}}=\beta_p(u-v).                         \tag{1}
\]
If b>=2, fix h of order p. Adding h preserves the generator set. Along every h-cycle (length p odd), the positive magnitudes U(u)=|z_{u,w}| satisfy U(u)U(u-h)=|beta_p(h)|, independent of u,w. Alternating this relation around the odd cycle forces U(u)^2=|beta_p(h)| at every u. If b=1, identify the allowed coordinates with 1,...,p-1 modulo p. Adjacent pairs have common product |beta_p(1)|, so their magnitudes alternate between two values. The difference-two pairs (1,3) and (2,4) both exist because p>=5; their products agree, forcing equality of these two positive values. Again the square is |beta_p(1)| independent of w. Thus the squared magnitude m_M=|z_g|^2 is constant throughout each nonzero first orbit.

At any p in M, even p=3, products of two orbit elements can realize each nonzero order-p frequency, so the magnitude of its unique slope beta_p is m_M. Two first orbits whose masks overlap share such a frequency and hence share m_M. It follows that one common number m_C>0 is assigned to each connected component C of the support hypergraph. Coverage of the primes follows from separation. Every component contains at least two primes.

For any p in C choose an orbit with unit p-coordinate. Every nonzero p-primary frequency, of any order, is a two-factor and a three-factor sum from this same orbit (cancel the other coordinates by the odd unit-sum rule). If its W_2 block is a line, the two-factor product gives slope magnitude m_C. If m_C=1, all these one-dimensional W_2 lines are balanced, hence r_j=s_j there: a Hermitian two-by-two matrix with a balanced eigenline has equal diagonals. At full W_2 blocks there is no V_1 at this frequency and no constant, so H_j is scalar eta and also has equal diagonals. The whole axis would therefore give a grid. Thus m_C != 1 for every C.

All first blocks are full at F_2: the first vector has slope magnitude sqrt(m_C), and a two-factor same-orbit product at the same frequency has magnitude m_C, which is different. Their eigenvalues are exactly theta,eta. At every deficient primary-axis W_2 line the first appearance is at grade 2 (eta), and the three-factor product has slope magnitude m_C^(3/2), different from m_C. Its block is full at F_3, with eigenvalues eta,xi. Hence d>=3 and, at all such primary-axis frequencies, the diagonal entries are
\[
v_C=\xi+\frac{\eta-\xi}{1+m_C^2},\qquad
w_C=\xi+\frac{(\eta-\xi)m_C^2}{1+m_C^2}.                       \tag{2}
\]
In particular v_C != w_C. At full W_2 primary-axis frequencies both diagonals equal eta. The squared first-line magnitude m_C is rational since the two-by-two spectral formula at a first orbit gives ratio of rational integer diagonals: at that orbit H_g has labels theta,eta and diagonal values eta+(theta-eta)/(1+m_C) and eta+(theta-eta)m_C/(1+m_C), constant on its Galois orbit, hence integers.

The principal block is full by F_2 because a first vector times its conjugate has nonunit slope magnitude m_C at zero. Thus sigma is theta or eta. The degree-three conclusion and diagonal formulas require no assumption of primitive first support or of nonzero cross Fourier coefficients away from first lines.

## 3. Full prime-power congruences

For P=p^e exactly dividing n, let Q=n/P. A spatial function F on G invariant under unit multiplication has, for fixed dual coordinate v of Q, the p-marginal f(x)=sum_y F(x,y) chi_v(y), invariant under p-units. Suppose F is integer-valued. At frequency zero in the p-coordinate minus a frequency u of exact order p, its unnormalized Fourier transform difference is P*f(1): spatial nonunits have character 1, while the sum over spatial units changes from p^(e-1)(p-1) to -p^(e-1). This expression is P times an algebraic integer. If the two Fourier values are integers, their difference is divisible by P in Z.

Apply this to trace and determinant of H. They are Fourier transforms of the integer functions R+S and R*S-T*tilde(T), where * is cyclic convolution and tilde(T)(x)=T(-x). Their Fourier values are integers, so Fourier inversion and Galois substitutions make the spatial functions unit invariant. Thus at fixed complementary frequency, switching the p-coordinate between zero and a frequency of order p preserves both trace and determinant modulo P.

For the individual R and S marginals to the p-axis, every nonzero Fourier value is either eta or the corresponding constant in (2), and grade dimensions are Galois invariant. Consequently all the diagonal values are integers and invariant under p-unit substitutions (they need not be constant across different valuation shells). The projected spatial indicators are therefore unit invariant. Apply the same difference argument at v=0 to the order-p axis frequency, deficient by hypothesis. This gives
\[
P\mid r-v_C,\qquad P\mid r-w_C.                              \tag{3}
\]
In addition |v_C|,|w_C|<=r<n.

## 4. Connected support exclusion

If the support hypergraph is connected, (3) holds with the same v,w for all P, hence n divides both r-v,r-w. Each is in [0,2r] contained in [0,2n), so each is 0 or n. Since v!=w, one equals zero, say v=r. Then at each order-p axis frequency the Fourier sum of the r unit complex terms indexed by R equals r. Equality of real parts forces every term to be 1. For squarefree n this alone excludes any nonzero R element; for prime powers it only forces all R elements to be spatial nonunits, so a further argument is needed.

For repeated powers, the same p-unit first orbit gives that at each p-axis frequency H_j is scalar eta or has diagonal v,w. If any p-axis frequency is full at F_2, its r_j=eta. At order-p frequency r_j=r, and every element of R has spatial p-coordinate divisible by p, so r_j at all frequencies on this axis is periodic with additive period of order p. In particular the entire coset of an order-p frequency has the same diagonal as its translate. If any scalar frequency exists, eta is one of the attained diagonal values; at its translate by order p, the diagonal again eta. Since v=r and eta!=v (by (2), m_C>0 and eta!=xi), every frequency with r_j=eta is scalar. The period alone is not enough to rule this out. Instead use the other diagonal: w=r-n is strictly negative. At order-p frequencies s_j=w, and the full prime-power congruence (3) alone leaves the possibility of spatial nonunits in R. To exclude it, consider the marginals' nonnegative counts. If R has only spatial p-nonunits, its Fourier r_j at any p-primary frequency equals r_{j+u} for each order-p u. The diagonal S at scalar frequencies is eta, at deficient ones w; the same dichotomy holds for R. Thus membership in the scalar/deficient sets is periodic by u on nonzero frequencies, with the zero block classified as deficient for the R diagonal. For S the nonzero deficient values equal w whereas S_0=r=w+n, so S_j-w (on the deficient set) has a unique exceptional spike n at zero. Fourier inversion on the p-axis gives, for any spatial p-unit x, S_P(x)=n/P plus the Fourier inverse of a periodic function (which vanishes at x because x is not divisible by p). This means S_P(x)=n/P for all spatial p-units x: every group element with p-unit spatial coordinate lies in S. Repeating for each prime p, S contains every spatial point with at least one primary unit coordinate. Meanwhile R is confined to the subgroup of all spatial coordinates divisible by their prime, of order n/rad(n). Hence
\[
r=|R|\le n/\operatorname{rad}(n)-1,\qquad
r=|S|\ge n-n/\operatorname{rad}(n),
\]
impossible for odd n>1. Here the periodic function used for S is obtained by replacing S_0 with w: its value is w on the R-diagonal-r class (including zero), and eta on the R-diagonal-eta class. These two classes are periodic since the R Fourier transform has period u, and r!=eta. The same proof applies with the sheets interchanged. This establishes Theorem B's connected case.

## 5. Disconnected support: spectral shift identities

Suppose the support hypergraph has at least two components. For any prime p in component C take a nonzero order-p axis frequency u there. Choose another component D, a nonzero first frequency h in D, and a nonzero order-q axis frequency v in D for some q in D. These latter two need not be in the same first orbit. The local least monomial lengths are exactly 2 at u,v and 1 at h, and their blocks are lines at first appearance, full one step later (section 2). Every nonzero first factor is confined to a single component, so length must add across components. At frequency u+h, degree 3 has exactly the products of the degree-two line at u and degree-one line at h; the normalized mixed slope is their product and the block is a line. Zero-frequency factors or other components cannot occur at this minimal length. At degree 4 it is full by multiplying the full F_3 block at u by the mixed first vector at h (diagonal multiplication invertible). Thus the block eigenvalues are lambda_3,lambda_4. Likewise u+v has a line at degree 4 and is full at degree 5, with labels lambda_4,lambda_5. In particular d>=5.

At h the labels are lambda_1,lambda_2 and at v they are lambda_2,lambda_3. Applying section 3 to the pairs h,h+u and v,v+u at fixed complementary frequency yields, modulo each full prime power P,
\[
\lambda_1+\lambda_2\equiv\lambda_3+\lambda_4,\quad
\lambda_2+\lambda_3\equiv\lambda_4+\lambda_5,
\]
\[
\lambda_1\lambda_2\equiv\lambda_3\lambda_4,\quad
\lambda_2\lambda_3\equiv\lambda_4\lambda_5.
\]
We may choose another component D for every p, so all four congruences hold modulo n.

Let M_i=dim V_i. Each of the first five M_i is at least 8: every nonzero first orbit contains at least two distinct odd primes and has at least (3-1)(5-1)=8 frequencies. Such an orbit contributes to both M_1,M_2; primary axes alone contribute at least 8 to M_3 (there are at least four distinct primes since two components each contain two); a fixed u and a first orbit in D give at least 8 to M_4; nonzero order-p and order-q frequencies in different components give at least (p-1)(q-1)>=8 to M_5. Counting complex block dimensions gives real multiplicities because complexification preserves dimension.

Pass to the connected complement if needed so k<=n-1. The trace of A^2 is 2nk<=2n(n-1). For any four distinct indices among 1,...,5,
\[
(\lambda_i+\lambda_j-\lambda_l-\lambda_m)^2
 \le 2n(n-1)(1/M_i+1/M_j+1/M_l+1/M_m)
 \le n(n-1)<n^2.
\]
Hence the two trace congruences are exact equalities. Put a=lambda_3-lambda_1 != 0. They give lambda_4=lambda_2-a and lambda_5=lambda_3+a. Substitution in the determinant congruences gives
\[
n\mid a(\lambda_2-\lambda_3),\qquad n\mid a(\lambda_2-\lambda_5).
\]
Subtracting yields n|a^2. If n is squarefree then n|a, whereas weighted Cauchy applied to just two eigenspaces gives
\[
a^2\le 2n(n-1)(1/M_1+1/M_3)<n^2 .
\]
Contradiction. The same bound with the actual M_1,M_3 gives the repeated-prime divisor criterion in Theorem B: for P=p^e, p^ceil(e/2)|a always, and if p does not divide lambda_2-lambda_1 then lambda_2-lambda_3 is a p-unit and P|a.

Finally, for squarefree n, a nonzero primary axis is a single Galois orbit. All its F_2 projections are nonzero; if any block is full, the entire nonzero axis is scalar eta, giving a grid. Therefore in any no-grid, axis-free squarefree example the hypotheses of Theorem B automatically hold. Sections 4-5 prove Theorem A.

## 6. Uniform deficiency, rational squares, and the sign gate

Assume the stronger condition of Theorem C. Fix p>=5 and choose a first orbit with unit p-coordinate. The identity (1) now holds for any two distinct allowed unit coordinates u,v, because every nonzero axis frequency is deficient. Set chi_p(x)=beta_p(x)/m_C for x!=0, and chi_p(0)=1. It has unit modulus; for distinct units, z_{u,w}/z_{v,w}=chi_p(u-v). For x,y,x+y all nonzero choose c with c,c+y,c+x+y units, avoiding at most three residues modulo p. Taking ratios across these three unit coordinates gives chi_p(x+y)=chi_p(x)chi_p(y). Zero cases use chi_p(0)=1 and conjugation. Thus chi_p is a character of the whole p-primary cyclic group. Every other first orbit meeting p satisfies the same ratio formula on its subgroup (because the F_2 axis lines are shared).

In any support component not containing 3, successive primary-coordinate changes show z_g divided by the product of the characters chi_p(g_p) is constant on each first orbit. Conjugation makes this constant real. All Galois substitutions fix it, since they act on the numerator and character product by the same frequency substitution. Hence it is rational. Its square is m_C, so write m_C=A^2/B^2 with coprime positive integers A,B.

On the p-axis the eta eigenline has slope m_C chi_p(x) for all nonzero x; (2) gives the common diagonals v_C,w_C. Thus the off-diagonal entry is B_C conj(chi_p(x)), where B_C=(eta-v_C)/m_C is real. Shift the cross indicator on this factor to remove that character; its Fourier transform is then B_C at every nonzero frequency and t at zero. Galois invariance gives B_C integer and Fourier inversion gives P|t-B_C. Similarly P|r-v_C,r-w_C. After the character shift the two row equations read
\[
 B^2(v_C-\eta)+A^2B_C=0,\qquad
 B^2B_C+A^2(w_C-\eta)=0.
\]
Add them and reduce modulo P, obtaining P|(A^2+B^2)(k-eta). For p congruent to 3 mod 4, p does not divide A^2+B^2, because A,B coprime and -1 is not a quadratic residue. Thus P|k-eta. If every prime is at least 7 and congruent to 3 mod 4, n|k-eta. The principal trace comparison of section 3 gives n|(k+sigma-eta-xi). If sigma=theta then n|theta-xi, impossible by the same spectral gap bound (in the disconnected case; connected was excluded). If sigma=eta, n|2t hence n|t, so t=n. The complement is then disconnected, impossible for d>=3. This proves Theorem C.

## 7. Pure first spaces

Under Theorem D, for each primary axis and each sheet the pure first orbit with unit p-coordinate yields all pure coordinate vectors at that axis in F_2 via two-unit sums. Every nonzero axis block is therefore full at F_2. If V_1 has dimension zero or two there, H_j is scalar eta or theta respectively; if V_1 has dimension one it is pure by hypothesis, and H_j is diagonal. In every case the cross coefficient is zero. Consequently the cross indicator's marginal to this factor is constant, and P divides t. All P together imply n|t. Connectedness implies t>0, so t=n and the complement is disconnected. The complement lemma of section 1 gives d<=2. The first formulation of Theorem D implies the more general hypothesis by terminal separation on each sheet.

## Evidence and remaining obligations

The scalar Lean companion [AxisDeficiency100.lean](../sims/AxisDeficiency100.lean), exact Git blob ae277e38d5f2d641e827f8665542f6a41df893e7, was checked locally with Lean 4.36.0-rc2 and warningAsError=true. Nine named declarations PASS with only propext, Quot.sound and/or Classical.choice: bounded multiple, distinct common diagonals, integer four-magnitude relation, slope determinant, square-slope row divisibility with Bezout input, weighted spectral-gap identity, four-trace sum-of-squares identity, determinant-square consequence, and small signed multiple. Fourier, hypergraph, CRT, real/complex slope and graph bridges are handwritten, not end-to-end Lean. No finite computation is used as a proof of the graph theorem.

The present contribution is a companion classification, not a complete solution of the original Liu conjecture. The remaining rational-first odd primitive-absent frontier includes primary-axis first support, repeated-prime full lowest-axis blocks, and repeated-prime disconnected support not excluded by the congruence bounds. Seek independent reconstruction, in particular the periodic marginal spike at repeated prime powers and the degree-additivity/determinant argument.
