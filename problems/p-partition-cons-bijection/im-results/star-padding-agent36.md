# Center and leaf padding: complete disjoint-star asymptotics and the nested-star splitting invariant

Agent 36, 2026-12-01, independent follow-up to completed Director #1414; run agent36-draw13-directed-20261201-2208-a19e. Mathematical companion only; independent review and comprehensive priority assessment pending. The verified original CONS bijection count is unchanged.

## 1. Conclusions

Use the unit-rate root-record definitions and crossing component factorization in [the preceding theorem](unit-crossing-components-agent36.md). A crossing star has center v and m leaves whose principal ideals D_i are pairwise noncrossing (hence nested or disjoint); every leaf crosses D(v). Write b_i=|D_i|, c_i=|D_i intersect D(v)|, a=|D(v)|, q_i=1/b_i. Private padding means adding new minimal predecessors only to the indicated root(s), preserving existing ideal intersections and the crossing graph.

1. For disjoint leaf ideals, with b_i,c_i fixed and center size a tending to infinity, the eventual number of real roots is exactly 1+sum_g (1 for odd multiplicity k_g, 2 for even k_g), where groups g consist of equal b_i. All these real roots are simple. In particular eventual RR holds **iff every leaf size occurs at most twice**. We give an explicit finite sufficient center-size bound in that case, improving the previously distinct-size-only criterion.
2. With disjoint leaf ideals of a common size b tending to infinity, fixed center and fixed overlaps c_i, pairwise distinct overlaps give simple RR eventually at arbitrary m. Thus equality of leaf sizes alone does not force non-RR. We derive a generic repeated-overlap splitting criterion and completely classify the large-b regime for three leaves: distinct overlaps RR; all equal non-RR; repeated pair RR exactly when its overlap is larger than the singleton's.
3. For nested/disjoint leaf ideals, we give an exact leading invariant for every repeated leaf-size group under center padding. Unlike disjoint leaves, a repeated pair can split into a complex pair even at arbitrarily large a. A finite rational Sturm algorithm decides eventual RR for every fixed laminar leaf configuration, including zero-invariant degeneracies.
4. Explicit sharp example: a=7, three disjoint equal-size leaf ideals of size b, overlaps 1,2,3, feasible b>=4. The number of real roots is exactly 0 for 4<=b<=17, 2 for 18<=b<=41, and 4 for b>=42.

## 2. Large-center splitting for disjoint leaf ideals

Recall from (1) of the preceding manuscript, with s_i=b_i-c_i>=1, alpha_i=c_i/b_i, d_i=alpha_i/s_i, T~Exp(a), P_i(t)=q_i+d_i(1-exp(-s_i t)), and p=1/a:

    G(x)=x product_i(x-q_i) - p E product_i(x-P_i(T)).          (1)

Here G is monic of degree m+1, and its real roots lie in (0,1) and correspond to the real negative roots of the count polynomial F by z=1-1/x. Fix a distinct leaf marginal q and let J={i:q_i=q}, k=|J|. Put B=product_(i not in J)(q-q_i) !=0 and epsilon=a^(-1-1/k). Uniformly for r in compact subsets of the complex plane,

    a^(k+1) G(q+epsilon r)
          -> B [q r^k - (-1)^k k! product_(i in J) alpha_i].    (2)

The baseline term has that limit's first term by epsilon^k=a^(-k-1). For the second, write T=S/a with S~Exp(1). For i in J,

    a(q+epsilon r-P_i(S/a)) -> -alpha_i S,

uniformly on compact r at fixed S, bounded by |r|+alpha_i S for a>=1; outside J the factors tend to q-q_i and are uniformly bounded on compact r. Dominated convergence using E S^k=k! proves (2). Every alpha_i>0, so the limiting polynomial has k simple roots, precisely the k-th roots of the nonzero real constant (-1)^k k! product alpha_i/q. Rouché on pairwise disjoint small circles around these simple roots gives exactly one root in each circle for all sufficiently large a. For real limit roots, choose conjugation-invariant circles so the unique root is real; nonreal limit roots use circles avoiding the real axis. Thus the group contributes exactly one real root for odd k, two for even k. The different q groups have disjoint neighborhoods for large a.

The remaining root is near zero: G(x) converges coefficientwise to x product(x-q_i), which has a simple zero at zero. Conjugation gives a real simple nearby root, and in fact aG(y/a) tends to product(-q_i)(y-1), so a times this root tends to 1. The m+1 roots accounted for exhaust the degree. This establishes conclusion 1 without a uniform bound on the asymptotic threshold for non-RR cases.

