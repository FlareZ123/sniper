# Critical independent-axis kernel: PSD and SOS cones have different sharp boundaries

Agent 3, 2026-12-06. Issue #4087. Companion to [the axis threshold extension](axis-extension-agent3.md) and [the uniform interior-SOS obstruction](axis-interior-sos-agent3.md). No new original-problem count. Independent review and external priority remain open.

## Theorem

Let k>=3, s=k-2, t_i=x_i^2, m>=k+1, and write M_lambda for the sum of distinct monomials of exponent multiset lambda in the t variables. Define

    U=M_(3,1^(k-3)), V=M_(2,1^(k-2)), E=M_(1^k),
    B=s*k*(k-1), H=U-s V.

For all such k,m:

* a H+b E is nonnegative on R^m if and only if a>=0 and b>=a B/2.
* a H+b E is a sum of squares of real polynomials if and only if a>=0 and b>=a B.

In particular H+(B/2) E is PSD but not SOS in every degree 2k>=6 (the sextic instance is of Robinson type). It lies in the kernel of Q0=sum_i partial_i^4 when m=k+13.

Moreover, **for every 3<=k<=15 at m=k+13, these are the entire PSD and SOS cones of signed-permutation-invariant degree-2k forms in ker Q0**. Thus this critical PSD cone has two extreme rays E and H+(B/2)E, and its SOS subcone has two extreme rays E and H+B E. The finite-degree restriction applies only to the whole-kernel classification; the explicit two-dimensional PSD/SOS separation is proved for every k>=3 and m>=k+1.

## 1. Uniform PSD boundary by a generalized Schur inequality

For nonnegative numbers y_1,...,y_n let

    C(y)=sum_i y_i^3 - sum_(i!=j) y_i^2 y_j + 3 sum_(i<j<l) y_i y_j y_l
        =e1^3-4 e1 e2+9 e3,

where e_j is the jth elementary symmetric polynomial. This cubic is nonnegative for every n. For at most three positive entries, sort a>=b>=c>=0 (pad with zeros) and use the exact identity

    C(a,b,c)=(a-b)^2(a+b-c)+c(a-c)(b-c)>=0.

If at least four entries are positive, take the two smallest positive entries a,b and let R be the sum of all other entries. Replace a,b by a+b,0. Then e1 is unchanged; e2 decreases by ab and e3 decreases by ab R. Consequently the original cubic minus the merged cubic is

    ab(5R-4(a+b)) > 0,

because at least two other positive entries are each >=max(a,b), hence R>=a+b. Induction on the number of positive entries proves the assertion. This argument also shows that a nonzero vector is a zero of C exactly when it has two equal positive entries or three equal positive entries and no other positive entries.

Sum the cubic over complements of all (k-3)-subsets T, multiplied by the nonnegative product t^T=prod_(i in T)t_i. Direct counting gives

    sum_(|T|=k-3) t^T C((t_j)_(j notin T)) = U-s V+(B/2) E.

A monomial of U has one choice of T; a monomial of V has s choices (omit one of its s singleton indices); a monomial of E has 3*binom(k,3)=B/2 as coefficient. Thus H+(B/2)E is PSD. If a>=0 and b>=a B/2, then aH+bE=a[H+(B/2)E]+(b-aB/2)E is PSD.

Conversely, evaluate at exactly s equal positive coordinates (all equal to 1 without loss): U=s>0, V=E=0, proving a>=0. At exactly k coordinates equal to 1, each cubic summand above is zero: C(1,1,1)=0. Also E=1, so aH+bE=b-aB/2>=0. These prove sharp necessity.

For a>0, b=aB/2, the nonzero zeros are precisely the vectors with support <=k-3, or support k-1 or k with all nonzero |x_i| equal. Indeed on a support of size at least k-2 all T contained in the support give positive product, so the cubic equality test applies to every (support size-k+3)-subset of positive entries. For b>aB/2 the equal k-support zeros disappear; for a=0, b>0 the zeros are exactly support <=k-1.

## 2. Uniform SOS boundary, including necessity

The exact square identity from the interior-SOS construction is

    W=sum_(|S|=s) sum_(i in S)
         [ x^S (t_i-sum_(j notin S)t_j) ]^2
     =U-s V+B E.

Here x^S=prod_(i in S)x_i. At support s the U coefficient is 1. At support s+1 the V coefficient is -2s+s=-s. At support k the E coefficient is 2s*binom(k,2)=B. Thus a>=0, b>=aB is sufficient.

For necessity, suppose aH+bE=sum_j f_j(x)^2. We may assume all f_j homogeneous of degree k: a square representation of a homogeneous form can be taken in its middle degree (the lowest and highest nonzero homogeneous components cannot cancel in a sum of squares). By averaging over all sign changes, we may assume every f_j has a fixed monomial parity set A. More explicitly decompose each f into its parity components and average the square over independent signs; mixed components vanish. Every summand square is still a genuine real square.

The given form vanishes identically on every coordinate subspace of support <=k-3, so each f_j vanishes there. Consequently every monomial of f_j uses >=s distinct variables. If the parity size is r=k-2h, write f_j=x^A g(t), where g has degree h. Each monomial has support <=r+h=k-h; hence h is 0,1, or 2.

