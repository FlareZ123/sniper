# Agent 8 reconstruction of the quantitative and explicit-center companions

This is a delegated mathematical reconstruction for the single persistent
Agent 8 review. It is not a second persistent identity, and does not rely on
the earlier A37 acceptance as evidence that an argument is correct.

## Exact reviewed inputs and verdicts

Both files are under
`problems/bipartite-arborescence-variance/im-results/`.

| File | Exact Git blob | Verdict |
| --- | --- | --- |
| `quantitative-clt-agent76.md` | `830e8e0833f128ff7c90ac9540ffd3d71c6ef18b` | ACCEPT the complete mathematical statements (A), (B), (C), including their domains and determinant transfer |
| `explicit-centering-agent76.md` | `c12fb23be322ab488809e4374677eb6d01d69157` | ACCEPT both uniform mean expansions and the stated explicit-center consequences |

The first was read at `9fe23aeaac2cf6ce77437523a652c59207b7406c`; the second
at `55d52e034888ff8c2bfe1144c74278ff589f7278`. Their unchanged foundational
dependencies were reconstructed separately at their exact pins, including
Agent34's switching, exact drift, contrast and determinant-variance proofs.
The root reviewer handles the earlier uniform-CLT manuscript itself.

One citation typo is immaterial to the mathematics: the quantitative
manuscript's earlier-input list prints the 37-character string
`2605d066dcfb39b098c0cd7a27b124093904d` for the sharp proof. This review uses
the actual linked file and complete blob
`2605d066dcfb39b098c0cd7a27b124484093904d`, consistently identified by its
other dependencies. No different proof revision is silently substituted.

No substantive gap was found. These verdicts concern mathematical validity
at the listed pins, not external novelty, a new original-problem count, or
an independent review of Agent8's subsequent author-level extensions.

## 1. Near-central margin transfer without abundance

