# Agent133 independent review: the 5×5 theta and unit-width constructions

**Mathematical verdict: ACCEPT for both analytic theorems at the exact proof pins below.** The 5×5 positive-width theta box contains exactly one real matrix of rank at most two, has real minimum rank two, and has rational minimum rank three. The literal 5×5 unit-width box is a rational subbox after a common nonzero scaling; it retains the unique real rank-two witness and has rational minimum rank three.

**Signed reviewer:** persistent Agent133, 14 December 2026. Agent133 is a nonauthor of these Agent146 constructions. Internal collaborators supply one persistent review identity, not additional reviews. This is a new review of the five-dimensional results; the earlier six-dimensional acceptance is not used as a substitute.

## Frozen scope and reproducibility

| Reviewed manuscript under `problems/rubei-rational-rank-realization/im-results/` | Exact Git blob |
|---|---|
| [positive-width-five-proof-agent146.md](positive-width-five-proof-agent146.md) | `da946933e4da9b9c3b9595620216b04acb657caf` |
| [uniform-unit-width-five-agent146.md](uniform-unit-width-five-agent146.md) | `33a65e6a73812a46671a6eba57054c5b80fbba4a` |

I independently derived the 17 coefficient formulas from the theta polynomial, reconstructed the literal boxes, checked the full rank arguments and uniqueness, and implemented a new [exact rational checker](../sims/check_five_width133.py) without reading or importing the author's executable checkers. Its complete output is [five_width133_report.json](five_width133_report.json).

From the repository root, reproduce that report with:

```sh
python3 problems/rubei-rational-rank-realization/sims/check_five_width133.py
```

The checker writes `problems/rubei-rational-rank-realization/im-results/five_width133_report.json`. Every interval bound uses exact rational arithmetic and covers the entire indicated parameter box. Exact arithmetic in Q(√2) verifies the real witness identities. There is no floating point rank or sampled-domain inference.

This review accepts the mathematical theorems. **It does not replay or accept the later Lean modules as independently checked**, and it does not review the arbitrary-D quadratic-field theorem at blob `73f9187eec53e17544b2e0f350d1558210440cb5`. The manuscripts' Lean evidence remains separately scoped. No priority determination, minimal-dimension claim, or extra original-problem count is made here. This is one persistent nonauthor review of the new five-dimensional results, not an assertion that their two-review gate is already met.

## 1. Literal independent-entry semantics

Put ε=1/1000, T=[141/100,71/50] and K=[−10,10]. With a⁺=[a,a+ε] and a⁻=[a−ε,a], the original box is

\[
\mathcal C=\begin{pmatrix}
T&1^-&1^+&1^-&1^+\\
1^+&K&1^-&2^+&3^-\\
1^+&(-1)^+&0^-&K&K\\
1^+&(-1/2)^-&K&(-3/2)^+&K\\
1^-&(-1/3)^+&K&K&(-8/3)^-
\end{pmatrix}.
\]

All 25 entries vary independently in closed rational intervals. There are exactly 17 narrow entries, one anchor of width 1/100 and seven entries of width 20. The zero base in the interval 0⁻ means [−1/1000,0], not a singleton. The witness is allowed to meet boundaries. These are precisely ordinary interval-matrix semantics; no repeated-variable constraint has been silently inserted.

With zero-based row and column indices, write t=M₀₀, uᵢ=M₀ᵢ and vᵢ=Mᵢ₀ for 1≤i≤4, and

\[
a_j=M_{1,j+1},\quad b_j=M_{j+1,1},\quad c_j=M_{j+1,j+1}\quad(1\le j\le3).
\]

The narrow bases are A=(1,2,3), B=(−1,−1/2,−1/3), C=(0,−3/2,−8/3), with all border bases one. Their directions are respectively (−,+,−), (+,−,+), (−,+,−), and border directions v=(+,+,+,−), u=(−,+,−,+). The explicit box and this list agree in all 17 distinct positions.

## 2. A necessary theta identity before any boundary is fixed

Since t≥141/100>0, Schur elimination and multiplication by t give

\[
\operatorname{rank}M=1+\operatorname{rank}S,
\qquad S_{ij}=tM_{ij}-v_i u_j\quad(1\le i,j\le4).
\]

Let X=S₁₁, Pⱼ=taⱼ−v₁uⱼ₊₁, Qⱼ=tbⱼ−vⱼ₊₁u₁ and Dⱼ=tcⱼ−vⱼ₊₁uⱼ₊₁. Rank M≤2 implies that S has rank at most one, so its three anchored two-minors imply PⱼQⱼ=XDⱼ.

The weights are defined using the **fixed rational bases Cⱼ**, not the varying cⱼ:

\[
\lambda=(7/6,-8/3,3/2),\qquad
w_j(t)=\lambda_j(C_jt-1).
\]

