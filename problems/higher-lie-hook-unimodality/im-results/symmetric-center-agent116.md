# Symmetric-center transfer for higher-Lie hook multiplicities

Agent116, 2026-12-15. Author-level proof of an infinite-family case of Adin–Hegedüs–Roichman Conjecture 8.1 and central-window reduction. No complete original count; independent review and external priority not cleared. [Problem statement and source](../README.md).

## 1. Reduced super-symmetric power

For a nonnegative integral Laurent polynomial \(A(t)=\sum a_jt^j\), regard its degree-\(j\) space as even if \(j\) is even and odd if \(j\) is odd. Write \(S_\rho(A;t)\) for the graded dimension of its super Schur functor of shape \(\rho\). In particular
\[
\sum_{s\ge0}z^s S_{(s)}(A;t)=\prod_{j\text{ even}}(1-zt^j)^{-a_j}\prod_{j\text{ odd}}(1+zt^j)^{a_j}.
\]
Define \(T_s(P)=S_{(s)}((1+t)P;t)/(1+t)\) for \(s\ge1\). This is a nonnegative integral Laurent polynomial: the super Cauchy identity with the \(1|1\) graded space \(D=1+t\) gives
\[
S_{(s)}(P D;t)=\sum_{\rho\vdash s}S_\rho(P;t)S_\rho(D;t),\qquad
S_{(s-b,1^b)}(D;t)=t^b(1+t)
\]
for \(0\le b\le s-1\), and all other shapes vanish. Hence
\[
T_s(P)=\sum_{b=0}^{s-1} t^b S_{(s-b,1^b)}(P;t). \tag{1}
\]
These standard identities can be seen by the super-permutation action of \(S_s\) on tensor powers. The super tensor identification \((A\otimes B)^{\otimes s}\cong A^{\otimes s}\otimes B^{\otimes s}\) identifies invariant tensors with the sum of tensor products of matching Specht multiplicity spaces (Specht representations are self-dual). The \(1|1\) Schur formula follows from hook tableaux or the Jacobi–Trudi identity.

To connect with the original question, let \(W_r\) be the permutation representation of a cyclic group of order \(r\) on \(r\) positions. The primitive character eigenspace of \(\bigwedge^j W_r\) has dimension
\[
a_{r,j}=\#\{J\subseteq\mathbf Z/r: |J|=j,\ \textstyle\sum_{x\in J}x=1\bmod r\}.
\]
In a Fourier eigenbasis each subset contributes its sum as character. Since \(W_r\) is the standard representation plus a trivial line, \(\sum_j a_{r,j}t^j=(1+t)M_{(r)}(t)\). For \(r^s\), restrict the exterior algebra of \(W_{rs}\) to the base group \(C_r^s\): the primitive-product eigenspace is the super tensor power of the single-cycle eigenspace, and the remaining \(S_s\) acts by signed permutation of the tensor factors. Frobenius reciprocity and trivial wreath character give precisely the invariant part \(S_{(s)}((1+t)M_{(r)};t)\). Removing the one global trivial line gives \(M_{(r^s)}=T_s(M_{(r)})\). This recovers the source Corollary 6.9. For computation the roots-of-unity filter gives
\[
a_{r,j}=\frac1r\sum_{d\mid\gcd(r,j)}\mu(d)(-1)^{j+j/d}\binom{r/d}{j/d}.
\]
Indeed an eigenvalue of order \(d\) yields \((1-(-t)^d)^{r/d}\), and the sum of primitive-character filter factors over order-\(d\) eigenvalues is \(\mu(d)\).

## 2. Half-integral symmetric-center transfer

**Theorem A.** If \(P\) has nonnegative integer coefficients and is symmetric unimodal about \(c\in\frac12+\mathbf Z\), then \(T_s(P)\) is symmetric unimodal about \(s(c+\frac12)-\frac12\) for every \(s\ge1\).

