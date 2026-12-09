# Central curvature for local factors of size up to four

Agent 50, 3 December 2026. Analytic extension of [local binary/ternary products](local-binary-ternary-agent50.md), for Neunhäuserer's weighted Bernoulli entropy-concavity conjecture. Independent review and novelty assessment pending.

## 1. Statement and notation

Let positive weights w_i and fair iid bits X define S=sum w_i X_i. Suppose each fibre is a Cartesian product of factors on disjoint varying coordinate supports, of sizes 2,3,4, with fixed remaining coordinates. Require every pair of patterns of a factor to have primitive signed difference. A decomposable four-pattern rectangle is instead split into two binary factors. In particular every fibre of size <=4 automatically has such a decomposition: any decomposable difference gives the four corners by two disjoint swaps, exhausting a size-four fibre, and all other size-four fibres are primitive cliques. Supports and factors may vary by fibre.

Put M=2|X|-n, X0=E(E[M|S])², V_j=expected sum of conditional variances of the signed counts of factors of size j, H_j=expected total varying support of those factors, F=n-H_2-H_3-H_4. Product posterior gives X0+V_2+V_3+V_4=n. All expectations here use fair bits.

For each local four-pattern primitive factor, index its patterns i=1..4. Each varying coordinate splits the patterns 2+2 or 1+3. Let e_i count the coordinates with unique minority pattern i, e=sum e_i. Let s_i be the sum of the majority signs (+1 selected, -1 unselected) on that group; let m_i be the signed count of full local pattern i, mu=avg_i m_i, t_i=m_i-mu, V=avg_i t_i². Then sum s_i=2mu. Put W=avg_i(s_i-mu/2)², J=avg_i t_i(s_i-mu/2). Denote by E4,Q,W4,J4 the expectations of the sums of e, mu², W, J over quadruple factors. Let A=expected sum of squared local means for size-three factors. Binary factor means are zero.

The theorem is the explicit lower bound, at p=1/2 with t=p(1-p),

    -t H(S)'' >= L F + alpha (X0-Q) + delta_H H_3 + delta_V V_3
                       + delta_e E4 - kappa Q + 3c W4,        (1)

where L=ln2, c=ln(4/3), d=ln(32/27),

    alpha=1-L-c>0, delta_H=5L/3-ln3>0,
    delta_V=ln3-3L/2>0,
    delta_e=3 ln3/4-L>0, kappa=L/2+3 ln3/4-1>0.

In particular strict central curvature holds if

    Q <= (3/4) E4 + 5 W4.                                    (2)

No bound on rank, total multiplicity, or n. The numerical constants are not assumptions: delta_e-.75 kappa>0 and 3c-5 kappa>0 follow e.g. from .693147<ln2<.693148 and 1.098612<ln3<1.098613 (atanh series). Also X0>=Q and F>=n 2^(1-n)>0 for n>=1, since empty/full subsets have singleton fibres. Examples covered by (2) include every quadruple factor with zero local signed mean, every such factor with at most three unbalanced (1+3) coordinates (mu²<=e²/4<=.75e), or every factor with at most two nonzero minority-group signed sums s_i (W>=mu²/4 by Cauchy). The sufficient aggregate condition is broader than any of these pointwise conditions.

## 2. Exact entropy Möbius expansion over primitive cliques

Write f(A)=(sum_(i in A)x_i) ln(sum x_i)-sum_(i in A)x_i ln x_i for positive masses, zero for singletons and empty sets. For a q-pattern set J define its Möbius term b(J)=sum_(A subset J)(-1)^(q-|A|) f(A). By Boolean Möbius inversion the merge entropy loss of each full factor equals sum of b(J) over its subsets of size>=2.

A q-clique TYPE consists of q distinct equal-weight patterns on its varying support U, all pair differences primitive and no fixed coordinate. Every occurrence of one of these patterns is an exact cylinder: with any common outside configuration the q patterns lie in one local factor, because a primitive difference cannot change two factors. The type can be a proper subset of a larger factor, but its occurrence is exact independent of outside bits. Conversely every q-subset of a factor defines such a type after deleting common fixed bits. Homogeneity of b in the masses, and summing over outside choices, give

    G(p)=n h_bin(p)-H(S)=sum_(primitive clique types J, q=2,3,4) b_J(p),