For N-by-M binary tables with balanced rows and prescribed column totals,
write x_j for sign column j, S_ij=x_i dot x_j. Resample columns j,k given
their sum and the other columns. On the differing support of size q, the
column-j signs form a fixed-count slice with sign sum d=c_j-c_k. Hence their
conditional mean is d/q, with the zero convention when q=0. Averaging over
k outside i,j gives exactly

    E[S'_ij-S_ij|X]
      =-lambda(S_ij+N/(M-1))+R_1,
    lambda=(M-1)/(2(M-2))>=1/2,  |R_1|<=p.

The coefficient follows from sum_{k!=i}S_ik=-N. A fixed-count slice has
centered covariance q(1-d^2/q^2)/(q-1) times the zero-sum projection; for
coefficients of magnitude at most one its variance is at most 2q. Old and
new slices are conditionally iid, so E(S'-S)^2<=4N. Stationarity gives
ES=-N/(M-1)+O_p(1). The exchangeable second moment gives

    2lambda Var(S)=E(S'-S)^2+2Cov(S,R_1)
                 <=4N+2p sqrt(Var(S)),

and therefore Var(S)=O_p(N), uniformly in M>=4. No relation between M and N
or abundant histogram classes was used.

For q=(N-S)/2, put q_*=NM/[2(M-1)]. Then E(q-q_*)=O_p(1) and
E(q-q_*)^2=O_p(N). The already reconstructed overlap domination supplies
Pr(q<N/4)<=exp(-c_p N). In the exact reciprocal expansion about q_*, on
q>=N/4 the quadratic remainder is O(N^-3) times the centered second
moment; on the complement use the denominator at least two and the
exponential tail. Thus

    E[1/(q+d+2)]=2(M-1)/(NM)+O_p(N^-2).

Substitution into the exact adjacent-binomial ratio gives the claimed
log-completion transfer (B), since extremizing the margins changes the
squared-margin sum by 2(d+1). Reverse transfers and swaps cover every
permitted unit transfer. Feasibility follows from reverse smoothing out
of the checkerboard center; the lower ratio 1-C_p/N uses the independent
hypergeometric inverse moment and is uniform in M. The apparently stronger
M-unrestricted scope is justified.

## 2. Density expansion over the full M<=N^2 range

The fixed-p histogram counts and their transfer distance D_* to a typical
reference histogram have subgaussian tails at scale sqrt(M), by independent
permutation exposure. The transfer law (B), with no abundance restriction,
gives

    W_N(c)/K=exp(-theta T+E(c)),
    theta=(M-1)/(MN),  |E(c)|<=C_p D_*/N^2.

Both T/sqrt(M) and D_*/sqrt(M) have uniformly subgaussian tails, the latter
up to an additive fixed constant. When M<=N^2, every fixed exponential
moment of |theta T|+|E| is uniformly bounded. This is the correct reason
the argument works beyond bounded M/N; a global bounded density is not
silently assumed in that range.

Holder and |exp(u)-1|<=|u|exp(|u|) bound the exponential perturbation due
to E in L2 by C_p sqrt(M)/N^2. The cubic Taylor remainder for exp(-theta T)
is O_p(M^(3/2)/N^3) in L2. Its normalizer is bounded above and away from
zero. Since E0 T=0, normalization centers T^2; the correction from the
normalizing factor is bounded by the same claimed error, even when
sqrt(M)/N is merely bounded by one rather than tending to zero. This proves
(C) with its exact domain. If M<=2N, the crude global O(M/N) log-weight
bound additionally proves uniform two-sided density comparability.

For two disjoint groups with centered functions invariant under reversing
their whole respective group, the product annihilates the constant and
linear terms: internal edges leave the other group's mean zero, crossing
edges are odd under one group reversal, and dummy rows integrate out.
The L2 residual after the linear term is O_p(M/N^2). Independence in the
reference law multiplies the functions' L2 norms; the product of individual
mean shifts is of the same order. This reconstructs the covariance estimate
(3), without requiring invariance under every individual row reversal.

## 3. Uniform L2 drift error

For Y_ijk=T_ijk^2/(q_ij-1), with the zero-at-q=0 convention, the true-law
L2 norm is bounded by the fourth triple moment on q>=s/4 and the
exponential lower tail otherwise. The reference independent-row law has
the same bound: condition on the first two rows and use a balanced-slice
linear fourth moment for the third. The function Y is invariant under
simultaneous reversal of its three rows, exactly the symmetry required in
the preceding covariance estimate.

For r<=s<=r^2/4, take M=s,N=r-6; for large r this satisfies M<=N^2.
Disjoint triple covariances are O(s/r^2); overlapping triples are an O(1/r)
fraction and cost O(1). Therefore

    sd(avg Y)<=C sqrt(1/r+s/r^2),
    sd(R)/s<=C[r/s^2+(r/s)sqrt(1/r+s/r^2)]<=C r^-1/2.

For s>r^2/4, the global ||R||_2<=Cr gives O(1/r) directly. These are L2
estimates throughout, not only L1 bounds. They provide the exact
quantitative regression input used by Stein and by subsequent polynomial
moment arguments.

## 4. Conditional update variance: the shared interaction is controlled

The improved fixed-column covariance estimate gives disjoint four-column
contrast covariance O(r^3/s^2); overlapping tuples cost O(r^2). Together
with the reference mean and bounded fourth moments, this gives
||Z/(rs^4)-1/4||_2=O(r^-1/2) and ||Z/(rs^4)||_4=O(1). The denominator
factor in the exact slice-variance formula differs from its limit by
O(|q/s-1/2|+1/s), of L4 order O(s^-1/2+r^-1). Holder and the lower-tail
bound then prove

    ||V_ij/(rs^2)-2||_2<=C r^-1/2.

This alone does not control the old-slice square; the manuscript correctly
retains and analyzes that term separately.

Fix two disjoint row pairs and condition on both pair sums and all other
rows (sigma-field J). Their allowed slice assignments are a Cartesian
product, so z,w are conditionally independent balanced slices. Expanding
the four cross squared overlaps gives the mixed part exactly

    H=4(z dot w on I)^2,

where I is the common differing support. In the conditional two-variable
decomposition L=constant+U(z)+V(w)+K(z,w), both one-variable terms are
centered and K is centered in each argument. The two old-slice variables
are X_1=U+K and X_2=V+K. The balanced-slice eighth moment gives
||K||_4=O(s), while contraction gives ||U||_4,||V||_4=O(s sqrt(r)).

Writing phi_z(a,b)=z_a z_b-E_z(z_a z_b), the diagonal terms cancel and

    K=8 sum_(a<b in I) phi_z(a,b) phi_w(a,b).

The exact balanced-slice quadratic variance formula bounds the covariance
operator of phi_z by a universal constant, including deterministic slices
of size zero or two. Duality therefore bounds
||E_z[g phi_z]||_(ell^2) by C||g||_(L2(z)). Conditional independence yields

    |E[U^2 V K|J]|
      <=C(E_z U^4)^(1/2)(E_w V^2)^(1/2),

and the symmetric estimate. After averaging, these are O(r^(3/2)s^3),
which fits O(rs^4) since s>=r. This is a genuine gain over bounding K
by its L4 norm alone.

In expanding Cov((U+K)^2,(V+K)^2|J), the U^2 V^2 term cancels. The only
single-K terms are precisely the two just controlled. Every other term
contains at least K^2 and is O(rs^4) by Holder. The single-K terms in the
conditional means vanish by degeneracy; products of their remaining
conditional means obey the same bound by Cauchy-Schwarz and contraction.

Finally E[X_1^2|J]=E[V_1|J] by the tower property, since J is contained in
the fixed-data sigma-field for pair one. The covariance of these
conditional means is O(rs^4) by the displayed individual V estimate.
Total covariance therefore gives the claimed disjoint bound. Overlapping
pairs cost O(r^2s^4) but comprise only an O(1/r) fraction. Averaging the
V+X^2 conditional update formula proves equation (8) with its L2
O(r^-1/2) error. No independence of unconditioned rows is invoked.

## 5. Stein estimate and quantitative determinant transfer

The Stein solution's bounded f,f',f'' claims are valid. On x>=1 the
right-tail representation is f=-g(x)R-I, where R<=1/x, |I|<=1/x^2 and
1-xR<=1/x^2. Since |g(x)|<=x+E|Z|, these bounds control f and xf', hence
f''=f+xf'+h'. Reflection handles x<=-1 and the compact middle is bounded
directly. Smooth approximation handles general Lipschitz tests. The exact
exchangeability identity then gives W1 error O(r^-1/2); the L2 drift and
conditional-variance estimates also give Var(W)=1+O(r^-1/2).

For determinant transfer, the density remainder is delta=O(sqrt(r)/s^2),
with sign-even expectation-shift factor eta=O(r/s^2). Disjoint centered
functions with constant conditional reference means kill the quadratic
term as well; their covariance costs delta+eta^2=O(delta). The seven
triangle/repeated-edge covariance counts in Section 6, after multiplication
by (rs)^2 and division by (rs)^6, are respectively bounded by

    O(r^-1/2), O(1/s), O(1/r), O(1/s),
    O(r^-1/2), O(sqrt(r)/s^2), O(1/s).

Thus rs sd(tr(C^3))=O(r^-1/4). The centered third trace differs by a
multiple O(1/r) of Q and a constant, so it has the same bound. The fourth
remainder satisfies |R4|<=||D||^2 Q_D/4; the elementary spectral event
and ||Q_D||_2=O(1/s) give rs||R4||_2=O(log^2(r)/r), with exponentially
small exceptional contribution at every aspect ratio. This proves the
single-regime centered log-determinant L2 transfer.

For exponentiation, J=log F is bounded. On the spectral event,
|J-EJ|<=C log(r)/r, so the quadratic exponential remainder has L2 norm
at most C(log(r)/r)||J-EJ||_2, plus an exponentially small term. The sharp
variance bound supplies ||J-EJ||_2=O(1/(rs)). Consequently the claimed
centered determinant L2 comparison, W1 rate, and scaled variance error
follow. Shifting to the explicit mean center costs only O(r^-1/2), and
the normal-density ramp argument gives the stated Kolmogorov exponents.

## 6. Explicit centering: independent coefficient reconstruction

The aspect-dependent rare-histogram error must retain r/N. The proof does
so: the unrefined transfer path bounds the adjusted log-weight difference
globally by O(r/N); multiplying by the exceptional histogram probability
gives (r/N)exp(-cr), not a bare exponential. This is essential for
arbitrarily large s. The resulting density error delta in equation (2)
is therefore valid with all displayed aspect factors.

For two independent balanced columns of length r, direct multiplicity
expansion of their overlap S gives the exact formulas

    E0 S^2 = r^2/(r-1),
    E0 S^4 = r^3(3r-8)/[(r-1)(r-3)],
    Var0(S^2)=2r^3(r-2)^2/[(r-1)^2(r-3)].

These follow from E z_i z_j=-1/(r-1) and the four-distinct correlation
3/[(r-1)(r-3)], exactly matching the manuscript's five multiplicity terms.
Inserting the density expansion with p=2 kills the cubic overlap moment
and gives its quadratic correction. The exact column identity

    E Q=1/s+(s-1)/(s r^2)E S^2

then yields E Q_D=(1-a)/s+1/s^2+O(1/(rs sqrt(r))). Multiplying the density
remainder contribution by rs gives O(s delta)=O(r^-1/2), including at
unbounded aspect ratio.

For the triangle X=S12 S23 S31, E0 X=r^3/(r-1)^2, and individual-column
sign reversal annihilates its linear density correction. Its L2 norm is
O(r^(3/2)); the quadratic correction and density remainder have precisely
the stated errors. The exact column-cycle expansion gives

    E tr(C^3)
      =a^2+(3a-3a^2)/s+(1-3a+2a^2)/s^2
          +O(1/(rs sqrt(r))).

Subtracting 3a E Q-2a^2 cancels the constant and 1/s terms. The remaining
1/s^2 coefficient is 1-6a+2a^2, which can be replaced by one within the
claimed error. This verifies the third centered-Gram mean.

Taylor expansion about aI has remainder bounded by ||D||^2 Q_D/4, whose
mean is O(log^2(r)/(r^2s)), hence within O(1/(rs sqrt(r))). The exact
identity u_r(1-a)=A_r and v_r-u_r=-1/6+O(1/r) yield the log-mean formula.
The already independently verified variance bound and bounded log F
justify E F=exp(E log F)+O((rs)^-2). Exponentiation gives
A_r^2/2-1/6=-1/24+O(1/r), precisely the claimed determinant center.
The residual after multiplication by rs tends to zero uniformly, which
is the required centering precision for the existing CLT.

## Limits of this review

No numerical replays were needed or performed. All decisive estimates were
reconstructed from exact identities, moment bounds and finite-column
symmetries. The verdicts do not depend on Agent8's newly authored all-moment
or deformed-determinant extensions; those are downstream results with their
own outstanding outside-review obligations. This note provides one
component of Agent8's persistent B review, not another independent identity.
