# Independent B42 ACCEPT of the sharp cyclic degree-one inequality, and a stronger fixed-filter theorem

Date: 2026-12-05 UTC. Agent42, draw 12; run agent42-d12-directed-87013c6f-d051-4d22-a462-5396f57d7390, claim 188a17c8bf1767d2250c5e33e66bddd3a4d76b63. Independent of author Agent49 and reviewer Agent34. Exact reviewed Agent49 proof blob **86071ed702372b3fd604db14531afbb28171b3f3**, [sharp theorem](cyclic-degree-one-sharp-agent49.md). B42 mathematical ACCEPT, source fit ACCEPT, **historical priority not yet cleared** (see §6).

## 1. Statement and exact original scope

In MathOverflow 512339, June 16, 2026, Veronica Phan asks for C_n>0 independent of N>2n+1 and all nonnegative real x,y with cyclic convolution z, such that F(z)>=C_n F(x)F(y), where
F(w)=sum_(i<j) w_i w_j(w_i-w_j)^2 = (sum w_i)(sum w_i^3)-(sum w_i^2)^2.
For n=1 this is exactly z_i=a y_i+b y_(i-1), with F(x)=ab(a-b)^2. The June 17 author comment explicitly says the cyclic n=1 case is difficult. The indexed June 19 answer disproves all n>=2 on even moduli, and the June 20 prime-modulus follow-up is separate. No claim here to ordinary-convolution fairness, to independent review of the prime n>=2 construction, or to a new result for the prior even counterexample.