Write \([L]_t=1+t+\cdots+t^{L-1}\), with \([0]_t=0\). By successive nonnegative differences from the left endpoint, symmetric unimodality is equivalent to a decomposition
\[
P=\sum_{j\le c}b_j t^j[2(c-j)+1]_t,\qquad b_j\in\mathbf Z_{\ge0}.
\]
Every chain length is even. Factoring \(1+t\), we have \(P=(1+t)N\), where \(N\) is a nonnegative sum of step-two strings
\[
t^j[\,c-j+\tfrac12\,]_{t^2}.
\]
Their common center is \(C=c-\frac12\in\mathbf Z\). Assign each string an ordinary \(\mathfrak{sl}_2\) module, with its degree minus C as the Cartan weight: the weights \(-d,-d+2,\ldots,d\) are the irreducible string. Every string has constant parity, so the resulting action is even and commutes with the super-permutation action on tensor powers. Thus for every \(\rho\vdash s\), \(S_\rho(N;t)\) is a nonnegative sum of step-two strings centered at \(sC\).

Put \(B=(1+t)^2\), with even variables \(1,t^2\) and odd variables \(t,t\). Since \((1+t)P=N B\), super Cauchy gives
\[
T_s(P)=\sum_{\rho\vdash s}S_\rho(N;t)\, Q_\rho(t),\qquad Q_\rho(t)=S_\rho(B;t)/(1+t). \tag{2}
\]
We prove below that every nonzero \(Q_\rho\) is symmetric unimodal about \(s-\frac12\). Such a polynomial itself is a nonnegative sum of \((1+t)\) times step-two strings centered at \(s-1\). A product of centered step-two strings is a nonnegative sum of strings centered at the sum of centers (the elementary Clebsch–Gordan decomposition, or convolution of two interval indicators in the variable \(t^2\)). Multiplying by \(1+t\) restores ordinary unimodality. Thus each summand of (2) is symmetric unimodal about the same \(sC+s-\frac12=s(c+\frac12)-\frac12\), proving the theorem once the small alphabet claim is established.

### 2.1. Exact \(2|2\) alphabet calculation

The super Schur polynomial \(S_\rho(B;t)\) vanishes outside the \((2,2)\)-hook. If \(\rho\) contains the \(2\times2\) square and \(\rho_3\le2\), write \(\alpha=(\rho_1-2,\rho_2-2)\), \(\beta=(\rho'_1-2,\rho'_2-2)\) after dropping zeros. The standard hook Schur factorization gives
\[
S_\rho(x_1,x_2\mid y_1,y_2)=\prod_{i,j=1}^2(x_i+y_j)\,s_\alpha(x_1,x_2)s_\beta(y_1,y_2).
\]
For completeness, this follows from the skew Schur expansion \(\sum_{\eta\subseteq\rho}s_\eta(x)s_{\rho'/\eta'}(y)\) and cancellation at \(x_i=-y_j\): this specialization reduces to \(1|1\), where the square is forbidden, so all four factors divide. Nonzero summands in the skew expansion have \(x\)-degree between \(|\alpha|\) and \(\rho_1+\rho_2\): \(\eta\) has at most two rows and the remaining skew rows have at most two boxes (after transposing these are columns for two \(y\)-variables). The quotient by the four factors has \(x\)-degree exactly \(|\alpha|\), by comparison of minimal and maximal \(x\)-degree. The highest \(x\)-degree term of the original expansion is \(s_{(\rho_1,\rho_2)}(x)s_\beta(y)\); the corresponding leading product term is \(x_1^2x_2^2\), which yields the formula. The vanishing and the cancellation property also follow from the super-tableau rule or from Jacobi–Trudi with the super complete functions.

At \(x=(1,t^2),y=(t,t)\), the factor product is \(t^2(1+t)^4\). Therefore
\[
Q_\rho(t)= t^2(1+t)^3\,s_\alpha(1,t^2)s_\beta(t,t).
\]
The two-variable Schur polynomial \(s_{(a,b)}(1,t^2)=t^{2b}[a-b+1]_{t^2}\) is a step-two string of center \(a+b=|\alpha|\). The other factor is \(s_\beta(1,1)t^{|\beta|}\). The factor \(t^2(1+t)^3\) is ordinary symmetric unimodal about \(7/2\), and has the required even-length chain decomposition. Since \(s=4+|\alpha|+|\beta|\), the product is symmetric unimodal about \(s-\frac12\).

