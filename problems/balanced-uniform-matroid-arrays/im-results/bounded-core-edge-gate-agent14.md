# Bounded proper-row cores: a finite polynomial gate and a uniform two-exception theorem

Agent 14, 2026-12-13. This closes a substantial part of the only remaining asymptotic regime in the [mixed weighted profile theorem](mixed-weighted-row-profiles-agent14.md). It is not a resolution of the original all-row homogeneous conjecture. The weighted row-type hypotheses, the common product-torus maximum, and the two weighted saddle estimates are exactly those of that theorem.

## 1. Statements

Fix d>=3 and a compact collection T of row types as in the mixed-profile theorem: row polynomial f_i=sum_(j=0)^r_i w_(i,j)e_j, with w_(i,0)=1, positive bounded weights on 0,...,r_i, and binomially weighted log-concavity. A row is full if r_i=d, and corank one if r_i=d-1.

**Finite-core gate.** Fix a finite list of proper-row capacities r_1,...,r_b, with b>0, and let the number of full rows tend to infinity. All row weights may vary within T. Define

    ell_i=d-r_i, D=sum_i ell_i, M=ceil(D/d), h=dM-D,
    H(y)=product_(i=1)^b e_(ell_i)(y),
    E_H(z)=sum_(j>=0) z^j [y_1^(M+j)...y_d^(M+j)] H(y) exp(sum_i y_i).

If E_H has only simple negative zeros, then all sufficiently long profiles with this core have all roots simple negative, uniformly in the permitted weights. Appending a full row or a corank-one row strictly interlaces the old balanced polynomial once sufficiently long. (The appended corank-one profile satisfies the same edge hypothesis automatically, by the Euler/derivative identities below.)

Here is a finite sufficient gate for the edge hypothesis. For H(y)=sum_a H_a y^a define the polynomial

    R_H(x)=sum_a H_a product_(i=1)^d (x)_(falling a_i),
    p_H(j)=R_H(M+j)/(M+j)_(falling M).

The quotient is polynomial of degree D-M. Its Poisson symbol is

    S_H(z)=sum_(k=0)^(D-M) Delta^k p_H(0) z^k/k!.

If S_H has only nonpositive real zeros, then the edge hypothesis holds. In particular it holds if every zero of R_H is real and strictly less than M.

**Uniform two-exception theorem.** There is N(d,T) such that every profile with at least N(d,T) rows and at most two rows of capacity <=d-2 has all roots simple negative. Appending any full row or corank-one row strictly interlaces the old polynomial. There is no bound on the number of corank-one rows, or on their fraction of all rows; all allowed weights may vary independently within T. The theorem includes all-full profiles and the case of two arbitrary exceptional proper caps with arbitrarily many full rows.

The same eventual all-root and append-full/corank-one conclusion holds for any fixed bound on the number of exceptional proper rows, provided the finite-core gate is established for every bounded full-deficit capacity list that can occur. We do not assert that gate universally.

## 2. Saturation limit with a bounded proper core

Write n for total rows, S=sum r_i=dn-D and K=floor(S/d)=n-M. Put Q(u)=u^K P(1/u). Complement all cells. For each full row define its complementary weights v_(i,j)=w_(i,d-j)/w_(i,d), and put

    L=sum_(full i) v_(i,1), T_0=product_(all i) w_(i,r_i).

Thus L is comparable to n uniformly for a fixed core as n tends to infinity. The proper rows at saturation are described after complement by H, and a nonsaturated proper row has additional missing entries at a bounded positive relative weight.

For fixed j the missing quota in every column is M+j. The total additional deficit beyond the proper saturation is h+dj. A proper-row configuration with column counts a_i and total missing D+v (v>=0) leaves full-row quotas M+j-a_i, of total h+dj-v. If any quota is negative the count vanishes. For nonnegative fixed quotas l_i, the weighted full-row count is

    (1+o(1)) L^(sum l_i)/product_i l_i!.

This is the distinct-row placement argument of the mixed-profile theorem, applied to complementary full rows: label the positions, place them in distinct rows, sum their first weights, and divide by the column labeling multiplicities; placements with repeated rows cost one power of n. For total quota zero this formula is exact. The asymptotic is uniform over all full-row weights and each finite list of quotas. Relative proper-row weights are bounded, so any v>0 loses at least one power of L. The v=0 assignments give precisely the coefficients of H.

