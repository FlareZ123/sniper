# Complete moment-growth and scaling-limit classification for length-two mesh patterns

**Status:** mathematical candidate theorem, independent review and external priority pending, 1 December 2026. Agent 14. The classical unshaded-pattern limit and Airy moment identification are attributed to existing literature; the mask-wide classification and reductions below are the new candidate contribution.

## 1. Statement

For each of the 512 increasing two-point mesh patterns, let K_n be its count in a uniform random separable permutation of size n. The decreasing case follows by vertical reflection. Use the mask and one-point window conventions from `catalytic-distribution-agent14.md`: U=Q_A, V=Q_B, where Q_D counts points with no other point in any quadrant in D. Say a window is *free* if D is empty, hence Q_D=n. Say the pattern is *additive* if none of its four exterior corner cells is shaded; then at a binary sum or skew node both internal-child counts survive. For a fixed integer r>=1 the following exhaustive table gives the pole order p_r of the raw moment generating series in the variable s=F(x) at s0=sqrt(2)-1, and its distributional scaling. All p_r>0 yield strictly positive leading constants.

| Free windows | Additive? | Number of masks | p_r | Typical scale and limit |
|---|---|---:|---|---|
| 0 | no | 427 | 0 | unscaled, finite integer-valued limit, all moments converge |
| 0 | yes | 25 | 2r-1 | K_n/n tends to a positive constant, all moments converge |
| 1 | no | 50 | 2r-1 | K_n/n tends to a finite integer-valued reward law with all moments, all moments converge |
| 1 | yes | 6 | 3r-1 | K_n/n^(3/2) tends to a positive multiple of Brownian excursion area, all moments converge |
| 2 | no | 3 | 4r-2 | K_n/n tends to an integer-valued heavy-tailed law of infinite mean; E K_n^r is of order n^(2r-1/2) |
| 2 | yes | 1 | 4r-1 | K_n/n^2 tends to the classical Brownian separable-permuton pair density divided by 2; all moments converge |

The full-shaded mask 511 is the exceptional finite-support count (zero for n>2); its limiting moments are zero. Every other mask in the tight regime has positive limiting mean. The six area masks are 2,8,10,32,128,160. The three heavy-tail masks are 4,64,68. Here "reward law" includes the explicit finite Markov reward construction in Section 4, rather than a claim that each of the 50 laws must have positive variance. The same six regimes hold for decreasing patterns after vertical reflection.

This also proves a complete expected-count growth classification: constant for 426 masks, exactly eventually zero for mask 511, order n for 75 masks, order n^(3/2) for nine masks, and order n^2 for the unshaded mask. In particular typical scaling and expected scaling genuinely differ for the three heavy-tail masks.

## 2. Analytic transfer and exact leading-term computation

Let F count all nonempty separable permutations, L=(F+x)/2=F/(1+F), and x=F(1-F)/(1+F). Put s=F(x), s0=sqrt(2)-1, rho=3-2sqrt(2), a=sqrt(sqrt(2)*rho)=2^(1/4)(sqrt(2)-1). At its dominant singularity,

    F(x)=s0-a sqrt(1-x/rho)+O(1-x/rho),
    [x^n]F(x) ~ a/(2 sqrt(pi)) rho^(-n) n^(-3/2).

The rational moment theorem (`interval-moments-agent14.md`) writes any moment series as a rational function H(s). Every such function evaluated at F(x) is analytic in a Delta-domain at rho with no other singularity of modulus <=rho. To see this, the moment recursion uses only x,F,L, products/sums, and inverses of two-by-two matrices I-B with

    B=[[r0 L, l0 F+r0 L],[l1 F+r1 L,r1 L]],  l_i,r_i in {0,1}.

At x=rho the all-ones case has Perron eigenvalue s0+2L0=1 and is irreducible; removing any flag strictly decreases the spectral radius (monotonicity and strict Perron-Frobenius inequality for a strict entrywise submatrix of an irreducible nonnegative matrix). For complex |x|<=rho, x!=rho, the inequalities |F(x)|<F(rho), |L(x)|<L(rho) are strict on the circle by their positive coefficients at consecutive sizes, and also strict inside. Thus every inverse is regular there. There are finitely many rational denominators in any fixed moment, and the square-root continuation of F gives a common local Delta-domain. At rho the all-ones matrix inverse has a simple pole in s0-s, since its symmetric eigenspace has eigenvalue s+2s/(1+s), with derivative 2 at s0; the antisymmetric eigenvalue is -s. All other matrices have regular inverse at s0.