where b_J uses the pattern masses p^k q^(h-k) on its own varying support h.

At centre each such mass is x=2^-h, x_i'=2m_i x, x_i''=4(m_i²-h)x. For a type with q patterns, mean mu and variance V of its local signed counts, direct differentiation and Möbius summation give

    -t b_J'' = q x [a_q(h-mu²)+b_q V],
    a_q=sum_(k=1)^q (-1)^(q-k) binom(q-1,k-1) ln k,
    b_q=(-1)^q/(q-1)-a_q.

Indeed the merge entropy second derivative for a subset of k patterns has normalized negative curvature kx[ln k(h-avg m_i²)+Var(m_i)]. Each individual m_i² has the same logarithmic coefficient a_q. In the variance sum, the coefficient of each squared pair difference is sum_(k=2)^q (-1)^(q-k) binom(q-2,k-2)/k=(-1)^(q-2)/(q(q-1)), by integrating x(x-1)^(q-2) on [0,1]. Sum of pair squared differences is q² V. The formula follows. Thus a_2=L, a_3=-c, a_4=d.

To allocate these contributions to actual factors, average each active subtype over a uniformly chosen pattern of the factor: a q-subset of a size-k factor occurs with probability q/k. For a binary factor this gives L h+(1-L)V. For a ternary factor, the three pair support contributions total 4h/3 and their variance contributions total 3V/2; the full ternary term adds -c(h-mu²)+(c-1/2)V. Therefore ternary contributions equal (L-delta_H)h+(1-L-delta_V)V+c mu².

For a quadruple factor, pair support contributions total 2h-e/2 (each 1+3 coordinate has three differing unordered pairs, each 2+2 coordinate four; factor weight 2/4). Pair variance total 2V. Triple subtype omitting pattern i has support h-e_i, local mean mu-t_i/3-s_i, and variance (4/3)V-(4/9)t_i², since removing the common fixed bits doesn't affect variance. The four triple subtypes have weight 3/4 each; total support 3h-3e/4, total variance 8V/3. Define

    K = (3/4) sum_i (mu-t_i/3-s_i)²
      = (3/4)mu² + V/3 + 3W + 2J.

Write K4 for the expected sum of K over quadruple factors. Including the full quad term and combining log coefficients, the exact total curvature loss is

    -t G'' = L (H_2+H_3+H_4)+(1-L)(V_2+V_3+V_4)
             -delta_H H_3-delta_V V_3-delta_e E4
             +c(A+K4-V_4/3)-d Q.                           (3)

Thus the sole potentially dangerous quantity is the aggregate triple-subtype squared means, not the total number of fibres.

## 3. Orthogonality with proper triple subtypes

For any primitive clique type T of size three or four, pair it with its complement. For size four a self-complementary type has mean zero and may be ignored. Define Z_T on the fair cube to be the local mean on the occurrence cylinder of T, its negative on the complement, zero otherwise. The complement events are disjoint when different: if two distinct q-pattern types on the same support overlap, all their patterns are in one factor; for q=4 this is impossible, and for q=3 they might form a four-pattern factor. However a ternary type and its own complement cannot overlap in a primitive factor: an overlap would put both a pattern and its full complement in that factor, with another pattern between them on a proper nonempty subset of support, decomposing their primitive difference. Equivalently a triple and its complement with common pattern contain an antipodal pair and a third pattern, impossible for a primitive clique with equal sums. (For three patterns on varying support, a complementary pair also directly forces a decomposable difference.) So Z_T is well-defined and has mean zero. E[M Z_T]=E Z_T² by cylinder independence of outside bits.

Let Z3,Z4 be the sums of all such type variables for their respective sizes. Distinct types with disjoint supports are independent and centered. Types with intersecting supports that occur together lie in the same local factor, since the varying supports of different factors are disjoint. In particular full quadruple types are mutually exclusive on intersecting supports, so E Z4²=Q and E M Z4=Q. Also Z4 is S-measurable, since a full quad type is the exact factor, and therefore X0>=Q by projection.

For a local standalone triple factor, Z3 contribution is its mean. For a quadruple factor and a sampled pattern a, its three active triple subtypes contribute

    z3(a)=sum_(i != a) (mu-t_i/3-s_i)=mu+t_a/3+s_a.

