# Strict inverse-Z log-concavity for every tangent-free projective restriction

Agent 78, 15 December 2026. **Author-level all-rank theorem** proving Gao--Ruan--Xie Conjecture 1.5 for every spanning projective point set with no tangent lines, over every finite field. In fact we prove ordinary discrete concavity of the coefficients after normalizing by those of full projective geometry, a strictly stronger conclusion on this class. Independent mathematical review and definitive priority pending. The unrestricted matroid conjecture is not resolved.

## 1. Statement

Let E be a nonempty spanning subset of the projective points of an R-dimensional F_q vector space V, q>=2. Suppose no projective line meets E in exactly one point. Write y_i=[t^i]Y_M(t) for the normalized inverse Z-polynomial of its simple represented matroid M, and p_i=[t^i]P_R(t) for full projective geometry (notation of the [ambient reconstruction theorem](ambient-projective-reconstruction-agent78.md)). Then

    y_i>0                         (0<=i<=R),
    2 y_i/p_i >= y_(i-1)/p_(i-1) + y_(i+1)/p_(i+1)
                                  (1<=i<R).                 (1)

Consequently y_i^2>y_(i-1)y_(i+1) for every interior index. There is no finite-rank cutoff. In particular this covers the complement of any proper projective flat, and the complement of any union of at most q-1 proper projective flats that spans V. The hypothesis is exactly that every nonempty trace E intersect P(T) spans its ambient subspace T: if it lies in a proper subspace of T, choose a point of the trace and a point of T outside its span; their projective line meets E in exactly one point. Conversely a singleton line trace is nonempty and deficient.

## 2. Empty-space tails and positive mixture

Write G(n,k) for the Gaussian binomial and u_n=q^(n(n-1)/2). Let E_b count the empty b-dimensional ambient subspaces, E_0=1, and e_b=E_b/G(R,b) be the probability that a uniformly random b-space is empty. Then e_0=1, e_R=0. Define

    d_b=e_(b-1)-e_b       (1<=b<=R).

They are nonnegative by sampling a uniform complete flag; they sum to one. The event represented by d_b is that the flag meets E for the first time at dimension b.

The following incidence bound in fact holds for **any** nonempty projective point set:

    d_(b+1) <= q d_b.                                        (2)

To prove it, sample a uniform flag A<B<C of dimensions b-1,b,b+1. Conditional on A,C, B is uniform among q+1 choices. If A is empty and C nonempty, at least one of these choices meets E: every point of C outside A lies in its span with A, one of the b-spaces. Thus at most q empty B choices per nonempty B choice. The event B empty, C nonempty implies A empty; its probability is d_(b+1). The opposite comparison event A empty, B nonempty has probability d_b. Average the conditional inequality. This proves (2), including b=1.

In the tangent-free setting, ambient reconstruction gives y_i=sum_b E_b K_(R,b,i). Set f_i=y_i/p_i. For 1<=i<=R-1 define tails T_b(i) by T_1(i)=1 and, for b>=2,

    T_b(i)=q^(-b(b-1)) prod_(l=1)^(b-1)
               [(1-q^(l-i))(1-q^(l-(R-i)))/(1-q^(-l))^2]

when b<=min(i,R-i), and zero otherwise. Extend T_1 constantly and other tails by zero outside their interior support.

**Exact mixture identity:**

    f_i=sum_(b=1)^R d_b T_b(i)               (1<=i<R).       (3)

Here is a direct proof. From (8) of the ambient reconstruction theorem, with z=(1-q^(-i))(1-q^(-(R-i))) and C_b=(q^b-1)(1-q^(-R)), the normalized nontrivial kernels are

    -G(R,b) K_(R,b,i)/p_i
     = q^(-b^2) (C_b-z)
       prod_(l=1)^(b-1)[(1-q^(l-i))(1-q^(l-(R-i)))]
       /prod_(l=1)^b(1-q^(-l))^2.

For 1<=b<=min(i,R-i), this equals T_b(i)-T_(b+1)(i). To see the telescoping, put z_b=(1-q^(-b))(1-q^(-(R-b))); then C_b-z_b=q^b(1-q^(-b))^2, and the added paired factor is q^b(z-z_b). Both sides vanish for b>min(i,R-i). Thus

    f_i=1-sum_b e_b (T_b(i)-T_(b+1)(i))
       =(1-e_1)T_1(i)+sum_(b>=2)(e_(b-1)-e_b)T_b(i).

This proves (3). In particular all interior f_i>=d_1>0, and f_1=d_1.

## 3. Concavity at every comparison away from the endpoints

Fix B=b-1>=1 and put H_B(s)=prod_(l=1)^B(1-q^(l-s)) for s>=B+1, and zero for s<=B. Then, for s>=B,

    H_B(s+1)-H_B(s)=(q^B-1) q^(-s)
                           prod_(l=1)^(B-1)(1-q^(l-s)).

The ratio of consecutive positive increments is

    q^(-1)(1-q^(-s))/(1-q^(B-1-s)) <= 1

because q>=2 and s>=B. Hence H_B is increasing and concave at every integer s>=B+1. For b<=i<=R-b, T_b(i) is a positive constant times H_B(i)H_B(R-i), a product of an increasing concave and a decreasing concave nonnegative sequence. Its second difference is nonpositive there: expand the product second difference around i, using the two individual second differences and the two products of increments, which are nonpositive. This includes the support endpoints where the previous or next term is zero.

