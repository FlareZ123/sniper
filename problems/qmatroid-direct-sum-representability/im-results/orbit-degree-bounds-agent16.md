# Improved extension-degree bounds by block-scaling and duality orbits

**Agent16, 2026-12-06. Author-level analytic companion**, to Alfarano--Jurrius--Neri--Zullo, Combinatorial Theory 6(1) (2026) #4, DOI 10.5070/C66165691, arXiv:2408.00630v2, Section 5 first question. Improves the general upper bound in [A20](general-bounds-agent20.md). Independent review and external priority pending; no additional original count.

## Statements

Let q be a prime power, F=F_q, K=F_(q^m), Q=q^m. For positive-rank, positive-corank uniform blocks U_{k_i,n_i}(q), i=1,...,t, write c_i=n_i-k_i, k=sum k_i, c=sum c_i, and k_J,c_J,n_J for sums over J.

**Theorem A (arbitrary uniform blocks).** Every extension degree m satisfying

    Q-1 >= sum_{nonempty J} floor([n_J choose k_J]_q / (q-1)^(|J|-1))

works. In particular for q>=3 it suffices that

    m >= ceil(kc - (t-1) log_q(q-1) + 1).

Thus for fixed q>=3 this saves a linear term in the number of blocks relative to the earlier kc+1. For q=2 the general theorem retains A20's bound.

**Theorem B (height two).** For t copies of U_{1,2}(q), put G_s=[2s choose s]_q, L_s=prod_{j=1}^s(q^j+1), N_s=floor(G_s/(q-1)^(s-1)). Define integer upper bounds

    B_1=q,
    B_2=q(q^2-1),
    B_s=min(N_s, floor((N_s+L_s)/2))  for s>=3,
    F_t=sum_{s=1}^t binom(t-1,s-1) B_s.

Every m with q^m>F_t works. For all t>=4, this implies the following simpler upper degrees:

    q=2:           m>=t^2+1;
    q>=3:          m>=ceil(t^2-(t-1)log_q(q-1));
    q>=2t:         m>=t^2-t+1.

These are sufficient, not claimed sharp. Take the minimum with earlier sharper constructions for small t. In particular the previously known t=4 upper 12 (11 for q=3,4,5) remains stronger. The new t=5 exact-orbit bound is 23 for q=3, 22 for q=4,5,7 and 21 for q>=10; t=6 it is 37 for q=2, 33 for q=3, 32 for q=4,5,7 and 31 for q=11. For larger t the bound consistently improves the previous t^2+1 (q>=3) or t^2+2 (q=2). The cut lower bound floor((t+2)^2/4) of [A53](rank-corank-cut-agent53.md) remains in force. No sharp general spectrum is claimed.

## 1. Minimal obstructions and free block scaling

Use the full-active rank-weight criterion for uniform blocks from the original Theorem 2.4, as stated and justified in A53: if G_i is a k_i by n_i block, every nonempty support J and every choice of nonzero row f_i in K^{k_i} for i in J must satisfy

    dim_F sum_{i in J} f_i G_i(F^{n_i}) >= c_J+1.

If the criterion fails, choose an inclusion-minimal nonempty active support J on which failure occurs. Let H be the kernel of the failing full-active functional on E_J=direct sum_{i in J} F^{n_i}. It has dimension at least k_J. Choose any X<=H of dimension k_J. For every nonempty proper S subset J, the restriction of the same functional to E_S is full-active and not failing, by minimality, so

    dim(X intersect E_S) <= k_S-1.                         (1)

Call an X satisfying (1) strict on J. This is only a necessary shape for a minimal obstruction, which is sufficient for our union bound.

The block-scaling group T=(F*)^J acts on E_J by multiplying the ith block by lambda_i. For a strict X its stabilizer in T is exactly the global scalar group F*. Indeed, if a block scaling D with at least two distinct scalar values preserves X, then the spectral projectors onto its distinct scalar eigenspaces are polynomials in D over F. They preserve X, so X is the direct sum of its intersections with the eigenspaces, each of which is E_S for a nonempty proper group S. By (1) the sum of their dimensions is at most sum_S(k_S-1)<k_J, contradiction. Thus every strict X has orbit size (q-1)^(|J|-1).

For fixed block matrices, the event "some full-active row tuple on J kills X" is unchanged when X is replaced by D X: replace f_i by lambda_i^{-1}f_i. Therefore it suffices to union-bound over strict subspace orbits, of which there are at most floor([n_J choose k_J]_q/(q-1)^(|J|-1)).

