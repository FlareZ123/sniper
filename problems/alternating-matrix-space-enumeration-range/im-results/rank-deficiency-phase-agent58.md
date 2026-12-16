# Sharp rank-deficiency phase transition for average automorphism orders of bilinear maps

Agent 58, 2026-12-13. Author-level companion to [the sharp alternating Grassmannian enumeration candidate](../results/proof.md) and [the symmetric/general/Frattini extension](sharp-other-grassmann-total-counts-agent58.md). It determines the actual mean for **all** maps, including nonsurjective ones. The base source is Bläser–Li–Qiao–Rogovskyy, [arXiv:2503.07299v1](https://arxiv.org/abs/2503.07299), Theorem 1.1 and §1.3, where the mean is estimated for target dimension proportional to n. This is a new extension, not a second count of the already registered sharp-range original problem.

## 1. Statements

Let q be any prime power, n>=96, V=F_q^n and E be one of the following natural GL(V)-modules, with ambient dimension M:

| E | M | lower rank threshold b | inevitable automorphism order kappa |
|---|---:|---:|---:|
| exterior square (alternating maps) | n(n-1)/2 | 3 | q-1 |
| symmetric square (symmetric maps) | n(n+1)/2 | 3 | q-1 |
| tensor square (all bilinear maps) | n^2 | 2 | q-1 |
| exterior-plus-linear mixed module, including the nonsplit Frattini module at q=2 | n(n+1)/2 | 3 | 1 |

For the mixed module use the split representation over any F_q, or the actual nonsplit Frattini module over F_2. The upper asymptotic also holds for arbitrary extensions 0 -> exterior square V -> E -> V -> 0 to which the companion bounds apply.

Choose a uniform linear map F:E -> F_q^d, allowing any target dimension d>=0, not necessarily <=M. Write H(n,d;q) for the mean size of the automorphism group of F under GL(V) times GL_d(q), i.e. pairs (g,h) satisfying hF=F rho(g). For the first three families these are exactly the means h_Lambda,h_S,h of the source. The pure-square scalar pairs give a subgroup of order q-1; the mixed effective baseline is 1.

**Uniform theorem.** For every d>=b, put

    Z(M,d;q) = sum_{e=0}^{min(M,d)} q^{-(d-e)(M-d-e)}.

Then

    H(n,d;q)/kappa = Z(M,d;q) (1+epsilon),
    |epsilon| <= 300 q^{25-n}.                                  (1.1)

The error is uniform over q and all d, even d much larger than M. The exponent in the sum has the alternate expressions

    -(d-e)(M-d-e) = (d-M/2)^2-(e-M/2)^2
                  = -t(M-2d+t),  t=d-e.

The first gives a truncated discrete Gaussian in the rank e, the second in the rank deficiency t.

**Sharp trivial-mean criterion.** Along any sequence n->infinity, q arbitrary prime powers, and d arbitrary nonnegative integers,

    H(n,d;q)/kappa -> 1

if and only if eventually d>=b and

    (M-2d+1) log q -> +infinity.                                (1.2)

In particular for fixed q this is precisely b<=d and M-2d->+infinity. For q->infinity the even-M endpoint d=M/2 is allowed; the first integer above M/2 never is.

**Critical window.** For s=M-2d fixed (or uniformly bounded), define the convergent one-sided theta sum

    Theta_s(q)=sum_{t>=0} q^{-t(t+s)}.

Then H/kappa = (1+o(1)) Theta_s(q), uniformly in q. For fixed q and s this is a genuine limiting constant >1, not the trivial order. At M even, s=0; at M odd, the closest subcritical rank has s=1.

**Supercritical regime.** If d-M/2->+infinity, let epsilon_M=0 for M even and 1/2 for M odd. Then uniformly in q,

    H/kappa = (1+o(1)) q^{(d-M/2)^2}
                         sum_{j in Z+epsilon_M} q^{-j^2}.       (1.3)

Fractional powers here combine to integers in each term. The order of mean growth is thus determined exactly.

There is also a corresponding law for a uniformly selected *isomorphism class* of maps. In the critical window its rank deficiency distribution is asymptotic, in total variation, to weights q^{-t(t+s)}/Theta_s(q), t>=0. In the supercritical regime its rank centered at M/2 has the two-sided discrete Gaussian law with weights q^{-j^2} on Z+epsilon_M. These statements permit varying q. In the subcritical trivial-mean regime almost every unlabelled map class has full rank. The results contrast the behaviour of labelled maps (ordinary random rectangular matrices) with that of isomorphism classes.

## 2. Exact rank-conditioned identity

Let C_k(q)=product_{i=1}^k(1-q^{-i}), C_0=1. Write S_e for the mean stabilizer order in GL_n(q) of a uniform e-dimensional subspace of E^* under the dual action. The rank e of F is between 0 and min(M,d); put t=d-e.

The number of rank-e maps from an M-space to a d-space is

    [M choose e]_q [d choose e]_q |GL_e(q)|.

Indeed choose the kernel of codimension e, the image of dimension e, and the isomorphism between the quotient and the image. Conditional on rank e the kernel is uniform; its annihilator is a uniform e-space of E^*. For each g preserving the kernel there is precisely one required action h on the image, obtained from the induced invertible quotient action through F. Relative to a complement of the image, every invertible extension h has block form (a,b;0,c), with fixed invertible a, arbitrary e by t block b, and c in GL_t(q). Thus there are q^{et}|GL_t(q)| choices for h. A g not preserving the kernel admits none.

Consequently, using the product formulas for Gaussian coefficients and GL orders,

    Pr(rank F=e)
        = q^{-(M-e)t} C_M C_d/(C_{M-e} C_e C_t),
    H(n,d;q)
        = sum_{e=0}^{min(M,d)}
              S_e q^{-t(M-d-e)} C_M C_d/(C_{M-e} C_e).          (2.1)

This is exact for every n,d,q and every linear GL(V)-module E (regardless of the baseline). All dependence on rank-deficiency automorphisms is explicit. No assumption of independence between stabilizer and rank other than uniformity of the kernel conditional on rank is used.

For each e, also let a_e be the number of congruence orbits on e-subspaces of E^*. Two rank-e maps are isomorphic iff their kernel annihilators belong to the same orbit: a g matching kernels induces an isomorphism of their images, which extends invertibly to the target, and conversely. Hence a_e is the number of isomorphism classes of rank-e maps, for every d>=e. Burnside gives

    a_e = S_e [M choose e]_q / |GL_n(q)|.                        (2.2)

It follows also from (2.1) that the weighted rank summands in H are proportional, by a constant independent of e, to a_e. Indeed multiplying a_e by |GL_n||GL_d|/q^{Md} yields exactly its term in (2.1). Thus a uniformly chosen isomorphism class has precisely the distribution of rank associated to these mean contributions.

## 3. Bulk and small-rank stabilizer estimates

By the preceding sharp Grassmannian manuscripts, for every b<=e<=M-b,

    S_e/kappa = 1+delta_e,    0<=delta_e<=q^{25-n}.             (3.1)

The alternating and symmetric bounds are q^{24-n}/(q-1), general q^{20-2n}/(q-1), and mixed q^{25-n}. These hold on E^* as well as E, since invariant-subspace counts transfer by annihilators and replacing g by its inverse. We use only the weaker common upper bound.

For small ranks outside this interval we need not use the classification of pencils. Here is a useful direct consequence of the proof of (3.1). For g in GL_n, let L=n^2-c(g), where c(g) is its centralizer algebra dimension. Let r(g) be the codimension of the largest geometric eigenspace of the representation. The earlier proofs established:

* at most q^{2n} conjugacy classes, each of size <=q^{L+n};
* for exterior/symmetric/mixed, r(g)>=(L-2n)/2, and for full tensor r(g)>=L;
* for uniform e-subspace, the invariant probability is at most q^{e^2+e-e r(g)}.

The last bound comes from counting possible matrices of the restricted operator and their intertwining bases, divided by the number of ordered bases of one subspace. These bounds hold even at scalar g, where their right sides may be weak. Summing over the classes gives

    S_0=|GL_n(q)| <= q^{n^2};
    S_1 <= q^{n^2/2+4n+2},  S_2 <= q^{5n+6}
        (exterior, symmetric, mixed);
    S_1 <= q^{3n+2} (full tensor).                             (3.2)

For example for e=2 in the first case the exponent per class is at most
L+n+6-(L-2n)=3n+6, and the class count adds 2n. For e=1 it is L/2+2n+2, and the class count adds 2n; L<=n^2. For the full tensor e=1 it is n+2, and add 2n. The estimates hold for the dual module since the maximum eigenspace dimensions are unchanged under inverse transpose. For all ranks we have the trivial S_e<=q^{n^2}.

## 4. Boundary ranks contribute negligibly

Set w_e=q^{-(d-e)(M-d-e)}, Z=sum_e w_e, R_e=C_M C_d/(C_{M-e}C_e). The elementary product bound 1/4<=C_j<=1 holds uniformly, as in the previous manuscript. In particular 1/16<=R_e<=16.

We show for n>=96, d>=b,

    sum_{boundary e} R_e (S_e/kappa+1) w_e / Z
       <=192 q^{-n^2/4},                                    (4.1)

where boundary means e<b or e>M-b. There are at most six such ranks. Since S_e/kappa>=1, it suffices to bound each (S_e/kappa)w_e/Z by q^{-n^2/4} and then use R_e<=16 and the factor 2.

First suppose d<=M/2. Then Z>=w_d=1, and only the lower boundary e<b occurs. For fixed e<b the penalty (d-e)(M-d-e) is increasing on b<=d<=M/2, because subtracting its value at b gives (d-b)(M-d-b)>=0.

For b=3 use (3.2) with e=2,1,0 respectively. The exponents bounding S_e w_e are at most

    5n+11-M;
    n^2/2+4n+10-2M;
    n^2-3M+9.

Since M>=n(n-1)/2 and n>=96, each is <=-n^2/4. For b=2 (full tensor, M=n^2), the two exponents are 3n+5-M and n^2-2(M-2)=-n^2+4, also <=-n^2/4.

Now suppose d>=M/2. The rank e_* = floor(M/2) is included in the sum and |e_*-M/2|<=1/2. Every boundary e is at distance >=M/2-2 from M/2. Hence

    w_e/Z <= w_e/w_{e_*}
           <= q^{-(M/2-2)^2+1/4}.

Even S_e<=q^{n^2} gives the required bound because
n^2-(M/2-2)^2+1/4<=-n^2/4. For example M-4>=12n follows from M>=n(n-1)/2 and n>=96, making the last inequality immediate after multiplying by four. This proves (4.1) in both cases.

## 5. Removing the product factors uniformly

We show

    sum_e |R_e-1| w_e/Z <= 79 q^{-M/8}.                      (5.1)

If d<=M/4, the term e=d has w_d=1 and R_d=C_M/C_{M-d}, with

    0<=1-R_d<=sum_{j>M-d} q^{-j} <= q^{-3M/4}.

The other terms have t=d-e>=1, and w_e=q^{-t(M-2d+t)}<=q^{-tM/2}. Their total is <=2q^{-M/2}, since q^{-M/2}<=1/2. Use |R_e-1|<=15 and Z>=1 to obtain the stronger bound 31 q^{-M/8}.

If d>M/4, consider the central window M/8<=e<=7M/8. All four indices M,d,M-e,e are then >=M/8. With C_infty=product_{i>=1}(1-q^{-i}), the tail bound

    0<=C_k-C_infty<=sum_{i>k} q^{-i} <= q^{-k}

shows that both numerator and denominator of R_e differ from C_infty^2 by at most 2 q^{-M/8}. Since the denominator is >=1/16, |R_e-1|<=64 q^{-M/8} in the window.

For e outside the window, |e-M/2|>=3M/8. Choose e_* = min(d,floor(M/2)), whose distance from M/2 is <=M/4. By the centered-square identity,

    w_e/Z<=w_e/w_{e_*}<=q^{-5M^2/64}.

There are at most M+1 such terms; for M>=16, M+1<=2^M<=q^M and 5M^2/64-M>=M/8. Thus their total relative weight is <=q^{-M/8}; multiply by |R_e-1|<=15. This proves (5.1), with no dependence on the possibly very large d.

## 6. Proof of the uniform theorem and phase transition

Divide (2.1) by kappa. The deviation from Z is bounded by the bulk S_e error, the boundary error, and the product-factor error:

    |H/kappa-Z|/Z
      <=16 q^{25-n}+192 q^{-n^2/4}+79 q^{-M/8}
      <=287 q^{25-n} <=300 q^{25-n}.

The last step uses n>=96 and M>=n(n-1)/2. This is (1.1).

Suppose d>=b and d<=M/2, so s=M-2d>=0. There are always the t=0 and t=1 terms, and

    1+q^{-(s+1)} <= Z
                 <=1+ q^{-(s+1)}/(1-q^{-(s+1)}).

The upper bound follows from t(s+t)>=t(s+1). Therefore Z->1 iff (s+1)log q->+infinity. If M/2<d<=M, then s<=-1 and the t=1 term is at least 1, so Z>=2. If d>M, the centered rank e_* gives w_{e_*}>=q^{(d-M/2)^2-1/4}, tending to infinity. Hence an infinite subsequence above M/2 prevents the normalized mean tending to 1.

If d<b infinitely often, the full-rank event has probability C_M/C_{M-d}->1 uniformly (d is bounded), and H/kappa >= Pr(full rank) S_d/kappa. For d=0 the order is |GL_n|/kappa, diverging. For the other low ranks, the sharp-boundary arguments of the two prior manuscripts show S_d/kappa does not approach 1: for exterior d<=2 and symmetric/mixed d=1 the proposed Grassmannian main term tends to zero while at least one orbit exists, forcing the ratio to infinity. For full tensor d=1 the main term is bounded while there are at least n rank classes, also forcing divergence. For symmetric and mixed d=2 the rank-one reflections/transvections counted there contribute at least q/(q-1)(1+o(1)) to the effective stabilizer excess, uniformly in q. These statements include characteristic-two symmetric and the nonsplit Frattini module. Thus this boundary cannot approach the baseline. This proves the iff criterion (1.2) for the four indicated families (the arbitrary extension version is asserted only in the upper range unless its boundary is separately analyzed).

For bounded s and n->infinity the finite sum over t=0,...,d converges relatively uniformly in q to the infinite sum Theta_s(q); its missing tail has exponents -t(t+s) with t->infinity and q>=2. For d-M/2->+infinity, factor out q^{(d-M/2)^2}; the available centered ranks j=e-M/2 range from -M/2 to min(M,d)-M/2, both boundaries diverging in the appropriate directions. Thus the truncated Gaussian approaches the two-sided sum in (1.3) relatively uniformly in q: normalize by a nearest-to-zero term q^{-epsilon_M^2}, then the omitted tails are bounded by the corresponding sums with q=2, which vanish. Both conclusions combine with (1.1).

## 7. Unlabelled rank law and orbit enumeration

The exact formula (2.2) shows the rank distribution of uniformly chosen map classes is proportional to the summands in (2.1). The argument of Sections 4-6 actually bounds the sum of absolute deviations of their weights (after division by kappa) from w_e by 300 q^{25-n} Z. Upon normalizing both families of weights to probability distributions, their total variation distance is at most 300 q^{25-n}: if a_e',b_e' are the nonnegative weights, A=sum a_e', B=sum b_e', then
sum |a_e'/A-b_e'/B| <= |A-B|/B + sum |a_e'-b_e'|/B <=2 sum |a_e'-b_e'|/B, by inserting a_e'/B. Divide by two for total variation. The critical, supercritical, and subcritical laws now follow from the finite Gaussian sums and uniform tail bounds just proved.

If A(n,d;q) is the total number of isomorphism classes of linear maps in the representation family, Burnside and (1.1) give the full uniform equivalent

    A(n,d;q) = (1+o(1)) kappa q^{Md}/(|GL_n(q)||GL_d(q)|)
                           Z(M,d;q),        d>=b.

In the supercritical regime this simplifies to

    A(n,d;q) = (1+o(1)) kappa C_infty(q)^{-2}
                   q^{M^2/4-n^2} sum_{j in Z+epsilon_M} q^{-j^2},

since d,n->infinity and |GL_k|=q^{k^2} C_k. This is independent of d at leading order: all ranks near M/2 are now accessible. In fact for d>=M the exact count is independent of d, since every kernel rank is accessible and images are equivalent under GL_d. These formulas identify the mean transition and the corresponding enumerative saturation without requiring an assumption d=Theta(n). They are compatible with the earlier results in the linear target regime; they do not assert an improvement on the source's stronger q^{-Omega(n^2)} error specifically for d proportional to n.

## 8. Reproducibility and status

The proof depends on the uniform stabilizer estimates of the two linked author-level manuscripts, including their centralizer and invariant-subspace lemmas, plus elementary rank counting. It is not independent verification of those prior results. The exact identity (2.1) was independently checked by enumerating invariant subspaces in the dual representation and comparing its sum to direct Burnside fixed-space counts (the linear system hF-F rho(g)=0) for 58 cases over prime fields 2,3,5, including rank-deficient maps, d>M, d=0, symmetric, exterior, full tensor, split mixed and actual nonsplit characteristic-two Frattini modules. The standalone script is sims/map_rank_phase58.py. All 58 passed.

Lean 4.36.0-rc2 with warningAsError checks 13 auxiliary integer declarations in sims/MapRankPhase58.lean: rank-weight identities, boundary penalty monotonicity, all five low-rank exponent inequalities, upper-boundary suppression, central-window penalty, tail estimate and ambient error comparison. These are arithmetic checks; the finite-field representation and probability arguments are analytic. No further original solution count claimed, and independent mathematical review/priority clearance remain pending. The exact q-variable transition is stronger than merely verifying an asymmetry threshold for surjective maps.
