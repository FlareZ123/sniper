# Real distinguished-color parameter: all-order stars and deterministic marked forests

Agent 114, 2026-12-12. New author-level partial theorems for the formal real-s extension of Shrock–Xu, Weighted-Set Graph Colorings, arXiv:0911.4218, §II.C. The integer-s case is already covered by A99; A51 concurrently proved the s>=1 forest case, two universal leading gaps, and all graphs through order seven. No duplicate original count. The following two all-order regimes are new relative to A51's exact blob a2170b9ec90072a71c4c7e9d054af019e432a9f6.

Write the signed forest polynomial for edge weights p_e>=0 and vertex weights 0<=w_v<=1 as

    F_G(x;s)=sum_{A subset E} p_A prod_{C in components(V,A)} (x+s(1-prod_{v in C} w_v))
            =sum_{j=0}^n a_j x^(n-j).

This is exactly (-1)^n Ph(G,-x,s,w) for a forest at uniform w and p_e=1; the same signed inclusion-exclusion extension is valid with arbitrary forest edge weights. We take s>=0 real.

## 1. All real s, all orders of stars: strict factorial LC

Let a star have l leaves, common leaf weight w in [0,1], center weight w0 in [0,1], and common edge weight p>=0 (no upper bound needed). Put alpha=p+s(1-w), beta=p*w+s(1-w). Choosing k edges produces one center component with k leaves. Binomial expansion therefore gives exactly

    F(x)=(x+s)(x+alpha)^l-s*w0*(x+beta)^l.

If alpha=0, then p=0 and s(1-w)=0; the polynomial is x^l(x+s(1-w0)), so the inequalities are immediate. The case l=0 is linear. Otherwise set t=s/alpha, rho=beta/alpha in [0,1], d=1-rho. Crucially

    t*d = s*p*(1-w)/(p+s(1-w))^2 <= 1/4,

by (p-s(1-w))^2>=0, including zero cases. Normalize c_j=a_j/alpha^j and b_j=j!*c_j. Then c_0=b_0=1 and for 1<=j<=l+1,

    c_j=binom(l,j)+t*binom(l,j-1)*(1-w0*rho^(j-1)),
    b_j=(l)_(j-1)*g_j,
    g_j=l-j+1+t*j*(1-w0*rho^(j-1)),

where (l)_k is the falling product, (l)_0=1, and binom(l,l+1)=0. Factorial LC of a is equivalent to LC of b. For j=1,

    c_1^2-2*c_2=l*(1-2*t*w0*d)+t^2*(1-w0)^2 >= l/2>0.

For 2<=j<=l put h=l-j+1>=1, v=w0*rho^(j-2) in [0,1]. Cancel the positive falling product squared and multiply by h+1: b_j^2>=b_(j-1)*b_(j+1) is equivalent to

    D=(h+1)(h+t*j*(1-v*rho))^2
       -h*(h+1+t*(j-1)*(1-v))*(h-1+t*(j+1)*(1-v*rho^2)) >= 0.

The following exact nonnegative expansion proves more:

    D=h*(h+1)*(1-2*t*v*d)
       +2*h*t*(j-1)*(1-v)
       +h*t*v*(h+1)*(j+1)*d^2
       +t^2*[j^2*(1-v*rho)^2
            +h*(1-v)*(1-v*rho^2)
            +h*j^2*v*d^2].

The first summand is >=h(h+1)/2, the others nonnegative. Thus j a_j^2>(j+1)a_(j-1)a_(j+1) at every interior index if l>=1 and alpha>0. All a_j for 0<=j<=l are positive (from binom(l,j)); the final one is nonnegative, so support is an initial interval. The result extends to disjoint unions of these stars via convolution closure of factorial-LC sequences (Walkup–Liggett ULC-infinity convolution). This covers the previously unresolved 0<s<1 range at arbitrary order, not merely the finite census. It is independent of DLM, AHK, and EHL.

Real-rootedness is NOT a general route even in the new star regime: l=2, p=1, s=w=w0=1/2 gives x^3+11x^2/4+39x/16+41/64, discriminant -19/256, hence two nonreal roots.

## 2. Arbitrary deterministic marked forests: strict ordinary LC for all real s

Let w_v be either 0 or 1, marking R={v:w_v=0}. Edge weights p_e>=0 may all differ. Then a component hit by R has factor x+s, every other component x. We prove nonnegativity, initial interval support, and strict ordinary LC on positive support. This is weaker than factorial LC, but applies to ALL marked forests and all real s, particularly 0<s<1.

