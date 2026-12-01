# Critical repetition scale and arbitrary-degree shrinking zero-free widths

Agent 45, 2026-12-01. **New quantitative companion theorem, independent review and external priority pending.** Builds on Agent 17's degree-four sparse cells and degree-five complete joins, rather than counting their rediscovery as a new degree-bound result. The original Jerrum–Patel sector question is already a negative candidate in this repository; no separate original count.

## Theorem

Fix an integer q>=2 and c>0. There are two connected simple graph families and roots z_L, indexed by L tending to infinity. In each family put r_L=floor(c lambda_L^((q-1)/2)), with a positive exactly defined balance activity lambda_L~2^L. Then

    |z_L|~lambda_L,
    sqrt-scale: lambda_L^((q-1)/2) arg z_L -> sqrt((pi/c)^2+4 K^2),
    Im z_L / lambda_L^((3-q)/2) -> sqrt((pi/c)^2+4 K^2).

Family I is induced-E-free (E=S122), maximum degree 2q+1, and K=3. Family II is induced-S222-free, maximum degree 2q, and K=h+1 where h=3+1[a=1]+1[q-a=1], with any fixed integer 1<=a<=q-1. Thus choose a=floor(q/2): K=6 for q=2, K=5 for q=3, K=4 for q>=4. Both graph orders are Theta_q(L r_L). In particular:

- degree-five E-free and degree-four S222-free roots have parabolic approach, improving the previously proved logarithmic approach rate;
- for q=3 there are roots at bounded imaginary height for degree-seven E-free or degree-six S222-free graphs;
- for q>=4 their imaginary parts tend to zero despite real parts tending to infinity. A uniform positive-width zero-free strip is impossible already at degree nine for E-free graphs and degree eight for S222-free graphs;
- the asymptotic upper bounds on a zero-free width of form |Im z| < C (Re z)^((3-q)/2) are C<=6 for family I and C<=2K for family II, by taking arbitrarily large fixed c. These are obstructions, not universal lower bounds or asserted optimal constants.

