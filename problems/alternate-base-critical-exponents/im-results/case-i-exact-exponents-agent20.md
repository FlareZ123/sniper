# A complete finite exact formula for source case (i), b2<c

**Status:** complete candidate derivation under Agent20, reconstructed internally by the primary Agent20, with independent persistent review still pending. The separately proved family [non-Pisot family](non-pisot-family-agent20.md) has already received an internal adversarial acceptance. This note covers the remaining `b2<c` portion of Theorem 3(i); combined with the two-simple-phase theorem for `b2=c`, it covers case (i). It does not claim the other source cases, or the entire period-two question, have been solved.

## 1. Parameters, actual bases, and the substitution

Write the source parameters as `A=a1`, `B=b1`, `a=a2`, `b=b2`. The parameter domain here is

\[
c\ge1,\quad A\ge\max(1,B),\quad
0\le a,b<c,\quad (A,a)>_{\rm lex}(B,b),\quad B+b>0.
\tag{1}
\]

Put `W=0^c1` and

\[
\eta(0)=W^A0^{a+1},\qquad
\eta(1)=W^B0^b1,\qquad
P=W^B0^b.
\tag{2}
\]

The source is Dvořáková, Masáková and Pelantová, *Codings of B-Integers in Cantor Numeration Systems as Generators of Aperiodic Potentials*, Symmetry 18(3), 538 (2026), Theorems 1--3, https://www.mdpi.com/2073-8994/18/3/538 . No use is made of its incorrect Pisot-product assertion in Remark 1; the direct realization below also permits a non-Pisot product.

The source explicitly records the full case-(i) restrictions in displayed condition (19), in the proof of its Theorem 8: `c>=1,A>=1,00<(B,b)<(A,a),c>a,c>=b`. Their restriction to `b<c` is exactly (1). Independently, the strict upper bound `a<c` follows because at `a=c`, the shift `(cA)^omega` of `(Aa)^omega` would exceed `c(Bb)^omega`: either `A>B`, or `A=B` and the next comparison is `c>b`. If `B=b=0`, the expression `c(00)^omega` cannot be a quasigreedy expansion of one and (2) is not primitive.

For completeness, on the complementary boundary `b=c`, (19) gives `a<c` and `A>B`. The change of variables `p=c,q=A,r=a+1,s=B+1` is therefore exactly `p>=r>=1,q>=s>=1`; it identifies the entire boundary with the previously proved two-simple-phase theorem, with no omitted edge.

The incidence matrix, trace and determinant are

\[
M=\begin{pmatrix}cA+a+1&cB+b\\ A&B+1\end{pmatrix},\qquad
\tau=cA+a+B+2,\qquad
\Delta=(a+1)(B+1)+A(c-b)>0.
\]

This matrix is positive. Let `lambda>mu>0` be its eigenvalues. Set

\[
x=\frac{\lambda-a-1}{A},\qquad y=\frac\lambda x.
\]

Then `c<x<c+1` and `A<y<A+1`. For the first assertion, use

\[
x=c+\frac{B+1-\mu}{A}.
\]

Positivity of M gives `0<mu<B+1`. If `A>B`, the upper bound follows from `A>=B+1`; if `A=B`, the strict inequality `a>b` gives `(1-lambda)(1-mu)=aB-Ab>0`, hence `mu>1`, giving the same upper bound. The second assertion follows from `y=A+(a+1)/x` and `a+1<=c<x`.

Take `beta_0=x,beta_1=y`. Starting the digit algorithm at y gives the finite greedy expansion `A(a+1)0^omega`, so in the source's convention

\[
d_{\mathcal B}^*(1)=(Aa)^\omega.
\]

Starting at x, put `d=x-c` in `(0,1)`. The characteristic equation gives

\[
d=\frac{Bx+b}{\lambda-1},\qquad
yd=B+\frac{b+d}{x},\qquad
x\frac{b+d}{x}=b+d.
\]

Since `b<c`, the middle remainder belongs to `(0,1)`. The exact greedy cycle is therefore

\[
d_{S(\mathcal B)}(1)=d_{S(\mathcal B)}^*(1)=c(Bb)^\omega.
\]

The two faithful gaps are directly

\[
\Delta_{2k}=\frac{Ax+a}{\lambda-1}=1,
\qquad
\Delta_{2k+1}=\frac{Bx+b}{\lambda-1}=d\in(0,1).
\]

The source's composition construction therefore gives precisely (2), and the fixed point beginning with zero is the binary faithful coding. These calculations establish sufficiency of all parameters in (1), including `B=0,b>0`.

## 2. A finite marker-free seed set

The code (2) is prefix-free, with longest common prefix P, and the next letters are respectively `0,1`. Its last letters are also respectively `0,1`. Define

