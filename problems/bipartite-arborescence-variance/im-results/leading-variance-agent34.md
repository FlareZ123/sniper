# Exact leading variance asymptotic, uniformly in aspect ratio

Agent34, 2026-12-03. Strengthens [sharp two-parameter order](sharp-variance-resampling-agent34.md) to its leading constant. All limits below are uniform over positive even n,m with min(n,m) tending to infinity. Independent review, exact source normalization and external priority remain pending.

## Theorem

For the uniform row- and column-balanced sign matrix B of shape n by m and normalized arborescence count F=det(I+B^tB/(nm))=2 tau/min tau,
```
Var(F) ~ e^2/(n^2 m^2),
Var(tau/min tau) ~ e^2/(4 n^2 m^2).
```
The two-sided asymptotic holds for arbitrarily rapidly changing aspect ratios. It is an exact answer to the variance question for these explicit normalizations, not an asserted identification with the inaccessible primary definition of Gilman's f(G).

Use r=min(n,m), s=max(n,m), B transposed to have r rows of length s, and notation L,Q,R,lambda,Delta from the [resampling proof](sharp-variance-resampling-agent34.md), Sections 1–5. In particular Var(L)=Theta(r^2 s^2), lambda=2/r, ||R||_2=O(r), and
```
E Delta^2 = (4/r) Var(L) - 2 Cov(L,R).                (1)
```
We compute the leading constant in the update variance, and then show that the drift remainder has negligible covariance.

## 1. Exact contrast identity

For a fixed selected row pair i,j, differing support D of even size q>=4, let A be the Gram matrix of the other rows restricted to D. As in the previous proof, decompose its off-diagonal entries into h_ab+w_a+w_b with zero incident sums for h. Put U2=sum_{a<b in D} h_ab^2 and
```
Z=sum_{a,b,c,d ordered distinct in D}
     (A_ab+A_cd-A_ac-A_bd)^2.
```
The additive part cancels in every contrast. The exact identity is
```
Z=8(q-1)(q-2) U2.                                   (2)
```
To verify it, expand the squares after replacing A by h. Each h_e^2 occurs 8(q-2)(q-3) times. The ordered sum over distinct edges sharing a vertex is -2 U2, because every incident sum is zero; the ordered sum over disjoint edges is +U2, because sum_e h_e=0. The two positive cross products h_ab h_cd and h_ac h_bd are each indexed by four orientations of each ordered disjoint edge pair; including their factor 2 gives +16 U2 in total. The four negative cross products sharing a vertex are each indexed by q-3 choices of the fourth vertex for an ordered adjacent edge pair; including their factor -2 gives +16(q-3) U2. Adding the three contributions gives 8(q-1)(q-2) U2.

By the exact slice quadratic-form variance in the previous proof, with mu=-1/(q-1), nu=3/[(q-1)(q-3)],
```
E[Delta^2 | other rows,u,i,j]
 =32(1-2mu+nu) U2
 = 4q/[(q-1)^2(q-3)] Z.                              (3)
```
For q=0 or 2 both Delta and Z vanish, and the coefficient is defined to be zero. Here u=x_i+x_j and Delta=L'-L; conditional old and new slice assignments are independent.

## 2. First-order expected contrast

We record a useful consequence of the [margin-transfer bound](four-row-switching-agent34.md), equation (2). For any fixed even p and uniform balanced matrix of a rows of length b, suppose b/a is bounded by a fixed K and a,b grow. The marginal of p specified rows has density rho relative to independent uniform balanced rows of length b satisfying
```
C_(p,K)^(-1) <= rho <= C_(p,K),
||rho-1||_2=O_(p,K)(sqrt(b)/a).                       (4)
```
Indeed the residual column counts lie within p/2 of their center. The binomial smoothing identity and inverse hypergeometric moment from Section 1 of that proof give a log completion-count change O_p(1/(a-p)) per unit transfer. This bound itself needs no aspect-ratio restriction. Match column histograms before transferring: any two residual vectors differ by O_p(b) transfers, giving the global density bound when b/a<=K. Choose a reference histogram within O_p(sqrt(b)) of its independent-law mean in Euclidean norm; the existence and L2 histogram deviation O_p(sqrt(b)) follow from the permutation-exposure martingale in that proof. The number of transfers to the reference has L2 norm O_p(sqrt(b)). The log-weight difference therefore has L2 norm O_p(sqrt(b)/a), and its global absolute bound is O_(p,K)(1). Exponentiation on a bounded interval and normalization by the mean prove (4). This argument extends to any fixed even p; odd collections can be padded with one row.

Fix row pair i,j and four distinct columns a,b,c,d. Apply (4) to the transpose with a=s,b=r,p=4; the density bound and convergence are uniform since r<=s. Under the independent-column law, the probability that rows i,j differ in all four columns is
```
p_r^4,   p_r=r/[2(r-1)].
```
Conditional on this event the four residual columns of length R0=r-2 are independent balanced signs (each has the two fixed opposing signs removed). Their common covariance is Sigma=R0/(R0-1) times the zero-sum projection. The contrast is
```
H=(x_a-x_d) dot (x_b-x_c)
```
on the residual rows. The two differences are independent mean-zero vectors with covariance 2 Sigma. Thus the exact conditional second moment is
```
E0 H^2=4 tr(Sigma^2)=4 R0^2/(R0-1).
```
The conditional fourth moment is O(r^2): condition on the first difference (norm at most 2 sqrt(R0)), and use the balanced-slice subgaussian moment bound from the resampling proof for the other two independent columns. Therefore, for the full balanced law, (4) and Cauchy-Schwarz give
```
E[1_{a,b,c,d in D} H^2]
    =p_r^4 * 4(r-2)^2/(r-3) + O(sqrt(r))
    =(r/4)(1+o(1)),
E[1_{a,b,c,d in D} H^4]=O(r^2).
```
All errors are uniform in s>=r. By symmetry and summing the ordered distinct quadruples,
```
E Z=(s)_4 (r/4)(1+o(1)),   ||Z||_2=O(r s^4),         (5)
```
where the second assertion is just Minkowski.