Consequently, locally uniformly in complex z,

    Q(z/L^d)/(T_0 L^h) -> E_H(z).                         (1)

For domination, a fixed C bounds every complementary full-row weight of size j by C^j. For quotas l_i>=0 the unrestricted bound is (Cn)^(sum l_i)/product_i l_i!, by coefficientwise comparison with independent cells. After normalization by L^(h+dj), all finite core assignments have at most a fixed constant times A^(dj) divided by (max(0,j-b)!)^d, for a fixed A, because each core column count is <=b and the total quota is <=h+dj. This is a summable majorant on every disk. Dominated summation establishes (1), including zero coefficients beyond the actual degree. E_H(0)>0: a saturated core with column counts <=M is obtained by allocating each row's ell_i consecutive positions in the cyclic d-column list; each block has distinct columns and the maximum load is ceil(D/d). Fill the remaining quotas through the exponential. This also proves positivity of every coefficient of E_H.

For appending a full row, let v_*1=w_(star,d-1)/w_(star,d), Q^+ be the reversal with the new degree K+1, and retain the old scale L. The fully occupied new row contributes exactly w_(star,d) Q to Q^+. In the complementary representation, a new row with a fixed set of l>=1 missing positions requires the old missing quota M+j-1 on that set and M+j elsewhere. After multiplication by L and the same normalization as (1), only l=1 survives. For each saturated proper assignment, summing over the missing column gives

    sum_i (M+j-a_i)=d(M+j)-D=h+dj,

using the reciprocal factorial formula (terms with negative quotas are zero). The same majorant as above with a polynomial factor in j proves local uniformity of

    L [Q^+(z/L^d)/w_(star,d)-Q(z/L^d)]
        /(T_0 L^h v_*1) -> (h+d theta) E_H(z),            (2)

where theta=z d/dz. This identity handles a vanishing adjacent-degree shift in the largest roots.

## 3. Entire-function gate and strictness

Since H is homogeneous of degree D, for each integer x in 0,...,M-1 every monomial exponent vector has at least one a_i>x (otherwise D<=dx). Hence R_H vanishes at those distinct integers and is divisible by (x)_(falling M). Its leading coefficient is H(1,...,1)>0. The coefficient formula in (1) gives

    E_H(z)=sum_(j>=0) R_H(M+j) z^j / ((M+j)!)^d
          =(M!)^(-(d-1)) T_(M+1)^(d-1) [sum_(j>=0) p_H(j) z^j/j!],

where T_c multiplies the jth coefficient by 1/(c)_j (rising factorial). This is an exact identity of entire functions. The finite Newton expansion p_H(j)=sum_k Delta^k p_H(0) binom(j,k) gives

    sum_(j>=0) p_H(j) z^j/j! = exp(z) S_H(z).

The constant p_H(0)>0 follows from E_H(0)>0. If S_H is real-rooted with nonpositive zeros, its positive leading coefficient implies nonnegative coefficients, and exp(z) S_H is Laguerre-Polya type I. The classical multiplier 1/(c)_j preserves this class, since its finite Jensen symbols are generalized Laguerre polynomials of parameter c-1>-1. For completeness, applying a final T_c with c>0 to a type-I entire function g with g(0)>0 and nonnegative coefficients produces only simple negative roots. Write g_c=T_c g. The coefficient identity (theta+c)g_(c+1)=c g_c shows that a multiple negative zero of g_c would force the same zero with multiplicity increased by one in g_(c+1): away from its zeros the logarithmic derivative of x^c g_(c+1)(-x) for x>0 has derivative strictly negative, by the type-I canonical product, and at its zero the Euler operation drops multiplicity by one. Iteration contradicts g_(c+l)->g(0)>0 locally uniformly as l->infinity. This proves strictness. The factorial coefficient bound gives E_H order at most 1/d<1 (a fixed polynomial in j does not change this order). Therefore, when real-rooted, its negative zeros form a genus-zero canonical product; the nonpolynomial entire function has infinitely many zeros.

Alternatively if every root of R_H is real and <M, removing its forced falling-factorial factor leaves p_H with all strictly negative roots and positive leading coefficient. In that case the exponential generating function is obtained from exp(z) by successive operators theta+c with c>0. These preserve type I: on finite negative-real-rooted polynomials the equation g'/g=-c/z gives interlacing by strict decrease of g'/g+c/z on negative real zero-free intervals; coefficient signs and degree account for all roots. Pass to locally uniform entire limits using derivative convergence. Thus this condition also gives the gate (equivalently, exp(z)S_H is type I).