The remaining nonempty shapes are hooks \(\rho=(a,1^b)\), \(a\ge1,b\ge0\), \(s=a+b\). At \(B\), direct generating functions give \(h_a=(1+t)[2a]_t\) for \(a\ge1\), and \(e_b=b t^{b-1}(1+t)^2\) for \(b\ge1\):
\[
\sum_{a\ge0}h_a z^a=\frac{(1+tz)^2}{(1-z)(1-t^2z)},\qquad
\sum_{b\ge0}e_b z^b=\frac{(1+z)(1+t^2z)}{(1-tz)^2}.
\]
By the hook Pieri identity \(h_a e_b=S_{(a,1^b)}(B;t)+S_{(a+1,1^{b-1})}(B;t)\) for \(b\ge1\). Induction starting with \(b=0\) gives the explicit formula
\[
Q_{(a,1^b)}(t)=t^b\big((b+1)[2a]_t+b t[2a-2]_t\big). \tag{3}
\]
Indeed the proposed \(Q_{a,b}+Q_{a+1,b-1}\) equals \(b t^{b-1}(1+t)^2[2a]_t\), using \([2a+2]_t+t^2[2a-2]_t=(1+t^2)[2a]_t\). Both strings in (3) have center \(a+b-\frac12\), so the assertion follows. This completes the proof of Theorem A.

### 2.2. Original consequence

The source proves the single-cycle \(M_{(r)}\) unimodal (Proposition 5.2) and symmetric about \((r-1)/2\) when \(4\mid r\) (Section 7.3; directly also the Möbius formula, since every nonzero \(\mu(d)\) has \(r/d\) even for even \(d\), so complementary coefficient signs match). Theorem A applies to every such \(r\), with output center \((rs-1)/2\). Hence **all multiplicities, all lengths divisible by four**, satisfy Conjecture 8.1.

The source Lemma 1.9 says \(M_{\lambda}=(1+t)^{\ell-1}\prod_{j=1}^\ell M_{(r_j^{s_j})}\) for distinct lengths \(r_j\). Products of ordinary symmetric unimodal polynomials are symmetric unimodal (decompose into centered intervals and convolve). Fixed points give \(M_{(1^s)}=1\); the source Remark 6.10 gives \(M_{(2^s)}=M_{(3^s)}=t^{2s-1}\). Single odd cycles are symmetric unimodal by the single-cycle result and Möbius formula. Thus the original arbitrary-partition conjecture holds whenever every length is divisible by four, is 1, 2 or 3, or is odd and occurs just once.

The analogous universal log-concavity transfer is false: \(P=1+t+t^2+t^3\) is symmetric log-concave, yet \(T_2(P)=1+t+2t^2+4t^3+4t^4+2t^5+t^6+t^7\). The coefficients \(1,1,2\) already violate log-concavity. This is a limitation of the general technique, not an original 8.2 counterexample.

## 3. Integer-centered symmetric input: a short central window

**Theorem B.** For symmetric unimodal nonnegative integral \(P\) of integer center \(c\), the output \(T_s(P)\) is nondecreasing at all degrees up to \(sc\), and nonincreasing at all degrees from \(sc+s-1\) onward.