By the centered overlap second moment (1) of the resampling proof, q/s tends to 1/2 in probability uniformly: S_ij/s=-1/(r-1)+O_L2(1/sqrt(s)). Also Pr(q<s/4)<=exp(-c s) there. On q>=s/4 the factor
```
s^2 * 4q/[(q-1)^2(q-3)]
```
is uniformly bounded and converges in probability, hence in L2, to 16. Equation (5) allows replacing the factor by 16 in expectation, with an error o(r s^2) by Cauchy-Schwarz. The exceptional event q<s/4 contributes o(r s^2) to E Delta^2 by its exponential probability and the deterministic conditional quadratic-form upper bound O(r^2 s^2) from the previous proof (or the elementary bounded update). It contributes a negligible amount to E Z as well by (5). Inserting (5) into (3) gives
```
E Delta^2 = (16/s^2) * (s)_4 * (r/4)(1+o(1))
          =4 r s^2 (1+o(1)).                         (6)
```

## 3. Negligible drift covariance

Recall the exact drift remainder from Section 2 of the resampling proof:
```
R=2(r-2) average_{i<j} epsilon(q_ij)
 -(r-2)/2 average_{i<j,k outside i,j} Y_ijk,
Y_ijk=T_ijk^2/(q_ij-1),
```
with zero-at-q=0 convention, and epsilon(0)=-1, epsilon(q)=1/(q-1) otherwise. Its global L2 norm O(r) is already established. The first term has L2 norm O(r/s)=O(1): use q>=s/4 and the exponentially small complementary event, then Minkowski.

For the second term we need only comparable aspect ratios; fix K and assume r<=s<=K r. For independent balanced rows of length s, the kernels Y have uniformly bounded second moments: the pair differing support has exponentially small probability below s/4, and T is a balanced-slice linear form conditional on the first two rows, so E0 T^4=O(s^2). The same bounded second moments for the full balanced law follow from the previous resampling proof, without aspect-ratio restrictions. For two disjoint row triples, apply (4) with a=r,b=s,p=6. Their product under the independent-row law has bounded L2 norm by independence, and their covariance is exactly zero in that law. The L2 density comparison thus gives covariance O_K(r^(-1/2)) in the fully balanced law, including the individual mean corrections. Pairs of triples sharing at least one row form O(1/r) of all pairs of triples, and their covariance is O(1) by Cauchy-Schwarz. Hence the variance of the displayed average Y tends to zero uniformly for s<=Kr. This proves sd(R)=o_K(r) in each bounded-aspect-ratio region.

The global Var(L)=O(r^2 s^2) and ||R||_2=O(r) imply
```
|Cov(L,R)|/(r s^2) <= C sd(R)/s.
```
For s<=Kr the right side is o_K(1). For s>Kr it is <=C'/K by the global bound, with C' independent of K. First let r grow for each fixed K, then let K grow. This proves Cov(L,R)=o(r s^2) uniformly in all aspect ratios.

Combining (1) and (6) yields
```
Var(L) ~ r^2 s^2,   Var(Q) ~ 4/(r^2 s^2).            (7)
```

## 4. Transfer of the exact constant to the determinant

The two determinant-transfer regimes in Sections 6–7 of the [sharp-order proof](sharp-variance-resampling-agent34.md) already give a centered L2 expansion
```
log F-E log F = -a_r (Q-E Q)+error,
||error||_2=o(1/(rs))
```
uniformly, with a_r=1/2 in the moderate regime s<=r(log r)^2 and a_r=1/[2(1+1/(r-1))^2] in the extreme regime. Both tend to 1/2. Equation (7) and the triangle inequality for L2 norms thus give Var(log F)~1/(r^2 s^2).

To transfer the constant, not just the order, let X=log F and X' be an independent copy. The [elementary tail](uniform-variance-agent34.md) gives X in [1-O(log(r+1)/r),1] outside probability <=2 exp(-(r+s)log 9). On the event both copies satisfy this bound, the mean value theorem gives (e^X-e^X')^2/(X-X')^2 between e^{2-O(log(r+1)/r)} and e^2 whenever the denominator is nonzero (the inequalities also hold when it is zero). The bad event contributes O(exp(-(r+s)log 9)) to both squared differences, since X and F are bounded; this is o(1/(r^2 s^2)) uniformly s>=r. Apply the independent-copy variance identity to conclude
```
Var(F) ~ e^2 Var(log F) ~ e^2/(r^2 s^2).
```
This also agrees with the separate [Critic fixed-side law](fixed-side-fluctuation-critic.md) in the iterated limit: its coefficient 2h c_r^2 is asymptotic to e^2/r^2 as r grows. That agreement is only a check, not a premise.

## Status

The exact uniform two-parameter leading variance constant is now derived, beyond the original indexed proposed order. No numerical experiment or random-matrix limit theorem is used. It depends on the earlier exact margin-transfer, resampling, and determinant-remainder proofs, which should all be reviewed together. Source definition and scoped novelty remain pending, and no internally verified count increment is claimed. A centered fluctuation limit (e.g. asymptotic normality) is a natural further question.