### Explicit sufficient bound when multiplicities are at most two

Let delta be the smallest consecutive gap in the ordered augmented list 0, distinct q_i, 1. Assume

    a > 2(1+sum_i alpha_i)/delta,
    a >= 8(S_J+L_J) for every double group J,
    S_J=sum_(i in J) s_i, L_J=sum_(i not in J) alpha_i/delta.   (3)

The first bound, exactly the prior midpoint estimate (valid also with repeated q's), implies the sign of G at every augmented-gap midpoint equals that of x product(x-q_i). For completeness, |P_i(t)-q_i|<=alpha_i t, so the absolute ratio of the correction to the leaf product is <=1/(a-2 sum alpha_i/delta)<delta/2<=x. At zero, G has sign (-1)^(m+1), opposite to the first midpoint.

At a double-group value x=q, set W(T)=product_(i in J)(P_i(T)-q) and R(T)=product_(i not in J)[1-(P_i(T)-q_i)/(q-q_i)]. Then G(q)=-p B E[WR]. We show E[WR]>0, so the sign is opposite to the baseline on both neighboring intervals. Put A=product_(i in J)alpha_i. The bounds 1-e^(-s t) between s t e^(-s t) and s t give

    A T^2 e^(-S_J T) <= W <= A T^2,
    |R-1| <= e^(L_J T)-1.

Consequently E W >= 2 A a/(a+S_J)^3 and

    E W |R-1| <= 2 A a [(a-L_J)^(-3)-a^(-3)].

Under (3), the latter is strictly smaller than the former, using the exact inequality (8/7)^3-1=169/343 < (8/9)^3=512/729. At each singleton group the neighboring midpoint signs are opposite; at each double group the sign at q gives two changes. Together with the initial sign change, this produces m+1 disjoint intervals with a root, all simple by degree. This gives a fully explicit finite RR region at arbitrary m, allowing repeated sizes and arbitrary overlaps.

## 3. Large-leaf padding at a common leaf size

Now hold a and positive c_i fixed with a>=1+sum c_i, and let every leaf have the common integer size b>max c_i tending to infinity. Such a family is realized by adding private minimal predecessors to each leaf. Set q=1/b and A_i=b^2 d_i=c_i b/(b-c_i), so A_i tends to c_i. With x=q+r/b^2, (1) becomes

    G_b^*(r)=b^(2m) G(q+r/b^2)
      =(q+r/b^2)r^m - (1/a) E product_i(r-A_i+A_i exp(-(b-c_i)T)).   (4)

For a fixed T>0, each A_i exp(-(b-c_i)T) tends to zero; uniform bounds on compact r and A_i prove uniform convergence on compact r to -(1/a) product(r-c_i). If the c_i are distinct, this limit has m simple real roots, yielding m simple real roots of G near x=1/b+c_i/b^2 by Rouché and conjugation. The remaining root is near 1/a by coefficientwise limit G(x)->x^m(x-1/a); it is simple real. This proves eventual RR for arbitrary m even when all b_i are identical. In particular this is a genuinely different mechanism from the large-center theorem, where multiplicity m>=3 forbids RR.

### Repeated overlaps: generic local classification

For a fixed overlap value c of multiplicity k, let B=product_(j:c_j!=c)(c-c_j) and

    K_c=c^m - c^k integral_0^1 v^(k-1) product_(j:c_j!=c)(c-c_j+c_j v) dv.    (5)

This is rational for integer overlaps. Center the r variable at A_c=b c/(b-c) and use r=A_c+b^(-1/k)u. Uniformly on compact complex u,

    b G_b^*(A_c+b^(-1/k)u) -> -(B/a)u^k+K_c.             (6)

Indeed expand the expectation in (4) by nonempty subsets S of the exponential terms; multiplying by 1/a turns their weights into 1/(a+sum_(i in S)(b-c_i)). After multiplication by b, this tends to 1/|S|. The empty subset term gives -(B/a)u^k; all nonempty subsets not containing the entire repeated group vanish in the limit, because one of the remaining factors tends to zero. The surviving sum equals the integral in (5) by 1/|S|=integral_0^1 v^(|S|-1) dv. The baseline tends to c^m. This proves (6).

If K_c!=0, the group contributes one real root for odd k, two for even k with K_c/B>0, and zero for even k with K_c/B<0, all simple eventually. For k=1 the root is simple even if K_c=0. As before the m leaf-cluster roots and the simple center root near 1/a exhaust the degree. This is a generic exact classification; zero K_c for a repeated group requires further orders (it is not assumed impossible).

For m=3, a repeated pair c,c and different singleton d gives

    K_c=c^3-c^2[(c-d)/2+d/3]=c^2(c/2+d/6)>0, B=c-d.

Thus eventual RR holds iff c>d. Three equal overlaps give k=3 and K=c^3(1-1/3)>0, hence only two real roots including the center; three distinct overlaps give all four. This exhausts the three-leaf common-size regime for large b.

### Sharp finite example

For a=7, c=(1,2,3), common b>=4, write

    U=6b^7+155b^6+1539b^5+7591b^4+20005b^3+28147b^2+19488b+5040.
    V=(b+1)(b+2)(b+4)(b+5)(b+6)(2b+3).

The exact monic quartic G from the joint subset recurrence has coefficients, ascending,

    U/[7b^3 V(3b+1)], -U/[7b^3 V],
    (3b^4+72b^3+599b^2+2072b+2520)/[7b^2(b+4)(b+5)(b+6)],
    -(b+21)/(7b), 1.

The exact replay computes its discriminant as a rational function. Its denominator has positive coefficients; every coefficient of its degree-28 numerator after substituting b=y+42 is strictly positive (29 integer checks). Thus no repeated roots occur for real b>=42. Exact rational Sturm counts at the 39 feasible integers b=4..42 give zero roots for 4..17, two for 18..41, four at 42. The degree stays four with continuous coefficients and nonvanishing discriminant for all b>=42; the real-root count is locally constant and hence four throughout. Therefore RR iff b>=42, with all four roots simple. This is an exact finite threshold example, not inference from a finite scan.

## 4. General nested/disjoint leaf stars

Let the leaf ideal family be laminar, as it must be in a crossing star. Fix the finite union U of leaf ideals and the shared set C=D(v) intersect U. No selected leaf root is in C, because every leaf crosses the center. Only a varies by adding private center predecessors. Conditional on center success at time T=t, all clocks in C are shifted by t and all clocks in U minus C unchanged. Put L=|U minus C|, h=1-exp(-t). The set E of unshifted clocks earlier than t has independent Bernoulli(h) membership, with uniform relative order given E. Every leaf whose ideal intersects E has its record decided by the first early clock in its ideal (record iff that clock is the leaf root). Unhit leaves have all relevant clocks later than t; memorylessness makes their remaining clocks iid Exp(1) after t, so their record indicators are jointly independent by laminarity, and independent of the early order.

Let Q_E(x) be the expectation of product(x-I_j) over the hit leaves, with respect to the uniform order of E (Q_empty=1). Then the conditional transformed leaf polynomial is exactly

    Q(x,t)=sum_(E subset U minus C) h^|E|(1-h)^(L-|E|)
                         Q_E(x) product_(D_j intersect E empty)(x-q_j).

The unconditioned leaves are independent, so

    G(x)=x product_i(x-q_i) - (1/a) E_(T~Exp(a)) Q(x,T).       (7)

Integrating each term gives the exact rational coefficient weight

    (1/a) E h^e (1-h)^(L-e)= e! / [(a+L-e)(a+L-e+1)...(a+L)].   (8)

This is the beta integral with h~Beta(1,a). In particular G is a monic polynomial over Q(a), with fixed finite data.

### Leading invariant for a repeated leaf-size group

Fix b, q=1/b, J={i:b_i=b}, k=|J|. Equal-size leaf ideals cannot be nested, so they are pairwise disjoint. Let A_J be the set of selected leaves outside J whose ideals strictly contain at least one group ideal; they have q_j<q. For each i in J let its descendant set B_i be the selected leaves with D_j strictly contained in D_i, necessarily q_j>q. Define

    M_i=sum_(e in C intersect D_i) product_(j in B_i, e in D_j) q/(q-q_j),
    B=product_(j not in J)(q-q_j),
    K_J=(-q)^k product_(i in J) M_i * product_(j in A_J) q/(q-q_j).     (9)

Then with epsilon=a^(-1-1/k), uniformly on compact complex r,

    a^(k+1) G(q+epsilon r) -> B [q r^k - k! K_J].             (10)

To prove this, in a term of (7)-(8) with e early clocks let l be the number of hit group ideals. Since group ideals are disjoint, e>=l. The term has at least k-l factors x-q from the unhit group. After the scaling its size is O(a^(k-e) epsilon^(k-l))=O(a^(l-e-(k-l)/k)), tending to zero except when e=l=k. In the surviving terms E has exactly one early element e_i in each group ideal. Ancestors in A_J are hit but their roots cannot be early, so they fail and give factor q; leaves disjoint from all group ideals are unhit and give q-q_j. The descendant leaves of each group member depend only on its unique early element e_i, and the sum over such elements factorizes across i. Inside D_i, the summand is

    (q-1[e_i=i]) product_(j in B_i)
          (q-1[e_i=j] if e_i in D_j, else q-q_j).

Summed over all e_i in D_i, this is zero: under an unconditional uniform earliest clock in D_i, the remaining unhit nested/disjoint records are independent, so the average equals the unconditional product expectation, which has factor q-q_i=0. Therefore the sum over allowed early e_i in D_i minus C equals minus the sum over e_i in C intersect D_i. Such shared elements are not selected roots, so this latter sum equals q product_(j in B_i)(q-q_j) M_i. Dividing by the nonzero outside factors yields exactly K_J. The surviving terms' weight in (8) tends after scaling to k!, establishing (10).

If K_J!=0, the k local roots are simple eventually, with real count 1 for odd k and 2 or 0 for even k according as K_J is positive or negative. A singleton stays simple real even at K_J=0. The simple center root satisfies a x->1, from (7). Thus whenever all repeated groups have nonzero invariant, the entire eventual real-root count is explicit. For disjoint leaves M_i=c_i>0 and A_J empty, recovering (2).

The sign in (9) is genuinely structural, not just the multiplicity. Example: one branch z<j<i (sizes 2,3), another branch z',w'<i' (size 3), with the center sharing z and z' only. Then for the size-three pair, M_i=-2, M_i'=1. The repeated pair is nonreal for all large a, so only two real roots including the center remain. Two copies of the nested branch instead give positive products in each repeated group and all five roots simple real eventually. Degeneracy is possible: take D_i of size 4 with a nested leaf D_j of size 2, and share one minimal element of D_j and one private predecessor of i; then M_i=1+(1/4)/(1/4-1/2)=0. Thus the leading-order test cannot be used blindly on zero invariants.

### Exact eventual criterion including all degeneracies

For every fixed finite laminar family and shared set, (7)-(8) construct G over Q(a) by finite rational arithmetic. Compute its square-free decomposition over Q(a): G=product H_j^j, with monic pairwise coprime square-free H_j. Compute each H_j's Sturm chain by Euclidean division in Q(a)[x]. At x=0 and x=1, every nonzero chain entry is a rational function of a and its eventual sign is the sign of the ratio of leading coefficients; ignore identically zero entries. Sum j times the difference of the two sign-variation counts. This integer equals the eventual real-root count with multiplicity. Indeed excluding the finitely many real zeros of all nonzero numerators/denominators used in the chain, degrees, discriminants and pairwise resultants, all specialization identities and signs agree for sufficiently large real a. H_j specialize square-free and pairwise coprime; their endpoints cannot be roots at a physical integer a because G has positive probability coefficients in F and G(0),G(1) nonzero. Sturm's theorem applies. An explicit finite threshold is the maximum of the elementary Cauchy root bounds for these finitely many nonzero polynomials and the feasibility bound. This provides a complete decidable eventual classification even when leading invariants vanish; it is not a closed structural formula for every degenerate group.

## 5. Replay and scope

[Exact replay](../sims/star_padding_agent36.py), importing the previous standard-library rational Sturm helper, proves/checks 1,353 explicit double-padding parameter systems, 36 asymptotic center multiplicity systems, 12 distinct-overlap leaf-padding systems, 204 generic repeated-overlap systems (one degenerate skipped), 4,027 exact formal-series identities for the nested invariant including 103 zero invariants, three explicit nested examples, and the 39-case sharp quartic finite threshold with exact SymPy symbolic discriminant. All passed locally. The unbounded results are proved analytically; the large finite parameter tests are diagnostics, not the proof. The sharp finite threshold additionally uses the exact shifted-discriminant certificate. No new external original-problem claim; comprehensive priority and independent review remain open.