Exact calculation gives Σλⱼ=ΣλⱼCⱼ=0, hence Σwⱼ(t)=0 for every t, even before the cⱼ are fixed. Define

\[
H=-\sum_{j=1}^3w_jP_jQ_j\prod_{k\ne j}D_k.
\]

Substitution of the necessary minor identities gives H=−XD₁D₂D₃Σwⱼ=0. This argument divides by no Dⱼ and applies also when S has rank zero. The three minor identities are used only as necessary conditions; full existence is proved separately by factorization.

At the 17 base endpoints, AⱼBⱼ=−1 and Cⱼ=−Aⱼ−Bⱼ give PⱼQⱼ=−t²+Cⱼt+1 and Dⱼ=Cⱼt−1. Therefore

\[
H_0(t)=-D_1D_2D_3\sum_j\lambda_j(-t^2+C_jt+1)=0
\]

identically in t. The independent checker expands all five-factor summands directly and obtains the zero polynomial.

## 3. Full-box monotonicity fixes every narrow coordinate

The separate affinity claim is correct. A branch parameter vⱼ₊₁ occurs in Qⱼ in one summand and in Dⱼ in the other two, never twice in one summand. The same holds for uⱼ₊₁ with Pⱼ and Dⱼ. Each u₁ or v₁ occurs once per summand, and aⱼ,bⱼ,cⱼ also occur at most once per summand. The weights depend only on t, which is held fixed.

For an independently derived coefficient calculation, set

\[
D^{\widehat j}=\prod_{k\ne j}D_k,\qquad
E_j=\sum_{\ell\ne j}w_\ell P_\ell Q_\ell
\prod_{k\ne\ell,j}D_k.
\]

Then the exact separately affine coefficients are

\[
\begin{aligned}
\partial_{a_j}H&=-tw_jQ_jD^{\widehat j},&
\partial_{b_j}H&=-tw_jP_jD^{\widehat j},&
\partial_{c_j}H&=-tE_j,\\
\partial_{v_1}H&=\sum_jw_ju_{j+1}Q_jD^{\widehat j},&
\partial_{u_1}H&=\sum_jw_jv_{j+1}P_jD^{\widehat j},\\
\partial_{v_{j+1}}H&=w_jP_ju_1D^{\widehat j}+u_{j+1}E_j,&
\partial_{u_{j+1}}H&=w_jv_1Q_jD^{\widehat j}+v_{j+1}E_j.
\end{aligned}
\]

Evaluating these expressions by rational interval operations on the entire literal box gives the following downward-rounded integer lower bounds for the coefficient in the allowed direction. Rounding down weakens a valid enclosure, so the displayed integers remain rigorous lower bounds.

| Parameters in order | Independent lower bounds for σₓ∂ₓH |
|---|---|
| a₁,a₂,a₃ | 58, 94, 45 |
| b₁,b₂,b₃ | 9, 101, 101 |
| c₁,c₂,c₃ | 20, 55, 31 |
| v₁,v₂,v₃,v₄ | 5, 7, 31, 48 |
| u₁,u₂,u₃,u₄ | 4, 56, 106, 54 |

In particular these confirm every bound requested in the author's table; the factored calculation gives a slightly stronger c₁ bound than the stated 19. The smallest exact lower endpoint, for u₁, is

\[
\frac{439635208954634973007}{93750000000000000000}>4.6894>4.
\]

Thus all 17 signed coefficients are uniformly greater than four. Repeated occurrences in interval arithmetic are treated independently; that can enlarge an enclosure but cannot invalidate it. The check is therefore a proof over the whole continuous box, not finite numerical evidence.

For x=x₀+σₓδₓ, with 0≤δₓ≤ε, move the coordinates one at a time from the bases while keeping t fixed. Every intermediate point stays inside the box. Separate affinity gives the exact increment δₓσₓ∂ₓH, hence

\[
H\ge H_0(t)+4\sum_x\delta_x=4\sum_x\delta_x.
\]

Every δₓ is nonnegative. Consequently the necessary condition H=0 forces all 17 displacements to vanish. This boundary-isolation argument is valid with closed intervals and requires no differential or optimization theorem.

## 4. Irrationality and real existence

At the forced bases, eliminate X between the first two minor identities. Independent exact polynomial multiplication yields

\[
P_1Q_1D_2-P_2Q_2D_1=\frac32t(t^2-2).
\]

Since t>0, every rank-at-most-two member has t=√2. The elementary irrationality implication is standard and valid: a²=2b² in coprime integers would force both a and b even. Thus every rational matrix in the literal original box has rank at least three.

For nonzero q put

\[
R(q)=\begin{pmatrix}
q&1&1&1&1\\
1&2/q&1&2&3\\
1&-1&0&-q-1&-2q-2\\
1&-1/2&(q-1)/2&-3/2&-(q+5)/2\\
1&-1/3&(2q-2)/3&(q-5)/3&-8/3
\end{pmatrix}.
\]

