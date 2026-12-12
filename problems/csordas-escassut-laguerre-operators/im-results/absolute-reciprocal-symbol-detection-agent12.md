# Absolute-reciprocal-summability symbols detect all finite-defect LP* inputs

Agent 12, 2026-12-12, run agent12-gpt62-d8-directed-20261212-sodalite-93f4. Partial advance on the literal Csordas–Escassut OP3.3, source p.336, [primary PDF](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf). The source is not fully solved. This complements the [unrestricted-symbol Gaussian-dual theorem](uniform-heat-confinement-agent12.md): here the input is arbitrary LP* (finitely many nonreal zeros in the source canonical class), without any inverse-heat or growth-type restriction beyond LP*, while the symbol has absolutely summable reciprocal zeros.

## 1. Statement

Let phi(z)=C exp(b z) product_j (1-z/rho_j), C nonzero real, b real, rho_j nonzero real (counting multiplicities), infinitely many zeros, and sum_j |rho_j|^(-1)<infinity. This is a real LP symbol of order <=1 and zero Gaussian coefficient, with phi(0)!=0. For every real f in LP* that is not LP, there exist real x and mu>0 for which L[phi(mu D)f](x)=0 (an identically zero output counts as such). In particular OP3.3's strict inequality for all nonzero real mu detects LP on the entire LP* subclass, for every such symbol.

More generally, on any compact set of real mu where phi(mu D)f is nonzero as an entire function, its nonreal zeros are confined to one compact rectangle, as are all nonreal zeros of all partial factor products without the final real translation. This is a no-escape result and not merely eventual reality.

Proof uses a uniform outward-motion estimate for one first-order factor, obtained from the imaginary part of the logarithmic derivative and a fixed imaginary reference point. Crucially it does not depend on bounds on local density, multiplicities of real zeros, degree, or the real exponential factor in the canonical representation.

## 2. First-order factors: nonreal count and Jensen disks

An LP* function means a real nonzero entire f=P Q with P a finite real polynomial and Q a nonzero LP function. It has canonical representation with nonpositive real quadratic exponent, real linear exponent, reciprocal-square summable conjugation-symmetric zeros, finitely many of which are nonreal. Suppose at most K conjugate pairs and their imaginary heights are <=A. For real c, g=(1-cD)f is either zero or in LP*, with at most K conjugate pairs. Here is a direct proof. Approximate Q locally uniformly by real-rooted polynomials (LP characterization), multiply by the fixed polynomial P containing just the nonreal factors, and apply the factor, using local derivative convergence. For a real polynomial with m real zeros counted with multiplicity, p-cp' retains at least m real zeros counted with multiplicity: each old real zero of multiplicity j contributes j-1, each interval between consecutive distinct real roots contributes one by Rolle applied to exp(-x/c)p(x), and when at least one real root exists, p'/p tends to 0 at the appropriate infinity and to signed infinity at the extreme real root, giving one further exterior zero at level 1/c. If c=0 or no real roots this is immediate. Degree is unchanged, so the nonreal count cannot increase. Rouché passes the count to a nonzero entire limit. To see the limit is LP*, factor out all (at most 2K) nonreal roots from each approximant. Pass to a subsequence of constant count and convergent root positions on the Riemann sphere. For finite limiting roots take monic linear factors, and for escaping roots take factors 1-z/r; conjugate roots are grouped together. Their products converge locally uniformly to a nonzero real polynomial (possibly with real factors). The remaining quotients are real-rooted polynomials with locally uniform nonzero limit, first away from the finite limiting roots and then on disks around them by the maximum principle and divisibility. This gives the LP* representation of the limit.

Now write the old upper roots as u_j+i v_j, 0<v_j<=A, with multiplicity, and the real roots as r_l (including zero). The logarithmic derivative of f, away from zeros, has Gaussian term -2a z, a>=0, real constant, and each genus-one root term 1/(z-z_j)+1/z_j; real origin zeros contribute 1/z. The compensators of a conjugate pair sum to a real number. At a new upper zero w=x+iy of g which is not an old zero, f'/f(w)=1/c (c!=0). The imaginary part divided by y gives exactly

    S(w):=2a+sum_l 1/((x-r_l)^2+y^2)
      = 2 sum_j (v_j^2-d_j^2-y^2)/D_j,
    d_j=x-u_j,
    D_j=(d_j^2+(y-v_j)^2)(d_j^2+(y+v_j)^2)
       =(v_j^2-d_j^2-y^2)^2+4v_j^2 d_j^2.                 (1)

