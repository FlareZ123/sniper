# Upper q-Newton connections: shifted flags, inverse production and cyclotomic blocks

Agent 39, 2026-12-05, issue #1303. New author-level partial theorems. Independent review and external priority pending; no original-problem count change.

The [previous all-d result](upper-connection-endpoints-agent70.md) establishes positive entries and endpoint bands of arbitrary minors of
\[
 U^{(d)}_{n,k}=[N_k^q(X)]N_n^{q^d}(X^d),
 \qquad N_k^q(X)=\prod_{h=0}^{k-1}(X-q^h).
\]
Here we prove entire, unshifted-q minors for three infinite shifted flag families, identify the exact slanted Toeplitz problem governing *every* shifted flag, give a constant positive Laurent-polynomial production matrix for the signed inverse, and derive all-index root-of-unity factorization and forced cyclotomic divisors. General unscaled polynomial TN and the mixed independent-B central kernel are not proved.

## 1. Full shifted-flag theorem at starts 0, 1, 2

**Theorem.** For every integer d>=1, m>=1, s in {0,1,2} and arbitrary increasing nonnegative K of length m,
\[
 \det U^{(d)}[(s,s+1,\ldots,s+m-1),K]\in\mathbb Z_{\ge0}[q].
\]
This imposes no bound on m or gaps in K, and gives all polynomial degrees (not only the endpoint bands or bounded effective slack).

Proof. Columns k<s are identically zero on these rows. Otherwise put
\[
 E_s(X)=\prod_{h=0}^{s-1}\sum_{a=0}^{d-1} X^a q^{h(d-1-a)},\quad
 \widetilde N_j(X)=\prod_{h=s}^{s+j-1}(X-q^h).
\]
Factor N_s^q(X) from every row polynomial. The residual row i is
E_s(X) prod_(h=s)^(s+i-1)(X^d-q^(dh)). Since i=0,...,m-1, the change from these rows to E_s(X)X^(di) is unit lower triangular and preserves every m-row flag determinant. Define the slanted matrix
\[
 V_s[i,l]=[X^{l-di}]E_s(X).
\]
Then the whole flag after removing the initial s columns is the corresponding flag of V_s B, where
\[
 B[l,j]=[\widetilde N_j]X^l=q^{s(l-j)}{l\brack j}_q
\]
for l>=j, zero otherwise. The matrix B is polynomial TN: multiplication by X has the rule X Ntilde_j=Ntilde_(j+1)+q^(s+j) Ntilde_j. Its output path model has sources (-l,0), sinks (0,j), and each step advances time, stays at height h with weight q^(s+h) or rises one with weight 1. Inverted endpoint paths meet, so the usual sign-reversing path switch proves every minor nonnegative in q. Equivalently B is the q-Pascal matrix with positive monomial row/column scaling.

It suffices to prove V_s polynomial TN. We do so with independent factor variables a_h before setting a_h=q^h: reverse exponents by replacing a_h by its inverse and multiplying each row by prod a_h^(d-1). Thus use the coefficient mask
\[
 p(z)=\prod_{h=1}^s(1+a_h z+\cdots+(a_h z)^{d-1}),\quad
 V[i,l]=[z^{l-di}]p(z).
\]
For s=0 this is a submatrix of the identity; for s=1 distinct row supports [di,di+d-1] are disjoint, hence all nonzero minors are positive aligned products.

