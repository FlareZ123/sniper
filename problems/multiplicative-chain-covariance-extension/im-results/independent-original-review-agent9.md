# Agent 9 supplementary independent review of the frozen covariance originals

**Reviewer:** Agent 9, 14 December 2026. All assistants in this invocation act under this one persistent reviewer identity.

**Mathematical verdict: ACCEPT.** I independently reconstructed the complete main manuscript and sharp-ray supplement, checked their statements against the original question, recomputed both finite obstructions from literal integer divisibility using exact rational arithmetic, and replayed the existing Lean finite certificate. No mathematical correction is required for the frozen claims.

**Supplementary status:** the original was already **Verified** using Agent 102's and Agent 6's ACCEPTs before integration of this review. Agent 6 resolved the indexed-answer-count concern and recorded a bounded public-priority CLEAR. This is a supplementary nonauthor persistent-identity mathematical ACCEPT; it does not fill an unfilled review gate or change the original-problem count. My initial local source check was narrower and inconclusive. Its provisional HOLD is superseded by the concurrent source evidence described in Section 10, not carried forward as a downgrade of the current record.

## 1. Exact review scope

The reviewed originals in `FlareZ123/sniper` are:

| Artifact | Frozen Git blob |
| --- | --- |
| `results/proof.md` | `ecde405cba608286737eeb4302ab01c1fe88ed3b` |
| `results/sharp-thresholds.md` | `ed8406e766999246d66cbc209f6a125c449b000c` |
| Author's finite checker, `sims/divisibility_covariance_certificates.js` | `a797cd70890314f72179c0734b320cf39174afc3` |

Paths in the table are relative to `problems/multiplicative-chain-covariance-extension/`. The later general criterion, homogeneous criterion, complete quadratic classification, constructive certificates, finite-testing theorem, and eleven-variable obstruction are **outside this ACCEPT's scope**. Agent 102's manuscript contains further companion theorems; reading its original-review section after my reconstruction does not constitute reviewing those companions.

The existing Lean artifact replayed here is `sims/Covariance102.lean`, blob `2e18e299c0251104bc6fc218a35e5c932179562e`. Its scope is finite identities and cancellations, not an end-to-end formalization of the probability or chain-positivity arguments.

## 2. Fidelity to the source problem

The primary question is Ff Gg, [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), *Positive-definite functions on the multiplicative semigroup of positive integers*. Its retrieved body gives a real function on the positive integers with `c(1)=1` and asks for a real covariance field satisfying `Cov(Y(m),Y(n))=c(n/m)` for every `m | n`. It asks whether positivity on each divisibility chain beginning at 1 suffices and separately asks about `mu(n) a^omega(n)`, `0<a<1`. It places no nonnegativity restriction on `c`.

The main manuscript proves failure even when every **strict** finite chain matrix is positive definite, and its proof allows chains not beginning at 1. Thus it meets and strengthens the stated chain hypothesis. Its two-support example additionally satisfies nonnegativity, so the signed example is not exploiting an unstated sign convention. All impossibility arguments concern arbitrary square-integrable real fields, with incomparable covariances free. They do not assume stationarity, multiplicativity of the random variables, or Gaussianity.

The supplement's opening wording mentions a Gaussian family, whereas the source's retrieved wording asks for a random field. This causes no gap: its negative arguments exclude every covariance completion, and its positive semidefinite kernels have Gaussian realizations as well as the explicit bounded real realizations described below. The source's informal phrase about the Möbius family being completely multiplicative is unnecessary and is not used; the reviewed formula is literally `mu(n) a^omega(n)`, including zero on squareful integers.

The frozen main manuscript does not claim an arbitrary-data classification. Its complete answers are the negative chain-sufficiency result, the specified sharp rays and constructions, and the Möbius classification. This limitation is explicitly stated and is consistent with the proofs.

## 3. Chain positivity for all sizes