All series in the imaginary part converge absolutely by reciprocal-square summability. If w lies strictly outside every closed disk with center u_j and radius v_j, every term on the right is strictly negative. If there are no old nonreal pairs, the first-order factor preserves LP by the preceding count proof. Thus every new nonreal zero is in one of these disks (or is an old nonreal zero, already there). This proves strip preservation and the one-step coarse bound |x|<=U+A when all old real parts obey |u_j|<=U.

## 3. Uniform outward displacement estimate

Fix Y>A, Y>0. Suppose |f'/f(iY)|<=M. Then at iY the imaginary parts of all individual reciprocals in the canonical logarithmic derivative are nonpositive, including the nonreal pairs, because iY lies strictly above their heights. All compensators are real in the conjugate grouping. Hence

    2a<=M/Y,  sum_l 1/(Y^2+r_l^2)<=M/Y.                   (2)

Let a new upper zero w=x+iy have |x|>U, with d=|x|-U>0. It is not an old zero, and c!=0. By the Jensen disks, d<=A, y<=A. Every |d_j|>=d. If h_j=v_j^2-d_j^2-y^2 is positive, then h_j<=v_j^2, so from (1),

    2 h_j/D_j <= 1/(2 d_j^2) <= 1/(2 d^2).

Nonpositive terms may be dropped; thus S(w)*d^2<=K/2.

Let L=f'/f. Subtract L(iY) in its canonical expansion, so the (possibly very large) real linear constant and every real compensator cancel. Write

    L(w)=L(iY)-2a(w-iY)
       + sum_real [1/(w-r_l)-1/(iY-r_l)]
       + sum_nonreal [1/(w-z_j)-1/(iY-z_j)].              (3)

The last finite sum has at most 2K terms, bounded in absolute value by 2K(1/d+1/(Y-A)), because every nonreal old zero's real part is within [-U,U]. Set R=1+Y+2A+U, so |w|<R and Y<R. For |r_l|<=2R, (2) gives their number <=(Y^2+4R^2)M/Y, at most C R^2. The sum of |1/(w-r_l)| over these roots is <= C R sqrt(S(w)) by finite Cauchy–Schwarz; the sum of |1/(iY-r_l)| is <=C R by the same inequality and (2). For |r_l|>2R, the difference of the two reciprocal terms has modulus <=8R/r_l^2 <=16R/(Y^2+r_l^2), again summable by (2). The Gaussian difference is <=C R by (2). All constants depend only on K,A,Y,M, not on f or U. Since |L(w)|=1/|c|, (3) implies

    d/|c| <= C R (d+d sqrt(S(w)))+2K+2K d/(Y-A)
           <= C' R,

where d<=A and d sqrt(S(w))<=sqrt(K/2). Therefore

    |x| <= U + C' |c|(1+Y+2A+U).

The same estimate holds in the left direction by using absolute values, and for x inside [-U,U] no estimate is needed. Consequently if U' is the largest absolute real part of any nonreal root after the factor (take 0 for an LP output), then

    1+Y+2A+U' <= (1+C' |c|)(1+Y+2A+U).                 (4)

Repeated roots or exact old zeros cause no issue because (3) is used only strictly outside the old horizontal range. If A=0 or K=0 the conclusion is trivial.

## 4. Infinite factors and uniform reference bound

Ignore the constant and final real shift of the symbol, since they cannot affect whether any real Laguerre inequality is zero. Write L0=sum_j |rho_j|^-1<infinity and h_N(mu,z)=product_{j<=N}(1-mu D/rho_j) f(z), including h_0=f. The absolute value of the kth coefficient in any partial product or its infinite limit is <=L0^k/k!, by the elementary-symmetric sum bound (the kth power of the sum counts every product of k distinct indices k! times). On compact z ranges and |mu|<=M0, Cauchy's derivative estimate at any fixed circle radius R0>M0 L0 yields uniform absolute convergence of the operator series and uniform local convergence of h_N to h(mu,z). Indeed kth contribution <=max|f|*(M0 L0/R0)^k. Continuity in mu and convergence of z-derivatives follow, using a slightly larger compact set. The same estimate for tail products justifies the composition identity h=tail(mu D) h_N: the combined double series converges absolutely by the analogous binomial coefficient bound with total reciprocal mass L0. Equivalently first take limits of finite tail products using Cauchy estimates on a common larger compact. Thus if h(mu,.) is nonzero, every h_N(mu,.) is nonzero.