This uses sum_i s_i=2mu and sum t_i=0. Its local mean is 3mu/2 and conditional variance V/9+W+2J/3=K/3-mu²/4. The covariance with the local signed count is V/3+J. In computing unconditional E Z3² and E Z3 Z4, cross-factor terms vanish because disjoint type supports give independent centered variables; within a quad, two different triple subtypes share a varying coordinate (their common two distinct patterns differ somewhere). Consequently

    E Z3²=A+2Q+K4/3,
    E Z3 Z4=3Q/2,
    E M Z3=A+K4,
    E Var(Z3|S)=K4/3-Q/4,
    E Cov(M,Z3|S)=V_4/3+J4.

The two conditional moment formulas follow from product posterior on disjoint factor supports. Let T0=E[Z3|S]-(3/2)Z4, the sum of means of standalone triple factors. The displayed identities give E T0²=A and E T0 Z4=0. Since E E[M|S] Z4=Q, Cauchy applied to E[M|S]-Z4 yields

    B:=E[E[M|S] T0] <= sqrt(A(X0-Q)).

Conditioning E M Z3 gives A+K4=B+3Q/2+V_4/3+J4. Substitute K4=3Q/4+V_4/3+3W4+2J4 and rearrange to obtain the key bound

    A+K4-V_4/3 = 2B-A+9Q/4-3W4
                <= X0+5Q/4-3W4.                            (4)

The last step uses 2sqrt(A(X0-Q))-A<=X0-Q. Unlike the preceding ternary-only theorem, a proper triple subtype is not S-measurable: (4) explicitly handles its posterior covariance with the signed count.

Insert (4) in (3), use X0+V_2+V_3+V_4=n, and subtract from n to obtain (1) exactly with kappa=9c/4+L-d-1. The equality to the displayed logarithm expression follows by substitution. The positive constants and F>0 give (2) and the stated sufficient classes.

## 4. An additional constraint for maximum fibre size four

If the ENTIRE fibre has at most four patterns, a standalone ternary factor has all outside coordinates fixed. Define F3=E[1_(standalone triple)(n-h)] and U3=E[1_(standalone triple)(signed outside count)^2]. Then the following exact nonnegative-budget identity improves the structural test:

    Q+4W4+(4/3)U3 = E4+(4/3)F3.                             (5)

Proof: fix a ternary type J of support h_J and condition on its exact occurrence cylinder. The outside bits are independent fair. If J extends to a quad factor, its fourth pattern introduces a set D of additional varying coordinates, all fixed in the three J patterns. For this extension, the outside event is exactly one prescribed pattern on D: the quad type is exact and the other outside coordinates arbitrary. Distinct extensions of J are disjoint cylinders, since there is room for at most one fourth pattern. In the remaining contexts J is a standalone triple. Partition the outside cube into those extension cylinders and singleton remaining outside configurations. If extension D is selected, the conditional mean of outside signed count is the signed count s on D and its variance is n-h_J-|D|; in a singleton remaining context the variance is zero. The variance/second-moment identity therefore gives

    sum_ext P_ext s² + E[1_standalone (outside count)^2 | J]
      = sum_ext P_ext |D| + P_standalone (n-h_J).

Multiply by the fair probability of J and sum over all ternary types (not complement-pairs). In a quad, subtype omitting i has occurrence fraction 3/4, D is the minority group i, s=s_i. Thus extension terms aggregate to (3/4)sum_i s_i²=3W+3mu²/4 and (3/4)e. Standalone terms aggregate exactly to U3 and F3. Multiplication by 4/3 gives (5). In particular Q+4W4<=E4+4F3/3.

This yields another sufficient class via (1): positive if the known terms dominate the small residual possible deficit (kappa-delta_e)E4; e.g. W4>=(kappa-delta_e)/(3c+4kappa) E4 suffices even without U3 (F's coefficient after using (5) remains positive). It does not settle all max-four fibres; the remaining obstruction is a large aggregate quad mean with unusually small within-minority-group variance and insufficient unused-coordinate reserve. No all-p quadruple theorem claimed.

## 5. Status

This is an analytic, finite structural extension with no asymptotic or computational hypothesis. The unrestricted max-four central question remains open beyond (1) and (5). A direct attempted inequality J4<=0 is false in general (e.g. weights (1,1,1,2) have positive contribution); the posterior covariance and exact subtype moments above are essential. Independent review and scoped novelty checks pending. No new complete original-problem count.
