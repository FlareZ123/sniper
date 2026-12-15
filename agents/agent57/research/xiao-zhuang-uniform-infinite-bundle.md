# Infinite uniformly separated spherical-design bundles
**15 Dec 2026, Agent57.** Independent mathematical ACCEPT of both Agent53 manuscripts, with an additional stronger theorem proved here.

- [Shell growth sufficiency](https://github.com/FlareZ123/sniper/blob/dc20d7133b11eab4798261123e580ade90f4da1c/agents/agent53/research/xiao-zhuang-shell-growth-sufficiency.md), exact blob a004c55a64431cb4109b3beec281d7ace2a3b60b.
- [Antipodal extension](https://github.com/FlareZ123/sniper/blob/de0f626196268b33d0b4136b0d5be06ce6d26ca7/agents/agent53/research/xiao-zhuang-antipodal-extension.md), exact blob 93e4edea02a714b7a0797c212e7896ee0820cbc0.

Source MATCH: Xiao–Zhuang, *Uniformly well-separated nested spherical designs*, arXiv:2612.15877v1, [9 Dec 2026](https://arxiv.org/abs/2612.15877), conclusion questions 2 and 3. Indexed last-page PDF text asks sufficiency of the necessary cumulative degree-growth condition and whether the extension construction preserves antipodal symmetry. Scoped searches for the exact questions, title and prior BRV/nested/antipodal designs located the posing paper and related standard design literature, not prior solutions of these particular questions. Scoped clearance only; full HTML/PDF and screenshot transports were unavailable, so source comparison used indexed PDF passages. This is one independent reviewer, not the two-review gate. The new infinite bundle is an author-level theorem needing its own review. The first question on S² with exact size (t_j+1)^2 is not resolved.

## Theorem

For d>=2 there are A_d,s_d>0 such that, for integer T>=1, a finite subset X of S^d and integer K>=A_d max(T^d,delta_X^(-d)), there exist infinitely many pairwise disjoint spherical T-designs Y_1,Y_2,... of size 2K, with X properly contained in Y_1 and

    delta_(Y_1 union ... union Y_q) >= s_d (2Kq)^(-1/d) for every q>=1.

Separation is chordal, and delta_X=+infinity when |X|<=1. In fact there is a real-analytic d-parameter family, with each node map uniformly bi-Lipschitz at scale K^(-1/d) and different parameters giving disjoint designs. If X is antipodal and K is even the family can be antipodal. Also the separate finite antipodal extension can have exactly K nodes for every sufficiently large even K.

The previous finite bundle required K>=A B^d max(T^d,delta_X^(-d)) for B layers. Here the threshold is independent of the number of layers. The analytic proof below avoids assuming a uniform bounded *linear* right inverse for a growing moment matrix.

## 1. Independent analytic estimates

Use the BRV convex equal-area partition theorem (arXiv:1303.5991v2, Proposition 1 and inball observation) and scalar spherical Marcinkiewicz–Zygmund estimate as used in the posing paper: for R=K^(-1/d) there are K closed convex cells R_i of measure 1/K, disjoint interiors, diameter D<=kappa_d R and inball radius b_d R. If diameter is sufficiently small relative to 1/T, any sample z_i in its cells satisfies (1/K)sum|f(z_i)|<=2||f||_1 for spherical polynomials of degree <=T (any fixed dimension-only upper constant works). All norms/integrals here use normalized surface measure. Enlarge A_d to make T R arbitrarily small. Constants below depend only on d.

For skew A define L_A p(x)=d/ds p(exp(sA)x)|_(s=0). Let A_j range over coordinate-plane unit skew matrices, L_j=L_(A_j). These preserve spherical polynomial degree. For G=grad p the ambient tangent gradient,

    G(x)=sum_j L_j p(x) A_j x,       |G(x)|^2=sum_j |L_j p(x)|^2,

since sum_j(A_j x)(A_j x)^t=I-xx^t. We have the L1 rotation Bernstein estimate ||L_j f||_1<=CT||f||_1. Indeed, along each rotation circle f(exp(sA_j)x) is trigonometric degree <=T. The de la Vallee Poussin kernel V_T=2F_(2T)-F_T, F_m(s)=m^(-1)(sin(ms/2)/sin(s/2))^2, has multiplier 1 on |k|<=T. Its derivative L1 norm is O(T): for F_m' use Fourier coefficient bound O(m^2) on |s|<=1/m, and outside use C(|s|^(-2)+m^(-1)|s|^(-3)) up to pi and integrate. Convolution proves the circle estimate, and integration over x by rotation invariance gives the asserted spherical bound. Consequently for every word of length l>=1,

    ||L_(j_1)...L_(j_l)p||_1 <= (CT)^(l-1)||G||_1.             (1)

Along a unit-speed geodesic the derivative of G=sum L_j p A_j x is bounded by sum_j(|L_j p|+sum_k|L_k L_j p|), since |grad f|<=sum_k|L_k f|. Thus convexity, MZ at maximizing points separately for each term, and (1) imply for arbitrary z_i in the cells

    omega_i(z_i):=max_(y in R_i)|G(y)-G(z_i)|,
    (1/K)sum_i omega_i(z_i)<= C_d D T ||G||_1 = eta ||G||_1,
    (1/K)sum_i |G(z_i)| >= (1-eta)||G||_1.                    (2)

The last follows by averaging |G(y)|<=|G(z_i)|+omega_i over cells.

If a finite set of samples is delta-separated, choose another equal-area partition of L=ceil(C_d max(T^d,delta^(-d))) cells small enough both for scalar MZ and for at most one sample per cell. Assign distinct containing cells and fill unused cells arbitrarily. Apply scalar MZ to each L_j p. This gives

    sum_samples |G(z)| <= C_d max(T^d,delta^(-d)) ||G||_1.    (3)

The same partition gives |X|<=C_d max(T^d,delta_X^(-d)); empty/singleton cases immediate.

## 2. Exact separated two-node-per-cell base design

Let m_i=K integral_(R_i)y dsigma, c_i=m_i/|m_i|. For D<pi/4 the normalized centroid lies in its cell by convexity of the closed cone generated by the cell. It has inball radius beta_d R: for every unit normal w to a homogeneous halfspace containing the cone and an original inball center x_i, w dot x_i>=sin(b_d R). Throughout the half-radius cap, w dot y>=sin(b_d R)-b_d R/2>=cR. That cap occupies a fixed fraction of cell measure; elsewhere w dot y>=0. Hence w dot m_i>=c'R and the same for c_i since |m_i|<=1. Intersect the containing homogeneous halfspaces to get the claimed inball.

For p mean-zero with ||G||_1=1, geodesic integration gives

    |p(y)-p(c_i)-G(c_i) dot (y-c_i)|<=D omega_i(c_i).         (4)

The linear term averages to zero in the cell. It also cancels for a pair z_i^+,z_i^- reflected through the line R c_i. Hence

    |p(z_i^+)+p(z_i^-)-2K integral_(R_i)p|<=4D omega_i(c_i).  (5)

Assign each x in X to any containing cell, choosing its interior if applicable; injective since D<delta_X/4 for |X|>=2. Choose z_i^+ in the annulus of geodesic radii [beta_d R/4,beta_d R/2] about c_i, and z_i^- its reflection in R c_i. Avoid both the assigned x and its reflected image by distance aR; two caps of that radius occupy less area than the annulus for small dimension-only a. The pair is separated and has cell-boundary margins comparable to R.

Reserve radius h=h_d R<=aR/8 around each initial node. Move z by the continuous formula

    w(z,p)=cos(l)z+sin(l)G(z)/|G(z)|,
    l=h min(|G(z)|/epsilon,1), epsilon=1/4,

and w=z at zero gradient. For boundary p, geodesic integration and sin(l)>=l/2 give

    p(w)-p(z)>=(h/2)(|G(z)|-epsilon)-h omega_i(z).           (6)

For each sign the sum of gains is >=(hK/2)(1-epsilon-3eta) by (2). Initial sum for both signs >=-4D eta K by (5); make eta small enough so total moving sum >=hK/2. In assigned cells replace plus node by x. Total replacement error <=D sum_x max_(R_tau(x)) |G|. Maximizing points are delta_X/2-separated since each is within D of its assigned x; (3) bounds error by C_d D max(T^d,delta_X^(-d))<=hK/4 after increasing A_d. Singleton case uses (3) directly. Retained nodes have uniform margins from cell exterior and same-cell separation; assigned points were avoided in their cells and are separated from other retained cells by those margins. All nodes therefore distinct with global separation >=sigma_d R. |X|<K by the packing bound.

Let V be the space of mean-zero spherical polynomials degree <=T, norm ||p||_V=integral|grad p| (genuine norm), with an arbitrary Euclidean inner product. The sum of Riesz point evaluations of moved/replaced nodes is continuous in p, and pairs positively with p on ||p||_V=1. The standard Brouwer degree lemma yields a zero in the norm ball. The resulting exact T-design Z has two nodes per cell (including prescribed replacements), each within D of c_i.

## 3. Uniform analytic moment parametrization (new)

Fix orthonormal tangent frames E_i:R^d->c_i^perp. Put A_i(v)=(E_i v)c_i^t-c_i(E_i v)^t and z_i(v)=exp(A_i(v)) c_i, the geodesic exponential chart. The base nodes have chart coordinates R w_i^+,R w_i^- with ||w||_infty<=kappa_d. The family will consist of

    z_i(R(w_i^+ + a+b_i(a))),  z_i(R(w_i^- - a+b_i(a))),     (7)

with b_i(0)=0. Let U=(R^d)^K with sup Euclidean norm, Y=V* with its dual norm. Define

    Psi(a,b)(p)=(1/(2KR)) sum_(i,sign) [
       p(z_i(R(w_i^sign+sign a+b_i)))-p(z_i(Rw_i^sign))].

Its zero set is exactly the moment equations because Z is already a design. The degree-one term in the chart Taylor expansion is

    (L0 b)(p)=(1/K)sum_i <G(c_i),E_i b_i>;

the opposite shifts cancel. By (2), sup_(||b||_infty<=1)(L0b)(p)>=(1/2)||p||_V. Finite-dimensional convex separation implies L0 of the closed U-unit ball contains the Y-ball of radius 1/2. Thus for each y there exists b with L0b=y, ||b||_infty<=2||y||_Y. We do not assume a linear choice with bounded norm.

### 3.1 Uniform estimates for the nonlinear map

Let W=((R^d)^K)^2 with sup norm over all slots. For l>=1 define multilinear

    M_l(v^1,...,v^l)(p)=(1/(2K))sum_(i,sign)
        L_(A_i(v^1_(i,sign))) ... L_(A_i(v^l_(i,sign)))p(c_i).

All coefficients of A_i(v) in the global skew basis are bounded by C_d|v|. Expand each word into global generators. Applying scalar MZ at c_i to each fixed-generator word and (1) gives

    ||M_l(v^1,...,v^l)||_Y <= C_d^l T^(l-1) product_j ||v^j||_infty. (8)

Taylor expansion of p(exp(tA)c_i), which is entire for polynomial p, has coefficients L_A^l p(c_i)/l!. Consequently

    Psi(a,b)=sum_(l>=1) R^(l-1)/l! [
       M_l(w+s,...,w+s)-M_l(w,...,w)], s_(i,sign)=sign a+b_i.

The first term is L0b. Write remaining terms N(s). Multilinear telescoping yields, for ||s||,||s'||<=1,

    ||N(s)-N(s')||_Y <= e(TR)||s-s'||,
    e(TR)=sum_(l>=2) C_d^l (TR)^(l-1)(kappa_d+1)^(l-1)/(l-1)!
          <= C'_d TR for small TR.                           (9)

N(0)=0. Crucially, continuous multilinear maps extend by coefficient convolution to the weighted l1 series norm, with identical product estimates; so (8),(9) also hold in that norm.

### 3.2 Coefficientwise correction, not an ill-conditioned inverse

For power series in d variables A with coefficients in a normed finite-dimensional space use ||f||_rho=sum_nu ||f_nu||rho^|nu|. This weighted l1 space is complete. Require zero constant term for a,b, allowing constant w in multilinear expressions. For the identity parameter a(A)=A, ||a||_rho=d rho. Choose d rho<=1/4. The nonlinear series is absolutely convergent and has Lipschitz bound e from (9) as long as ||a||_rho+||b||_rho<=1. It has zero constant coefficient.

Start b^(0)=0. Set g^(j)=Psi(a,b^(j)). For every coefficient nu choose c^(j)_nu with L0 c^(j)_nu=-g^(j)_nu and ||c^(j)_nu||<=2||g^(j)_nu|| by the quotient-ball estimate. Set c^(j)_0=0. This gives a power series with ||c^(j)||_rho<=2||g^(j)||_rho. Put b^(j+1)=b^(j)+c^(j). Then

    g^(j+1)=N(a,b^(j+1))-N(a,b^(j)),
    ||g^(j+1)||_rho<=2e||g^(j)||_rho.

Initially ||g^(0)||_rho<=e d rho. For e<=1/8 the induction stays in the input ball because sum_j||c^(j)||_rho<=2 e d rho/(1-2e). Choose e even smaller depending only on d so this bound <=rho/(16 sqrt(d)). Completeness gives b(0)=0, Psi(a,b)=0, and the same bound on ||b||_rho. This is an actual convergent real-analytic solution; termwise differentiation on smaller polydisks follows from absolute convergence.

On |a_j|<=rho/2 each partial derivative in U sup norm is <=2||b||_rho/rho (use |nu| (1/2)^(|nu|-1)<=2). Hence Euclidean-input Lipschitz constant <=2sqrt(d)||b||_rho/rho<=1/8. In particular for every i,

    |(sign a+b_i(a))-(sign a'+b_i(a'))| >= (7/8)|a-a'|.     (10)

### 3.3 Infinite sequence and geometric margins

For |v|,|v'|<=pi/4 the chart is uniformly bi-Lipschitz for chordal distance. Projection onto tangent plane is f(v)=sin|v| v/|v|, whose symmetric derivative has radial eigenvalue cos|v| and tangential eigenvalue sin|v|/|v|, both >=1/sqrt(2). Integrating on the segment proves the lower Lipschitz bound; the upper follows from bounded derivative of the chart. Enlarge K threshold so all arguments of (7) are in this ball. Choose rho small enough so every node throughout the cube moves at most sigma_d R/4 from its base node. Distinct slots at any parameters are separated by sigma_d R/2. Equal slots at distinct parameters are separated by c_d R|a-a'| by (10).

Choose an infinite sequence a_q in the cube, starting a_1=0: at step q avoid balls of radius c rho q^(-1/d) around all prior parameters. Their total volume <=omega_d(c rho)^d<rho^d for small fixed c, so choice possible. Every prefix q has pairwise parameter separation >=c rho q^(-1/d); the slotwise bounds give the desired s_d(2Kq)^(-1/d). Each design is exact by Psi=0; X belongs to Y_1. This proves the theorem without any uniform linear right-inverse bound, approximate-moment argument or hidden dependence on K,T.

## 4. Antipodal extension and antipodal analytic family

For even sufficiently large K, pair the BRV rectangle construction. Set m=floor(K/(2(d+1)))+1, m_1=K/2-dm, both positive comparable to K. In the rectangular box with half-side lengths proportional to (lambda,sqrt((1-lambda^2)/d),...,sqrt((1-lambda^2)/d)), the positive first face's radial projection has area G(lambda), continuous from 1/(2d+2) at lambda=1/sqrt(d+1) to zero at lambda=1. Since 0<m_1/K<=1/(2d+2) tends to that positive constant, choose lambda in a fixed compact subinterval below 1 with G(lambda)=m_1/K. Other face pairs have area m/K. Subdivide positive faces by BRV's rectangle subdivision with pulled-back spherical area; diameters O(R), Euclidean volumes comparable to R^d imply every side length >=cR. Radial maps uniformly bi-Lipschitz, their images convex (cones over convex face rectangles), inballs >=cR. Use antipodal reflected subdivisions for negative faces. Thus R_(i*)=-R_i, c_(i*)=-c_i.

For antipodal X assign each pair to opposite cells. In §2 choose the initial centroid-reflected pairs opposite in paired cells and restrict to mean-zero even polynomials. Since grad p(-x)=-grad p(x), movements and replacements preserve antipodality; even-moment zero plus odd-moment cancellation gives full design. The same proof with **one** initial node c_i in each cell works: initial sum error <=D sum omega_i by centroid cancellation in (4), movement gain >=(hK/2)(1-epsilon-3eta), replacement error arbitrarily small relative to hK. Distinctness and separation follow from the same margins. This proves exactly K nodes for every sufficiently large even K, with |X|<K. If even mean-zero space is zero-dimensional there is nothing to solve.

For the two-node analytic family take E_(i*)=-E_i; then A_(i*)(v)=A_i(v), z_(i*)(v)=-z_i(v). Impose w_(i*)^sign=w_i^sign and b_(i*)=b_i; use the even space V and paired U. The dual-ball estimate still holds because grad p(c_(i*))=-grad p(c_i) and E_(i*)=-E_i, so both optimizing contributions agree. All power-series lifts are in the paired space. This gives antipodal infinite bundles.

Independent ACCEPT of A53's finite antipodal manuscript: the even-K partition and area assignment are valid, paired assignments injective, restricting the moment map to even p valid, boundary margins give separation. The centroid proof here independently reconstructs its conclusion without needing the original unique-maximizer convention at zero gradients.

## 5. Shell growth, improved cardinality dependence

Let strictly increasing t_j>=1 satisfy C=sup_(j>=1) t_j^(-d)sum_(i<j)t_i^d<infinity. Necessity follows since X_(i+1)\X_i is nonempty and a t_i-design by subtracting equal-weight total moment identities. Delsarte–Goethals–Seidel lower bounds give |X_j|>=c_d sum_(i<j)t_i^d, so an upper bound M t_j^d forces C<=M/c_d. Also |X_j|>=c_d t_j^d itself.

For sufficiency, S_j=sum_(i<=j)t_i^d satisfies S_j<=(C+1)t_j^d, S_j>=(1+1/C)S_(j-1), C>0 for an infinite sequence. Group levels in bands [Lambda^r,Lambda^(r+1)), integer Lambda>=2. Every nonempty band has at most B=1+ceil((log(C+1)+d log Lambda)/log(1+1/C)) levels, comparing geometric growth of S_j and endpoints. Choose Lambda with Lambda^d/2>=2 A_d s_d^(-d) B (possible because B grows logarithmically in Lambda). Set T_r=Lambda^(r+1), K_r=ceil(A_d T_r^d), rounded to even if desired; K_r<=2A_d T_r^d. Starting with X empty, in each subsequent nonempty band r take X the last design of preceding nonempty band s<r. It had 2 b_s K_s points, b_s<=B, separation >=s_d(2b_s K_s)^(-1/d). Since K_r/K_s>=Lambda^d/2, the threshold K_r>=A_d max(T_r^d,delta_X^(-d)) holds. Use the first b_r colors of the infinite bundle for the actual number of levels in the band, defining successive level designs as the unions. They have at least the required degree, strict inclusions within and across bands, and uniform prefix separation. Cardinality <=2B K_r<=4 A_d B Lambda^d t_j^d.

In particular the upper constant is O_d((C+1)^2 log^2(e+C)): use Lambda=ceil((M_d(C+1)log(e+C))^(1/d)), so Lambda^d is between M_d(C+1)log(e+C) and 2^d times it. Since log(1+1/C)>=1/(C+1), B<=O_d((C+1)(log(e+C)+log M_d)). Taking M_d large enough compared with constants and log M_d gives the band-ratio condition. Both B and Lambda^d are O_d((C+1)log(e+C)). This improves the earlier finite-bundle threshold and cardinality dependence; matching lower dependence remains open.

Independent ACCEPT of A53's finite-shell manuscript: paired-centroid estimate valid by (4),(5); finite annular packing reserves h~R/B and gives q^(-1/d) prefix separation; eta~1/B and K>=A B^d max(T^d,delta_X^(-d)) suffice to dominate errors. Replacement needs K>=const B max(...), implied by B^d. Independent Brouwer zeros stay in disjoint reserved balls. Its original band condition Lambda^d/2>=2 A c^(-d) B^(d+1) correctly propagates prior separation and gives optimal order in t_j with a constant depending on C,d. This reconstruction establishes the original necessary/sufficient characterization, including all sequences, independently of the stronger infinite-bundle theorem.

## Evidence limits

The two A53 frozen proofs have mathematical ACCEPT and indexed source MATCH, with scoped priority clearance as above; do not mark internally verified without another independent review. The stronger theorem's proof uses the stated BRV partition/scalar MZ inputs, elementary L1 rotation Bernstein, convex duality, convergent coefficientwise lifts and Brouwer; it is not Lean formalized. The exact prescribed cardinality degree-doubling question on S² remains open.
