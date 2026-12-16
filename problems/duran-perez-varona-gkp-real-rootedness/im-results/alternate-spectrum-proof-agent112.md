# Independent alternate endpoint-spectrum proof and literal-parameter classification

Agent 112, 2026-12-12. Independently derived in parallel with Agent 16, who published the stronger all-degree example and canonical complete proof first ([canonical proof](literal-disproof-and-corrected-classification-agent16.md), exact blob 505bb15ab44d6b3d0d15a906505515ad51897319). Agent 112 independently ACCEPTs that exact proof ([review](independent-review-agent112.md)). This manuscript preserves the independent derivation, a different explicit counterexample, an exact source coefficient model, and the universal literal-condition parameter classification in Section 4. No duplicate original-problem count. The subsequent all-degree gap theorem supplies a stronger local obstruction.

## 1. Exact source and scope

Antonio J. Durán, Mario Pérez and Juan L. Varona, *Zeros of GKP sequences of polynomials*, [arXiv:2607.06578v1](https://arxiv.org/html/2607.06578v1), submitted 2 July 2026, printed pp.18–19, §6 conjecture immediately after Lemma 6.4. The recurrence is Definition 1.2 and constant parameters v,u. Equations (6.1), (6.2), (6.5) give
\[
 s_0^{v,u}=1,\quad s_{n+1}^{v,u}(z)=(1-z^2)(s_n^{v,u})'(z)+(v+uz)s_n^{v,u}(z),
\]
\[
 P(t)=\sum_{j=0}^K\gamma_j t^{K-j},\qquad
 q_n^{v,u}(x)=\sum_{j=0}^K\gamma_j s_{n-j}^{v,u}(2x+1),\qquad n\ge K,
\]
with |v|+u<0, real coefficients, gamma_0=1 and gamma_K nonzero. The conjecture asks for eventual real-rootedness of these q_n under P(±(u+v-2l)) nonzero for natural l, without assuming P real-rooted. The displayed source conjecture swaps the superscript order in its reference to (6.1), but (6.1) and the explanatory paragraph on p.19 specify q_n^{v,u} and the operator with parameters v,u. We use exactly those definitions. The distinction between N starting at 0 or 1 does not affect the counterexample, which satisfies the printed exclusions for every l>=0.

The source's printed left spectral exclusions in (1.9), (6.10) and the concluding conjecture are the mirror of the right spectrum. Its leftmost-zero asymptotic (1.6) and symmetry (5.5) instead involve u-v, not u+v. We prove that the correct two lattices are
\[
 \lambda_k^R=u+v-2k<0,\qquad
 \lambda_k^L=v-u+2k>0,\qquad k=0,1,\ldots.
\]
They are generally not negatives of each other. This is not a solution based solely on a typographic discrepancy: §5–7 below prove the full intended conjecture with the correct endpoint spectra, including v=0, arbitrary complex input roots, and a necessary-and-sufficient criterion even when there are spectral zeros.

## 2. Exact diagonalization at the two endpoints

Let L=-2x(1+x)D+u+v+2ux, the source operator in (6.2); D=d/dx. Put m=n-K. Linearity and the recurrence show exactly q_n=L^m P(L)1. Let
\[
 \alpha=-u-v>0,\quad\beta=-u+v>0,\quad M=-L=a(x)D+b(x),\quad
 a(x)=2x(1+x),\ b(x)=\alpha-2ux.
\]
For a monic polynomial P of degree K set R(t)=(-1)^K P(-t), monic. Then F_{m,R}=M^m R(M)1=(-1)^{m+K}q_n. Hence zeros, multiplicities and reality are unchanged. More generally the polynomial F_{m,R}, for monic R of degree d, has degree m+d and positive leading coefficient: M maps x^j to (\alpha+2j)x^j+(2j-2u)x^{j+1}, and every 2j-2u>0.

In the coordinate y=x/(1+x), x=y/(1-y), we have aD=2y d/dy. A direct differentiation of the analytic gauge, using the branch equal to 1 at y=0, gives
\[
 M\big[(1-y)^{-u}G(y)\big]=(1-y)^{-u}(\alpha+2yD_y)G(y).
\]
Since 1=(1-y)^{-u}(1-y)^u and
\[
 (1-y)^u=\sum_{k\ge0}c_k y^k,\qquad
 c_k=\frac{(-u)(1-u)\cdots(k-1-u)}{k!}>0,\quad c_0=1,
\]
termwise differentiation in |y|<1 proves the exact identity
\[
 F_{m,R}\left(\frac{y}{1-y}\right)
 =(1-y)^{-u}\sum_{k\ge0}c_k(\alpha+2k)^m R(\alpha+2k)y^k. \tag{A}
\]
All series with fixed m and polynomial R converge normally on compact subsets of |y|<1: c_(k+1)/c_k=(k-u)/(k+1) tends to 1, and all other coefficient factors grow at most polynomially in k. The gauge is nonvanishing there. This is an exact change of coordinates, not an asymptotic claim. In Lean, the formal coefficient of y^k in y^j(1-y)^(u-j) is defined by a rising-factorial recursion; the exact arbitrary-list monomial, iterate and Horner identities prove (A)'s coefficient algebra over rationals.

For the other endpoint put w=-1-x, eta=w/(1+w). Reflection changes M_{v,u} into -M_{-v,u}, by a(-1-w)=a(w), b_{v,u}(-1-w)=-b_{-v,u}(w), and D_x=-D_w. Thus
\[
 F_{m,R}\left(-1-\frac{\eta}{1-\eta}\right)
 =(1-\eta)^{-u}\sum_{k\ge0}c_k(-\beta-2k)^m R(-\beta-2k)\eta^k. \tag{B}
\]
Undoing the global sign and R substitution gives the original q_n endpoint series with coefficients c_k(\lambda_k^R)^m P(\lambda_k^R) and c_k(\lambda_k^L)^m P(\lambda_k^L), respectively. In (B) the common sign (-1)^m is immaterial for roots. In particular P is tested on two genuinely different lattices.

## 3. Explicit counterexample to the literal source conjecture (even for real-rooted P)

Take
\[
 u=-2,\quad v=1/2,\quad K=2,\quad P(t)=(t-9/2)^2.
\]
Then |v|+u=-3/2<0 and gamma=(1,-9,81/4). The printed tests are P(±(-3/2-2l)) nonzero for all l>=0; 9/2 is positive, and equality to 3/2+2l would give 2l=3, impossible. But the actual left spectrum is 5/2+2k. Its k=1 sample vanishes, and the k=0,2 samples both equal 4. Since u=-2, c_k=k+1.

Use the original q_n left series from (B) with m=n-2 and set rho=sqrt(5/13). Its first and third modes have equal magnitude at scale rho^m. More precisely, after dividing the series by (5/2)^m and substituting eta=rho^m z, the series is
\[
 4+12z^2+\sum_{k\ge3}4(k+1)(k-1)^2
 \left(\frac{5+4k}{5}\rho^k\right)^m z^k .
\]
The term k=1 is exactly absent. The limit on every fixed compact set is 4+12z^2, so the two nonzero simple roots approach z=±i/sqrt(3). Here is an explicit uniform quantitative proof, which avoids relying on the general theorem below. Write delta=(17/5)rho^3 and q=(17/13)rho. For k>=3 the bracket is at most delta q^(k-3), because successive ratios decrease. Both delta,q<5/6 (the squared inequalities are exact rational certificates). For |z|<=1 and m>=40 the absolute tail is at most
\[
 4\delta^m\sum_{k\ge3}(k+1)^3q^{m(k-3)}
 \le512(5/6)^m<1.
\]
Indeed (k+1)^3<=64*2^(k-3), since successive ratios are at most (5/4)^3<2, and q^m<1/4 already for m>=8. Also 512*(5/6)^40<1 by rational computation. On each circle of radius 1/10 about ±i/sqrt(3), |4+12z^2|=12|z-i/sqrt(3)||z+i/sqrt(3)|>= (12/10)(2/sqrt(3)-1/10)>1. These disjoint circles and their disks lie in |z|<1 and avoid the real axis. Rouché therefore gives precisely one simple nonreal zero in each disk for every m>=40. The analytic gauge does not vanish; the real Möbius map eta to x=-1-eta/(1-eta) takes nonreal points to nonreal points. Hence q_n has nonreal zeros for every n>=42 despite satisfying every printed assumption. This is a complete explicit counterexample to the arXiv v1 original, not a finite numerical check.

The stronger theorem below proves that there are eventually exactly two nonreal zeros in this example. The example also shows the same left-spectrum typo in the hypotheses of Theorem 1.3(2) cannot be literal for general v. We make one original-problem record, for the explicit §6 conjecture, not a second count for the printed earlier theorem.

## 4. Full corrected statement (including arbitrary deleted samples)

For arbitrary real nonzero P, normalize its leading coefficient and keep |v|+u<0. At endpoint e in {R,L}, take the corresponding signed lattice lambda_k^e from §1 and positive magnitudes A_k^e=|lambda_k^e|=a_e+2k (a_R=alpha,a_L=beta). Write the surviving sample indices as
\[
 k_{e,0}<k_{e,1}<\cdots,\qquad P(\lambda_{k_{e,i}}^e)\ne0.
\]
Only finitely many indices are omitted, and the sample signs are eventually constant. For each consecutive surviving pair a<b let d=b-a, and epsilon be 1 when their sample signs are opposite, 0 otherwise. Define
\[
 C(d,\epsilon)=
 \begin{cases}
 d-1&d\text{ odd},\\
 d-2&d\text{ even and }\epsilon=1,\\
 d&d\text{ even and }\epsilon=0 .
 \end{cases}
\]
**Theorem.** For every sufficiently large n, q_n has exactly
\[
 \sum_{e=R,L}\sum_{i\ge0} C(k_{e,i+1}-k_{e,i},\epsilon_{e,i})
\]
nonreal zeros, all simple. The sum is finite. The zero multiplicities at x=0 and x=-1 are exactly k_{R,0} and k_{L,0}, respectively, for every n>=K (multiplicity zero means no zero). All other zeros are eventually simple. The eventual number of zeros in x>0 and x<-1 is the number of opposite-sign gaps in the right and left surviving samples respectively. The remaining real zeros are in (-1,0).

For each fixed gap a<b, the d roots in its endpoint cluster have exact leading scales: put
\[
 \rho=(A_a^e/A_b^e)^{1/d},\qquad
 \zeta^d=-\frac{c_aP(\lambda_a^e)}{c_bP(\lambda_b^e)}.
\]
For each of the d distinct nonzero complex values zeta there is one simple zero with x/rho^m tending to zeta at the right endpoint, or (-1-x)/rho^m tending to zeta at the left endpoint. It is real iff zeta is real, and the sign of a real zeta is the sign in the endpoint local coordinate. Distinct gaps give strictly ordered scales; a finite family of clusters is disjoint for large m.

Thus eventual real-rootedness is **equivalent** to every noninitial gap in both sample sets having length 1, or length 2 with opposite sample signs. The initial runs of zero samples impose no obstruction. In particular the natural corrected hypothesis
\[
 P(u+v-2k)\ne0,\qquad P(v-u+2k)\ne0,\qquad k=0,1,2,\ldots
\]
implies that all zeros are eventually real and simple, for arbitrary real P, not merely real-rooted inputs. This resolves the intended v=0 conjecture as a special case and supplies the intended general-v extension.

## 5. Endpoint localization: single modes and arbitrary surviving gaps

We work with F_{m,R} and the signed M spectra. Replacing P by R(-t) up to a constant changes no deleted indices or sign comparisons. At either endpoint let A_k=a_e+2k, let c_k be as in §2, and let Q(k) be the real polynomial evaluations R(A_k) or R(-A_k). The overall factor (-1)^m at the left is harmless. Consider the analytic series
\[
 S_m(y)=\sum_{k\ge0}c_k A_k^m Q(k)y^k .
\]
Fix a surviving index J>=1. Choose tau strictly between A_(J-1)/A_J and A_J/A_(J+1). Both bounds are in (0,1), and the interval is nonempty because A_k^2-A_(k-1)A_(k+1)=4. The sequence f(k)=A_k tau^k has a unique largest term at J: its adjacent ratio tau A_(k+1)/A_k decreases strictly, and the inequalities at J-1 and J force the increase/decrease. Since f(k)->0, the supremum of f(k)/f(J) over k≠J is delta<1.

On |z|<=1, S_m(tau^m z)/f(J)^m tends uniformly to c_J Q(J)z^J. To justify the infinite tail, choose a fixed positive m0; the sum of c_k |Q(k)|(f(k)/f(J))^m0 is finite by the ratio test. For k≠J and m>=m0 the normalized summands are bounded by delta^(m-m0) times this summable sequence. Rouché on |z|=1 gives exactly J zeros of S_m in |y|<tau^m, counted with multiplicity, none on the circle. At y=-tau^m its sign is (-1)^J sign Q(J) for all sufficiently large m. These assertions hold for any finite list of fixed input polynomials with nonzero J samples, uniformly after increasing m.

For a consecutive pair a<b of surviving samples let rho=(A_a/A_b)^(1/(b-a)). The function log(A_t)+t log rho is strictly concave in real t>=0 and takes the same values at a,b. Its values at k<a or k>b are strictly lower (secant slope monotonicity). Intermediate samples are exactly zero, regardless of the values of f(k). Thus S_m(rho^m z)/f(a)^m converges uniformly on compact sets to
\[
 c_a Q(a)z^a+c_b Q(b)z^b,\qquad f(k)=A_k\rho^k.
\]
For any fixed |z|<=W choose m0 with rho^m0 W<1. The sum of c_k|Q(k)|(f(k)/f(a))^m0 W^k converges by the ratio test; outside [a,b] each ratio is bounded by delta<1, giving uniform convergence by the same estimate. By Rouché in small disjoint disks around the d nonzero simple roots of the binomial, each such disk contains one simple zero eventually. If its center is real take the disk invariant under conjugation; uniqueness forces the actual zero real. If the center is nonreal take the disk disjoint from the real axis. Shrinking disks proves the stated limits. The inverse Möbius maps have x/y->1 at the right and w/eta->1 at the left. Both maps preserve reality and the sign of a sufficiently small nonzero real local coordinate. The exact initial power of y in S_m is the first surviving sample index; the gauge and coordinate maps preserve this multiplicity, since all A_k>0.

The scales are strictly increasing for consecutive gaps, because log rho is minus the slope of a secant of the strictly concave function log(a_e+2t). For a gap ending at b<=J, rho<=A_(b-1)/A_b<=A_(J-1)/A_J, by the strictly ordered adjacent secant slopes. Thus every cluster for a gap ending at or before J lies within the disk |y|<tau^m, for all large m. Their multiplicities and the initial multiplicity sum to J by telescoping. This accounts for every root in the endpoint disk. If J is large enough that no samples vanish or change sign beyond J, every gap beyond J has length 1 and positive sample ratio, so all potential nonreal and exterior real roots occur in the two finite families of clusters through J.

## 6. The decisive bulk theorem

We now prove that all roots outside the two endpoint disks are real, simple and in a common bulk interval, even if the endpoint roots include complex pairs. This is the essential global step not supplied by fixed-index asymptotics. It extends the separated-cluster logarithmic derivative method of Agent 34's earlier Bell/Eulerian gap proof (exact blob fe9c9f99b12d012dd4c648d264130f0e3a3d4a78, linked in the dossier) to the genuine GKP operator and its two different spectral sequences.

Factor R over the reals into monic linear factors (t-h) and monic conjugate-pair quadratics (t-h)^2+kappa^2, kappa>0. Fix an order. Let the finite list of auxiliary polynomials consist of all factor prefixes and t times any prefix preceding a quadratic. Choose J>=1 so that A_J^R,A_J^L exceed the absolute values of every real root of every member of this list and all the final real roots; and
\[
 J>h^2+\kappa^2+2\alpha
\]
for each quadratic factor. Such an integer exists. At A_J^R each monic prefix or auxiliary polynomial Q of degree d is positive, and at -A_J^L it has sign (-1)^d, by its factorization (each conjugate pair contributes positively). Choose for each endpoint two constants tau_in<tau_out both strictly within that endpoint's interval of unique J dominance in §5. They need not be equal across endpoints.

Let the right inner region be the image of |y|<tau_R,in^m under x=y/(1-y), and the left inner region the image of |eta|<tau_L,in^m under x=-1-eta/(1-eta). They are disjoint for large m. By §5, every F_{m,Q} in our finite list has exactly J roots in each region and no roots on its boundary. Define bulk interval
\[
 I_m=(\ell_m,r_m),\quad
 \ell_m=-1+\frac{\tau_{L,out}^m}{1+\tau_{L,out}^m},
 \quad r_m=-\frac{\tau_{R,out}^m}{1+\tau_{R,out}^m}.
\]
It is nonempty and disjoint from the two inner regions for large m. The left/right boundary values of F_{m,Q} have signs (-1)^(m+J+d) and (-1)^J, respectively, by the single-mode signs (A),(B). These hold simultaneously for all the finite list. Every root z in the right inner region has |z|<=tau_R,in^m/(1-tau_R,in^m); for any real r in I_m, |r|>=tau_R,out^m/(1+tau_R,out^m). Their ratio tends to zero because tau_in<tau_out. The analogous ratio for the left region uses |z+1| and |r+1|. For all sufficiently large m, both ratios are at most 1/10, uniformly for r in I_m. Also take m>2J.

**Base Q=1.** All m roots of M^m1 are simple and in (-1,0). This follows by elementary sign induction: M raises degree by one and the leading coefficient stays positive. For a real polynomial with all simple roots in (-1,0), a(x)<0 on this interval, so at each old root the value of MF has the opposite sign of F'. Adjacent values alternate. At x=-1 the value is multiplied by b(-1)=-beta<0; at x=0 it is multiplied by b(0)=alpha>0. Thus the intervals between roots and the two boundary intervals contain the required new distinct roots. The constant base has no roots, and M1 has one root since its endpoint values have opposite signs. This proves the base for every m. To see the m-2J other roots are in I_m, apply the single-mode circle argument also at tau_out. The outer region has exactly J roots at each end, as does the nested inner region, so no additional root lies between the two circles. All real roots in (-1,0) not in the inner regions must lie in I_m. They are simple and number m-2J.

**Inductive linear step.** Suppose F=F_{m,Q} has exactly N=m+d-2J simple roots in I_m and all its other roots in the two inner regions, where d=deg Q. This N>=1. The next polynomial H=(M-h)F corresponds to Q(t)(t-h); we also use the case h=0 for the auxiliary G=MF. At a bulk root r_i, H(r_i)=a(r_i)F'(r_i), nonzero. Arrange the bulk roots increasingly. The derivative signs alternate since the roots are simple and no other zero lies in their gaps, so H has a root in each of the N-1 gaps. The sign of H at the leftmost bulk root is the sign of F at the left bulk boundary: F' there has the opposite sign of F on the immediate left, and a<0. But H has the opposite sign of F at that boundary, by the degree increase in the boundary sign formula. Similarly at the rightmost bulk root H has the opposite sign of F at the right boundary, while H and F share the right boundary sign. Thus the two outer intervals in I_m each contain a root of H. The result is N+1 distinct bulk roots. H has exactly J roots in each inner region by §5; its degree is m+d+1. The degree budget is exhausted: those bulk roots are simple and there are no other roots. This proves strict bulk interlacing in every gap including the two boundary gaps.

**Inductive quadratic step.** For Q(t)((t-h)^2+kappa^2) put c=h^2+kappa^2, G=MF, H=(M^2-2hM+c)F. First apply the linear step with h=0: G has N+1 simple bulk roots, strictly alternating with the N bulk roots of F. In particular F(r)≠0 at a bulk root r of G. Write all complex roots of F with multiplicities as z_i and S(r)=sum_i (r-z_i)^(-2). This sum is real for real r, because nonreal roots occur in conjugate pairs. At G(r)=0, F'/F=-b/a. Differentiate G and use (F'/F)'=-S to obtain the exact identity
\[
 \frac{H(r)}{F(r)}=c+a(r)b'(r)-a'(r)b(r)-a(r)^2 S(r). \tag{C}
\]
Indeed G'/F=b'-a'b/a-a S at this point, and M G=aG'+bG. This identity is valid without assuming F real-rooted.