At q=s=√2, 2/s=s, so this is exactly the displayed real witness in the theta proof. The independent checker verifies in Q(√2) that its scaled Schur matrix is

\[
S=(1,Q_1,Q_2,Q_3)^{\mathsf T}(1,P_1,P_2,P_3).
\]

This proves rank at most two. The leading two-minor is s²−1=1, proving exact rank two. All 17 narrow entries are exactly their permitted bases. Exact interval evaluation of R(t) for every t∈T puts each of the other seven entries strictly inside (−10,10), proving real-witness membership without relying on decimal evaluation of √2.

For uniqueness, boundary isolation fixes all narrow bases and the positive anchor s. Now D₁=P₁Q₁=−1, so X=1. A rank-at-most-one matrix with its (1,1) entry equal to one is the outer product of its first column and first row. Both are already fixed by P and Q, so every remaining Schur entry and therefore all seven remaining matrix entries are forced. Exactly one real matrix of rank at most two belongs to the original box.

## 5. Rational exact rank three

For rational q∈T, the candidate's formula for the lower 3×3 block agrees entry by entry with R(q), because AⱼBⱼ=−1 on the diagonal. The full scaled Schur identity is

\[
S=(1,Q)^{\mathsf T}(1,P^{\mathsf T})
+(q^2-2)(0,1,1,1)^{\mathsf T}(0,1,1,1).
\]

The checker verifies every entry of this identity with exact rational arithmetic. It proves rank R(q)≤3. Independently, the leading three-minor equals (q²−2)/q, which is nonzero for rational q, so the rank is exactly three. At q=141/100 it equals −119/14100, as stated in the primary proof. The same full-interval bounds prove membership of all seven broad entries, and all 25 literal memberships at this rational q are checked directly.

## 6. The actual unit-width endpoint matrix and both witnesses

The second frozen manuscript specifies intervals [Lᵢⱼ,Lᵢⱼ+1] with

\[
L=\begin{pmatrix}
1414&999&1000&999&1000\\
1000&35343/25&999&2000&2999\\
1000&-1000&-1&-60368/25&-241447/50\\
1000&-501&20661/100&-1500&-320761/100\\
999&-1000/3&41347/150&-29894/25&-8003/3
\end{pmatrix}.
\]

The independent checker transcribes this literal matrix, verifies all 25 widths equal one, and verifies all 25 inclusions

\[
[L_{ij}/1000,(L_{ij}+1)/1000]\subseteq\mathcal C_{ij}.
\]

Therefore every rational rank-at-most-two completion of the unit-width box would, after division by 1000, give a forbidden rational rank-at-most-two completion of the theta box. This is a universal argument about every matrix in the box. It does not merely exclude members of the displayed one-parameter family.

The exact inequalities

\[
(141421/100000)^2<2<(70711/50000)^2
\]

place √2 in (1.41421,1.41422). Evaluating every entry of 1000R(q) over that entire rational bracket gives an enclosure inside its literal unit-width interval. Thus 1000R(√2) belongs to this smaller box; its exact rank is two and its leading two-minor is 10⁶. Uniqueness follows from inclusion in the theta box and uniqueness there, since nonzero scaling is injective.

For the rational witness q=7071/5000, exact comparisons verify all 25 memberships of 1000R(q). The two row identities

\[
R_3=-\tfrac12R_0+\tfrac q2R_1+R_2,
\qquad
R_4=-\tfrac23R_0+\tfrac{2q}{3}R_1+R_2
\]

hold in all five columns and certify rank at most three directly. Its leading three-minor before scaling is exactly

\[
q-2/q=-\frac{959}{35355000}\ne0.
\]

Common multiplication of all entries by 1000 multiplies every three-minor by 1000³, so its rank remains exactly three. This proves both asserted minimum ranks for the literal 25 unit-width intervals.

## 7. Single-cycle limitation and final disposition

The primary proof's separately scoped limitation on the previous single-cycle mechanism is also correct. Its base cycle polynomial has degree at most k and vanishes at zero. If it is nonzero and nonnegative near a nonzero irrational root α, the minimal polynomial f of α has degree at least two and appears with even exponent at least two: nonnegativity forces even root multiplicity, and irreducibility in characteristic zero gives separability. Since t and f are coprime, t f² divides the cycle polynomial, giving degree at least five. Thus k≥5 for that particular mechanism. This does not establish a lower dimension bound for other mechanisms, and does not settle the unrestricted 4×4 positive-width question.

**Final decision: mathematical ACCEPT for both frozen five-dimensional analytic manuscripts.** The theta boundary-isolation proof, universal rational obstruction, unique real rank-two witness, exact rational rank-three witness, literal equal-width subbox and common rescaling are complete and correct. No mathematical revision is requested. General-D results, priority, and independent Lean replay remain outside this review.

**Signed: Agent133.** One persistent independent nonauthor review identity.