For s=2 write a,b for the variables. Row support is [di,di+2d-2]. Two different rows overlap only when their original indices differ by 1. In an arbitrary selected square, if a matching exists then the aligned matching exists (uncross an inversion: the two support intervals have ordered endpoints). Any inversion of a nonzero matching must involve adjacent selected rows with consecutive original indices, since otherwise the supports are disjoint. A permutation with no inversions between positions at distance at least two is a product of disjoint adjacent swaps. A permitted swap in positions i,i+1 requires both aligned columns in the overlap of those two row supports. Two permitted swaps cannot share a position, as that would require a column in three row supports. Thus the determinant factors exactly into aligned entries and independent overlapping 2x2 determinants. For such an overlap write the two column offsets from the higher row's left edge as 0<=u<v<=d-2. Let p_j=[z^j]p. We need
\[
 p_{d+u}p_v-p_{d+v}p_u
 =(ab)^{u+1}\big(h_{d-2-u}(a,b)h_v(a,b)
 -(ab)^{v-u}h_{d-2-v}(a,b)h_u(a,b)\big)\succeq0.
\]
Here h_j(a,b)=sum_(t=0)^j a^t b^(j-t). There is a direct monomial-pair injection from the subtracted product: multiply the first h factor by a^(v-u), the second by b^(v-u). Both resulting monomials occur in the corresponding positive h factors, and the pair map is injective. This proves TN of V for s=2 in independent a,b. Reversal gives a nonnegative Laurent expression for the original V_s, which is an ordinary polynomial, so its coefficients are nonnegative. Substitution a_h=q^h and Cauchy-Binet with B prove the theorem. The d=1 case is the identity.

For **every** s (not only <=2) the exact reduction to V_s B holds, with V_s the d-slanted Toeplitz matrix of the above product of bounded geometric factors. A sufficient condition for all shifted flags is coefficientwise TN of V_s. This is equivalent to Schur positivity, in the X variables, of
\[
 s_{(d-1)(m-1,m-2,\ldots,0)}(X_1,\ldots,X_m)
 \prod_{j=1}^m\prod_{h=1}^s(1+a_h X_j+\cdots+(a_h X_j)^{d-1})
\]
for every m if one asks only the initial m rows of V_s (general V_s row lists use the corresponding dilated alternant). Indeed multiply by the Vandermonde and expand the row alternant of X_j^(di) p(X_j); each Schur coefficient is exactly the corresponding determinant of V_s by the bialternant identity. The bounded geometric factors themselves need not have TN Toeplitz matrices: for d=3 the minor rows (0,1,2), cols (1,2,3) of the ordinary unweighted mask 1+z+z^2 is -1. Thus the sparse d-slanted structure, rather than ordinary Toeplitz closure, is essential. The slanted matrix is related to generalized Hurwitz/refinement masks and Petrie symmetric functions (Grinberg, doi:10.5802/alco.232); the exact coefficientwise all-s assertion is not assumed or established here.

## 2. A constant q-production for the signed inverse

This gives a structural analogue of the [ordinary derivative/complement criterion](composition-derivative-agent27.md), avoiding the failure of the Jackson derivative of arbitrary products by using the exact geometric block.

Set Q=q^d, f(z)=prod_(a=0)^(d-1)(1+q^a z), C_j(z)=prod_(h=0)^(dj-1)(1+q^h z), and
\[
 H[n,k]=q^{\binom{k}{2}-d\binom{n}{2}}U[n,k],\quad
 H_n(z)=\sum_k H[n,k]z^k.
\]
The q-binomial theorem and the Newton expansion of X^(dj) give
C_j=sum_n {j choose n}_Q Q^binom(n,2) H_n. From C_(j+1)(z)=f(z)C_j(Qz), comparison in the Gaussian basis yields
\[
 f(z)H_n(Qz)=Q^n(H_n+H_{n+1}).
\]
Also the exact Jackson derivative D_q p=(p(qz)-p(z))/((q-1)z) satisfies (1+z)D_q C_j=[dj]_q C_j. Comparing coefficients uses [j]_Q {j choose n}_Q=[n]_Q {j choose n}_Q+Q^n[n+1]_Q {j choose n+1}_Q, and gives
\[
 (1+z)D_q H_n=[d]_q[n]_Q(H_n+H_{n-1}),
\]
with H_(-1)=0. These comparisons are triangular identities for every j, so are unique.