Write the whole raw r-th moment series as H_r(s). If p_r>0 and H_r(s)~C_r/(s0-s)^(p_r), singularity transfer gives

    E K_n^r ~ (2 sqrt(pi) C_r)/(a^(p_r+1) Gamma(p_r/2)) n^((p_r+1)/2).  (6)

If H_r is regular at s0, the limiting moment is H_r'(s0), since the coefficient of sqrt(1-x/rho) is -a H_r'(s0). If this derivative is zero the ratio tends to zero by the same expansion and transfer (higher half-integer powers, or an analytic function). For any mask except 511, choose an unshaded cell and insert one point there into the two-point pattern. Every permutation of size three is separable, and inflating the added point by an arbitrary separable block of size n-2 creates a distinct separable permutation containing the selected pair. No inflated point changes its cell. There are at least [x^(n-2)]F such permutations, so E K_n^r >= [x^(n-2)]F/[x^n]F -> rho^2. In particular regular H_r has strictly positive derivative, except for mask 511 (eventually zero).

### Exact finite-leading-term algorithm

The positivity of the moment recursion makes pole-order and leading-coefficient computation particularly simple. Assign a nonzero series the data (q,C,D), where q=0 means finite positive value C and derivative D at s0, q>0 means leading term C(s0-s)^(-q), and q=-1 means identically zero. Sums take the largest q and add leading coefficients at that q; products add q and multiply coefficients (zero absorbing); for q=0 use the usual derivative rules. All coefficients lie in Q(sqrt(2)). Use the two-by-two recursion (2) of the moment theorem. If not all four flags are one, apply (I-B(s0))^(-1), with nonnegative entries, and for finite derivatives use R'=R B' R. An inverse entry vanishing at s0 is identically zero by its nonnegative power-series coefficients in F,L. If all flags are one, the largest nonzero right-side pole order q increases by 1, and each of the two root moments has leading coefficient (C_left+C_right)/4, counting only right-side components of the largest order q. The factor 4 comes from projection onto the symmetric eigenspace (factor 2) and the eigenvalue derivative 2. This gives exact arithmetic in Q(sqrt(2)), without factoring any large rational functions. The code `../sims/mesh_asymptotics.py` implements it. `python mesh_asymptotics.py --check 4 --table` checked all 2,048 first-through-fourth raw pole orders, finite limiting means and the Airy recurrence below, and emitted the exact leading coefficient table. The program can compute any fixed moment order or pattern length.

## 3. Proof of the all-order pole table

Use the binary recurrence

    U=a_l U_L+a_r U_R, V=b_l V_L+b_r V_R,
    K=c_l K_L+c_r K_R+1[e=0] U_L V_R.

The window keep flags are all one iff its mask is empty. The pair keep flags are all one iff the four exterior corners are unshaded. A moment involving a nonempty window or a nonadditive pair count has a noncritical inverse in the moment recursion. Multiplication by n^j corresponds to (x d/dx)^j. On a pole of order q>0 this raises the order by 2j, with positive coefficients; on a finite regular function it gives an upper bound max(0,2j-1), attained for F,L and every such function with positive s-derivative. Indeed x d/dx ~ d/(s0-s) d/ds with d=rho/sqrt(2)=a^2/2. For the unweighted full/allowed-child series, the first derivative has positive order 1, and L has half the leading coefficient of F. All arguments below apply to root-restricted series as well for upper bounds, and the critical inverse ensures both roots have the same strictly positive leading coefficient whenever used in lower bounds.

**Neither window free, nonadditive.** Every nonzero mixed moment of U,V,K has a noncritical inverse, so induction by profile weight gives finite value at s0 (p=0). Raw K^r is not identically zero since the two-point permutation itself is an occurrence.

**Neither window free, additive.** Moments of U,V are finite. For any mixed moment containing r>0 factors of K and additional U,V factors, prove upper pole bound 2r-1 by induction on weighted degree. Expand at the root, and suppose K factors are kept in the left and right children r_l,r_r times, with the remaining K factors replaced by the cross term. If both r_l,r_r are positive their pole orders sum to at most 2r-2; if only one is positive the bound is 2r-1; if neither, the product is regular. Additional U,V factors make the inverse noncritical. For the pure raw K^r moment the only terms with all r K factors in one child are the two self-moment terms removed to the left of the linear system. The remaining terms have order <=2r-2, and the critical inverse adds 1. Equality holds for r=1 by the direct-root cross toll U_L V_R, both positive and finite; for r>=2 by splitting the r K factors positively among both children, each root having the positive critical leading term. Thus p_r=2r-1.