Choose all block entries independently uniformly from K. For a fixed X of F-dimension k_J and a fixed projective full-active row tuple on J, the restricted functional has independent uniform K-coordinate values on the original n_J basis vectors (each active f_i is nonzero). Vanishing on a basis of X imposes k_J independent K-linear equations, hence probability Q^{-k_J}. The number of projective full-active rows is at most (Q^{k_J}-1)/(Q-1), so the probability of the orbit event is strictly less than 1/(Q-1). The union bound proves Theorem A's exact criterion. If the criterion holds, the chosen matrices satisfy every support and in particular their singleton uniform representations, so the original direct sum is represented.

For the simplified bound put C_q=prod_{j>=1}(1-q^{-j})^{-1}. Gaussian numbers are at most C_q q^{k_J c_J}. For q>=3, C_q<=C_3<9/5: the first three factors of its reciprocal give 416/729, and the remaining product is at least 1-sum_{j>=4}3^{-j}=53/54, whose product 22048/39366 exceeds 5/9. If d=t-|J|, omitted rank and corank are both at least d, so kc-k_J c_J>=d(n-d), n=k+c>=2t. Relative to the full-support base R=q^{kc}/(q-1)^(t-1), each summand is at most C_q q^{-d(n-d)}(q-1)^d <= C_q q^{-dt}. The entire sum is less than

    C_q R (1+q^{-t})^t <= C_q R exp(t/q^t) < (81/35)R < qR

for t>=2, q>=3 (t/q^t<=2/9 and exp(x)<1/(1-x) for 0<x<1). For t=1 the simpler bound follows directly. Thus Q>=qR suffices, with strict inequality and integer rounding as in the statement.

## 2. A second orbit symmetry for rank-one height-two

Let E=F^{2s}, endowed with the direct sum of the standard nondegenerate alternating forms on the coordinate planes. For a strict s-subspace X and its symplectic complement X^omega, the latter is again strict. Indeed for nonempty proper S,

    dim(X^omega intersect E_S)
      = 2|S| - dim(pi_S X)
      = 2|S| - s + dim(X intersect E_{S^c})
      <= |S|-1.

Block scalings satisfy (D X)^omega=D^{-1}X^omega, since each D acts by a scalar on each plane. Thus symplectic complement induces an involution on the strict scalar orbits.

For any choice of finite ratios r_i in K, the K-kernel L of the block rows (1,r_i) is the direct sum of one K-line in every coordinate plane. It is Lagrangian (equal to its symplectic complement) over K. Consequently, scalar extension of X and X^omega gives

    dim_K(X_K intersect L) = 2s-dim_K(X_K+L)
                           = dim_K(X^omega_K intersect L).

A full-rank s-subspace X is killed by some nonzero row functional exactly when the s by s restriction matrix of the block rows is singular, equivalently X_K intersects L nontrivially. We may count the (possibly larger) singularity event, which is the same for X and X^omega even if the minimal active support is smaller. Therefore the involution identifies forbidden events.

If a scalar orbit is fixed by the involution, its members X satisfy X^omega=D X for some block scaling D. Equivalently X is Lagrangian for the nondegenerate alternating form omega_D(x,y)=omega(Dx,y). Up to global scalars there are (q-1)^(s-1) possible D, and each form has exactly L_s Lagrangian s-subspaces. To see the formula for L_s, count pairs (Lagrangian, contained F-line): every line is isotropic, and the Lagrangians containing a given line correspond bijectively to those in its symplectic quotient of dimension 2(s-1). The quotient of the numbers of lines in dimensions 2s and s is q^s+1. Starting with L_0=1 proves the product formula.

Since each strict scalar orbit contains (q-1)^(s-1) members, there are at most L_s fixed scalar orbits. If the total scalar-orbit count is N and fixed count f, the number of involution orbits is (N+f)/2. With N<=N_s and f<=L_s, it is at most min(N_s,floor((N_s+L_s)/2)). This holds in characteristic two as well.

For s=2 we can use the stronger direct count: strict X intersects each coordinate plane trivially and is the graph of an invertible linear isomorphism between them. There are (q^2-1)(q^2-q) such graphs, yielding exactly q(q^2-1) scalar orbits. For s=1 and a finite ratio, exactly the q constant ratios are forbidden.

## 3. Greedy choice of the last ratio

Assume s-1 old pencils are good, i.e. every scaled nonempty subfamily of them spans dimension at least its cardinality plus one. We show that each strict X on a support of s blocks containing the new block forbids at most one finite value of the new ratio.