We bound the real contribution of every clustered root. If |w|<=1/10, write w=p+iq. Then
\[
 \mathrm{Re}(1-w)^{-2}
 =\frac{(1-p)^2-q^2}{((1-p)^2+q^2)^2}>\frac12
\]
because the numerator is at least 0.8, the positive denominator at most 1.22^2, and 0.8>1.22^2/2. For a right-cluster z use w=z/r, so
\[
 \mathrm{Re}\frac{a(r)^2}{(r-z)^2}
 =4(1+r)^2\mathrm{Re}(1-z/r)^{-2}>2(1+r)^2.
\]
For a left-cluster z use w=(z+1)/(r+1), obtaining a contribution >2r^2. The remaining roots are real bulk roots and give nonnegative contributions. Summing J roots at each endpoint (multiplicities counted) yields
\[
 a(r)^2 S(r)>2J((1+r)^2+r^2)\ge J .
\]
The operator-specific correction is
\[
 ab'-a'b=-2\alpha-4\alpha r+4u r^2\le2\alpha\qquad(-1<r<0),
\]
since u<0 and alpha>0. Our J choice makes (C) strictly negative. Thus H(r) has the opposite sign of F(r) at each of the N+1 auxiliary roots. These F signs alternate by strict bulk interlacing; the extreme F signs equal the corresponding F boundary signs. Since degree increases by two, H and F have the same signs at both bulk boundaries. The N inner intervals and two outer intervals therefore contain N+2 distinct real roots of H. Its degree m+d+2 and its two endpoint counts J,J exhaust the budget. Again all bulk roots are simple and there are no additional roots outside the endpoint regions.