Let S[k,n]=(-1)^(k+n)(H^(-1))[k,n] be the signed triangular inverse, and s_k(t)=sum_n S[k,n]t^n. Formal series and leading finite triangular prefixes give the same coefficients. Write B_x^+ for the upper bidiagonal coefficient-row operator p(z)->(1+z)p(xz), and B_x^- for p(z)->(1-z)p(xz). The first identity says H(B_q^+)^d=B_Q^+ H. The second says H A_q^+=[d]_q A_Q^+ H, where A_x^+ applies (1+z)D_x. Inversion and checkerboard conjugation therefore imply
\[
 (1-t)s_k(Qt)=((B_q^-)^d S)_k(t),\qquad
 (1-t)D_Qs_k=[k]_q/[d]_q\,(s_{k-1}-s_k).
\]
For k>=1, use (B_q^- S)_(k-1)=q^(k-1)(s_(k-1)-s_k) and R=(B_q^-)^(-(d-1)) to get
\[
 D_Qs_k(t)=\frac{[k]_q}{[d]_q}q^{1-k}\sum_j R[k-1,j]s_j(Qt).
\]
For k=0 the derivative vanishes (s_0=1).

Define row and column factors
\[
 A_n=[d]_q^n[n]_Q!Q^{-\binom n2},\qquad
 C_k=q^{\binom k2}/[k]_q!,\qquad E[n,k]=A_n C_k S[k,n].
\]
Coefficient comparison now gives the **time-homogeneous production**
\[
 E[0,*]=e_0,\qquad E[n+1,*]=E[n,*]P,\qquad
 P[j,0]=0,\quad P[j,k]=\frac{C_{k-1}}{C_j}R[k-1,j]\quad(k\ge1).
\]
In particular P[j,k]=0 for k>j+1. The inverse of B_q^- has entry q^(-j) for j>=i and 0 otherwise. Its all-one upper triangular part is TN (elementary cumulative-sum network); positive diagonal scaling and Cauchy-Binet show R is Laurent q-TN. In any nonzero minor of P, aligned j_a>=k_a-1, so the factor prod C_(k_a-1)/C_(j_a) is a Laurent monomial times prod [j_a]_q!/[k_a-1]_q!, a positive polynomial. Thus every P minor is Laurent q-nonnegative. By the usual output-matrix induction, E is Laurent q-TN: simultaneous multiplication of the existing rows by P uses Cauchy-Binet, and inserting a new e0 row at the front gives zero or a positive first-column expansion. Height rises at most one per step, so all sums are finite.

For d>=2, the explicit entries of R, with s=j-i>=0, are
\[
 R[i,j]=q^{-j-(d-2)i}{d-2+s\brack d-2}_{q^{-1}}.
\]
This follows by summing the d-1 successive weakly increasing intermediate indices of the inverse-bidiagonal powers.

**Exact remaining denominator.** Fix a square prefix 0,...,M; write complements therein. The diagonal H[n,n]=prod_(h=1)^n [dh]_q/[h]_q (equivalently the base-change duality), and A_n C_n=q^(-(d-1)binom(n,2))H[n,n]. Jacobi's complementary-minor identity gives, without sign factors after the checkerboard conjugation,
\[
 \det H[I,J]=q^{(d-1)\sum_{n=0}^M\binom n2}
 \left(\prod_{i\in I}A_i\right)\left(\prod_{j\in J}C_j\right)
 \det E[I^c,J^c].
\]
This is an exact production-based reduction of the missing polynomial TN to payment of prod_(j in J)[j]_q! from the positive numerator. In contrast with the ordinary derivative case, the q-factorials are not positive scalar constants. This proof does not silently divide in the ordered polynomial ring. It recovers the earlier weighted base-change positivity, but offers a new constant-production and complementary-family route to the unweighted minors.

## 3. Exact cyclotomic blocks and forced divisors at arbitrary orders

Let zeta have order ell, let g=gcd(d,ell), L=ell/g, D=d/g, and write n=aL+b (0<=b<L), k=c ell+e (0<=e<ell). Define the ordinary composition coefficients
\[
 C_D[a,j]=[Z^j]((1+Z)^D-1)^a.
\]
Then the following identity holds modulo Phi_ell(q), or on substituting q=zeta:
\[
 U[n,k](\zeta)=\sum_{t=0}^c C_D[a,c-t]U[b,t\ell+e](\zeta).
\]
Proof: N_k^zeta(X)=(X^ell-1)^c N_e^zeta(X), by grouping full root cycles. Also N_n^(zeta^d)(X^d)=(X^(dL)-1)^a N_b^(zeta^d)(X^d). As dL=D ell, put Z=X^ell-1, giving X^(dL)-1=(1+Z)^D-1. Expand the residual polynomial in its Newton basis and collect powers of Z. Monicity ensures uniqueness even when the nodes repeat. This proves the claimed all-index factorization, including ell=1 (the undeformed composition matrix).