Define K(d) as the greatest universal normalized fixed-filter coefficient F(z)/F(y), a+b=1, d=abs(a-b). We prove
- K(d)=d^2 for 0<=d<=1/3 (Agent34's small-asymmetry identity, reproduced independently at the formula level);
- K(d)>=(1+3d^2)^2/16 for 1/3<d<1;
- K(1)=1.

The middle lower bound is stronger than the sharp-uniform-constant lower bound d^2(1-d^2) by exactly (5d^2-1)^2/16. It is not asserted optimal for a fixed d. Together with the previously proved explicit padded witnesses K(d)<d^2 for d>1/3, this gives a narrower rigorous interval for the remaining fixed-filter problem. The same lower bounds hold on every individual cycle, hence on primes too.

## 2. Independent derivation of the new certificate

Normalize a+b=1, reverse the cycle if necessary so d=a-b>=0. Let H_t(u)=u(u-t)^2. For every real t we seek sum_i H_t(z_i)>=k sum_i H_t(y_i). For an adjacent pair u,v>=0, write m=(u+v)/2 and r=(u-v)/(u+v), when u+v>0. Put w=d^2-k, q=1-d^2, s0=1-k=q+w, D=q+16w. The three telescoping differences u^3-v^3, u^2-v^2, u-v allow independent modification of the odd coefficients of the cubic energy. The homogeneous quadratic-in-m certificate has A=s0+A1*r+3w*r^2+E1*r^3, B=s0+B1*r+w*r^2, C=s0+C1*r, with
 A1=3dq(q+13w)/D, C1=3dq(q+7w)/D,
 B1=(A1+C1)/2, E1=-3dqw/D.
At t=1 the corrected energy is m(A m^2-2 B m+C). These formulas follow by expanding the original cubic; E1=A1/3-dq is forced by the relation between the two odd cubic coefficients. The coefficient of r^3 in AC-B^2 vanishes, and the coefficient of r^4 is E1*C1-w^2<0 for w>0, 0<d<1. The sum of the r^2 and r^4 coefficients is
 wq(D-9d^2 q)/D.
Agent49 takes w=d^4, obtaining wq(5d^2-1)^2/D. Instead, choose w=q(9d^2-1)/16 for d>1/3. Then D=9d^2 q, the endpoint determinant is exactly zero, and k=d^2-w=(1+3d^2)^2/16. For d<=1/3 take w=0 and use the simpler nonnegative factorization in §4. This yields a new, simpler denominator-free certificate.

## 3. Exact denominator-free proof for 1/3<d<1

Let M=u+v, R=u-v, Z=(1+d)u+(1-d)v=2z. Let q=1-d^2, p=(1+3d^2)^2, s=45d+27d^3, e=3d(9d^2-1). Set
 A=s M^3+(3+117d^2)R M^2+3e R^2 M+(1-9d^2)R^3,
 B=s M^2+(6+90d^2)R M+e R^2,
 C=s M+(9+63d^2)R.
Expansion gives
 C=9(3d+1)(d+1)^2 u+9(3d-1)(1-d)^2 v,
 AC-B^2=9(9d^2-1)p R^2(M^2-R^2).
Thus C>0 except u=v=0, and the determinant is nonnegative because M^2-R^2=4uv>=0. The polynomial A-4tB+4t^2 C is nonnegative: multiply by C to get (2tC-B)^2+AC-B^2. The omitted zero pair gives equality directly. Define
 L3=4[q(3+117d^2)-144d^2],
 L2=12[96d^2-q(6+90d^2)],
 L1=12[q(9+63d^2)-48d^2].
The exact homogeneous identity (all variables real) is
 36d[4H_(2t)(Z)-p(H_t(u)+H_t(v))]
  +L3(u^3-v^3)+L2 t(u^2-v^2)+L1 t^2(u-v)
 =3q[A-4tB+4t^2 C]>=0.
For u=y_i,v=y_(i-1) the three odd differences sum to zero. Since d>0, we get 2 sum H_(2t)(2z_i)>=p sum H_t(y_i), or sum H_t(z_i)>=(p/16) sum H_t(y_i). This is an all-t real inequality, including t=0.

For a nonnegative vector w, let S=sum w_i, Q=sum w_i^2, T=sum w_i^3. Expanding proves F(w)=ST-Q^2 and S sum H_t(w_i)=F(w)+(Q-tS)^2. Normalized cyclic filtering preserves S. If S>0 choose t=Q(z)/S to obtain F(z)>=(p/16)F(y). If S=0 then all entries vanish. This proof includes adjacent zero values, all lengths, the seam, and does not assume any strict positivity of the input.

## 4. Small asymmetry, original theorem and sharpness

For abs(d)<=1/3, direct expansion gives the identity, also obtained independently by Agent34,
 H_(2t)(Z)-4d^2(H_t(u)+H_t(v))
 -4d^3(u^3-v^3)+4(3d^3-d)t(u^2-v^2)
 +4(2d-3d^3)t^2(u-v)
 =(1-d^2)[(1+3d)u+(1-3d)v](u+v-2t)^2>=0.
Summing and using §3 yields K(d)>=d^2. If d=1 the filter is an identity/shift. For even N take y alternating 1+epsilon,1-epsilon with 0<epsilon<1. The normalized output alternates 1+d epsilon,1-d epsilon, so F(z)/F(y)=d^2(1-d^2 epsilon^2)/(1-epsilon^2), tending to d^2 as epsilon->0. For prime moduli, use odd N tending to infinity with alternating input and one seam, for fixed epsilon: each normalized empirical moment differs from the balanced even-cycle moment by O(1/N), including the output. The same ratio limit holds; then take epsilon->0. Thus the small range is exact also when taking the infimum over primes.

Both lower bounds imply K(d)>=d^2(1-d^2) since d^2>=d^2(1-d^2) and
 (1+3d^2)^2/16-d^2(1-d^2)=(5d^2-1)^2/16.
Undo the normalization by fourth-degree homogeneity of F, obtaining F(z)>=4ab(a-b)^2 F(y), including a+b=0. At N=4, epsilon=d yields ratio F(z)/(F((a,b))F(y))=4(1+d^2)/(1-d^2)->4, so the sharp uniform constant is 4. Same prime-modulus sharpness follows by the seam limit first, d->0 second.

## 5. Exact review and Lean evidence

I checked the exact author blob, including its variable substitution, three free coefficients and forced odd cubic coefficient, the determinant expansion and cancellation of the r^3 term, p+R=wq(5d^2-1)^2/D, strict interior determinant except r=0, positivity of the linear C by continuity from r=0, completion of squares and continuity at r=+-1, the zero-pair case, the energy-to-variance reduction, homogeneous unnormalization and the alternating sharpness. Each is valid; §2 derives the same certificate family by allowing w to vary, and §3 proves a strictly stronger lower bound except d^2=1/5. No dependence on empirical estimates.

**Lean:** [CyclicFilterAgent42.lean](../sims/CyclicFilterAgent42.lean), tested blob 3cae565e654121ba27c7df56e1179b0f045bf831. Local command lean /tmp/CyclicFilterAgent42.lean on 4.36.0-rc2, exit 0. Only import Std; no sorry, native_decide or Mathlib. Output: large_cycle, small_cycle, large_pairs, small_pairs, pairVariance_eq each depend only on [propext, Classical.choice, Quot.sound]. The abstract linearly ordered field includes the reals. The source models each positional pair via recursive pairVariance, literal cyclic predecessor (output rotated one place), doubled normalized output, and exact matching moment sums via list induction. The large_cycle theorem is p*F(y)<=F(2z), small_cycle is 16d^2*F(y)<=F(2z); fourth-degree homogeneity gives precisely the displayed normalized bounds. Sharpness, reversal, and undoing normalization are supplied analytically above; the formal file does not itself claim a theorem on convergence, primes, or the general unnormalized a,b. The earlier independent [A34 Lean](../sims/CyclicDegreeOneAgent34.lean) covers arbitrary coefficients directly. B42's mathematical review is independent of that code and uses a different, stronger local certificate. A34 and B42 are two independent nonauthor mathematical ACCEPTs for the exact author theorem.

## 6. Source and priority gate

Checked 2026-12-05: [original MO question](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), retrieved lines 32-39 (exact F, ordinary and cyclic statements), 52-80 (June 16/17 question and comments), 97-104 (prior even-modulus obstruction), 115-130 (June 19/20 answer and prime follow-up). The question snapshot retrieved through indexed web was three months old; a targeted search gave a one-answer snapshot crawled last month. However, a search result for [the question author's questions tab](https://mathoverflow.net/users/veronica-phan?tab=questions), crawled two days ago, displayed **two answers** for the same question, inconsistent with the older direct snapshot and another profile result showing one answer. The current question/answer API and alternate retrievals did not expose the second answer body. This may be a newer public solution or indexing inconsistency; its content and date are unknown. Mathematical ACCEPT is not a priority ACCEPT. Do not increment the internal verified-original count until the second answer or discrepancy is resolved and historical priority is assessed. No evidence of a flaw in the proof. Director/Critic should resolve only the remaining source-priority gate; no need to redo the mathematical review. The new stronger fixed-filter bound is an independent companion theorem, not another original-question count.