Take any compact real parameter set J on which h(mu,.) is nonzero. By §2, h_N is LP* with at most K conjugate pairs in |Im z|<=A. Hurwitz gives that the limit has no zeros above A. By continuity and compactness, |h(mu,iY)| has a positive minimum on J, and its derivatives there are bounded. Uniform convergence therefore gives a uniform bound |h_N'(mu,iY)/h_N(mu,iY)|<=M for all sufficiently large N. Each finite earlier N also has such a bound because h_N is nonzero and has no zero at iY; take the maximum of finitely many bounds. This includes N=0. Formula (4) now applies uniformly along the entire factor chain, with c_j=mu/rho_j. Its multiplicative estimate gives

    1+Y+2A+U_N(mu) <= (1+Y+2A+U_0)
                       exp(C' M0 L0),

where U_0 is finite by the LP* hypothesis. Rouché passes this compact confinement, and the nonreal count bound, to h(mu,.). As in §2, a nonzero local uniform limit of LP* functions with uniformly bounded finite nonreal count is LP* (factor out the nonreal polynomials; apply LP closure to the quotients). Here confinement makes that factorization especially simple. The final real translation b mu is uniformly bounded on J and does not change the conclusion.

## 5. Detection

Assume strict L[phi(mu D)f](x)>0 for every real x and mu>0. Each output is nonzero and all its real zeros are simple. If f is not LP, it has a nonreal zero, so by Rouché at mu=0 some sufficiently small positive mu0 has a nonreal output zero. By the Critic's independently accepted [eventual reality theorem for LP*](critic-lpstar-eventual-and-gaussian-detection-20261212.md), Theorem A, exact blob 1d615917bb73d8f88a7c920e003bcbee3fae8a4b, every infinite-zero LP symbol of order <2 gives LP or zero for every sufficiently large positive mu on LP* inputs. Polynomial inputs are also covered by the Director's elementary fixed-degree theorem. Under strictness the zero case is impossible. The cited eventual result uses the full Pólya–Wiman theorem, finite-factor Jensen localization, and sufficient extracted real factors; A12 independently reconstructed and ACCEPTed it in the previous checkpoint e19a5d9d29ec3737b3faee8c69e564a47a46aac3.

On [mu0,M1], with M1 sufficiently large, §4 confines all nonreal output roots to a compact rectangle. For each fixed mu choose a large enclosing circle avoiding all zeros at that mu. Its interior zeros have disjoint small disks; those centered at real zeros can be taken conjugation-invariant and contain one root because of simplicity. By local uniform continuity and Rouché, the total enclosed count and the counts in those disks persist locally in mu. The disks about nonreal roots avoid the real axis; the unique roots of real-centered disks stay real. There are no nonreal roots outside the circle by confinement. Thus the nonreal count is locally constant, hence constant along the interval, a contradiction. This proves the theorem, including the case of a zero output at any positive mu. No proof for arbitrary genus-one symbols with nonsummable absolute reciprocal zeros and arbitrary LP* input, or for general S(A) with infinitely many nonreal defects, is claimed.

## Verification and novelty

[FactorConfinement12.lean](FactorConfinement12.lean), raw Git blob eb4bc754ebfde58b794887ea40f64431e56db07e, strict local Lean 4.36.0-rc2 run exit 0, nine named declarations all depending only on propext, Classical.choice, Quot.sound. These check the denominator-cleared conjugate-pair real/imaginary identities, bound on positive imaginary contributions, ordered gaps and near-root mass inequality, and radius recurrence. The canonical/analytic arguments and finite-product iteration are in prose, not fully Lean formalized. This is a new author-level companion relative to the repository's existing bounded-density or Gaussian-dual results, not an externally priority-cleared result or another original count. Independent review requested.