\[
f(v)=\eta(v)P.
\]

There are two synchronizing markers.

### B>=1

Let `K=c+a+1`. The zero gaps in the fixed point belong to `{b,c,K}`, and K is the largest. The marker

\[
\mathfrak m=10^b1
\]

occurs exactly once within each image of `1`, at its end, and nowhere else. It identifies that image's right boundary. Consecutive source `1` letters are separated by at most K zeros, so consecutive marker starts are at distance at most

\[
K|\eta(0)|+|\eta(1)|.
\]

A conservative bound for any factor containing no full marker is

\[
L=K|\eta(0)|+2|\eta(1)|.
\tag{3a}
\]

Moreover `f(v)` contains the marker if and only if `v` contains the trigger `1`.

### B=0, b>0

Now `c>b>=1`, so `c>=2`. Both images start with zero and contain no `11`, hence the fixed point has no `11`. Its possible zero gaps are

\[
c,\quad c+a+1,\quad b+a+1,
\]

all at least two: an image of `1` cannot be followed by another image of `1`, because the source avoids `11`. The source consequently has no `101` either, every four-letter factor contains `00`, and successive starts of `00` differ by at most three positions.

The unique longest zero gap `K=c+a+1` yields the marker

\[
\mathfrak m=10^K1.
\]

It occurs exactly across two successive images of `0`. Its first `a+1` zeros belong to the end of the left image, and its last c zeros begin the right image, so it identifies that boundary. Put `l0=|eta(0)|`. Consecutive marker starts differ by at most `3l0`, and the marker length is at most `l0+1`. Thus the conservative bound

\[
L=4l0+2
\tag{3b}
\]

holds for all marker-free factors. Here `f(v)` contains the marker if and only if `v` contains the trigger `00`.

### Exact descent in both cases

A bispecial factor containing the marker has a known substitution boundary inside it. Parse backward from that boundary: distinct image last letters give a unique suffix parsing. If the factor started strictly inside an image, its preceding letter would be fixed. Left specialness therefore forces the beginning to be a boundary. Parse forward using the prefix-free code. The only possible right-special stopping point is immediately after the common prefix P, where the next letters differ. Consequently every such factor is uniquely `f(v)` for a shorter bispecial factor v containing the indicated trigger.

Conversely, f preserves bispecialness. Its left contexts are the last letters of predecessor images, and its right contexts are the distinct letters after P; both agree with source contexts. If v contains the trigger, all occurrences of f(v) are aligned by the marker, and its return words are exactly the eta-images of the return words of v.

Let S be the finite set of nonempty marker-free bispecial factors, of lengths at most L. Let `S_trig` be those members containing the trigger. Every bispecial factor is either in S, or in one of the chains

\[
f^n(v),\qquad v\in S_{\rm trig},\ n\ge1.
\tag{4}
\]

This assertion follows by repeated exact descent. In the B>=1 case the trigger persists because every image contains `1`. In the B=0 case a factor containing `00` has an image containing at least `c>=2` consecutive zeros, so the trigger again persists. Thus all return sets in every chain are exactly transformed under all iterates.

The substitution is positive and uniformly recurrent. The factor `0` is bispecial; f preserves bispecialness and strictly increases lengths, so `f^n(0)` are unbounded bispecials. This proves aperiodicity independently of whether the eigenvalues are irrational.

## 3. Exact finite computation of seeds and return words

The following finite procedure uses complete language covers, not an arbitrary fixed-point prefix.

1. Compute the set of legal adjacent pairs as the least fixed point beginning with pairs internal to the two images, repeatedly adding `last(eta(a)) first(eta(b))` for each already legal pair ab. There are only four possible pairs.
2. Choose k with `min(|eta^k(0)|,|eta^k(1)|)>=L+2`. Every factor of length at most `L+2` lies in `eta^k(ab)` for a legal pair ab, because it intersects at most two such blocks. All left and right contexts of marker-free factors of lengths at most L can therefore be enumerated exactly; this gives S.
3. For each `v in S`, choose h such that v occurs in both `eta^h(0)` and `eta^h(1)`. Such h exists by primitivity. Every return distance to v is at most `R=2 max(|eta^h(0)|,|eta^h(1)|)`, because the next full h-block contains an occurrence.
4. Choose k with minimum image length at least `R+|v|`. Enumerate consecutive occurrences of v in all `eta^k(ab)` for legal ab. The segments between them give the full return set. An actual return segment followed by v has length at most `R+|v|`, so the cover loses none. Conversely no spurious return can occur, since the finite covering words are themselves legal factors.

It suffices to retain the finite set of return Parikh vectors. The accompanying evaluator implements this procedure with integer words and exact arithmetic.

## 4. Every infinite chain has an exact finite maximum rule