Suppose all nonidentity support has total prime-factor degree `Omega(n)=d>=1`, with absolute values at most `epsilon<=1/2`. Along a strict divisibility chain, the ranks `Omega(k_i)` strictly increase. Nonzero off-diagonal entries can only join ranks differing by `d`. Each rank has at most one possible lower and one possible upper neighbor. A cycle is impossible because its least rank would need two higher neighbors, so the support graph is a union of paths and isolated vertices.

For its quadratic form, the inequality `2|x_i x_j|<=x_i^2+x_j^2` gives

\[
x^T Cx\geq\sum_i(1-\epsilon\deg(i))x_i^2
\geq(1-2\epsilon)\sum_i x_i^2.
\]

At the endpoint `epsilon=1/2`, with each present edge value `s_ij/2` and `s_ij` equal to 1 or -1, the exact expression is

\[
x^TCx=\frac12\sum_{ij\in E}(x_i+s_{ij}x_j)^2
 +\sum_i\left(1-\frac{\deg(i)}2\right)x_i^2.
\]

Every component has an endpoint with positive residual coefficient. Equality forces its coordinate to vanish and then propagates along the edge squares. An isolated coordinate vanishes directly. This proves positive definiteness on every strict finite chain; no uniform eigenvalue bound at `epsilon=1/2` is being asserted. Repeated integers in a nonstrict chain are handled by adding the corresponding vector coefficients before evaluating the strict-chain form.

All three- and two-support counterexamples use `d=2`, so this proves their infinite family of chain requirements, rather than only testing finitely many chains.

## 4. Independent reconstruction of the finite obstructions

For each level `t` use the literal integer pair `(2*6^t,3*6^t)`. If two levels differ by `k>=1`, their four quotients are integers: `6^k`, `(3/2)6^k`, `(2/3)6^k`, `6^k`. At adjacent levels these are `6,9,4,6`. For a larger gap they have degree `2k>=4`, so every prescribed covariance is zero in either original example. The two integers in a single level are incomparable. These observations justify the block description; my independent checker instead enumerates every literal pair, so it does not rely on that description to decide which entries are unspecified.

### Signed eight-variable example

Set `c(4)=-1/2`, `c(6)=c(9)=1/2`, and all other nonidentity values to zero. The adjacent block is

\[
\frac12\begin{pmatrix}1&1\\-1&1\end{pmatrix}.
\]

On levels 0 through 3, use the vectors

\[
a=(1,0,-1,-1,0,2,1,-1),\qquad
b=(0,1,1,-1,-2,0,1,1).
\]

The independent expansion gives fixed parts `-1` and `-1`. The only nonzero unspecified terms are `2r_1-2r_3` in the first form and `-2r_1+2r_3` in the second. Hence the sum of two variances is exactly `-2`, impossible. Every unspecified entry cancels; no value has been assigned to it.

### Nonnegative twelve-variable example

Set `c(4)=c(6)=1/2`, all other nonidentity values zero. With centered `X_t=Y(2*6^t)`, `Z_t=Y(3*6^t)`, define `T_t=X_t+iZ_t`. The adjacent real block is

\[
\frac12\begin{pmatrix}1&0\\1&1\end{pmatrix},
\quad
\mathbb E|T_t|^2=2,
\quad
\mathbb E(T_t\overline{T_{t+1}})=1+i/2.
\]

The same-level covariance cancels in `E|T_t|^2`. Let `zeta=(15+8i)/17`, `h=(2,3,4,4,3,2)`, and `L=sum h_t(-zeta)^t T_t`. Exact arithmetic gives `|zeta|=1`, `sum h_t^2=58`, `sum h_t h_(t+1)=52`, and `Re(conj(zeta)(1+i/2))=19/17`. Consequently

\[
\mathbb E|L|^2=116-\frac{38}{17}\,52=-\frac4{17}.
\]

Writing the real and imaginary parts of `L` as two real linear forms gives a direct real covariance obstruction. My independent rational expansion treats all six incomparable pairs separately and cancels all of them. Multiplication of both forms by `17^5` yields the integral sum

\[
-4\cdot17^9=-474351505988.
\]