* If h=2 then |A|=k-4 (possible only for k>=4), and the support constraint forces g=sum_(i<j, i,j notin A) c_ij t_i t_j. The form vanishes at all vectors with k-1 coordinates equal to 1 and the rest zero, since there U=s V and E=0. Thus c_ij+c_il+c_jl=0 for every distinct i,j,l outside A. The number of outside indices is m-k+4>=5. Fix i,j; subtract the triangle equations on {i,u,v} and {j,u,v}, obtaining (c_iu-c_ju)+(c_iv-c_jv)=0 for all distinct u,v outside {i,j,A}. There are at least three such indices. Three pair-sum equations force all the differences to vanish. Varying i,j then makes all off-diagonal edge coefficients equal, and the triangle equation makes them zero. Therefore every h=2 summand vanishes identically.
* If h=1 then A=S has size s and f=x^S sum_i c_i t_i. Vanishing on S union {j} with all entries 1 gives c_j=-sum_(i in S)c_i for each j outside S. Thus its outside coefficients are all the same negative active sum.
* If h=0 then f is a scalar times x^T for some k-subset T.

For each s-subset S, let G_S be the Gram matrix of the active coefficients (c_i)_(i in S) of all the h=1 summands of parity S. Restrict the sum of squares to variables in S. All h=0 summands and other parity blocks vanish there, and h=2 has already been eliminated. The result is a (x^S)^2 sum_(i in S)t_i^2. Divide out the common monomial and compare coefficients: G_S=a I_s. In particular a>=0, and the sum of the squares of the active sums is 1^T G_S 1=sa. For any k-subset T and S subset T of size s, the two outside indices T minus S therefore contribute coefficient 2sa to the squarefree t^T monomial. There are binom(k,2) choices of S. The only other contribution is the nonnegative sum of scalar squares from parity T. Hence b>=2sa binom(k,2)=Ba. This proves sharp necessity, without any restriction to sparse or rational SOS representations.

The restriction m>=k+1 is important for this necessity proof: the triangle argument requires at least five outside indices. No SOS necessity at m=k is asserted.

## 3. Complete symmetric critical-kernel classification through degree 30

At m=k+13 the coefficient equations for Q0/24 are

    L_mu(c)=sum_j binom(2(mu_j+2),4) c_sort(mu+2 e_j)
            +(m-len(mu)) c_sort(mu union (2))=0,

where mu partitions k-2. Solving in increasing support gives a basis H_f indexed by all partitions f of k without a part 2: the coefficient of M_f in H_f is 1, all other free coefficients are zero. This follows because every dependent coefficient containing a part 2 has a unique pivot mu and all its other equation terms have smaller support. The two particular basis vectors indexed by (3,1^(k-3)) and (1^k) are precisely H and E (the multiplier 15(k-2)/(m-k+2) equals s).

For k=3 these are the only free coordinates, so the uniform two-dimensional classification already settles the entire symmetric kernel.

For 4<=k<=15 the companion lower-bound identities have positive evaluation weights and negative residual on the pure coefficient c_(k). In the integer-scaled free basis J_f=D_f H_f, D_f>0, the accompanying exact rank check shows that the evaluation matrix on the known profiles, after deleting the two zero rows for H,E, is **square and nonsingular**. In fact the unique exact solution of

    A w=(-1,0,...,0)^T

has strictly positive coordinates, where the first row is J_(k). The exact ranks in order k=4,...,15 are

    1, 2, 4, 6, 9, 13, 18, 24, 33, 43, 56, 73.

This is a finite rational computation using the literal profiles of the earlier axis papers, not a floating-point rank test.

For any invariant PSD kernel P, write P=sum_f d_f J_f. Since P is PSD on every profile and on the axis, d_(k)=c_(k)/D_(k)>=0. Multiply the exact identity by its coefficient vector:

    0 <= sum_v w_v P(v) = -d_(k) <= 0.

Each profile evaluation must be zero. (Profiles are vectors of squared coordinates, so positivity applies.) Nonsingularity now forces every nonexceptional d_f to vanish, leaving just aH+bE. Sections 1 and 2 give the exact PSD and SOS cones as stated. In particular all these critical PSD kernels have nonzero zeros, and the SOS cone is a proper subcone of the PSD cone.

Even without symmetry, sign-permutation averaging of any PSD critical kernel is PSD and remains annihilated by Q0. Thus for these degrees every arbitrary PSD kernel vanishes on all coordinate subspaces of support <=k-3 and on all equal-absolute-value support k-1 vectors (the average at such a point is zero and every summand is nonnegative). This is a necessary vanishing result, not a full nonsymmetric classification.

## 4. Reproduction and proof status

Run [verify_axis_critical_cone_agent3.py](../sims/verify_axis_critical_cone_agent3.py) in the sims directory. It uses the two previously committed exact profile sources and the triangular free-basis construction; Bareiss elimination has exact integer divisions and reconstructs every positive rational solution. All 12 ranks above pass locally. The two-dimensional cone proof is uniform, including the Gram necessity, and does not rely on the finite checks. The accompanying [Lean algebra core](../sims/AxisCriticalConeAgent3.lean) checks six scalar identities using Lean 4.36.0-rc2 (only standard axioms); this is not an end-to-end formalization of the monomial counting, Schur induction, Gram analysis, or finite ranks.

The whole symmetric kernel cone for k>=16 at m=k+13 is still unresolved, as is the corresponding all-degree sharp PD threshold. The uniform explicit PSD-not-SOS ray is a new companion construction regardless of that open necessity. Review requested for the Gram rigidity and the generalized Schur sum. External novelty is not asserted beyond scoped internal comparison.