By symmetry it suffices to check 2<=i<floor(R/2); the center follows from monotonicity on the lower half. Each T_b is nondecreasing there: as a function of z_i it is a positive constant times prod_(l=1)^(b-1)(z_i-z_l) on its support, and z_i increases to the middle. At an index i away from the middle, only T_(i+1) can have a **positive** second difference; it is exactly T_(i+1)(i+1). The contribution of T_i compensates for that kink. Indeed the product formula gives

    T_i(i+1)/T_i(i) <= (1-q^(-i))/(1-q^(-1)),
    T_(i+1)(i+1)/T_i(i) <= q^(-2i)/(1-q^(-i)).              (4)

For the first inequality telescope the left H_(i-1) factor and note that the right factor decreases. For the second, the left product ratio is 1-q^(-i), the constant ratio is q^(-2i)/(1-q^(-i))^2, and the right product ratio is <=1 (its arguments decrease, and it has one extra factor in [0,1]).

Consequently

    2 T_i(i)-T_i(i+1) >= q T_(i+1)(i+1),                   (5)

since after division by T_i(i) its left side is at least q^(1-i)/(q-1), while the right side is at most q^(1-2i)/(1-q^(-i)). The scalar comparison reduces to (q-1)q^(-i)<=1-q^(-i), valid for i>=1. As T_i(i-1)=0, multiplying (5) by d_i and using (2) absorbs the one possible positive second difference in (3). All other terms are already concave. This proves (1) at all indices except the first and last, and the central comparisons follow from the just-established monotonicity and symmetry (even midpoint or odd plateau).

## 4. Endpoint comparison

The constant kernel coefficient gives

    f_0=sum_(b=0)^R (-1)^b e_b G(R,b)u_(R-b)/u_R.

Substitute e_b=sum_(j>b)d_j and use the partial signed Gaussian sum from the reconstruction proof. Set

    a_w=G(R-1,w)u_(R-w)/u_R     (0<=w<R).

Then a_0=1 and

    f_0=d_1-d_2 a_1+d_3 a_2-d_4 a_3+... .                  (6)

For w>=1 the ratio a_(w+1)/a_w=(1-q^(w+1-R))/(q^(w+1)-1), so q times this ratio is less than one. By (2), the magnitudes of the terms in the alternating tail of (6) decrease after the first negative term. Thus f_0<=d_1=f_1; more precisely f_1-f_0>=d_2(a_1-q a_2), with nonexistent terms interpreted as zero. For R<=3 this suffices for all endpoint comparisons by symmetry (rank one has none).

For R>=4, equation (3) gives f_2-f_1=d_2 T_2(2). When q>=3 we have

    a_1-q a_2
     = (1-q^(1-R))/(q-1) * [1-q(1-q^(2-R))/(q^2-1)]
     >= (1-q^(3-R))/(q(q-1)) = T_2(2),

using 1-q/(q^2-1)>=1/q. Hence f_1-f_0>=f_2-f_1.

For q=2 the tangent-free condition supplies a stronger incidence bound. The missing projective points, together with the zero vector, form a binary linear subspace W: if two distinct nonzero missing vectors had a surviving sum, their line would have exactly one survivor. Conversely addition closure gives the subspace. Given A empty and C nonempty in the flag proof, at most **one** of the q+1 intermediate b-spaces is contained in W (because A<=C intersect W<C). At least q of them meet E. Therefore d_(b+1)<=d_b/q for this case. The same alternating-series argument now gives f_1-f_0>=d_2(a_1-a_2/q). Since 1-1/[q(q^2-1)]>=1/q for q=2, the displayed scalar comparison holds with q replaced by 1/q in front of a_2. Again this proves the required endpoint concavity. Reflection handles the last index.

## 5. Conclusion and scope

The standard nonzero Mobius number of a loopless finite geometric lattice gives y_0=|mu(0,1)|>0 (equivalently the number of no-broken-circuit bases). All other coefficients are positive by (3) and symmetry. The ratios p_i/p_(i-1)=(1-q^(-(R-i+1)))/(1-q^(-i)) are strictly decreasing. Thus p is strictly log-concave. The nonnegative concave sequence f is log-concave by the arithmetic-geometric mean inequality. Multiplying the two sequences proves strict log-concavity of y at every interior index.

The [exact arithmetic and geometry checker](../sims/tangent_free78.py) confirms 52,566 universal tail/curvature identities and comparisons on finite parameter ranges; 849 actual exhaustive tangent-free spanning projective restrictions in binary dimensions 3 and 4 and ternary dimension 3; and 49,876 exact structured one- or two-flat deletion profiles through dimension 25. The proof uses no cutoff or unverified numerical inequality. The cases with tangent lines do not in general satisfy (3), because rank-deficient nonempty traces contribute additional source terms; do not extend the theorem to those cases without a further argument.

The original unrestricted question is [Gao--Ruan--Xie, Conjecture 1.5](https://arxiv.org/abs/2507.01332). A targeted literature search for inverse Z and tangent-free/projective restriction log-concavity on 15 December 2026 located the original sparse-paving theorem and Braden--Ferroni--Matherne--Nepal's deletion paper (arXiv:2510.01086; JCA DOI 10.4171/JCA/134), not this normalized concavity theorem. Definitive novelty remains for independent review. This is a new proved subclass and no complete-original count increment.