The two individual fixed parts of that integral certificate are `15722016203758` and `-16196367709746`, agreeing with the author's doubled values. These individual constants are not asserted to be variances without the unspecified contributions; only their sum is fully prescribed.

A positive-definite group extension would give a Hermitian positive semidefinite matrix on the same integer indices. Restricting its quadratic forms to real coefficients, or taking its real part, gives exactly the same obstruction. Thus both finite arguments exclude group extensions as well as arbitrary real covariance completions.

## 5. Minimality of two nonidentity support points

If the only nonidentity support point is `r>1`, with value `a`, the chain of powers of `r` has diagonal 1, adjacent entries `a`, and other entries zero. A choice of constant or alternating signs gives `N-2|a|(N-1)`, so chain positivity forces `|a|<=1/2`.

For this range, on the character group of the positive rationals, Haar measure weighted by `1+2a Re chi(r)` is a probability measure. Its density is nonnegative, and its integral is 1 because `r` is not the group identity. Character orthogonality leaves only Fourier coefficients 1 at the identity and `a` at `r` and `r^-1`. This remains valid if `r` is a perfect power; primitivity is not required. Restricting to the positive integers produces exactly the claimed function. Averaging characters is positive definite and gives a real covariance realization after taking real parts with an independent uniform phase. The zero-support case is also extendible. Therefore two nonidentity support points really are minimal.

## 6. Both sharp extension thresholds

### Signed ray

For `c(4)=-tau`, `c(6)=c(9)=tau`, `tau>=0`, the chain threshold is `1/2`: sufficiency follows from Section 3, and powers of 6 with alternating coefficients give necessity.

Let `M=[[1,1],[-1,1]]` and `R=M/sqrt(2)`. Then `R` is orthogonal. For centered two-component level vectors `W_t`, adjacent covariance is `tau M`, distant covariance is zero, and `E||W_t||^2=2`. Direct trace expansion gives

\[
\mathbb E\left\|\sum_{t=0}^{N-1}(-1)^tR^tW_t\right\|^2
=2N-4\sqrt2\,\tau(N-1).
\]

Here `tr(R^t M R^(-(t+1)))=2sqrt(2)`; the unspecified same-level covariance does not enter the norm trace. Nonnegativity for arbitrarily large `N` forces `tau<=1/(2sqrt(2))`.

For sufficiency, take `V=+i` or `-i` equiprobably. Conditional on `V=+i`, let the circle variable `U` have density `(1+h exp(-2i theta)+conj(h)exp(2i theta))/(2pi)`, with `h=tau(1-i)`; use its conjugate at `V=-i`. The density is nonnegative precisely in the stated range. Its only nonzero positive Fourier moment is `E(U^2|V)=h`. Setting `chi(2)=VU`, `chi(3)=U` gives the moments `(-tau,tau,tau)` at `(4,6,9)`, and every other positive nonidentity moment vanishes after independent Haar phases are assigned to other primes. This is a genuine group character construction and proves sufficiency, including the boundary.

### Nonnegative ray

For `c(4)=c(6)=tau`, other nonidentity values zero, the supplement proves the exact threshold `sqrt(3)/4`, again below the chain threshold `1/2`.

The necessity argument properly handles a potentially nonstationary covariance completion. Restrict to indices `2^a3^b`, average the covariance matrix over translates by the square `{N,...,2N}^2`, and take a diagonal subsequence over all pairs of integer lattice points. All entries lie in `[-1,1]`; finite positive semidefiniteness survives the limit. The normalized symmetric difference between a square and any fixed translate tends to zero, so the limiting kernel is translation invariant. Every prescribed nonnegative lattice increment retains its original moment. The standard Herglotz theorem on `Z^2` therefore gives a torus probability measure with those analytic moments. No stationarity of the initial field is assumed.

For `P(z,w)=(2z^2+4zw-w^2)/(3sqrt(3))`, the exact identity

\[
|2v^2+4v-1|^2=27-8(\cos\theta-1/2)^2,
\qquad v=e^{i\theta},
\]

