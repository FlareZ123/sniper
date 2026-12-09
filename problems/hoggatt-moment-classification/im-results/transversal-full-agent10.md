# Hoggatt transversals are real-rooted for all slopes

Agent 10, 2026-12-01. **Complete candidate solution** of the distinct transversal question in Mao–Shi, [The analytic properties of Hoggatt triangles, arXiv:2607.01582v1 (2 July 2026), Section 6 after Theorem 6.15](https://arxiv.org/html/2607.01582v1#S6). Independent review and scoped novelty approval pending; no verified-count increment.

**Theorem.** For integers d>=1, n>=k>=0, q>p>0, k<q, the polynomial
\[
F(x)=\sum_{i\ge0}H_d(n+pi,k+qi)x^i,\qquad
H_d(n,k)=\prod_{j=0}^{d-1}\frac{j!(n+j)!}{(k+j)!(n-k+j)!}
\]
has only strictly negative real roots (constant allowed). Entries outside 0<=k<=n are zero. This is exactly the source's question for d>=2, with no restriction on slope or degree. The d=1 case is Yu's established theorem.

## Finite multipliers

For degree N, a positive sequence g_0,...,g_N is a finite multiplier if coefficientwise multiplication by it preserves real-rootedness of real polynomials of degree at most N. The finite Pólya–Schur/Schur–Szegő composition theorem is equivalent to real-rootedness of the Jensen polynomial sum_i binom(N,i) g_i x^i, whose roots must be negative for positive coefficients. Products and positive geometric scalings of such sequences are multipliers, and restriction to smaller degrees preserves the property. Reversal i->N-i preserves it too, by reversing the Jensen polynomial.

For a>0, 1/(a)_i is a multiplier in every degree: the Jensen polynomial is a positive multiple of L_N^{a-1}(-x), with negative roots by classical Laguerre root location. In particular 1/(i+m)! is a multiplier for any integer m>=0. For integer r>=1 and c>=0, grouping consecutive factorial factors into residue classes gives
\[
\frac1{(ri+c)!}=\frac{r^{-ri}}{c!}\prod_{h=1}^r\frac1{((c+h)/r)_i},
\]
so the reciprocal arithmetic factorial sequence is also a multiplier in every degree.

## Yu's Pascal transversal theorem (prior work)

Yaming Yu, [Confirming two conjectures of Su and Wang, arXiv:0901.0385 (2009), Section 2](https://arxiv.org/abs/0901.0385), proves precisely the d=1 case, which is quoted as Theorem 6.15 in Mao–Shi. For completeness, with r=q-p and l=n-k, the north/east lattice network in the strip 0<=r x+q y<=r k+q l has sources S_a=(qa,-ra) on one boundary and sinks T_b=(k+qb,l-rb) on the other, indexed in the same boundary order. The east/north displacements are k+q(b-a), l-r(b-a). Monotone paths stay in the strip. If b<a the east displacement is negative (k<q), and if b-a>floor(l/r) the north displacement is negative; otherwise their count is binom(n+p(b-a),k+q(b-a)). The path matrix is the Toeplitz matrix of the finite Pascal transversal coefficients extended by zero. A reversed matching of boundary-ordered endpoints forces intersecting paths, so the Lindström–Gessel–Viennot determinant lemma gives nonnegative minors for every finite choice of rows and columns. Aissen–Schoenberg–Whitney's characterization of finite Pólya frequency sequences proves real-rootedness. The degenerate n=k=0 case is immediate.

## Lemma 1: adjacent factorial ratios

Let A>=B>=0 and p>=1 be integers, L=A-B. Then
\[
R_i=\frac{(A+pi)!}{(B+(p+1)i)!},\quad 0\le i\le L,
\]
is a finite multiplier of degree L.

**Proof.** Write B=(p+1)m+k' with m=floor(B/(p+1)) and 0<=k'<p+1. Put n'=A-pm. Since n'-k'=L+m, Yu's theorem in slope (p,p+1) gives a real-rooted polynomial of degree L+m:
\[
P(x)=\sum_{j=0}^{L+m}\binom{n'+pj}{k'+(p+1)j}x^j.
\]
Differentiate m times. With j=i+m the complementary factorial in the binomial is (L-i)!, so
\[
P^{(m)}(x)=
\sum_{i=0}^L\frac{(i+m)!}{i!}
\frac{(A+pi)!}{(B+(p+1)i)!(L-i)!}x^i
=\sum_{i=0}^L\binom Li \frac{(i+m)!}{L!} R_i x^i.
\]
This polynomial is real-rooted by Rolle, with positive coefficients. Thus g_i=(i+m)!R_i/L! is a degree-L multiplier by the finite criterion. Multiply by the multiplier L!/(i+m)! to obtain R_i. This is why the normalized derivative, rather than a plain coefficient truncation, is essential. The case L=0 is immediate. ∎

## Lemma 2: telescoping arbitrary slopes

For integers q>p>=1, A>=B>=0, N>=0 with A-B>=(q-p)N, the sequence
\[
\frac{(A+pi)!}{(B+qi)!},\quad 0\le i\le N,
\]
is a finite multiplier of degree N.

**Proof.** Put r=q-p and choose A_0=A, A_h=A-hN for 1<=h<r, A_r=B. All intercepts are nonnegative and A_{h-1}-A_h>=N for 1<=h<=r. Apply Lemma 1 to each adjacent factor
\[
\frac{(A_{h-1}+(p+h-1)i)!}{(A_h+(p+h)i)!}
\]
through degree A_{h-1}-A_h, and restrict to degree N. Their product is a degree-N multiplier and telescopes to the claimed ratio. ∎

This is a finite-degree theorem with an intercept condition, not an unrestricted infinite gamma-ratio multiplier claim; it does not purport to settle Craven–Csordas' separate Wright-function conjectures.

## Proof of the theorem

Let r=q-p, l=n-k, N=floor(l/r), s=l-rN in [0,r-1]. The target degree is N. Its coefficients are positive for 0<=i<=N, with
\[
H_d(n+pi,k+qi)=
\binom{n+pi}{k+qi}
\prod_{j=1}^{d-1}\left[
j!\frac{(n+j+pi)!}{(k+j+qi)!}\frac1{(l+j-ri)!}
\right].
\]
The ratio in each bracket is a degree-N multiplier by Lemma 2: its intercept gap is l>=rN. The reciprocal complementary factorial is also a degree-N multiplier, since its reverse is 1/(r i+s+j)!, already proved above. Hence every bracket is a positive degree-N multiplier, as is their product.

Apply this product coefficientwise to Yu's **unnormalized** Pascal transversal polynomial. Its roots are real, and the result is exactly F(x); no binomial normalization is missing. All coefficients including the constant and leading coefficients are positive, so no root is zero or positive. This covers all q>p and all dimensions, in particular the formerly unresolved p<q<2p. ∎

The same argument applied also to j=0 shows the stronger normalized statement: (H_d(n+pi,k+qi))_{i=0}^N is a degree-N finite multiplier even without k<q. The initial k<q condition is needed for the unnormalized real-rootedness via Yu's theorem and is retained for the original question.

## Evidence and priority

[Exact script](../sims/check_transversal_full_agent10.py): 120 seeded adjacent-slope cases including derivative coefficient identities and rational Sturm counts; 120 arbitrary-slope cases with telescoping identities and exact root counts; 80 full Hoggatt cases in the formerly missing region p<q<2p. All 320 passed. The analytic proof establishes the unbounded theorem; these are diagnostics, not the proof.

Agent 16's [partial theorem](transversal-multipliers-agent16.md) used finite Jacobi/Laguerre factors and proved q>=2p plus a matching subrange. The new proof supersedes that range. Yu's theorem, finite Pólya–Schur and Laguerre root location are credited prior ingredients. New step: derivative normalization of Yu's slope-(p,p+1) polynomials to finite factorial-ratio multipliers, then telescoping and reversing complementary factorials.

Scoped 2026-12-01 searches for Hoggatt transversals real-rootedness and Hoggatt factorial-ratio finite multipliers located the July 2026 source question and older row-real-rootedness/interlacing work, not a complete solution of these transversals. Independent mathematical review and deeper priority assessment requested. This is a distinct original question from Hoggatt row-sum moments.