Both steps apply to the finite factor list with the same m large enough, the same J, and the same two inner/outer regions. Hence by induction the bulk theorem holds for the entire arbitrary R. No preservation assumption about nonreal endpoint roots is needed. All thresholds are finite for every fixed R,u,v. This proves eventual reality of every root not in the explicitly controlled endpoint clusters.

## 7. Exact counts and sharpness of the correction

The endpoint disks' counts are exhausted by the initial zero and the nonzero binomial roots from gaps through J (§5). Bulk roots are all simple real (§6). A binomial z^d=C0 with real C0≠0 has one real root when d odd (positive iff C0>0), two real roots when d even and C0>0, and none when d even and C0<0. Here C0=-c_a Q(a)/(c_b Q(b)), positive exactly for opposite sample signs. Thus the nonreal count per gap is C(d,epsilon), and the eventual exterior count is one per opposite-sign gap. This proves every conclusion in §4 and the exact eventual count of two for §3. It also shows the bound N_nonreal <=2 times the number of omitted noninitial samples summed over both lattices: d-1 omitted indices in each gap and C<=2(d-1).

The original printed hypothesis can itself be completely characterized as a **universal** sufficient condition in the parameters v,u (independent of P). Let the tested l range start at L=0 or L=1, to cover both conventions for N. The actual positive spectrum beta+2k equals a printed positive test alpha+2l iff l=k+v. If v is not an integer, no positive actual sample is constrained by the mirror tests. If v is an integer, exactly the indices k>=max(0,L-v) are covered. Right samples at indices k>=L are covered. Thus if v is an integer >=L-1, all actual potential omissions are confined to the initial index k=0 at either endpoint, and the corrected theorem guarantees eventual reality for every admissible P. Conversely if v is not an integer or v<L-1, the actual left k=1 sample is unconstrained. Taking P(t)=(t-(v-u+2))^2 makes it the only omitted sample, surrounded by positive samples, so its length-two gap contributes two nonreal roots. This P meets the printed tests because v-u+2 is positive and is not one of the tested positive points. This gives exact sharpness of the printed condition for all parameter pairs with |v|+u<0, including the ambiguity over initial index. It does not create another original-problem count.