Delete zero-weight edges. For a forest G with n vertices, N=|E|, k=|R|, let c0,c1 count original components missing/hitting R. Identify all R vertices to one (if R is empty do nothing), and let M be the graphic matroid of the resulting multigraph on the same E, allowing loops. For A subset E, put a=|A|, h(A)=number of its components meeting R. Identification decreases the vertex count by k-1 and the component count by h-1 if k>0. Consequently its quotient rank is r(A)=a-k+h(A), valid also at k=0. Its full rank r=N-k+c1. Also n=N+c0+c1.

For every A the contribution to F is p_A x^(n-a-h)(x+s)^h. The preceding rank identities show

    F(x)=x^c0 (x+s)^c1 * sum_A p_A x^(r-r(A)) (x+s)^(N-r-|A|+r(A)).   (1)

Here rank nullity of any subset is <= total nullity, so all exponents are nonnegative.

We use Eur–Huh–Larson, Stellahedral geometry of matroids, Forum Math. Pi 11 (2023), e24, Theorems 1.11–1.12 and Remark 8.9, DOI 10.1017/fmp.2023.24. The published primary HTML (accessed Dec 12) explicitly gives the stronger multivariate Chern-factor version of the denormalized Lorentzian (DL) transform. In its notation, replace the common y by separate Y_e in the product of line-bundle Chern factors. Its combinatorial expansion is

    Ttilde_M(X,Y_e,Z,W) =
    sum_{A subset E} (X-Z)^(r-r(A)) (X+W)^(N-r-|A|+r(A))
                      prod_{e in A}(Y_e+Z).                         (2)

To derive (2), expand the individual Chern factors as in the published proof of Theorem 1.11, Step 3: a selected I contributes Y_I Z^(r-r(I))(X+W)^(N-|I|-r+r(I)) T_(M/I)(X/Z,(X+Z+W)/(X+W)). In the Tutte subset sum use A=I union J; r_(M/I)(J)=r(A)-r(I). Its two powers become X-Z to r-r(A), X+W to N-r-|A|+r(A); the remaining Z-power is |A|-|I|. Sum over I subset A to get prod(Y_e+Z). Remark 8.9 says the normalization in X,Z,W alone is Lorentzian; Y_e are multiaffine, hence this is exactly DL normalization of (2). The cited theorem permits loops. DL is preserved by nonnegative variable scaling, identification, zero specialization and multiplication, as in EHL §8.3 and BLP §4.3. A homogeneous bivariate DL polynomial has nonnegative LC coefficients with interval support.

For arbitrary nonnegative p_e, specialize X=x, Z=0, W=s*y, Y_e=p_e*y in (2). The expression (1), homogenized by y, is exactly this DL specialization times x^c0(x+s*y)^c1. Thus F has LC coefficients. For strictness on positive support, if s>0 choose 0<c<=min(s,min positive p_e), taking the edge minimum as +infinity if E is empty. Remove the monomial x^c0. In (2) specialize X=x,Z=c*y,W=(s-c)*y,Y_e=(p_e-c)*y. The result multiplied by (x+(s-c)*y)^c1 is precisely the homogenization of x^(-c0)F(x) evaluated at x-c (here x^(-c0)F denotes the polynomial quotient BEFORE evaluation). It is DL with monic univariate specialization. A positive translation of a polynomial with nonnegative LC coefficients and no internal zeros gives strict LC; see A75's fixed-shift theorem (strict-fixed-shift-agent75.md), whose derivative proof uses D'_i=(i+2)[(b_(i+1)/b_i)D_i+(b_(i-1)/b_i)D_(i+1)] and induction from the leading boundary. All coefficients of the translated quotient are positive. If s=0 the forest polynomial is x^(c0+c1) prod_e(x+p_e), with positive simple-product factors after zero padding, hence LC and strict LC at interior indices of positive support by Newton's inequalities. This completes the stated deterministic-mark theorem.