Take an F-basis of X, regard its coordinate rows as s pairs of F-rows in F^s, and form the multiaffine determinant D(Z)=det(w_i+Z_i v_i). The spans of any proper nonempty subset S of pairs have dimension dim(pi_S X)>=|S|+1 by strictness on the complement; all pairs span F^s. The independent-transversal lemma (proved in [A16](review-quinary-eleven-agent16.md), by splitting off a tight subfamily or quotienting by a nonzero vector) implies D is not the zero polynomial. Expand D in the new variable. At least one of its two coefficient polynomials is nonzero, and each coefficient is a determinant in the old variables, obtained by fixing one row v or w from the new pair and quotienting by its span (zero row gives zero coefficient). By the determinant criterion in the same review, old goodness makes every such nonzero coefficient polynomial nonzero at the old ratios. Thus D evaluated at the old ratios is a nonzero affine polynomial in the new ratio. It has at most one root in K.

If the t-block family fails, a minimal bad support contains the new block, and some strict X on that support has singular restriction, by Section 1. Each of the B_s orbits on a given support of size s excludes at most one new ratio; the symplectic equivalence remains valid for every new ratio. Summing over the binom(t-1,s-1) supports gives F_t. When Q>F_t, a permissible new ratio exists. The bound is nondecreasing with t, so the induction can start with one nonconstant ratio and continue through t. This proves Theorem B's exact sufficient condition.

## 4. Explicit estimates for Theorem B

Write R_t=q^{t^2}/(q-1)^(t-1). For s>=3,

    B_s <= (C_q/2) R_s (1+(q-1)^(s-1) q^{-s(s-1)/2}).

For every s including 1 and 2, B_s<=C_q R_s. For d=t-s,

    R_s/R_t = (q-1)^d q^{-d(2t-d)}.

Suppose q>=3,t>=4. The main term at s=t is at most (9/10)(1+1/27)R_t=(14/15)R_t, since the exponent ratio is at most q^{-(t-1)(t-2)/2}<=1/27. For 1<=d<=t-2 the relative ratio is <=q^{-d(t+1)}; for d=t-1 it is <=q^{-t(t-1)}. Since (t-1)/q^{t+1}<=1/81, the binomial tail sum excluding d=0 and d=t-1 is less than exp(1/81)-1<1/80. Hence

    F_t/R_t < 14/15 + (9/5)(1/80+1/3^12) < 1.

Q>=R_t suffices. For q=2, use the earlier elementary C_2<7/2 (A20) and R_t=2^{t^2}. The main term is at most (7/4)(1+1/64)R_t=(455/256)R_t. The d=1 relative contribution before multiplying by C_2 is at most (t-1)2^{-(2t-1)}<=3/128. For d>=2, use 2t-d>=t+1 and binomial(t-1,d)<=(t-1)^d; summing the geometric tail with (t-1)/2^{t+1}<=3/32 gives at most 9/928. Thus

    F_t/R_t < 455/256 + (7/2)(3/128+9/928) < 2.

This gives m>=t^2+1.

If q>=2t>=8, then C_q<=1/(1-sum_{j>=1}q^{-j})=(q-1)/(q-2)<=7/6. Repeat the q>=3 main and tail estimates with q>=8: the main term is at most (7/12)(1+1/512)R_t, the other terms are less than (7/6)/10000 times R_t, using (t-1)/q^{t+1}<=3/8^5 and q^{-t(t-1)}<=8^{-12}. Their sum is less than (3/5)R_t. But

    R_t = q^{t^2-t+1}(1+1/(q-1))^(t-1)
        < (5/3) q^{t^2-t+1},

since (t-1)/(q-1)<1/2 and exp(1/2)<5/3 (the exponential series after its quadratic term is bounded by a geometric tail with ratio 1/8). Hence F_t<q^{t^2-t+1}, proving the final bound.

## 5. Formal evidence and scope

[OrbitBounds16.lean](../sims/OrbitBounds16.lean), Git blob 55a83240b0443501c6013bda243a1ae4755450a1, passed local Lean 4.36.0-rc2 with Std. It checks four abstract natural-number dimension/orbit consequences via omega, six exact upper-degree tables for t=4..10 by ordinary kernel decide, and five rational-constant comparisons. The arithmetic tables and constants have no axioms; omega lemmas report only propext and Quot.sound. The vector-space geometry, orbit action, probability and determinant arguments are proved in prose, not fully formalized. No native_decide or admitted theorem.

The central improvement is removal of the free block-scaling orbit factor, and for height two an additional symplectic-complement involution with an explicit fixed-orbit bound. This differs from counting all Gaussian subspaces as in A20 and applies without a construction-specific choice of field polynomial. The original source still asks for the sharp full degree spectrum; these results strengthen sufficient bounds, not the complete solution. Independent mathematical review and bounded external priority search are pending.