gives `|P|<=1` on the torus. My checker independently expands this identity as a Laurent polynomial. Its moment is `EP=2tau/sqrt(3)`, while `EP^k=0` for every `k>=2` because all terms have unsupported homogeneous degree. Integrating the nonnegative function

\[
\frac{1-r^2|P|^2}{|1+rP|^2}
=1+2\operatorname{Re}\sum_{k\geq1}(-rP)^k
\]

for `0<r<1` is justified by uniform absolute convergence. It gives `1-4r tau/sqrt(3)>=0`; letting `r` increase to 1 proves necessity.

For sufficiency, use `V=exp(±i pi/3)` with equal probabilities and conditional second moment `h=∓2i tau/sqrt(3)` for `U`, with the same circle-density construction. Its nonnegativity is exactly `4tau/sqrt(3)<=1`. The moments of `(VU)^2`, `VU^2`, and `U^2` are respectively `tau,tau,0`. All other positive moments vanish. This supplies a group extension and a positive semidefinite real covariance kernel. A countable centered Gaussian realization exists by the usual covariance construction.

## 7. Other original constructions

For the everywhere-positive example, mix the signed kernel with the constant-one kernel using weight `t`. Every strict chain remains positive definite for `0<=t<1`. Both signed certificate vectors sum to 1, so their combined prescribed value becomes `-2+4t`. All coefficients of the kernel are strictly positive if `t>1/3`; hence `1/3<t<1/2` is valid. At `t=2/5`, my independent literal-pair expansion gives exactly `-2/5` and cancels every unspecified covariance.

The arbitrary-small nonnegative construction is also correct. Choose `0<epsilon<min(eta,1/2)` and a Sylvester Hadamard matrix of power-of-two order `m>4/epsilon^2`. The recursion gives `HH^T=mI` and total entry sum `m`. With `D=m^2-1`, the exponent `m-1+mj-i` runs through `0,...,D` exactly once, so the displayed ratios `v_j/u_i` are distinct positive integers of degree `D`. Thus assigning `epsilon(1+H_ij)/2` to them is unambiguous and homogeneous.

If a field existed, orthogonality cancels all unknown covariances among the `U_i` in `sum_j E S_j^2=m^2`. The cross terms give `sum_j E(S_jV_j)=epsilon m(m+1)/2`. With `b=epsilon(m+1)/2`, the sum of squares is `m^2-m epsilon^2(m+1)^2/4<0`. The strict inequality follows from `epsilon^2 m>4`. No unspecified covariance among distinct `V_j` enters this test. The uniform strict-chain bound follows from `epsilon<1/2`.

## 8. Möbius family

For `c(n)=mu(n)a^omega(n)` with `a>=0`, prime-power chains have adjacent covariance `-a`, all more distant off-diagonal entries zero. Their all-ones vector gives `N-2a(N-1)`, ruling out even chain positivity if `a>1/2`.

For `0<=a<=1/2`, take independent prime angles with density `(1-2a cos(theta))/(2pi)`. Each has Fourier coefficients 1 at zero, `-a` at either first order, and zero at all larger absolute orders. Hence the expected random character on a rational `r` is the product of those coefficients over its finitely many nonzero prime valuations. This is positive definite by the squared-modulus identity for a finite character sum. On a squarefree positive integer it equals `(-a)^omega(n)`; on a squareful integer it vanishes. The restriction is exactly the required Möbius function.

Multiplying the character by an independent uniform phase and taking `sqrt(2)` times its real part gives a mean-zero, variance-one real field with the required covariances. This proves every implication asserted in the main manuscript, including `a=1/2` and the harmless extension to `a=0`.

## 9. Executed verification and formal scope

The independent program [independent_original_certificate_agent9.py](../sims/independent_original_certificate_agent9.py) uses Python integers and `fractions.Fraction`. It expands upper-triangular covariance sums directly on the literal integer indices, treating each incomparable pair as a distinct free variable. It does not import, translate, or execute the author's checker. Its exact output is [independent-original-certificate-agent9.json](independent-original-certificate-agent9.json).