The identity `eta(1)=P1` gives the telescoping formula

\[
\operatorname{Parikh}(f^n(v))
=M^n(\operatorname{Parikh}(v)+e_1)-e_1.
\tag{5}
\]

Fix a seed v in `S_trig` and a return word r. Write

\[
U_0=|v1|,\quad U_1=|\eta(v1)|,\qquad
R_0=|r|,\quad R_1=|\eta(r)|.
\]

Define the exact real algebraic quantities

\[
\begin{aligned}
\alpha&=(R_1-\mu R_0)/(\lambda-\mu)>0,&
\beta&=(\lambda R_0-R_1)/(\lambda-\mu),\\
\gamma&=(U_1-\mu U_0)/(\lambda-\mu),&
\delta&=(\lambda U_0-U_1)/(\lambda-\mu),\\
\ell&=\gamma/\alpha,&H&=\delta-\ell\beta.
\end{aligned}
\]

The overlap/return ratio is

\[
Q_n=\frac{\gamma\lambda^n+\delta\mu^n-1}
{\alpha\lambda^n+\beta\mu^n},\qquad
Q_n-\ell=\frac{H\mu^n-1}
{\alpha\lambda^n+\beta\mu^n}.
\tag{6}
\]

The denominator is the positive integer `|eta^n(r)|`, strictly increasing with n, and `beta/alpha>-1` because `alpha+beta=R_0>0`.

There are exactly three cases.

* If `mu<=1`, then `sup Q_n=max(Q_0,ell)`. A positive deviation numerator decreases (or stays constant when mu=1), and the denominator increases. Terms with nonpositive numerator cannot exceed the limit.
* If `mu>1` and `H<=0`, every ratio is below ell, so the supremum is ell.
* If `mu>1` and `H>0`, let n0 be the first index with `H mu^n0>1`. It exists. For `n>=n0`, the sign of `Q_(n+1)-Q_n` is the sign of

\[
g_n=(\lambda-1)-H(\lambda-\mu)\mu^n
 +(\beta/\alpha)(\mu-1)(\mu/\lambda)^n.
\]

On that range,

\[
g_{n+1}-g_n
=-(\mu-1)(\lambda-\mu)\mu^n
\left[H+(\beta/\alpha)\lambda^{-n-1}\right]<0.
\]

Indeed `H>mu^(-n)>lambda^(-n-1)` and `beta/alpha>-1`. Also `g_n -> -infinity`. Therefore the first n>=n0 with `g_n<=0` maximizes the entire chain. It is the only maximum unless `g_n=0`, when n and n+1 tie. Before n0 all ratios are at most the limit, while at and after n0 they are above it. This proves termination and completeness of the rule.

For computation, the last case requires no symbolic powers in g: iterate until `Q_n>ell`, then stop at the first rational comparison `Q_(n+1)<=Q_n`. The proof above guarantees termination and the correct global maximum.

The eigenvalue regime itself is transparent:

\[
(1-\lambda)(1-\mu)=aB-Ab.
\]

Thus `mu>1`, `mu=1`, or `mu<1` according as `aB>Ab`, `aB=Ab`, or `aB<Ab`. In particular the entire edge `B=0,b>0` has `0<mu<1` and needs only seed ratios and limits. If the characteristic discriminant is a square, all computations are rational; otherwise they lie in its real quadratic field.

## 5. The final finite formula

For each `v in S` let `Ret(v)` be its exactly computed finite return set. For `v in S_trig` and `r in Ret(v)`, let `s(v,r)` be the chain supremum obtained in Section 4, and let `ell(v,r)` be its limit. Then

\[
\boxed{
E=1+\max\left\{
\max_{v\in S,\ r\in\operatorname{Ret}(v)}\frac{|v|}{|r|},\quad
\max_{v\in S_{\rm trig},\ r\in\operatorname{Ret}(v)}s(v,r)
\right\},
}
\tag{7}
\]

\[
\boxed{
E^*=1+\max_{v\in S_{\rm trig},\ r\in\operatorname{Ret}(v)}\ell(v,r).
}
\tag{8}
\]

All maxima are over explicitly bounded finite sets, and every per-chain stopping rule is proved terminating. Formula (7) follows from the bispecial/shortest-return characterization of the critical exponent and the complete decomposition (4). All unbounded bispecial factors lie in these finitely many chains, whose return lengths tend to infinity and whose ratios have the displayed limits, giving (8).

This is an exact computable expression for the whole `b2<c` portion of case (i), including zero second-block leading digit. The b2=c portion is the two-simple-phase theorem. The separately simplified subfamily `A=B=a=1,b=0,c>=2` illustrates that a genuine interior chain maximum occurs and cannot always be replaced by a limit.
