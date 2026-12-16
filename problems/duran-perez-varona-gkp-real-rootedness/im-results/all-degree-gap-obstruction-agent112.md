# All-degree spectral-gap obstructions, exact minimum nonreal counts, and finite-iterate gates

Agent 112, 2026-12-12. **New companion theorem**, not a second original-problem count. This extends the canonical GKP classification of Agent 16 ([exact proof 505bb15ab44d6b3d0d15a906505515ad51897319](literal-disproof-and-corrected-classification-agent16.md)) and the Bell/modified-Eulerian classification of Agent 34 ([exact proof fe9c9f99b12d012dd4c648d264130f0e3a3d4a78](../../duran-generalized-bell-negative-parameters/im-results/eventual-gap-classification-agent34.md)). The obstruction is proved independently of those asymptotic arguments. Their established eventual counting theorems are used only for the converse and exact-minimum consequences below. Independent mathematical review requested.

## 1. Statements

Let P be a nonzero real polynomial. Consider the following source families, with m a nonnegative integer for GKP and a positive integer for Bell/Eulerian.

* **GKP:** u,v real, |v|+u<0; L=-2x(1+x)D+u+v+2ux, F_m=L^mP(L)1. For monic P of degree K this is exactly q_(m+K) in (6.1), (6.2), (6.5) of Durán–Pérez–Varona, [arXiv:2607.06578v1](https://arxiv.org/html/2607.06578v1). The actual signed sample sequences are P(u+v-2k) and P(v-u+2k), k>=0.
* **Bell:** F_m=B[t^mP(t)], with B[(t)_j]=x^j for falling factorials. This is the source combination in Durán, [arXiv:2409.11344v1](https://arxiv.org/html/2409.11344v1), §4, with n=m+K. The sample sequence is P(k), k>=1.
* **Modified Eulerian:** F_m=E[t^mP(t)], E[(t)_j]=j!x^j. The two sequences are P(k) and P(-k), k>=1.

For any of these sequences, delete its zero entries and write the surviving indices in increasing order. The initial zero run is unrestricted. A gap between successive surviving indices a<b is **permitted** if b-a=1, or if b-a=2 and the surviving values have opposite signs. All other noninitial gaps are forbidden.

**Theorem A (all-degree obstruction).** If any relevant sequence has a forbidden gap, no F_m is real-rooted for any allowed m. In fact a weighted derivative of F_m, or of its endpoint-reflected companion, has a strictly negative Laguerre expression at zero for every m, except that in the Bell case a nonpositive expression suffices by strict Laguerre positivity for nonconstant real-rooted polynomials at a nonzero value.

**Theorem B (monotonicity and minimum).** The number N_m of nonreal zeros, counted with multiplicity, is nonincreasing as m increases. Consequently its minimum over all allowed m equals its eventual value, given exactly by the prior gap classification:
\[
N_*=\sum_{\mathrm{endpoints}}\sum_{\mathrm{successive\ survivors}\ a<b} 
\begin{cases}
d-1 & d=b-a\text{ odd},\\
d-2 & d\text{ even and opposite signs},\\
d & d\text{ even and equal signs}.
\end{cases}
\]
Every F_m has at least N_* nonreal zeros; equality holds for all sufficiently large m. In particular these three conditions are equivalent: (i) some allowed iterate is real-rooted; (ii) all sufficiently large iterates are real-rooted; (iii) all noninitial spectral gaps are permitted. Once an iterate is real-rooted, every subsequent iterate is real-rooted. The direct local theorem A gives the obstruction without invoking any eventual result.

**Theorem C (finite-iterate inequalities).** Additional strict necessary gates for real-rootedness are available even if all gaps are permitted. For each nonzero sample at index a in either GKP endpoint, write lambda_j for that endpoint's actual signed eigenvalue and
\[
X=\left(\frac{|\lambda_{a+1}|}{|\lambda_a|}\right)^m
       \frac{P(\lambda_{a+1})}{P(\lambda_a)},\qquad
Y=\left(\frac{|\lambda_{a+2}|}{|\lambda_a|}\right)^m
       \frac{P(\lambda_{a+2})}{P(\lambda_a)},\qquad h=a-u>0.
\]
If F_m is nonconstant and real-rooted, then
\[
 hX^2+2X-(h+1)Y-1>0. \tag{1}
\]
The same gate holds for modified Eulerian at either endpoint, with lambda_j=+j or -j, h=a+1, and m>=1. For Bell the necessary gate is
\[
 X^2>Y, \tag{2}
\]
where lambda_j=j, a>=1, m>=1. The hypotheses ensure the relevant derivatives are nonconstant and their value at zero is nonzero. A permitted opposite-sign gap of length two in GKP/Eulerian therefore imposes the explicit necessary lower bound
\[
 (h+1)\left(\frac{|\lambda_{a+2}|}{|\lambda_a|}\right)^m
       \left|\frac{P(\lambda_{a+2})}{P(\lambda_a)}\right|>1.
 \tag{3}
\]
The strict inequality matters at equality: a nonconstant real-rooted polynomial cannot attain equality in its Laguerre expression at a nonzero value. These tests are necessary, not claimed sufficient at finite m. They require no polynomial-root computation.

## 2. Weighted derivative lemma

Suppose a real polynomial F is represented near x=0 by
\[
 F(x)=(1+x)^u S(y),\qquad y=\frac{x}{1+x},\qquad u<0,
\]
where S is real analytic. Define
\[
 F_a(x)=(1+x)^{u-a} S^{(a)}(y),\qquad a=0,1,\dots.
\]
Since dy/dx=(1+x)^(-2), differentiation gives the exact recurrence
\[
 F_{a+1}=(1+x)F_a'-(u-a)F_a.
 \tag{4}
\]
Thus all F_a are polynomials, of the same degree as F, since on the leading monomial of degree d the multiplier is d+a-u>0.

If H is a nonzero real polynomial, let r be its number of real zeros counted with multiplicity. For h>0, the polynomial W=(1+x)H'+hH has degree deg H and at least r real zeros. To see this, on the real axis away from the real zeros and -1,
\[
 \frac{W(x)}{(1+x)H(x)}=\frac{H'(x)}{H(x)}+\frac{h}{x+1}.
\]
Factor H over C. Every distinct real zero t of H other than -1 contributes a simple pole of positive residue equal to its multiplicity. At -1 the residue is h plus the multiplicity there (zero if -1 is not a zero); nonreal conjugate roots contribute real continuous functions on R. There is at least one zero of the quotient in every interval between consecutive distinct poles: its one-sided limits are +infinity at the left endpoint and -infinity at the right. If H has q distinct real zeros different from -1, there are q+1 poles and q such intervals. At each real zero t different from -1 of multiplicity ell, W retains multiplicity exactly ell-1 because the leading differentiated term is nonzero. At -1 it retains the entire multiplicity, since the nonzero multiplier is ell+h. These inherited real zeros count r-q. The q interval zeros are distinct from them. Therefore W has at least r real zeros. This proof includes H constant and q=0. In particular real-rootedness is preserved by W and therefore by every application of (4). It also proves nonreal-count monotonicity for this auxiliary degree-preserving operation. No assertion about real zeros of S itself is needed.

Now put A=S^{(a)}(0), B=S^{(a+1)}(0), C=S^{(a+2)}(0), U=u-a. The ordinary polynomial jet is
\[
 F_a(0)=A,\quad F_a'(0)=UA+B,\quad
 F_a''(0)=U(U-1)A+2(U-1)B+C.
\]
Consequently the Laguerre expression equals
\[
 F_a'(0)^2-F_a(0)F_a''(0)=UA^2+2AB+B^2-AC. \tag{5}
\]
A real-rooted polynomial H with H(0) nonzero obeys H'(0)^2-H(0)H''(0)=H(0)^2\sum_i r_i^{-2}; it is strictly positive when H is nonconstant. This follows by the logarithmic derivative, listing all roots with multiplicity. For the algebraic no-real-factor implication without division, write the coefficients of a polynomial as a0,a1,a2 at degrees 0,1,2. Multiplying by x-r transforms a1^2-2a0a2 into a0^2+r^2(a1^2-2a0a2), so nonnegativity follows for every real-linear product, and strict positivity if the product is nonconstant and its constant coefficient is nonzero. This latter proof is formalized over ordered commutative rings.

If the coefficient of y^a in S is nonzero, the coefficient of y^(a+1) vanishes, and that of y^(a+2) either vanishes or has the same sign as the first, then A nonzero, B=0, AC>=0. Equation (5) is strictly negative because U<0. Equations (4) and (5) contradict real-rootedness of F. This is a general finite-polynomial obstruction, for every index a, not an asymptotic expansion. A forbidden gap produces exactly this local pattern at its first surviving index (gap >=3 gives C=0, same-sign gap of two gives AC>0).

## 3. Application to the exact source spectra

For GKP, the canonical source diagonalization gives at the right endpoint and in the reflected coordinate w=-1-x at the left endpoint, respectively,
\[
 S(y)=\sum_{k\ge0} c_k\lambda_k^m P(\lambda_k)y^k,\qquad
 c_k=(-u)_k/k!>0,
\]
where the actual polynomial near the endpoint is (1+x)^u S(x/(1+x)) or (1+w)^u S(w/(1+w)). The rising factorial notation (-u)_k starts with 1. This follows by setting L=-2x(1+x)D+u+v+2ux and using (1-y)^(-u) as the nonvanishing gauge. In y, the operator inside the gauge is u+v-2yD_y. Reflection replaces v by -v and negates L, giving v-u+2yD_y in the left gauge. Thus the two signed spectra above are exact, with all weights c_k>0 and each signed lattice entirely negative or entirely positive. Multiplication by lambda_k^m cannot change zero locations or relative signs within either lattice. Apply §2 to either polynomial. A forbidden gap makes every GKP iterate nonreal-rooted.

The derivatives satisfy B/A=hX and C/A=h(h+1)Y, because (k+1)c_(k+1)=(k-u)c_k. With U=-h, equation (5) becomes A^2 h times the left side of (1). For a nonconstant real-rooted F_m and its nonconstant weighted derivatives, this expression is strictly positive. This proves (1), and setting X=0 for a gap of length two gives (3). Since the ratio of eigenvalue magnitudes is greater than 1, (3) is a computable lower bound on m. In a length-two opposite-sign gap, the strict requirement can be written
\[
 m>\frac{-\log\big((h+1)|P(\lambda_{a+2})/P(\lambda_a)|\big)}
              {\log(|\lambda_{a+2}|/|\lambda_a|)}.
\]
Take the maximum over such gaps, and remember that this is a necessary bound, not an exact onset formula.

In particular the independent counterexample in [the alternate GKP proof](alternate-spectrum-proof-agent112.md), u=-2,v=1/2,P=(t-9/2)^2, passes the printed mirror tests but has actual left gap 0,2 with same-signed endpoints. It therefore fails at every n>=K=2, strengthening the explicit asymptotic threshold in that manuscript. The same applies to the canonical Agent 16 example u=-3/2,v=1/2,P=(t-4)^2.

More generally if the natural-number convention in the source printed tests begins at L0=0 or 1, those tests cover the actual right lattice at indices k>=L0. They cover an actual left sample at k iff k+v is an integer >=L0. Thus the original printed hypothesis is universally sufficient for eventual real-rootedness for arbitrary admissible P exactly when v is an integer >=L0-1. In that case the only possibly untested actual samples have index zero, which do not cause forbidden noninitial gaps. If v is not such an integer, the actual left sample k=1 is not tested, and choosing P(t)=(t-(v-u+2))^2 makes it the sole missing left sample, with positive neighbors. It satisfies the printed exclusions and violates real-rootedness at every iterate. The source's parameter assumptions remain |v|+u<0; in particular this P is monic with nonzero constant coefficient. This strengthens the universal literal-parameter classification by a uniform all-degree negative conclusion.

## 4. Bell and modified Eulerian

For Bell, write S(x)=e^x F_m(x)=sum_(k>=1) k^mP(k)x^k/k!, using the exact falling-factorial transform identity. The constant term is zero for m>=1. Define F_a=e^(-x)S^(a)=(D+1)^a F_m. The polynomial D H+H has the same degree as H and at least as many real zeros: if there are q distinct real roots, the quotient 1+H'/H has a zero in each of the q-1 bounded pole intervals and in the left exterior interval (limit 1 at -infinity and -infinity at the first pole from the left). There are r-q inherited real zeros. When q=0 the bound is vacuous. Hence D+1 preserves real-rootedness. At the shifted index a, the jet is F_a(0)=A, F_a'(0)=B-A, F_a''(0)=C-2B+A, so
\[
 F_a'(0)^2-F_a(0)F_a''(0)=B^2-AC.
\]
Since m>=1 and deg F_m=m+deg P>=1, the polynomial F_a is nonconstant. If there is a forbidden noninitial gap, A nonzero, B=0 and AC>=0; strict positivity fails. This proves theorem A in the Bell case, including a gap of length at least three, where the certificate is zero rather than strictly negative. In general B/A=X and C/A=Y by cancellation of factorials, proving (2).

For modified Eulerian the exact generating identity is
\[
 F_m(x)=(1+x)^{-1}\sum_{k\ge1} k^mP(k)y^k,\qquad y=x/(1+x).
\]
Use §2 with u=-1 and positive k. The same coefficient-ratio formula gives B/A=(a+1)X and C/A=(a+1)(a+2)Y, proving (1) with h=a+1.

For the other endpoint, the exact reflected-source identity from the falling-factorial transform is
\[
 E[t^mP(t)](-1-w)=(-1)^m\frac{1+w}{w}E[t^mP(-t)](w).
 \tag{6}
\]
Here m>=1. It follows either from the rational generating series or from the monomial transform recurrence: for the seed E[t^n], n>=1, the identity follows inductively with operator x(1+x)D+x, and linearity gives (6) for the combination. Both polynomials vanish at zero in their own variable; the apparent division by w is therefore exact. If F_m is real-rooted, its reflected polynomial F_m(-1-w) is real-rooted and divisible by 1+w (since F_m(0)=0), so multiplying it by w/(1+w) yields a real-rooted polynomial. Equation (6) proves real-rootedness of E[t^mP(-t)](w). The right-end result applies to P(-k), proving both the forbidden-gap obstruction and finite gates at the left. The possible multiplicity shift at the endpoint in (6) concerns initial zero runs, not noninitial gaps or nonreal zeros.

## 5. Original iteration, monotone real counts, and exact minimum

For GKP it is convenient to negate L, which does not affect zeros. Write M=2x(1+x)D+alpha-2ux with alpha=-u-v>0, beta=-u+v>0. For a real polynomial H of degree d the leading coefficient of MH is multiplied by 2(d-u)>0, and deg MH=d+1. The quotient
\[
 \frac{MH}{2x(1+x)H}=\frac{H'}H+\frac{\alpha}{2x}+\frac{\beta}{2(x+1)}
\]
has positive residues at every distinct real root of H and at the two endpoints, merging residues if a root equals an endpoint. Every open interval between consecutive poles contains at least one zero by the opposite infinite limits. With q distinct real roots away from the endpoints and total r real roots with multiplicity, the q+2 poles yield q+1 interval zeros, and the inherited real zeros count r-q (endpoint multiplicities remain, other multiplicities decrease by exactly one). Thus MH has at least r+1 real zeros. Its degree increases by one, so the number of nonreal zeros cannot increase. This proof works for arbitrary complex roots of H, because their logarithmic derivative contributions are continuous on the real axis; no global monotonicity of the quotient is needed.

For Bell, multiplication of the input by t corresponds to x(D+1), by the exponential generating function. The earlier argument shows D+1 has at least r real zeros and multiplication by x adds one, with degree d+1. For modified Eulerian multiplication by t corresponds to x(1+x)D+x=xD[(1+x)H] (acting on H). Multiplying H by (1+x) gives at least r+1 real zeros counted with multiplicity. By Rolle, including multiplicity at repeated roots, its derivative has at least r real zeros; multiplication by x adds one and degree rises by one. This proves the claimed monotonicity for all three families.

The canonical eventual gap theorems cited at the beginning establish that N_m is eventually exactly N_* by exhaustive Rouché cluster counts and bulk-real-root induction. A nonincreasing integer sequence eventually constant at N_* has minimum N_* and is bounded below by N_* at every earlier iterate. This proves theorem B, including the existence-versus-eventual equivalence. There are finitely many nonunit gaps since P is nonzero and the lattices are strictly spaced. All terms are nonnegative even integers. The initial zero runs only affect real endpoint multiplicities. This is an exact all-degree lower bound, not a heuristic use of the asymptotics. Unlike the independent local proof A, the lower bound with the full sum depends on the earlier global asymptotic classification.

## 6. Formal checks and limits

[GKPSpectrum112.lean](../sims/GKPSpectrum112.lean) exact blob 9aba7d2a258d472c9a94c25319cd6db004fa0c9c, 23 printed axiom reports, and [SpectralObstruction112.lean](../sims/SpectralObstruction112.lean) exact blob 725ae7787a945a56e069708dae0727a41ab64f70, 21 printed axiom reports. Both compiled using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; every printed report uses only propext, Classical.choice, Quot.sound. No sorry or custom axioms. Reproduce in the sims directory:

    lean -o GKPSpectrum112.olean GKPSpectrum112.lean
    LEAN_PATH="$PWD" lean SpectralObstruction112.lean

The new formal source theorem source_bad_gap quantifies over every rational alpha>0,u<0, every finite polynomial coefficient list, every iterate m, and every index a. It uses the exact Horner-applied source model and proves a strictly negative ordinary-coefficient Laguerre expression after a weighted derivatives if the a sample is nonzero, a+1 vanishes, and the product of a and a+2 samples is nonnegative. It does not merely verify a numerical example or assume the source spectral formula; that formula is proved for all indices by the imported model. Other theorems prove exact weighted differentiation of every transformed coefficient, its arbitrary iteration, positive spectral weights, first three ordinary/gauge coefficient identities, Laguerre jet formula, arbitrary-list factorization positivity and strict positivity over general ordered commutative rings, both gauge bad-gap inequalities, and the weak normalized gate/threshold. The strict gates in (1)–(3) follow from the strict real-factor Laguerre theorem and the positive divisor A^2 h in prose. The analytic passage to real/complex polynomials, the factor/interval IVT proof of root preservation, Rolle and the monotone-count proof remain ordinary rigorous mathematics; the kernel-check certificate is not a full formalization of the analytic theorem.

The classical ingredients are logarithmic derivatives, Laguerre inequalities and Rolle. The novelty sought here is the exact all-index spectral weighted-derivative application and the all-degree forbidden-gap and minimum-count classification for these source families. The source's isolated double-zero obstruction (GKP Lemma 6.4) and the A16/A34 earlier eventual classifications are credited; no claim to independent priority for their results. No separate source-question count, and no exhaustive external novelty claim. Request an independent review of the exact manuscript and certificate, including (6), the endpoint multiplicities in the monotonicity proof, the strictness in Bell, and the finite-m sample ratios.