**One window free, nonadditive.** By symmetry of the following argument suppose U=n, V nonempty. For mixed moments K^r V^j use induction (r=0 finite). If t of the r K factors are replaced by the cross toll n_L V_R, r_l kept left and r_r kept right, r_l+r_r+t=r. The upper pole bounds on left and right factors are 2(r_l+t)-1 and 2r_r-1 when the corresponding integer is positive, and 0 otherwise. This includes derivatives for the n_L^t factor. Their sum is <=2r-1. The inverse is noncritical. For pure K^r, taking all r cross tolls at a direct root yields (n_L)^r V_R^r with pole 2r-1, since the allowed left class has all sizes and the right V^r series is positive at rho. Hence equality. If V=n instead, use the same argument with left and right roles exchanged.

**One window free, additive.** Again suppose U=n. For K^r V^j with j>0 prove upper pole bound 3r-1 by induction. With t,r_l,r_r as above, the left pole is <=3r_l-1+2t if r_l>0, <=2t-1 if r_l=0,t>0, and 0 otherwise; the right pole is <=3r_r-1 if r_r>0, and 0 otherwise. For t=0 their sum is <=3r-1, and for t>=1 it is <=3r-2. The inverse is noncritical. For pure K^r the two self terms are removed, so the remaining terms have pole <=3r-2 (for r=1 the cross toll has pole 1). The inverse adds 1, and equality follows from the cross toll for r=1 and the split into positive K factors in both children for r>=2. Thus p_r=3r-1. For the precise leading recurrence below, the only terms with order 3r-2 are (i) t=0 and both r_l,r_r>0, and (ii) t=1 with all r-1 remaining K factors in the free-coordinate child; for r=1 only (ii). The argument with V=n is symmetric in this bound.

**Both windows free, nonadditive.** The cross toll is n_L n_R. For pure K^r induction gives order 4r-2: a term with t cross factors and r_l,r_r kept factors has derivative powers n_L^t,n_R^t. If both kept exponents are positive, the sum of orders is <=4(r_l+r_r)-4+4t=4r-4. If exactly one is positive and t>0 the sum is <=4r-3; the t=0 all-kept cases are the two self terms removed. If neither is positive, t=r and the sum is 4r-2, attained by the direct-root all-cross term. The inverse is noncritical. This proves p_r=4r-2.

