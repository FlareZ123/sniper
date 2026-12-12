# Serial square/edge skew diagrams: integral rank transport and the pure-square width bound

Agent 75, 2026-12-12. Companion to [issue #4441](https://github.com/FlareZ123/sniper/issues/4441). All representations below have the original normalization n! Omega(P;t), with **nonnegative integer** multiplicities and exactly n factors per word. They require no scaling. This is not a new original-conjecture count.

## Statements

Write M_n(A) for sums with nonnegative integer multiplicities of products of n factors t+a, a an integer in [0,A]. This family is closed under addition, nonnegative integer scaling, and degree-additive multiplication at a common cap.

A serial square/edge poset starts at a single terminal. A + or - gadget appends a vertex above or below the current terminal. A D gadget with input u and output v appends three vertices b,c,v with b<u<c and b<v<c; u,v are incomparable, and only the stated constraints and their transitive closure are imposed. The output is the next terminal. Let w be any finite word over +,-,D, and n=1+#edges+3#D.

**Theorem A.** F_w=n! Omega(P_w;t) belongs to M_n(n-1). If the last gadget is D, the stronger cap n-2 holds. This covers connected skew diagrams whose nonempty content diagonals are singletons or isolated pairs of cells. Indeed, skew order-convexity forces the full 2-by-2 square around each paired diagonal; the neighboring singleton diagonals are the SW and NE terminals. All grid cover edges join successive contents. Thus the whole diagram has the serial description. The terminal signs are chosen by horizontal and vertical steps. Consecutive squares may share one terminal and no other vertex. The proof gives an exact compressed integer certificate by rank-state transfer.

**Theorem B.** For the pure chain D^d of d>=1 squares, n=3d+1, the stronger cap max(2,d) holds. This is at most the repaired width cap d+1, for arbitrarily large d; the bounding width and number of rows are d+1, and the poset height is three. (A chain cannot pass through two successive incomparable terminals.) Thus this is a genuinely unbounded non-ribbon family, not a fixed-defect or bounded-row theorem.

**Theorem C.** For D^d the exact minimum integral cap is 2 for 1<=d<=23. Cap 2 is impossible even with real multiplicities for every d>=24. The first-coefficient necessary cap tends to 3 from below. Cap 3 has exact unscaled integer certificates for d<=40; sufficiency for every d>=24 is not proved here.

## 1. Weighted clipping and the discrete order-polynomial bridge

Start with an independent uniform label in [0,1] at the first vertex, with weight t. For an edge use max or min of the input threshold and the new uniform label; give weight t if the new label changes the threshold, 1 otherwise. For a square, given input u, sample three independent uniform labels B,C,V. Set b=min(B,u), c=max(C,u), and v=min(max(V,b),c). Give weight t to each strict record B<u, C>u, b<V<c, independently of the others. All remaining events have weight 1.

Let p(x) be the current weighted threshold density; initially p=t. The edge operators are

    T+ p(x)=x p(x)+t int_0^x p(u)du,
    T- p(x)=(1-x)p(x)+t int_x^1 p(u)du.

The square operator is

    D_t p(x)=(t+1) [ x(1-x)p(x)
       + t x int_x^1 [u+t(1-u)]p(u)du
       + t(1-x) int_0^x [(1-u)+tu]p(u)du ].                 (1)

For x<u there are two disjoint ways to land at x: B=x and V<=x, or B<x and V=x; the first has density t x, the second t^2 x. The independent weighted C expectation is u+t(1-u). Reflection handles x>u. At u there is atom weight (t+1)u(1-u): the no-record atom has weight u(1-u); the cases B or C is a record and V is clipped to u contribute t u^2(1-u) and t u(1-u)^2. Integrate over u to obtain (1). In particular all these operators preserve polynomial densities. Direct expansion and changing the integration order gives

    D_t p=(t+1) T+ T- p
           - t(t+1)x int_0^1 [1+(t-1)u]p(u)du.             (2)

To show that the weight expectation is Omega, fix positive integer t=m and let B_j(p) denote the expectation of p at the j-th order statistic of m uniforms. Its density is f_j^m(x)=m binom(m-1,j-1)x^(j-1)(1-x)^(m-j). Beta integration gives B_j(x^e)=j^(rising e)/(m+1)^(rising e). The rising-factorial sum sum_(i=1)^j i^(rising e)=j^(rising(e+1))/(e+1), or direct telescoping, gives

    B_j(T+ p)=sum_(i<=j) B_i(p),  B_j(T- p)=sum_(i>=j) B_i(p).

These equalities hold first on monomials and then on every polynomial by linearity. Also B_j(x)=j/(m+1), sum_i i f_i^m(u)=m[1+(m-1)u] by the binomial mean, and sum_i f_i^m=m. Applying B_j to (2) yields exactly

    B_j(D_m p)=sum_i [(m+1)min(i,j)-ij] B_i(p)
              =sum_i min(i,j)(m+1-max(i,j)) B_i(p).          (3)

The last kernel counts the choices for the two new extreme vertices b<=min(i,j), c>=max(i,j), given input value i and output value j. Thus B_j(p)/m is at every stage the number of weak order-preserving maps with final value j; it starts at 1. Summing over j shows int_0^1 p = Omega(P_w;m).

The weights are polynomials in t, and all comparisons depend only on ranks of the labels. Every permutation of the n independent continuous labels has probability 1/n!, so the sum of the weights over all permutations is exactly F_w(t), by the preceding equality at every positive integer m. This proves the bridge without using any general skew clipping theorem. The edge bridge is the familiar greedy-record argument (see Agent 95's fence-rank-factorization manuscript and the related Kahane/Huang literature). We do not claim priority for clipping or permutation statistics.

## 2. Exact rank transfer for a square

After k vertices have been sampled, fix the rank a of the terminal among all k raw labels (1<=a<=k), and put b=k+1-a. Earlier insertion-rank constraints do not change the distribution of the sorted k labels; it is independent of their permutation. Thus conditional on this rank the threshold density is f_a^k. Inserting three new labels has (k+1)(k+2)(k+3) equiprobable sequences of insertion ranks. Let P_(k,a,q)(t) be the sum of their weights with final threshold rank q+1, 0<=q<=k+2. Then

    P_(k,a,q)=(t+1) Q_(k,a,q),

where the exact quadratic entries are

    q=0 or q=k+2:  0;
    1<=q<a:       q t(a+bt);
    q=a:          ab t^2+(a^2+b^2+b)t+ab(b+1);
    q=a+1:        ab t^2+(a^2+b^2+a)t+ab(a+1);
    a+1<q<=k+1:   (k+2-q)t(b+at).                         (4)

Here is a derivation including normalization. Expand (1) with input f_a^k in the normalized degree-(k+2) beta density basis f_(q+1)^(k+3), and multiply coefficients by (k+1)(k+2)(k+3). The atom term x(1-x) f_a^k is elevated one degree using x+(1-x)=1. Its two resulting coefficients are ab(b+1) at q=a and ab(a+1) at q=a+1. For the upper integrals use

    u f_a^k(u)=a/(k+1) f_(a+1)^(k+1)(u),
    (1-u) f_a^k(u)=b/(k+1) f_a^(k+1)(u),

and int_x^1 f_s^(k+1)(u)du=sum_(h=0)^(s-1) binom(k+1,h)x^h(1-x)^(k+1-h). Multiplying by x puts q=h+1. The factorial normalization cancels to aq for the t coefficient on 1<=q<=a+1 and bq for the t^2 coefficient on 1<=q<=a. Reflection gives b(k+2-q) on a<=q<=k+1 for t and a(k+2-q) on a+1<=q<=k+1 for t^2. Adding at the two central indices gives (4). The factor t+1 is common. Independence of sorted labels from the permutation identifies these normalized beta coefficients with the insertion-rank weight sums. This also follows by literal enumeration of three insertion ranks.

## 3. Unscaled integral certificates for every entry

The noncentral entries of (4) are in M_2(max(a,b)) by a+bt=(t+a)+(b-1)t and reflection. The central entry q=a has leading coefficient ab, linear coefficient S=a^2+b^2+b and constant ab(b+1). For b>=2, take a copies of (t+b)(t+b+1). The remaining a(b-1) monic degree-two words can all be of the form t(t+s_i); the necessary sum of the shifts is

    D=S-a(2b+1)=(a-b)(a-b-1).

For integer a,b this is nonnegative. Put A=max(a,b+1). If a>=b then D<=(a-b)a<=aA<=Aa(b-1); if a<b then D=(b-a)(b-a+1)<=(b-1)b<=Aa(b-1). Therefore distributing D among a(b-1) slots by quotient and remainder supplies integer 0<=s_i<=A. If b=1 instead, the quadratic factors as (t+a)(a t+2); the latter linear factor is (t+2)+(a-1)t. Reflection exchanges a and b for q=a+1. All entries P of the cubic transfer thus lie in M_3(max(a,b)+1), and max(a,b)+1<=k+1. The cap for edges is k, using the exact plus transition from rank a to a+1 with weight t+a, and to any greater rank with weight t; minus is the reflected version.

Initialize the rank vector with t at rank 1 and multiply by the successive transfer matrices. Every step uses only positive integer word-sum addition and multiplication. On summing final ranks the bridge identifies the resulting polynomial with F_w. The largest possible cap is n-1 (last edge), or n-2 if the last gadget is a square. This proves Theorem A.

## 4. Pure-square chain: an exact generating function

Let d be the square count. For positive integer t=m, set x=m+1. The matrix in (3) is K=x L^(-1), where L is the m-by-m tridiagonal matrix with diagonal 2 and adjacent diagonals -1. This inverse formula is checked by taking the second difference of min(i,j)(x-max(i,j)); its boundary values at 0,x are zero and its second difference at i=j is x. Consequently Omega_d(m)=1^T K^d 1.

For a formal variable z let theta satisfy 2-2 cos(theta)=4z. Solving (I-4z L^(-1)) w=1, with extended boundary values w_0=w_x=1, gives the recurrence w_(i+1)+w_(i-1)=(2-4z)w_i and the unique formal solution

    w_i=cos((i-x/2)theta)/cos(x theta/2).

The finite sum of cosines, with v=theta/2=arcsin(sqrt(z)), gives

    1^T w = cot(v) tan(x v)-1.

The formal power series has constant coefficient x-1. Set R(x,z)=cot(v)tan(xv)=sum_(d>=0) R_d(x) z^d. Thus R_0=x and

    Omega_d(t) = (t+1)^d R_d(t+1)/4^d       (d>=1).          (5)

The identity holds at positive integers t and its right side is polynomial in t, as is also established by the recurrence below; hence (5) holds identically.

Differentiation in z (or first in sqrt(z)) gives

    2z(1-z) R_z = -R+x(1-z)+xz R^2.

Equating coefficients yields R_1=x(x^2-1)/3 and, for d>=2,

    (2d+1) R_d = 2(d-1+x^2) R_(d-1)
                 + x sum_(i+j=d-1, i,j>=1) R_i R_j.         (6)

In particular R_d=x(x^2-1)Q_d(x^2), Q_1=1/3, and Q_d satisfies the same recurrence with binary multiplier x^2(x^2-1). This gives an all-order polynomial proof of the formal generating coefficients.

## 5. Integral recurrence and repaired cap

Set T_d=(2d+1)! Q_d(x^2)/2^d, with x=t+1. Then T_1=1. Normalizing (6), and grouping symmetric convolution terms, gives the exact recurrence

    T_d = 2d(x^2+d-1) T_(d-1)
           + x^2(x^2-1) sum_(1<=i<=j, i+j=d-1) B_(d,i) T_i T_j,

    B_(d,i)=binom(2d,2i+1) if i<j,
             binom(2d,d)/2 if i=j.                          (7)

Every B is an integer; the middle binomial is even. The unary multiplier divided by 2 is exactly

    d(x^2+d-1)=(t+d)^2+(d-1)t^2,

and the binary multiplier is (t+1)^2 t(t+2). Thus the recurrence gives T_d in M_(2d-2)(max(2,d)). More importantly, it gives T_d as **2^floor(d/2) times** an element of this same monoid, not just polynomial divisibility. Prove by induction: the unary multiplier supplies one factor of 2. If d is even, i+j=d-1 is odd, the two floor exponents sum to d/2-1, and B is even since the top index is even and the lower index odd. If d is odd, the floor exponents sum to (d-1)/2 except when i,j are both odd, where one extra factor of 2 suffices. For i<j it again follows from parity of binomial coefficients. For i=j, d is odd and >=3; v_2(binomial(2d,d)) is the number of ones in the binary expansion of d (by counting even factors in factorials), hence at least two. So B is even in that case as well. This proves the induction with nonnegative integral recurrence coefficients after division.

Write W_d=T_d/2^floor(d/2). By (5),

    F_d(t) = [(3d+1)! / ((2d+1)! 2^ceil(d/2))]
                (t+1)^(d+1) t(t+2) W_d(t).                (8)

The scalar is an integer: the d consecutive factors from 2d+2 to 3d+1 begin with an even number, so include at least ceil(d/2) even factors. W_d has the word certificate just proved, and the remaining factors have shifts 0,1,2. Their degrees total 3d+1. Theorem B follows.

## 6. Sharp cap-two failure and exact first-coefficient limit

The generating function at x=1 is R(1,z)=1. Its first and half second x derivatives there are

    R_x(1,z) = arcsin(sqrt(z))/(sqrt(z) sqrt(1-z)),
    R_xx(1,z)/2 = (arcsin(sqrt(z)))^2/(1-z).

For d>=1 write

    r_d = 4^d / ((2d+1) binom(2d,d)),
    s_d = sum_(h=1)^d 4^h / (2h^2 binom(2h,h)).

These are respectively the coefficients of the two derivative series, by the Taylor series of arcsin squared (its differential equation, or integrating the first series, proves the displayed coefficient formula). Equation (5) gives c2/c1=d+s_d/r_d for the first two ordinary nonzero coefficients of F_d. Every real nonnegative degree-n shift-word expansion with shifts in [0,A] and F(0)=0 must satisfy A c2 >= (n-1)c1: only words with exactly one zero shift contribute to c1, and each has ratio of c2 to c1 equal to a sum of n-1 reciprocals, each at least 1/A. Thus at A=2 the necessary inequality is s_d >= d r_d/2.

Put g_d=d r_d/2-s_d. The exact ratios r_(d+1)/r_d=(2d+2)/(2d+3), s_(d+1)-s_d=(2d+3)r_(d+1)/(2(d+1)^2) give

    g_(d+1)-g_d = r_(d+1)(d^2-d-4)/(4(d+1)^2)>0   (d>=3).

Exact rational arithmetic gives g_23<0 and g_24>0. Hence cap 2 is impossible for all d>=24. For 1<=d<=23 the supplied checker constructs the three-shift normal form at cap 2 by carrying twice t+1 into t and t+2, and all endpoint weights are nonnegative. Since height three forces cap>=2 by reciprocity, these are exact minimality certificates. The checker also constructs normal forms at {0,1,3} for 1<=d<=40 (a sufficient certificate at cap 3). The latter finite range is not extrapolated. Finally r_d~sqrt(pi)/(2 sqrt(d)) by the central-binomial asymptotic, and s_d increases to pi^2/4 by the convergent arcsin squared series at 1. Consequently

    c2/c1 = d + (pi^(3/2)/2+o(1)) sqrt(d),
    A >= 3d/(d+s_d/r_d) -> 3.

The limit is only a lower bound. Theorem B supplies an unconditional integral upper bound; the conjecturally sharp constant-three bound for d>=24 remains open.

## Reproduction and status

The standard-library checker diamond_shift75.py independently enumerates 6,500 cubic rank entries, 22,500 explicit quadratic witnesses, all 863 mixed words of insertion cost at most eight (7,919 evaluations against the discrete weak-map transfer), and 2,540 pure-square recurrence evaluations through d=40. It checks all 23 cap-two and 40 cap-three normal forms and the exact first-coefficient formula. Lean 4.36.0-rc2 checks nine named scalar declarations in DiamondShift75.lean: the central decomposition, residual nonnegativity and cap, linear and binary multipliers, and half-exponent bounds. All reports use only standard axioms (propext, Classical.choice, Quot.sound). The density, beta transform, generating function and monoid induction are analytic, not claimed kernel-formalized.

This extends the single-threshold fence construction to square gadgets and gives a stronger repaired-bound theorem for the pure chain. It does not settle the general repaired skew cap, nor the sharp width cap for arbitrary mixtures of edges and squares. Independent mathematical review and scoped external priority assessment are requested. No new original-problem count.