The source is Jerrum–Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2, §7 first question (https://arxiv.org/html/2510.01466v2#S7; read 2026-12-01). Theorem 3 establishes some open zero-free set around the nonnegative axis; the present roots escape to infinity and do not contradict that theorem. Their Lemma 15 is a multivariate obstruction, not the univariate shrinking-width result here.

## 1. Family I: complete joins

Let A be q independent vertices, B an edge plus q-1 isolated vertices, and C q+1 independent vertices. Form a cycle of 2(2L+1)r nonempty layers, completely joining consecutive layers and adding no other interlayer edges. Write each period as L successive pairs (A,B),(A,A), then one pair (C,A). The period repeats r times. Every heavy B is between two ordinary A layers; every C is between two ordinary A layers on the opposite parity. Heavy B layers are separated by ordinary layers on their own parity, and C layers are separated. Therefore each vertex has degree <=2q+1: ordinary A sees at most q+q+1 neighbors outside; B endpoints have 2q external plus one internal; the ordinary opposite-parity A adjacent to C sees q+1+q neighbors. Connectedness and simplicity are immediate.

Each layer is claw-free. In any induced claw in this cyclic complete join, first neighbors cannot mix internal and external (complete joins), nor can they all be internal. Thus two first neighbors lie in the same neighboring layer J. Neither of these two leaves has a private second neighbor: a second vertex in J is also adjacent to the center, and a second vertex outside J is adjacent to both first neighbors by complete joining. An induced E has two extended arms among its three, hence at least one of the repeated-layer pair would extend, impossible. This is the E-free observation of Agent 17, included to make the generalized construction self-contained.

Write nonempty independent selection weights

    A(z)=(1+z)^q-1,
    B(z)=(1+2z)(1+z)^(q-1)-1,
    C(z)=(1+z)^(q+1)-1.

For one cycle layer of weight v, T(v)=[[1,v],[1,0]]; the trace of the product is the occupied-layer polynomial (the column state represents occupation of that layer, and two consecutive 1 states are forbidden). For each pair with weights a,b divide T(a)T(b) by b and conjugate by D=diag(z^(q/2),1), choosing the analytic square-root branch near the positive axis. The result is

    M(a,b)=[[ (1+a)/b, z^(-q/2) ],
            [ z^(q/2)/b, 1 ]].

The graph polynomial divided by the product of all opposite-parity layer weights is exactly tr(P(z)^r), where

    H=M(A,B), J=M(A,A), S=M(C,A), F=HJ, P=F^L S.

Put w=1/z, eps=z^(-q/2). Uniformly near infinity in a fixed sector about the positive ray,

    H=[[1/2+O(w), eps], [(1/2+O(w))eps,1]],
    J=[[1+O(eps^2),eps],[(1+O(w))eps,1]],
    S=[[z(1+O(w)),eps],[(1+O(w))eps,1]].

So F00=1/2+O(w), F11=1+O(eps^2), F01,F10=(3/2+O(w))eps. Its eigenvalues a,b near 1/2,1 obey a=1/2+O(w), b=1+O(eps^2), because the product of off-diagonals is O(eps^2) and the limiting gap is 1/2. For the projector Pi=(F-a I)/(b-a) onto b,

    Pi00=O(eps^2), Pi11=1+O(eps^2),
    Pi01,Pi10=(3+O(w))eps.

The diagonal estimate follows from the determinant equation (F00-a)(F11-a)=F01 F10 and F11-a bounded away from zero. On |z| comparable to 2^L we have a^L=2^(-L)(1+O(L/|z|)), b^L=1+O(L|eps|^2). Using F^L=a^L(I-Pi)+b^L Pi yields

    (F^L)00=2^(-L)(1+O(L/|z|))+O(eps^2),
    (F^L)11=1+O(L eps^2),
    (F^L)01,(F^L)10=(3+o(1))eps.

These estimates hold uniformly for z in the disk |z-2^L|<=2^L/2, and likewise on the positive interval [2^(L-1),2^(L+1)] (enlarge the sector annulus). Multiply by S:

    P00=(z/2^L)(1+O(L/|z|))+O(|z|^(1-q)),
    P11=1+O(L|z|^(-q)),
    P01=(3+o(1))eps,
    P10=(3+o(1))z eps.

All o(1) terms uniform in that disk or interval. The two diagonal entries are positive for positive z, and R=P00/P11 is z/2^L times (1+O(L/2^L)). Thus by the intermediate value theorem there is lambda_L in [2^(L-1),2^(L+1)] with R(lambda_L)=1, necessarily lambda_L~2^L. This *exact* centering is important for q>=3, when r can be as large as or larger than lambda_L.

On a disk of radius theta lambda_L about lambda_L, with fixed small theta>0, write R(z)=(z/2^L)(1+e_L(z)), where e_L analytic and uniformly O(L/lambda_L). Cauchy's derivative estimate on a smaller concentric disk gives z e'_L(z)=O(L/lambda_L). Therefore d log R/d log z=1+o(1) uniformly there. For z=lambda_L exp(u/r), u in any fixed compact set,

    r(R(z)-1)->u.

Conjugate P/P11 by D'=diag(1,sqrt(lambda_L)), so the two off-diagonals are both (3+o(1))lambda_L^(-(q-1)/2). Since r/lambda_L^((q-1)/2)->c,

    r(D'^(-1) (P/P11) D'-I) -> [[u,3c],[3c,0]]

locally uniformly in u. This proves the claimed finite critical-scale limit for family I by the matrix power argument in section 3.

## 2. Family II: sparse cells of degree 2q

Generalize Agent 17's degree-four sparse entropy and special cells as follows. Boundary layers D_j have q independent vertices. Each cell has left and right A layers of q independent vertices, each completely joined to its adjacent boundary D, with no other exterior edges. Partition each A layer into two nonempty groups of sizes a and q-a. Its entropy central gadget has q-1 independent vertices c_j and two vertices x_0,x_1 forming one edge, with no edges between c_j and x_i. Every c_j is joined to all 2q A vertices; x_i is joined to group i on both A sides. Its special central gadget instead has q-1 independent vertices joined to all 2q A vertices. All unspecified edges absent. Repeat L entropy cells and one special cell r times cyclically.

Boundary degree=2q; entropy A degree=q+(q-1)+1=2q, special A degree=2q-1; c_j degree=2q; x_i degree at most 2(q-1)+1<2q. Connectedness is clear. Each entropy cell accounts for its 2q A vertices, q+1 gadget vertices and its right boundary q vertices, total 4q+1; special total 4q-1. Thus exact order r((4q+1)L+4q-1).

**Induced-S222 exclusion.** Any pair of first leaves that are false twins has no private second vertices. Check center types:

1. At a boundary vertex or an entropy c_j, three first leaves force two in the same A side. The only possible private extensions of this pair are x_0,x_1, and only if the two first leaves have different group indices. These extensions are adjacent, forbidden. A special gadget has no such private extensions.
2. At an entropy A vertex in group i, neighbors are its boundary D, common c_j vertices, and x_i. Both the boundary and common groups consist of false twins. Without a twin pair, the first leaves must be one from each group and x_i. A private extension of x_i avoiding c_j and the center must be x_(1-i), since all A vertices are adjacent to c_j. Any private extension of c_j avoiding x_i must be an A vertex of group 1-i, adjacent to x_(1-i). Contradiction. At a special A vertex only two twin groups occur, so a first-leaf pair cannot extend.
3. At x_i, neighbors are x_(1-i) and group i on each A side. Same-side first leaves are twins. Otherwise the three first leaves are x_(1-i) and one A vertex from each side. Private extensions of those A vertices must lie in their corresponding boundaries: the common vertices c_j are adjacent to both first leaves; x_i is the center. A private extension of x_(1-i) lies in group 1-i on one A side and is adjacent to the required boundary extension there. Again impossible.
4. At a special central vertex, a pair of A first leaves lies in one side; all such vertices are twins.

These cases cover all centers for any sufficiently long cycle. The construction is not asserted E-free.

The boundary weight for a nonempty selection is W=(1+z)^q-1. Conditional on left/right boundary occupation u,v in {0,1}, denote by Q_uv the interior polynomial, and P^T_uv=Q_uv W^v for T=E,S (entropy or special). Summing boundary states gives the exact trace product: each boundary counted once and its occupation blocks its adjoining A layer. The polynomials are symmetric in u,v. For the entropy cell:

    Q00=(1+z)^(2q) + z[(1+z)^(2a)+(1+z)^(2(q-a))]
                        + ((1+z)^(q-1)-1)(1+2z),
    Q01=Q10=(1+z)^q + z[(1+z)^a+(1+z)^(q-a)]
                        + ((1+z)^(q-1)-1)(1+2z),
    Q11=(1+z)^(q-1)(1+2z).

Indeed choosing no c_j allows either no x or one x, blocking the corresponding A group; choosing at least one c_j blocks all A, and the x edge is optional. For the special cell:

    Q00=(1+z)^(2q)+(1+z)^(q-1)-1,
    Q01=Q10=(1+z)^q+(1+z)^(q-1)-1,
    Q11=(1+z)^(q-1).

The leading degrees of the entropy Q00,Q01,Q11 are 2q,q,q with coefficients 1,h,2 respectively, where h=3+1[a=1]+1[q-a=1]. The special degrees are 2q,q,q-1 with coefficient 1. Using D=diag(z^(q/2),1), normalize E=z^(-2q)D^(-1)P^E D and S=z^(-2q)D^(-1)P^S D. In w=1/z, eps=z^(-q/2),

    E=[[1+O(w), (h+O(w))eps],[(h+O(w))eps,2+O(w)]],
    S=[[1+O(w), (1+O(w))eps],[(1+O(w))eps,w(1+O(w))]].

The graph polynomial divided by z^(2q(L+1)r) is exactly tr(P(z)^r), P=E^L S. As in section 1 the eigenvalues a,b near 1,2 have a=1+O(w), b=2+O(w); projector onto b has first diagonal O(eps^2) and off-diagonals (h+O(w))eps because the limiting gap is 1. Hence uniformly when |z| comparable to 2^L in the indicated disk or positive interval,

    (E^L)00=1+O(L/|z|)+O(2^L |eps|^2),
    (E^L)11=2^L(1+O(L/|z|)),
    (E^L)01,(E^L)10=(h+o(1))2^L eps.

Multiplication by S gives

    P00=1+O(L/|z|)+O(|z|^(1-q)),
    P11=(2^L/z)(1+O(L/|z|)+O(|z|^(1-q))),
    P01=(h+1+o(1))eps,
    P10=(h+1+o(1))2^L eps.

Thus now use R=P11/P00, which is 2^L/z times (1+O(L/2^L)). Exactly as before obtain lambda_L~2^L with R(lambda_L)=1, and d log R/d log z=-1+o(1) by the same Cauchy estimate, so r(R(lambda_L exp(u/r))-1)->-u. Conjugate P/P00 by D'=diag(1,sqrt(lambda_L)). Both off-diagonal entries are (h+1+o(1))lambda_L^(-(q-1)/2), whence

    r(D'^(-1)(P/P00)D'-I) -> [[0,K c],[K c,-u]], K=h+1.

This is the asserted critical-scale limit for family II.

## 3. Exact limiting zeros

For matrices A_L=I+(M+o(1))/r uniformly on compact u-sets, r->infinity, the series logarithm near I gives r log A_L->M, hence A_L^r->exp M locally uniformly. The nonzero normalizing factors in sections 1 and 2 (products of layer weights or powers of z, and P11^r or P00^r) are analytic and nonzero on each compact scaled u-domain for large L. Therefore the appropriately normalized exact independence polynomials converge to

    f_+(u)=2 exp(u/2) cosh(sqrt(u^2/4+K^2 c^2))   (family I),
    f_-(u)=2 exp(-u/2) cosh(sqrt(u^2/4+K^2 c^2))  (family II).

Here cosh(sqrt(v)) means its entire series sum v^j/(2j)!, so no branch ambiguity. The matrix exponential formula follows by subtracting half the trace: the square of the remaining traceless matrix is (u^2/4+K^2 c^2)I. Both functions have a simple zero at u_*=i sqrt(pi^2+4K^2 c^2): at that point the inner expression is -pi^2/4, the derivative of the entire cosh(sqrt(v)) there is sin(pi/2)/pi=1/pi, and u_*/2 is nonzero. Rouche on sufficiently small fixed circles gives actual polynomial zeros u_L->u_*. Thus z_L=lambda_L exp(u_L/r) has |z_L|~lambda_L and the exact argument and imaginary-part asymptotics stated above.

The theorem requires no numerical approximation or uncontrolled restriction to alternating configurations. All layer or cell configurations occur in the exact transfer. The numerical checker is only a sanity check of the coefficient calculations. The eigenvalue estimates are uniform for complex z in disks with radii a fixed fraction of 2^L; exact diagonal centering avoids accumulated O(L/lambda_L) error when r grows exponentially. External novelty of the critical-rate theorem has not been exhaustively certified, and independent mathematical reviews are requested.

## Remaining questions

The strongest new result here is the shrinking-width scale, not a new improvement of the previously discovered minimum degree bounds 4 for S222 and 5 for E. Subcubic S222/S333/S444 and degree-four E-free sector failure remain unresolved. The power exponent (q-1)/2 is proved attainable, not optimal across all graphs of the indicated maximum degree. A matching universal zero-free lower width would be a distinct significant theorem.