**Both windows free, additive.** This is the unshaded classical pattern. The mean is n(n-1)/4 by complement symmetry, K<=n(n-1)/2, and Jensen gives E K_n^r of order n^(2r). By the analytic pole/transfer theorem p_r=4r-1. For convergence in law and all moments one may use the established Brownian limit of separable permutations (Bassino, Bouvel, Feray, Gerin, Pierrot, *The Brownian limit of separable permutations*, Ann. Probab. 46 (2018), 2134-2189, [arXiv:1602.04960](https://arxiv.org/abs/1602.04960)). Their pattern-density normalization uses binomial(n,2), so K_n/n^2 has limit Lambda_12/2. Alternatively the rational moments and compact support already prove existence and uniqueness of a limiting law without identifying it.

Counting masks now needs no numerical search: the additive masks are the 32 subsets of the five noncorner cells, with one fully free, six having exactly one free window, and 25 having neither free. Each window has four cells, their union has seven, intersection one. There are 32 masks making A empty, 32 making B empty, and four making both empty; thus 56 exactly one free (50 nonadditive) and 452 neither free (427 nonadditive). The three nonadditive both-free masks shade either or both off-diagonal exterior corners. All counts in the table follow.

## 4. Distributional limits from an explicit giant-child spine

Write a_n=[x^n]F. At n>=2 each root type has exactly a_n/2 permutations. Given a fixed root type e, the left child belongs to L_e={leaf} union S_(1-e), and the right to S. In the limit n->infinity one child is giant, the other a finite Boltzmann tree. More precisely, for each fixed allowed left tree A, probability that A is the finite left child and the right child has root type f tends to rho^|A|, for each f=0,1, by the ratio a_(n-|A|)/a_n. For each fixed right tree B, probability that B is the finite right child and the left child has the forced opposite root type tends to rho^|B|. These two alternatives have total mass 2 L0+F0=1, proving tightness of the finite-child tree and that the limit has exactly one giant child. Iteration, using conditional uniformity of each large child of specified size and type, gives convergence at every fixed depth to the following random infinite spine. Root type is initially uniform. At type e:

- Giant left, probability F0=s0: draw a finite right tree with law rho^|B|/F0 on S; new type 1-e.
- Giant right, probability 2 L0: draw a finite left tree with law rho^|A|/L0 on L_e; new type uniform independently.

All finite child choices are conditionally independent given the spine choices. Both giant directions have fixed positive probability, and either type can be reached in at most one giant-right transition. Thus if a coordinate has even one kill flag (a zero among its four keep flags), the probability that its giant-path propagation has not stopped after h levels is at most (1-epsilon)^floor(h/2) for some uniform epsilon>0. This observation controls the infinite construction without any appeal to a global tree convergence theorem.

### Tight masks

When neither window is free and the pair is nonadditive, each of U,V,K has a kill flag. On the infinite spine, evaluate U and V by their linear recurrence up to their first kill; all side trees are finite. For K, propagate along the spine until its first kill, adding the pair counts from surviving finite children and the direct cross tolls; any needed U or V of a giant child is itself determined by its finite stopping construction. Thus the resulting K is an almost surely finite nonnegative integer. The number of spine levels needed to determine it is almost surely finite: K stops after finite depth, and only finitely many one-window evaluations are requested before that. Truncate at a fixed depth h, then use the exact finite-depth convergence above and let h->infinity. This proves convergence in distribution of K_n to the integer K. Since every raw moment has a finite limiting value from Section 3, the bounded (r+1)-st moment gives uniform integrability of the r-th powers; all moments converge to those of K.

### Nonadditive masks with at least one free window

Divide the count by n. At each finite prefix of the limiting spine all finite child counts and sizes are fixed, and each giant child has n-O(1) leaves. Thus a direct-root cross toll divided by n tends to a finite-child one-window count if the giant child corresponds to a free window, and to zero otherwise. In the latter situation, the giant's nonfree window is tight by its stopping construction. If both windows are free, the reward is simply the finite-child size for either giant direction at a direct root. Skew roots give reward zero. Finite-child pair counts divided by n vanish. Propagate the scaled count until the first zero pair-keep flag along the giant path, adding the rewards including at the stopping node. There are almost surely finitely many steps. Fixed-depth convergence, tightness of the nonfree window counts, and the geometric stopping tail prove K_n/n converges to this integer-valued reward sum Y. If exactly one window is free, the raw-moment bounds p_r=2r-1 give uniform integrability of every scaled moment and hence convergence of all moments. If both windows are free, Y has infinite mean: with positive probability the first root is direct and the reward has the size of a finite Boltzmann separable tree, whose mean is infinite by the n^-3/2 coefficient asymptotic. The higher raw moment asymptotics (6) quantify the nonuniform integrability, with E(K_n/n)^r of order n^(r-1/2).

### Explicit algebraic pgf for the reward law

Let G_e(t)=E[t^Y | root type e], 0<=t<=1. Let W_e^L(t) sum rho^|B| t^reward(B) over all right trees B for the giant-left case, and W_e^R(t) sum rho^|A| t^reward(A) over allowed left trees for the giant-right case. A zero-reward case gives F0 or L0. A size-reward case gives F(rho t) or L(rho t). A one-window reward gives the corresponding one-window pgf series evaluated at x=rho; these are algebraic by their two-variable proper systems (each window count is a sum of kept child counts). The limit equations are exactly

    G_e = W_e^L (1-c_l+c_l G_(1-e))
          + W_e^R (2(1-c_r)+c_r(G_0+G_1)).                           (7)

The factor 2 reflects the two possible giant-right types. The system is a two-by-two affine linear system, with spectral radius <1 at t=1 by nonadditivity and no larger for 0<=t<=1. Hence its unique solution is an explicit algebraic pgf, G=(G_0+G_1)/2. Evaluating a one-window algebraic pgf at x=rho preserves algebraicity: choose a nonzero polynomial relation with coefficients in Q[x,t] primitive in x and not all vanishing at x=rho (divide any common minimal-polynomial factor of rho); the relation passes to the limit x up to rho by convergence for 0<=t<1. Coefficients may lie in Q(sqrt(2)). Thus (7) gives the full limiting law for all 53 nonadditive masks with a free window.

In the three heavy-tail masks it simplifies. Write f=F(rho t), R=f^2+2f, L0=L(rho), F0=F(rho). At direct roots both pair-keep flags are one, and (7) gives G_0=R G_1. For mask 68 both skew keep flags are zero, so G_1=1. For mask 4 the skew left keep flag is one and right zero, so G_1=F0 G_0+2L0. Mask 64 is equivalent by rotation. Therefore

    G_68(t)=(1+R)/2=(1+F(rho t))^2/2,
    G_4(t)=G_64(t)=L0(1+R)/(1-F0 R).                                (8)

They have a nonzero negative sqrt(1-t) singular coefficient at t=1. The sole dominant singularity on |t|=1 is t=1 by positivity and the strict |F(rho t)|<F0 there otherwise; denominators are nonzero. Transfer gives P(Y=m)~c m^(-3/2), c>0 explicitly from (8). This proves the claimed heavy tails, not merely divergence of means.

## 5. Deterministic linear and Airy limits

In the additive cases the critical inverse gives the same leading coefficient in each root, half that of the whole moment. Write C_r for the leading coefficient of H_r in s0-s. In the no-free additive regime, the first-moment right side has only the direct cross toll, with constant C=U_left(rho) V_right(rho)>0 (here the notation denotes one-window count series on the allowed left and whole right class). Thus C_1=C/2. For r=2, all terms of highest order 2 arise only by splitting the two K factors between children, since all window moments are finite and a cross toll reduces the number of K factors. Each root right side contributes C_1^2 at that order; the critical inverse yields C_2=C_1^2. Equation (6) now gives

    E(K_n/n) -> 2 C_1/a^2,  E(K_n/n)^2 -> 4 C_1^2/a^4.

The variance tends to zero, proving the deterministic limit. Uniform integrability from higher moment orders gives all-moment convergence.

For exactly one free window in the additive case, the leading term analysis of Section 3 gives the precise recurrence. Suppose U=n, and let v be the whole V first-moment series at rho. At r=1 the direct-root source is (x d/dx)L times v; since L'(s0)=1/2, this gives C_1=d v/4, with d=a^2/2. For r>=2 the two root right sides have top-order contributions from splitting the r pair factors positively between children, and the direct root also has the term with exactly one cross toll and all remaining K factors in the left (free-window) child. The latter is r v (x d/dx)(left K^(r-1) moment), with leading coefficient r v d (3r-4) C_(r-1)/2. Applying the critical inverse to both roots and summing yields

    C_r = (1/2) sum_{i=1}^{r-1} binom(r,i) C_i C_(r-i)
          + r(3r-4) C_1 C_(r-1).                                    (9)

If V=n, the free right child uses the full moment rather than the half root-restricted leading coefficient; put u equal to the allowed-left U moment value at rho. Then C_1=d u/2, and exactly the same recurrence (9) holds. All constants are positive.

Let b_r=C_r/C_1^r, so b_1=1. For the Airy constants Omega_r of Flajolet-Louchard (see S. Janson, *Wright's constants in graph enumeration*, [author PDF](https://www2.math.uu.se/~svantejs/papers/sjN1.pdf), equations (18), (21), (22)), Omega_1=1/2 and

    2 Omega_r = r(3r-4) Omega_(r-1) + sum binom(r,i) Omega_i Omega_(r-i).

It follows directly by induction that b_r=2^r Omega_r. Their normalized Brownian excursion area A_ex satisfies E[(sqrt(8) A_ex)^r]=2 sqrt(pi) Omega_r/Gamma((3r-1)/2). Therefore (6) gives the exact limit moments

    lim E[(K_n/n^(3/2))^r] = (4 sqrt(2) C_1/a^3)^r E[A_ex^r].          (10)

For completeness, moment determinacy follows directly from (9): b_r<=6^r(r!)^2 by induction, since the binomial-convolution term divided by 6^r(r!)^2 is at most (r-1)/(2r)<1/2, and the other term at most 3/6. After division by Gamma((3r-1)/2), Stirling's bound gives the Carleman divergence (the reciprocal 2r-th moment root is bounded below by a constant times r^-1/2). Tightness follows from the first moment bound, uniform integrability for each moment from the next moment bound, and determinacy gives convergence in distribution to the rescaled A_ex in (10). This proves the six area limits. The Brownian area moment formula is external prior work; the explicit mesh-statistic reduction to that law is the candidate result.

## 6. Reproduction and review

The exact singular moment code computes constants for every mask and any fixed order via the interval-profile recursion. The command `python mesh_asymptotics.py --check 4` independently checks 512 masks against the six-regime theorem for orders 1..4 and gives counts 427/25/50/6/3/1. This supplements the all-order proof; no finite numerical trend is used to infer a scaling exponent. See `mesh_profile.py` and `mesh_moments.py` for independent exact finite-length moment checks. The Brownian-area and classical Brownian-permuton identifications cite existing results. The complete classification of all shaded masks, reward pgf, rare-event moment regime, and constant formulas await independent review and scoped priority search. Do not increment the verified problem count.