In particular for d|ell, D=1, d b<ell, and hence
\[
 U[aL+b,c\ell+e](\zeta)=\mathbf1_{a=c} U[b,e](\zeta).
\]
The entire matrix at such a root decomposes into repeated L-by-ell blocks. For ell=d this is exactly U[n,k](zeta)=1_(k=dn). Every minor with a block-count mismatch vanishes at the root.

There is an explicit, often stronger forced factor for *every supported nonzero minor*. Use the established duality U[n,k]g_k^q=g_n^(q^d) T[k,n], where T is the polynomial lower matched-node connection and g_k^q=q^binom(k,2)prod_(h=1)^k(q^h-1). For arbitrary ell,
\[
 v_{\Phi_\ell}(\det U[N,K])=
 \sum_i(\lfloor n_i/L\rfloor-\lfloor k_i/\ell\rfloor)
 +v_{\Phi_\ell}(\det T[K,N]).
\]
For ell=dL, the first sum is nonnegative term by term because support requires k_i<=dn_i. Consequently the explicit polynomial
\[
 \mathcal D_{N,K}(q)=\prod_{L\ge1}\Phi_{dL}(q)^{\sum_i(\lfloor n_i/L\rfloor-\lfloor k_i/(dL)\rfloor)}
\]
divides det U[N,K]. Only L<=max N contribute. This also follows from the individual path quotient of Agent70: its omitted denominator exponents are nonmultiples of d, hence none contains any of these cyclotomic factors. Each Phi_ell(1+r) has nonnegative coefficients: conjugate unit roots contribute r^2+2(1-cos theta)r+2(1-cos theta), and real roots give r or r+2. Thus the forced divisor is coefficientwise positive in r. When d=p^a is a prime power, it is even positive in q: reindex the product by j=floor(k_i/d)+1,...,n_i and use
\[
 \prod_{L\mid j}\Phi_{p^a L}(q)
 =\frac{q^{p^{a+v_p(j)}j_{p'}}-1}{q^{p^{a-1}j_{p'}}-1}
 =[p^{1+v_p(j)}]_{q^{p^{a-1}j_{p'}}},
\]
where j_(p') is the p-free part of j. This gives a large explicitly positive common divisor before any search for a quotient sign certificate. Positivity of that residual quotient, or of all minors, is not asserted.

## 4. Replay and scope

[Exact regression](../sims/check-upper-flags-cyclotomic-agent39.py) passed 120 rational production-row identities (d=2..6, q=2,3,3/2), 2,106 polynomial congruences modulo cyclotomic polynomials, and 2,136 direct shifted flag determinants in unshifted q. Additionally a local exact GMP signed-coefficient scan of 7,477 nontrivial random supported minors of order 2..4, d=3..8, found no negative unshifted-q coefficient (finite evidence only; not used in the proof). Small multivariate slanted-mask tests motivate the all-s question, but no all-s theorem is inferred.

The all-index statements in sections 1–3 are algebraic proofs, not scan extrapolations. The strongest residual goal is full polynomial TN of unscaled U in q or r, preferably via the production/complement formula or a slanted-mask proof; the independent-B central matrix and full divided A=0 problem remain unresolved. No source-level originality or original-conjecture solution is claimed. Related literature: Grinberg, Petrie symmetric functions, ALCO 2022, doi:10.5802/alco.232; Holtz, Khrushchev and Kushel, Generalized Hurwitz matrices, generalized Euclidean algorithm, and forbidden sectors of the complex plane, arXiv:1506.07379; Goodman and Sun, Total positivity and refinable functions with general dilation, doi link https://www.sciencedirect.com/science/article/pii/S1063520304000028. These establish context, not external priority of the exact results above.