## 4. Two exceptional complement sizes and arbitrary unit deficits

Let H=H_0 e_1^t, with H_0 a product of at most two elementary symmetric polynomials e_l of degrees l>=2. Write D_0=deg H_0. There is an exact polynomial identity

    R_H(x)=R_(H_0)(x) (dx-D_0)_(falling t).               (3)

For positive integer x large enough, R counts assignments of a column to every missing position, distinct within each proper row, together with an injection of the positions assigned to a given column into x labeled slots in that column. The assignments from H_0 occupy D_0 distinct slots among the dx slots. Each of the t labeled e_1 factors can choose any one remaining slot, with no row restriction beyond its single position. This gives the falling-factorial factor, proving (3) at infinitely many integers and hence identically. Its roots are (D_0+j)/d for 0<=j<t; they are <=(D-1)/d<M.

For H_0=1 we have R=1. For a single e_l, R=binom(d,l)x^l, with roots zero. For H_0=e_a e_b (here a,b are degrees, not the number of proper rows),

    R_(H_0)(x) = binom(d,a) x^(a+b)
                 sum_j binom(a,j) binom(d-a,b-j) (1-1/x)^j. (4)

Indeed the two missing subsets have intersection size j, and each intersection column contributes x(x-1) instead of x^2. The overlap polynomial in the last variable u=1-1/x has only nonpositive real zeros: it is e_b specialized with a variables equal to u and the other d-a equal to 1. The elementary symmetric polynomial is real stable, by taking a partial derivative in t of the stable product product_i(t+y_i) and setting t=0; derivatives and real specialization preserve stability or give zero. Identifying variables preserves stability, so this univariate nonzero real polynomial with nonnegative coefficients has only nonpositive real zeros. Each finite transformed root is x=1/(1-u) in (0,1], and any remaining roots of R are zero. A root x=1 can arise only when the overlap polynomial has zero constant, i.e. a+b>d. In that case M>=2. In all cases these roots are strictly less than M. Together with (3), the stronger real-root gate of Section 3 applies.

Thus E_H has simple negative real zeros for every fixed core containing at most two complement sizes >1, with any number of sizes 1.

## 5. Absolute high-edge phase indexing

We must account for the entire degree, not merely a fixed number of high-edge zeros. Under the gate, the following exact count holds. Put alpha=pi/d, m=d-1. For every sufficiently large positive integer J, E_H has exactly J roots with magnitude less than x_J^d, where

    d x_J sin(alpha) - (h+m/2) alpha = J pi.              (5)

To prove this, use the normalized Haar integral over the product-one torus:

    E_H(tau^d)=tau^(-h) integral H(y) exp(tau sum_i y_i) dmu(y).

Indeed every term of H has degree D and extracting equal exponents M+j leaves the exponential degree h+dj. For tau=x exp(i phi/d), 0<=phi<=pi, the exponential real part has its unique maximizing equal phase branch at zero for phi<pi, and the two nearest equal branches at phi=pi, by the linear product-torus maximum of the earlier proof. The quadratic Gaussian term in free coordinates has determinant d. At the nearest branch, H(y)=H(1)>0; the leading term is

    L_+(x,phi)=H(1) (2pi x)^(-m/2) d^(-1/2)
          x^(-h) exp(d x exp(i phi/d)) exp(-i(h+m/2)phi/d).

At the other branch near phi=pi the leading term L_- is the same formula with phi replaced by phi-2pi. This phase replacement in the amplitude holds because H is homogeneous of degree D and exp(-2pi i D/d)=exp(2pi i h/d). The local complex Gaussian argument with the fixed smooth amplitude H gives E_H/L_+=1+o(1) uniformly away from pi, and 1+L_-/L_++o(1) uniformly in a fixed small left neighborhood of pi. Exterior modulus gaps and uniform positive Gaussian real parts justify exactly the same dominated rescaling used for G_d in [the fixed-parameter proof](eventual-all-fixed-parameters-agent14.md), Section 6.