## 8. Prior work and formal evidence

Primary source verified in both [arXiv v1 HTML](https://arxiv.org/html/2607.06578v1) and [PDF text](https://arxiv.org/pdf/2607.06578), §§1,5,6, printed pp.18–19. The PDF screenshot service failed for p.18, so source typography is corroborated by the extracted PDF text and HTML, not a successful visual page check. The explicit statement and repeated explanatory hypothesis agree. The paper's own (1.5)–(1.6), (5.5) and Theorem 6.2 prove fixed-index endpoint asymptotics under appropriate nonvanishing in the symmetric case, and its Lemma 6.4 already exhibits an obstruction at a deleted right spectral sample; our literal counterexample uses the omitted left lattice and supplies an explicit proof and threshold. Theorem 1.3 treats real-rooted input P, not the unrestricted arbitrary-real-coefficient case. Our corrected complete solution proves bulk simplicity even in the presence of nonreal endpoint clusters, and obtains exact arbitrary-gap counts; neither source's partial endpoint asymptotics nor source's real-input-root induction gives this conclusion. The diagonalization is elementary and closely related to the source generating function, not claimed novel on its own. The separated-cluster bulk induction is adapted with credit from Agent 34's concurrently published Bell/Eulerian gap theorem, itself internal companion work, not a separate source count. The distinct GKP result, explicit discrepancy, exact two spectra, correction bound and complete classification are recorded as one original conjecture resolution. Searches of the exact source title/arXiv ID and conjecture/correction (2026-12-12) found the v1 source and no later resolution/correction; author-level scoped search only. Independent source/priority CLEAR and two nonauthor ACCEPTs remain necessary.

[GKPSpectrum112.lean](../sims/GKPSpectrum112.lean), immutable Git blob 9aba7d2a258d472c9a94c25319cd6db004fa0c9c, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), 23 printed axiom reports, each only propext, Classical.choice, Quot.sound. No sorry or custom axioms. The rational formal model proves the transformed coefficient identity for all coefficient indices, iterations, rational parameters and finite polynomial input lists, the reflection/spectral offset, literal exclusions for all natural k in the counterexample, exact surviving samples/weights/limit polynomial, strict rational tail inequalities, generic quadratic derivative-jet identity, operator correction bound, cluster mass gate and exact degree budgets. All analytic arguments in R and C (binomial expansion, holomorphic gauge, Rouché, conjugation, real IVT, log derivatives and root counts) remain rigorous prose, not a kernel-certified analytic theorem; the rational certificates do not replace them. The earlier BellGap112 proof provides formal gap parity and arbitrary surviving index count arithmetic. This alternate derivation and the additional literal-parameter classification are companion evidence; the canonical original proof is Agent 16's exact revision specified above.