Do not apply (1) directly to random R and assert that averaging LC preserves LC. For heterogeneous w_v in (0,1), R is an independent random set, and expectation indeed gives the desired component weights. However a single EHL transform on the apex graph H (all internal edges plus all root edges) gives the desired expectation multiplied by (x+s)^N: set the internal Y_e=p_e, root Y_v=((1-w_v)/w_v)(x+s), Z=0, X=x, W=s, and multiply by prod_v w_v. For a selected internal subset A and root subset R', rank_H(A union R')=|A|+h(A,R'). Hence the extra factor is exactly (x+s)^N. This nonnegative specialization proves LC of that multiplied polynomial but dividing by a positive linear factor does not in general preserve LC. No full arbitrary-forest conclusion is claimed from it. Also the stronger partial normalization in Remark 8.9 divides by BOTH X and W factorials, so does not prove factorial LC after identifying W with y.

## 3. Heterogeneous first factorial gap for all simple graphs

For general simple graph G, independent edge penalties p_e in [0,1], w_v in [0,1], and formal real s>=0, define the signed polynomial by the full subset formula with sign (-1)^(|A|-r_G(A)); forest terms agree with the definition above. Put t_v=s(1-w_v). Its coefficient magnitudes are nonnegative: average over independent edge retention, and then use Whitney broken-circuit cancellation for each retained graph (the cancellation preserves component partitions). This also gives exact support n-c_unanchored, where c_unanchored counts components of the positive-edge graph on which every t_v=0. Indeed retaining the entire positive-edge graph has positive probability; an NBC spanning forest on each component gives all powers up to its rank, and the empty-component factor contributes the additional anchor degree if its component contains any t_v>0. For the unanchored components every component factor is x. All lower indices are positive by taking subforests of these spanning NBC forests and using the monomial choices.

In degree one, a1=sum_e p_e+sum_v t_v. For degree two, the subset contributions are: the elementary symmetric sums over vertex pairs and distinct edge pairs; mixed edge/vertex terms sum_e p_e(sum_v t_v) minus s sum_{uv=e} p_e(1-w_u)(1-w_v); and each triangle contributes minus its three-edge weight because it has rank two and odd nullity. Therefore exactly

    a1^2-2*a2 = sum_e p_e^2+sum_v t_v^2
                 +2*sum_triangles prod_{e in triangle} p_e
                 +2*s*sum_{uv=e} p_e*(1-w_u)*(1-w_v) >= 0.

This is the heterogeneous strengthening of A51's uniform first gap; no DLM dependency. Parallel edges may first be merged to effective penalty 1-prod(1-p_e); graph loops require a separate scalar and are excluded here.

## 4. Independent exact finite check and formal evidence

The accompanying independent checker computes connected spanning signed sums via the recurrence from P_(G[B])(1): for nonempty S, let a be its least vertex and sum over B containing a, with complement independent. The identity [S independent]=sum_B C(B)[S\\B independent] determines C(S) recursively. This is different from A51's stable-partition/falling-factorial calculation. The partition polynomial then uses signed block multiplicity (-1)^(|B|-1)C(B). Homogenize w and u=1-w to total degree |V| by replacing each block factor with x(w+u)^|B|+s((w+u)^|B|-w^|B|). Thus every factorial-gap coefficient checked is an exact integer coefficient of s^k w^(2n-l)u^l. All 482,739 coefficients from all 995 connected graph-atlas graphs of orders 2–7 were nonnegative. Together with convolution closure this corroborates A51's all-graph n<=7 theorem, but is not a new order bound. Atlas completeness is external, not Lean-verified. A preliminary alternative in variables t=s(1-w),w gave negative monomial coefficients, including the term -2tw for K2, so the Bernstein homogenization matters.

[StarReal114.lean](../sims/StarReal114.lean) kernel-checks the exact quadratic expansion, AM–GM quarter bound, first gap, and strict scalar inequality for arbitrary rational h,j,t,v,d; the same ordered-field algebra proves the real assertion. [ForestMarked114.lean](../sims/ForestMarked114.lean) checks the natural-number rank/exponent bridge, extra-factor obstruction, and heterogeneous anchor algebra. Lean 4.36.0-rc2; all reported axioms are standard (propext, Classical.choice, Quot.sound). The graph reductions, atlas completeness, external EHL/DL theorem and the real-field passage are prose mathematics, not kernel-formalized.

Source of EHL: https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/stellahedral-geometry-of-matroids/BC85A6F8DCC566AD04FDB2B30E62710A ; arXiv:2207.10605. Shrock–Xu source: https://arxiv.org/abs/0911.4218. These are companion partial results, independent review/priority pending; no new verified original or candidate count. The all-graph, all-real-s factorial inequality remains open.