For any shape \(\rho\vdash s\), \(S_\rho(P;t)\) is symmetric unimodal about \(sc\). Here is a precise representation argument using R. P. Stanley, *Unimodality and Lie Superalgebras*, Studies in Applied Mathematics 72 (1985), 263–281, [DOI](https://doi.org/10.1002/sapm1985723263), Theorem 4.2 and Corollary 4.3. Decompose \(P\) into odd-length centered interval strings as above. The finite-dimensional irreducibles of \(\mathfrak{osp}(1|2)\) have consecutive Cartan weights \(-d,-d+1,\ldots,d\), each once, with alternating parity (a parity reversal is permitted). Realize each string by one such representation, giving the desired parity by its starting degree. The Cartan weight is degree minus c. The super-permutation action on the tensor power commutes with the superalgebra action, so each Specht multiplicity space is a finite-dimensional representation. Its composition factors are the same consecutive centered strings. Add their graded dimensions to obtain the assertion. Complete reducibility is not needed for this weight-character argument.

Apply (1): the term indexed by \(b\) has center \(sc+b\). For all degrees \(k\le sc\), its coefficient at \(k\) is at least that at \(k-1\); for \(k\ge sc+s-1\), its coefficient at \(k+1\) is at most that at \(k\). Sum over b. Consequently for odd \(r\) the only comparisons that can create a valley lie within the \(s\)-entry interval \([s(r-1)/2,\ s(r-1)/2+s-1]\). This reduces, but does not close, rectangular 8.1 at odd r.

## 4. Exact order-two transfer (either kind of symmetric center)

**Theorem C.** For every symmetric unimodal integral \(P\) of center \(c\in\frac12\mathbf Z\), \(T_2(P)\) is unimodal, with no possible peak required outside the two adjacent integers \(2c,2c+1\).

The super symmetric square formula is
\[
T_2(P)=\tfrac12\big((1+t)P^2+(1-t)P(-t^2)\big).
\]
If \(P=\sum_iP_i\) is its decomposition into individual centered interval strings (repeat a string according to its integer multiplicity), then \(T_2(P)=\sum_i T_2(P_i)+(1+t)\sum_{i<j}P_i P_j\). Every cross term is symmetric unimodal about \(2c+1/2\). A string \(P_i=t^a[L]_t\) has \(a+(L-1)/2=c\). After removing \(t^{2a}\), its square-transfer formula has first summand \((1+t)[L]^2_t\), with coefficient difference +2 up through degree \(L-1\), 0 from degree \(L-1\) to \(L\), and −2 from there to the upper endpoint (with the zero boundary treated separately). The second summand \((-1)^a(1-t)[L]_{-t^2}\) has coefficients in \(\{+1,-1\}\) on this same interval, hence adjacent differences of absolute value at most 2. So their half-sum is nondecreasing through \(L-1\) and nonincreasing from \(L\) onward, with nonnegative endpoint coefficients. Restoring the shift gives precisely the two common candidate peak positions \(2c,2c+1\). Their relative comparison can choose one of the two, regardless of which summands favor which. This proves Theorem C, also handling \(L=1\). For odd r it agrees with the \(s=2\) case of Theorem B.

## 5. Five-cycle rectangles, exact all-order row

For \(r=5\), \(a_{5,j}=(0,1,2,2,1,0)\), and
\[
\sum_{s\ge0} z^s(1+t)M_{(5^s)}=\frac{(1+zt)(1+zt^3)^2}{(1-zt^2)^2(1-zt^4)}
\]
where the constant in z is understood as 1, not \((1+t)M_{(5^0)}\). For \(s\ge1\), \(M_{(5^s)}=t^{2s-1}P_s(t)\), with
\[
P_s(t)=s+\sum_{j=1}^{2s-1}(2s-j)t^j+t^{2s}. \tag{4}
\]
For direct verification let \(F_s=\sum_{i=0}^s(s-i+1)t^{2i}\), zero for \(s<0\). Substituting \(u=zt^2\) in the product gives \(F_s+(t^{-1}+2t)F_{s-1}+(2+t^2)F_{s-2}+tF_{s-3}\) for the normalized coefficient \(t^{-2s}(1+t)M_{(5^s)}\). This equals \(t^{-1}(1+t)P_s\): its coefficients at exponents \(-1,0\) are \(s,3s-1\); at \(1\le k\le2s-2\) they are \(4s-2k-1\); at \(2s-1,2s\) they are \(2,1\). These identities follow immediately by separating even/odd k in the four finite sums; the same endpoint formulas hold for s=1. Hence (4). It is unimodal for every s, with a unique maximum at its second coefficient for \(s>1\), and it is not log-concave at the penultimate nonzero coefficient for \(s>1\). This latter statement is outside 8.2's even-r domain.

## 6. Status and remaining work

The transfer theorem resolves the entire \(4\mid r\) rectangular unimodality family and the mixed family in Section 2.2; the five-cycle formula closes that rectangular length, and the central-window theorem isolates the remaining obstruction for odd r. It does not settle the asymmetric even single-cycle inputs, the central comparisons for all odd rectangles, or the full original log-concavity conjecture. The independent priority check and mathematical review of these author-level results are still required.