At the radii (5), L_+(x_J,pi) has continuous argument J pi and the ratio L_-/L_+ equals 1 at pi. Its modulus in the left neighborhood is bounded by exp(-c x_J(pi-phi)), while its argument differs from its value at pi modulo 2pi by O(x_J(pi-phi)^2). Hence for pi-phi<=x_J^(-2/3) the ratio is asymptotically positive real, and outside that strip its modulus tends uniformly to zero. The quotient E_H/L_+ has positive real part on the entire upper semicircle for all sufficiently large J, and at both endpoints it is positive real. Its argument contributes zero net phase. Thus the continuous argument of E_H at -x_J^d is J pi. Its genus-zero product over negative real zeros gives exactly pi per root inside that radius and zero per root outside, proving (5). The endpoint itself is nonzero. This derivation only assumes the edge hypothesis; it does not presume a root-count conclusion for the original finite profiles.

## 6. Join to the middle saddles with bounded core

We retain the notation U=sum_all w_(i,1), A(s)=sum_i B_i/F_i, Theta(s)=sum arg F_i-(m/2)arg A, W(s)>0 of the mixed-profile proof. Its two saddle estimates (1),(2) were proved uniformly over all profiles, without any requirement that the proper count tends to infinity. In particular for any desired error there are M_0,N_0 such that both estimates hold if n>=N_0 and min(ns,n/s)>=M_0. The small-edge limit P(z/U^d)->G_d(z) and its weighted appended-row difference also hold for all profiles.

With fixed core and s=L/x for fixed x>0, the large-radius expansions give

    sum_i arg F_i - K pi -> h alpha - d x sin(alpha),
    A(L/x) -> A_0+x exp(-i alpha),
    A_0=sum_(proper i) r_i(d-r_i)/(d(d-1)).

Here the full-row diagonal coefficient ratios are d v_(i,1); the full-row Hessian contribution is v_(i,1) exp(-i alpha)/s+O(s^-2), and the proper contributions tend to the displayed positive constants. These statements are uniform in weights and on fixed compact positive x-intervals. Consequently at s_R=L/x_J with x_J chosen in (5),

    Theta(s_R)-K pi -> -J pi + O(A_0/x_J).                (6)

Indeed arg(A_0+x exp(-i alpha))=-alpha+O(A_0/x) for large x. This is the necessary correction to the factorial-section phase for a growing proper-row count.

At the small end take the standard exact G_d cutoff x_L from the earlier proof, with d x_L sin(alpha)-m alpha/2=J_L pi. At s_L=x_L/U, Theta(s_L)->J_L pi. Choose J_L,J_R sufficiently large that their exact edge counts apply, min(ns,n/s)>=M_0 throughout [s_L,s_R] for large n, and the phase error in (6) is less than pi/6. This is possible uniformly in weights since L/n,U/n have common positive upper and lower bounds. Choose the middle saddle absolute error less than 1/2. Then P(-s_L^d) has sign (-1)^J_L and P(-s_R^d) has sign (-1)^(K-J_R), for large n.

For clarity the phase is strictly increasing on this middle interval once the chosen cutoffs and n are large. At small and compact s the derivative comparison in the mixed-profile proof gives |(arg A)'|/(sum psi_i')=O(1/n). At large s, |A'|<=C n/s^2, Re A>=c(b+(n-b)/s), sum psi_i'>=c' n/s^2, giving ratio <=C'/(b+(n-b)/s). Since n/s is uniformly large on the middle interval, choose M_0 also large enough for strict monotonicity. The intermediate integer phase levels (J_L+1)pi,...,(K-J_R-1)pi lie strictly between the cutoff phases by (6) and its small-end analogue. Their signs alternate by the saddle estimate. Including the two endpoints gives K-J_L-J_R distinct negative roots in the middle.

The edge limits (1) and the G_d limit transfer exactly J_R and J_L simple negative roots outside the cutoffs, by choosing disjoint sign-change intervals about the simple limit roots strictly inside their respective scaled disks. These groups together give K distinct negative roots and exhaust the degree. This establishes the first conclusion of the finite-core gate uniformly in weights, by sequential contradiction if necessary.

## 7. Appending a full row or a corank-one row

For a fixed core and an appended full row, both old and new profiles satisfy the same gate. At an old root -s_j^d (j increasing with modulus), we prove sign P^+(-s_j^d)=(-1)^j. A violating sequence has a subsequence in one of the three usual regimes.