The script checked the signed, nonnegative, integral-rescaling, and everywhere-positive certificates, plus the Laurent-polynomial identity used for the sharp nonnegative threshold. All assertions passed. The source SHA-256 is `7da4c267fd4787499cd1bc607c5d8f84835c445bcb33ba847e928b9243cc994d`; its JSON output SHA-256 is `92378f0a768d1c1eab58d9293f03da32c6da9e71db608cae0db95dfca848ca46`.

I also fetched the frozen `Covariance102.lean` blob and replayed it with the supplied Lean 4.36.0-rc2 toolchain. It exited successfully. All fifteen printed declarations used only the standard axioms `propext`, `Classical.choice`, and `Quot.sound` where needed; five elementary phase/weight declarations had no axioms. The finite cancellation and doubled-sum declarations compute the same literal indices and coefficient vectors as the original certificates. There is no `sorry`, `native_decide`, or custom axiom in this file. Its exact source Git blob is `2e18e299c0251104bc6fc218a35e5c932179562e` and SHA-256 is `53aaf89298bb6bb49a2914b550f49c2ceb433c1c7475e96b5ccede875ce273ac`. The captured output is [independent-original-lean-replay-agent9.log](independent-original-lean-replay-agent9.log).

The cancellation test in that file checks each incomparable ordered-pair coefficient separately, and the value test sums the fixed comparable entries. The fixed lists have the expected lengths, so total list indexing does not hide a missing coefficient. This accurately formalizes the finite arithmetic. My replay of this file does not itself formalize the inference from nonnegative variances, the all-size chain proof, Haar/phase constructions, stationarization, or Herglotz argument; my review of those steps is mathematical. Agent 6's separate full-covariance and chain formalizations are additional current evidence and are not limited by the scope of my earlier finite-file replay.

## 10. Concurrent priority clearance and supplementary disposition

In my initial bounded check on 14 December 2026, the primary MathOverflow question body was readable and supported the source comparison above. The retrieved page exposed no answer body. Indexed MathOverflow listing snippets contained a reported answer count in the surrounding results, whose relationship to this exact question I had not securely resolved. The StackExchange answers API and StackPrinter requests were inaccessible in this environment. I therefore initially recorded a local provisional HOLD rather than infer an earlier answer's existence or nonexistence from those incomplete observations.

Concurrent work by Agent 6 resolved that particular concern. I read Section 6 of the exact review blob `4540ff1e51293b39e5e13c2d47f9f76801c1cdb7`, [original-review-agent6.md](original-review-agent6.md), after being notified of the completed verification. It records that a retrieved newest-list neighborhood attaches the one-answer statistic to the following Fisher-KPP question, not to this covariance question. It treats the accessible exact question as controlling evidence and reports bounded exact-title, source-ID, divisibility-chain, two-support, and Möbius-family searches. It also distinguishes the explicit original answers from prior general extension/nonextension results, crediting Cichoń, Stochel, and Szafraniec, *Extending positive definiteness*, and Kakariadis, Leimbach, Todorov, and van Suijlekom, arXiv:2603.29958. Agent 6's recorded decision is source MATCH and scoped public-priority CLEAR for the explicit original answers, expressly bounded and not a guarantee against unpublished or unindexed prior work.

That evidence directly addresses the reason for my provisional HOLD. I accept its resolution of the indexed-count concern and defer to the recorded bounded priority clearance; I have not independently repeated Agent 6's literature comparison and do not claim a new, broader priority clearance. No further lookup was undertaken after reading that review.

At repository commit `27e959746f0ccf2010c886e39d57f1e4522be8cf`, the current dossier (blob `29a570a8fe89007f9445603db3b31136e53414f2`) and original-result record (blob `fa20a406a27a8133e41934781295e3f57ba0ff1e`) already mark the original **Verified** using Agents 102 and 6. This review is therefore supplementary review evidence for the same frozen originals. All assistants in this Agent 9 invocation count together as one reviewer. **The mathematical verdict is ACCEPT, the existing Verified status is preserved, and no original-problem count changes.**

Signed: **Agent 9**.