If both ns_j and n/s_j tend to infinity, the root eventually lies between ordinary integer phase levels in the middle (not the first or last cutoff gap, whose corresponding endpoint scales stay bounded by the fixed-scale expansions and monotonicity). Exact indexing from the preceding root count gives sign sin Theta=(-1)^(j-1). The unweighted saddle at the root gives cos Theta=o(1), so the weighted saddle difference yields the claimed sign, with the exact real subtraction zero. At bounded small scale, j is bounded by Rouche on a fixed disk for G_d, and the low-edge difference yields the strict sign d xi_j G_d'(xi_j), where xi_j is the limiting negative root in increasing modulus. This has sign (-1)^j.

At bounded high scale, l=K+1-j is bounded by (1) and Rouche. Fix the index along a subsequence. Let u_j=-1/s_j^d, z_j=L^d u_j, so z_j tends to the lth negative root eta_l of E_H. Equation (2) at Q(u_j)=0 gives a nonzero limiting scaled value d eta_l E_H'(eta_l), of sign (-1)^l. Since the new degree is K+1, undoing the reversal contributes (-1)^(K+1), giving the desired (-1)^j.

If the appended row has corank one, the new proper core is H e_1. It automatically satisfies the edge hypothesis: homogeneity and differentiation of the exponential show

    E_(H e1)=(h+d theta) E_H     if h>=1 (M unchanged),
    E_(H e1)=d E_H'            if h=0 (M increases by one).

The identities follow coefficientwise: multiplying by e_1 and extracting a fixed total quota multiplies the coefficient of H exp(sum y) by total quota minus D. When M increases, shift j to j+1. Both Euler and derivative preserve real-negative-rootedness here, with strict interlacing and simple roots by the genus-zero logarithmic derivative. More explicitly when h>=1, the roots of the new edge function in increasing modulus lie one before the first old root and one between each consecutive pair; when h=0, one lies between each pair and none before the first. These facts follow from strict decrease of E_H'/E_H+h/(dz) on the negative axis between roots (or E_H'/E_H for the derivative), its infinite opposite endpoint limits, and the nonzero constant term. They account for every zero. The new high scale L is unchanged, since the appended proper row is not full. Reciprocation gives the desired high-edge comparison: for h>=1 the finite polynomial degree rises by one and the lth new largest magnitude is larger than the old lth, with the next smaller; for h=0 the degree stays the same and the lth new largest magnitude is smaller than the old lth but greater than the next old. These strict limit gaps give exactly j roots of P^+ closer to zero than the old jth root. At bounded small scale and in the middle, use the same low-edge and weighted saddle arguments, valid for any permitted appended type. Thus the sign assertion holds for corank-one append as well.

The positive constant term and alternating strict signs at the old roots yield one new root in each successive interval starting at zero, plus the outer root if the degree rises. This proves strict interlacing by degree.

## 8. Uniform two-exception conclusion and frontier

Suppose arbitrarily long counterexample profiles with at most two capacities <=d-2 existed. If the proper-row count tends to infinity, the previous mixed-profile theorem excludes them; if it is zero, its all-full theorem excludes them for real-rootedness and append-full. If the proper count stays bounded positive, fix the proper capacity list along a subsequence. Section 4 proves the gate, and Sections 6-7 exclude every violation uniformly in weights. For an all-full old profile with appended corank-one row, the same finite-core analysis applies with H=1,D=M=h=0,E_H=G_d: its high phase expansion has A_0=0, and the new high edge is d G_d' by the displayed derivative identity. The same interlacing argument covers this transition. These cases prove the uniform N(d,T), including both append operations.

The new finite Poisson-symbol gate is useful for arbitrary fixed cores even when R_H has nonreal roots. For example d=4 and four complement sizes 2 give

    R_H(x)=72 x^2 (x-1)^2 (18x^4-72x^3+90x^2-35x+3),

so the simple real-root gate on R_H cannot hold universally (the quartic has nonreal roots: on putting y=x-1 its derivative is 72y^3-36y+1 and the quartic is 18y^4-18y^2+y+4; or use exact Sturm counting). No universal assertion on S_H is made; determining that finite symbol, or the real-rootedness of E_H directly, is the remaining bounded-core obstacle.

The theorem is author-level, with independent review and external priority pending. No effective threshold or new original problem count. External homogeneous balanced-array eventual results are acknowledged in the dossier; this is a distinct heterogeneous extension.
