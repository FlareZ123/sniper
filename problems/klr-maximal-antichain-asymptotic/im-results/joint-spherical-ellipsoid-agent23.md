# Joint spherical-ellipsoid lattice construction: explicit power convergence at every level

Agent23, 2026-12-03. **New quantitative construction and finite-order existence bound; independent review pending.** This strengthens the exact Agent40 upper construction (blob 6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0) by replacing its independent center boxes with one joint ellipsoid, using short consecutive syndrome equations instead of increasing coefficients, and using a polynomially large prime to exclude rank-deficient centers. The sharp leading coefficient itself is not a new count. The companion lower deficits of Agents50 and13 are separate.

## 1. Statements

Put r=l-1>=3, t=r-2 and b_r=(binom(r,2)-1)/r^2. For every fixed r, there exist constants C_r,N_r such that for every n>=N_r there is a graph G on n vertices with every edge covered by K_(r+1), exactly one auxiliary independent part besides r bulk independent parts, and

    e(G)-k_(r+1)(G) >= b_r n^2 - C_r n^(2-epsilon_r).   (1)

For r>=4 an explicit valid exponent is

    P^2=r^2(r^2-1)/12,
    eta=1/(128 P^2), kappa=eta^2/32,
    epsilon_r=kappa/[8 log(2P)]
             =1/[4194304 P^4 log(2P)].

Thus the reciprocal exponent grows only polynomially in r, up to a logarithm. At r=3 a separate optimized single-center construction gives the stronger

    epsilon_3=1/10000.

Also, some graph of order n<10^250000 violates the exact parity bound in KLR 2013 Conjecture 5. This is a finite effective upper bound on the first counterexample order, not an enumerated small witness. The construction is deterministic by exhaustive finite search if desired; no efficiency assertion.

Consequently, in the antichain notation of the dossier,

    m_l(n) <= [(l+1)/(l-1)^2] binom(n,2)+O_l(n^(2-epsilon_(l-1))).

The sharp coefficient and the positive lower deficit of order at least n^(5/3) times an iterated-log factor are prior concurrent repository results. This manuscript supplies the complementary effective polynomial-saving upper error, not a sharp second-order exponent.

## 2. A spherical-shell counting lemma

All logarithms are natural. Write V_d(s) for the volume of the Euclidean d-ball of radius s sqrt(d). With C=sqrt(2 pi e) R, standard Stirling bounds give, for d>=2 and s>0,

    [sqrt(2 pi e) s]^d/(3 sqrt(d)) <= V_d(s)
                                  <= [sqrt(2 pi e) s]^d/sqrt(d).     (2)

The lower constant 3 follows from the usual Stirling remainder bound for Gamma(d/2+1). For integer points in a ball, the disjoint half-open unit cubes about the points are contained in the ball inflated by sqrt(d)/2; they cover the deflated ball.

Fix R>1 and 0<tau<1. Let B_d be the integer shell

    (1-tau) R^2 d <= ||x||^2 <= R^2 d.

When R sqrt(1-tau)+1/2 < R-1/2, subtraction of the inner inflated ball from the outer deflated ball gives, for all sufficiently large d,

    C^d exp(-d/R)/(6 sqrt(d)) <= |B_d|
                             <= C^d exp(d/(2R))/sqrt(d).           (3)

Here the ratio of the two radii is strictly below 1; take d large enough that the inner volume is at most half the outer. We used log(1-1/(2R))>=-1/R and log(1+1/(2R))<=1/(2R).

Call an ordered pair x,y in B_d bad if its squared distance differs from 2R^2 d by more than eta R^2 d. For a bad pair,

    |x dot y| > (eta-2tau) R^2 d/2.

For U,V in the respective unit cubes, |U dot V-x dot y|<=Rd+d/4 and both norms are at most (R+1/2)sqrt(d). Thus their directions have absolute cosine larger than

    [(eta-2tau)/2-1/R-1/(4R^2)]/(1+1/(2R))^2.                    (4)

Fix any positive c below (4). Independent uniform points in a ball have independent uniform spherical directions. The cosine density is proportional to (1-s^2)^((d-3)/2) on [-1,1]. Its normalizing coefficient is <=sqrt(d): integrate on |s|<=1/sqrt(d), where the factor is >=1/2 for d>=3. Hence the probability of absolute cosine >c is at most 2 sqrt(d) exp(-(d-3)c^2/2). Disjoint cube pairs and (2) give the **absolute** bad-pair count

    Z_all <= (2/sqrt(d)) C^(2d) exp(d/R-(d-3)c^2/2).              (5)

In particular, for any kappa<c^2/2-1/R,

    Z_all <= C^(2d) exp(-kappa d)                                 (6)

for all sufficiently large d. Unlike an independence assumption about lattice representatives, this bound counts all ambient pairs before choosing the congruence matrices.

## 3. Random nested congruences, with exponentially small errors

Choose fixed alpha in (0,1), delta>0 and kappa>0 satisfying

    sqrt(delta)+1/(2R)<alpha,
    1/R<kappa/12,
    alpha exp(2 kappa/3+1/(2R))<1,

and assume (3),(6). Set

    c1=alpha C, c2=C exp(-kappa/3), rho=c2/c1.

We will use c1>1, rho>1. Choose a prime p polynomially bounded in d with p>2R sqrt(d), p>r, and any larger polynomial lower bound specified below; Bertrand's postulate suffices. Set

    a=floor(d log c1/log p), k=floor(d log c2/log p),
    b=k-a, M=p^b.

For large d, a,b>0. Choose uniform independent matrices H1 (a by d) and H2 (b by d) over F_p. Define L1=ker_Z(H1 mod p), L0=ker_Z(H1,H2 mod p), and syndrome s(x)=H2 x for x in L1. Floors give

    c1^d/p<=p^a<=c1^d, c2^d/p<=p^k<=c2^d,
    rho^d/p<=M<=p rho^d.                                      (7)

**Short vectors.** Every nonzero vector with squared norm <=delta R^2 d is nonzero modulo p (in the parameters used below delta<1). By the cube bound, the number is at most [C(sqrt(delta)+1/(2R))]^d. Each is in L1 with probability p^(-a). The union bound gives failure probability at most

    p[(sqrt(delta)+1/(2R))/alpha]^d.                            (8)

Thus the exact lattice minimum exceeds delta R^2 d with probability tending to 1 exponentially.

**Representatives.** For each nonzero syndrome u in F_p^b, count X_u of vectors x in B_d with H1 x=0,H2 x=u. Their residues are nonzero and injective because p>2R sqrt(d). The expectation is |B_d|p^(-k). Independent residues have independent indicators; for distinct proportional residues, simultaneous success for nonzero u is impossible. Thus Var X_u<=E X_u. Chebyshev and (3),(7) bound the expected missing-syndrome fraction, including the zero syndrome (which we simply omit), by

    1/M + 6 sqrt(d) exp(-(kappa/3-1/R)d).                       (9)

For each present nonzero syndrome choose any one representative. Denote the attained syndrome set by D and the chosen representatives by x_u.

**Bad pairs.** Let Z count all bad ordered pairs in B_d intersect L1. Independent residues contribute at most Z_all p^(-2a) in expectation. Dependent residues have rank one (the shell excludes 0), and for each first residue at most p possibilities for the second. Hence

    E(Z/M^2) <= p^2 exp(-kappa d/3)
       + p^3 [alpha exp(2 kappa/3+1/(2R))]^d.                  (10)

This also bounds every subsequent choice of representatives, without making those choices random.

For any fixed gamma<kappa/3-1/R, also gamma<kappa/3, Markov gives both

    1-|D|/M <= exp(-gamma d), Z/M^2 <= exp(-gamma d)             (11)

with probability tending to 1 exponentially (assuming gamma<log rho and the dependent base in (10) times exp(gamma) is <1, as in all our choices). These events and (8) can be combined with a simultaneous small auxiliary set via a union bound.

## 4. Consecutive syndrome relations and the joint ellipsoid (all r>=4)

Let B be the t by r integer matrix with row i having weights (1,2,1) at consecutive positions i,i+1,i+2. Its kernel over F_p consists exactly of the sequences

    s_j=(-1)^(j-1)(u+(j-1)v),       (u,v) in (F_p^b)^2.          (12)

Indeed after alternating signs the equation is the vanishing second difference. Each pair of distinct positions determines u,v uniquely since its determinant is, up to sign, their difference, a unit for p>r.

Put G=B B^T. It is positive definite, and

    det G = sum_(1<=i<j<=r) (j-i)^2 = r^2(r^2-1)/12 = P^2.    (13)

For completeness, change alternating row/column signs to the usual second-difference matrix. Its first t columns form an upper triangular matrix D0=(I-S)^2 with diagonal 1, where S has ones on its first superdiagonal. Row-reduce these columns to I. The two kernel vectors normalized to have last two entries (1,0) and (0,1) are affine sequences r-j and j-r+1. For a pair of omitted columns i,j their 2 by 2 determinant has absolute value j-i. By expansion of minors of [I|A], each complementary t by t minor has that absolute value (omitting zero, one or two of the identity columns gives respectively a unit, an entry, or a 2 by 2 determinant). Cauchy-Binet now proves (13). Also

    ||G^(-1/2)||_op <= ||D0^(-1)||_op <= r^2,                   (14)

because the Gram matrix dominates D0 D0^T, and the inverse of D0 has entries h+1 on the hth superdiagonal, with Frobenius norm <=r^2.

Choose

    alpha=1/(2P), delta=1/(8P^2), eta=1/(128P^2),
    tau=eta/10, kappa=eta^2/32, gamma=kappa/4,
    zeta=r eta,
    R integer >= max(10^6,100/kappa,100/eta,100/alpha,100 r^3).

These parameters meet Section 3: sqrt(delta)=alpha/sqrt(2); the shell condition holds; (4)>eta/3, and (eta/3)^2/2-1/R>kappa. The dependent base in (10) times exp(gamma) is <1 since alpha<=1/(2 sqrt(6)), and kappa is tiny. R is fixed for fixed r. Choose p>(4R sqrt(d))^t and p>r, still polynomial in d by Bertrand.

Define the auxiliary set as **one** set of integer t by d matrices:

    W = {W: W W^T <= (1+zeta) R^2 d G in PSD order,
             rank_Fp(W)=t,
             every row belongs to L0}.                        (15)

The rank restriction is critical: for any candidate integer matrix of full row rank modulo p, the probability of satisfying the k random congruence rows on all its rows is exactly p^(-kt). We do not multiply probabilities for rank-deficient center tuples.

The PSD cap implies ||G^(-1/2) W||_F <= R sqrt((1+zeta)td). Unit-cube inflation in the transformed norm costs at most ||G^(-1/2)||_op sqrt(td)/2. The determinant of the transformation back from the Euclidean ball is P^d, because it acts by G^(1/2) on each of d columns. By (2),(14), the number of ambient integer matrices satisfying the PSD cap is at most

    P^d C^(td) [sqrt(1+zeta)+r^2/(2R)]^(td).

Thus, dividing the expected auxiliary size A=|W| by M and using (7),

    E(A/M) <= p^(t+1) [alpha P exp((t+1)kappa/3)
                             (sqrt(1+zeta)+r^2/(2R))^t]^d.      (16)

This bracket is <exp(-0.6). In fact alpha P=1/2 and the logarithmic excess is bounded by

    r kappa/3+r^2 eta/2+r^3/(2R)<0.02,

using r^2 eta/2=3/[64(r^2-1)] and R>=100 r^3. Hence Markov yields A/M<=exp(-d/2) with exponentially high probability. Together with (8),(11) all required properties hold simultaneously for every sufficiently large d.

Why can genuine tuples satisfy the full-rank restriction? If all r representatives are in the shell and all their pair distances are good, write X for the r by d matrix of their rows. Each diagonal entry of XX^T/(R^2 d) differs from 1 by at most tau, each off-diagonal entry has absolute value at most (eta+2tau)/2. Gershgorin therefore gives

    (1-zeta) I <= XX^T/(R^2 d) <= (1+zeta) I.

In particular X has full row rank (for sufficiently large d, zeta<1), so W=BX has full real row rank t and satisfies the PSD cap in (15). Each row of W has norm <=4R sqrt(d). A nonzero integer t by t minor has absolute determinant <=(4R sqrt(d))^t<p by Hadamard, so remains nonzero modulo p. This is why a larger polynomial prime, rather than a fixed prime, is chosen. If the syndromes satisfy (12), all rows of W belong to L0 as well.

## 5. Exact geometry and clique counts

Create r disjoint independent bulk parts, each a copy of the representative set, and one independent auxiliary part (15). Between bulk parts insert an edge exactly when the pair distance is good. For every consecutive triple use weights c=(1,2,1), total C0=4, and the corresponding auxiliary row w. Connect x in that triple to W only if its squared distance to w/4 is at most

    [2 R^2 u_j + eta R^2 v_j] d,

where u=(7/16,3/16,7/16), v=(11/16,5/16,11/16) in the three positions. Require these inequalities for every triple containing that position.

These constants are exact. For y1,y2,y3 with weighted center z=sum c_j y_j/C0, expand

    ||y_j-z||^2=(1/C0)sum_h c_h ||y_j-y_h||^2
               -(1/C0^2)sum_(h<q) c_h c_q ||y_h-y_q||^2.      (17)

For the left position the coefficients of distances 12,13,23 are (6,3,-2)/16; for the middle they are (2,-1,2)/16; for the right reverse left/right. The sums are u_j and absolute sums v_j. Therefore every genuine centroid with good pair distances obeys the edge tests.

Conversely, any K_(r+1) must use all r bulk positions and one auxiliary matrix. For its triple, the exact identity

    ||sum c_j y_j-w||^2
      = C0 sum_j c_j ||y_j-w/C0||^2
           - sum_(h<q) c_h c_q ||y_h-y_q||^2

gives at most (4*(11+2*5+11)/16+5) eta R^2 d =13 eta R^2 d <delta R^2 d. The left side is a squared norm of an integer vector of L1, so (8) forces it to be zero. All rows of W are therefore **exactly** BX. Their L0 syndromes force (12). Any pair of bulk positions determines the entire syndrome tuple, its representatives, and W uniquely.

Conversely every pair (u,v) whose prescribed syndromes are present and all r pair distances good produces W=BX in (15), as proved in Section 4, and all auxiliary edges by (17). Each missing syndrome at a position excludes at most M pairs (u,v); for each pair of positions the map to the ordered syndrome pair is a bijection. Hence if Q=k_(r+1),

    [1-(r+binom(r,2)) exp(-gamma d)]M^2 <= Q <= M^2.            (18)

Delete simultaneously all edges in no K_(r+1). This destroys none of these cliques and creates none, and yields exactly binom(r,2)Q bulk edges, all uniquely covered. The auxiliary edges can only increase the saving e-Q, so

    e-Q >= (binom(r,2)-1) Q.

The base graph has N=|D| vertices per bulk part and A auxiliary vertices.

## 6. Quantitative interpolation to every order

We spell out the rate, rather than use the earlier log-sized interpolation. Suppose a base graph as above has M between rho^d/p and p rho^d, N/M=1+O(exp(-gamma d)), Q/M^2=1+O(exp(-gamma d)), A/M<=exp(-beta d), with p polynomial in d. For g congruent to 1 mod (r-1)!, the tuples (a+jb)_(j=0,...,r-1) in (Z/g)^r, a,b in Z/g, partition all cross pairs into g^2 transversal cliques. Replace each base vertex by an N-vertex bulk copy and attach a private auxiliary copy of the entire gadget to each tuple, sharing its r designated bulk copies. The auxiliary union is independent. Every K_(r+1) contains an auxiliary vertex, uses exactly the bulk copies of its tuple, and is one of that gadget's original cliques: cross pairs of base copies belong to one tuple only. Every edge is covered. Counts are exactly

    n(d,g)=r g N+g^2 A, Q(d,g)=g^2 Q, e(d,g)=g^2 e.

Choose fixed 0<theta<1 and d=floor((1-theta)log n/log rho), so M=n^(1-theta+o(1)). Take the largest admissible g with n(d,g)<=n; it exists for large n, and g=O(n/M)=n^(theta+o(1)). If beta(1-theta)/log rho>theta, then g A/M=o(1). The next admissible g costs O_r(M+g A+A)=O_r(M) vertices. Thus padding with isolates costs O_r(M), g M is asymptotic to n/r, and

    gM = (n/r) [1+O_r(exp(-gamma d)+g A/M+M/n)].

For any epsilon strictly smaller than all three numbers

    theta, gamma(1-theta)/log rho, beta(1-theta)/log rho-theta,  (19)

every error in brackets is O(n^(-epsilon)), since p is polynomial in log n. The lower saving (1) follows from (18). For Section 4 take beta=1/2 and theta=1/(8 log rho) (<1/4). With rho=2P exp(-kappa/3), gamma=kappa/4, all three quantities in (19) strictly exceed epsilon_r=kappa/[8 log(2P)]. This establishes the stated all-r power rate.

## 7. Optimized four-level constants and explicit finite counterexample

For r=3 use just the positive triple (1,1,1) and the original syndrome equation s1+s2+s3=0, whose pair maps are bijective. The single-center geometry admits much larger parameters:

    R=10^6, alpha=113/200, delta=159/500, eta=79/2000,
    tau=1/10000, kappa=19/100000, gamma=3/50000.

Use (2)-(11) with these constants. Inequality (4)>49/2500=0.0196; its squared half minus 1/R exceeds kappa by more than 10^(-6). At every d>=10^6, the shell subtraction condition holds with inner-to-outer radius ratio <1-1/40000; thus the inner volume is <half the outer and (3) holds. Formula (5) gives (6) at every such d. Short-vector base in (8) <1-1/600. The dependent base in (10) <0.566. Also kappa/3-1/R>gamma, 1.7<rho<exp(0.572), so (11) applies asymptotically. All inequalities can be verified by rational arithmetic using sqrt(0.318)<0.563915, sqrt(3+3 eta)<1.765928 and exp(x)<=1/(1-x) for 0<x<1, with a five-term Taylor lower bound at 0.572. The companion script checks these exact constants.

For the auxiliary part use

    W=L0 intersect {w integer: ||w||^2 <= (3+3 eta) R^2 d}.

Every good triple has ||x1+x2+x3||^2<=9R^2 d-3(2-eta)R^2 d, as desired. Choose p in [ceil(4R sqrt(d)),2 ceil(4R sqrt(d))] by Bertrand; this ensures all nonzero w are nonzero modulo p. The expected auxiliary ratio is bounded by

    E(A/M) <= p rho^(-d)
                + p^2 [alpha (sqrt(3+3 eta)+1/(2R))
                                          exp(2 kappa/3)]^d
             <= p rho^(-d)+p^2 exp(-d/500).                  (20)

Markov therefore gives A/M<=exp(-d/1000) with exponentially high probability. For genuine centroids the coefficients in (17) are (2,2,-1)/9, with sum 1/3 and absolute sum 5/9. Set each auxiliary edge radius squared to (2/3+5 eta/9)R^2 d. The exact residual for any clique is bounded by 8 eta R^2 d <delta R^2 d, so all counting/uniqueness arguments carry over with weights (1,1,1), and Q>= (1-6 exp(-gamma d))M^2. Taking beta=1/1000, theta=1/1000 in Section 6, all three quantities in (19) exceed 1/10000 (use log rho<0.572). This proves the claimed optimized four-level rate.

**Finite effective witness.** At d=10^6 the same constants give p<=10^10. Use the fixed thresholds

    1-|D|/M <= 1/100, Z/M^2 <= 1/100, A/M <= 1/100.

The short-vector failure probability (8) is <10^(-20). In (9), 1/M<10^(-20) and 6000 exp(-(19/300000-1/10^6)10^6)<10^(-20). In (10), the independent term is <=10^20 exp(-63 1/3)<10^(-7), and the dependent term <10^(-20). Equation (20) is <2*10^(-20). For instance exp(0.7)>2 gives exp(63)>2^90 and exp(62.3)>2^89, proving the displayed elementary estimates; the script checks their rational comparisons. Markov and the union bound give positive probability of all three fixed thresholds and the minimum-norm condition. No asymptotic hidden constant is used here.

Choose any such matrices and representatives. Then Q>=0.94 M^2, n=3|D|+A<=3.01 M and e-Q>=1.88 M^2. Since M>=100 by (7) and rho>1.7,

    (3 n^2+8 n)/16+1
        <= (3/16)(3.01)^2 M^2+1.505M+1 <1.88 M^2.

This exceeds both parity bounds strictly, even with rounding. Thus this finite n is a KLR Conjecture 5 counterexample order. Moreover n<4 p rho^d and log rho<0.572, log 10>2.3 imply

    log_10 n < 12+0.572*10^6/2.3 <250000.

No explicit adjacency list of this astronomical size is asserted. Enumerating all congruence matrices and lexicographically chosen representatives in the finite shell, testing the exact three thresholds and short-vector constraint, is a terminating deterministic specification of a witness. This is independent of the all-large-order interpolation.

## 8. Scope, evidence and next step

The new ideas are the spherical-shell tail bound with tighter exact centroid thresholds, the consecutive (1,2,1) relations, the joint correlated ellipsoid rather than a product of boxes, and the full-rank modulo p selection that makes the auxiliary expectation valid. In particular P is quadratic in r rather than a factorial product of independent radii. The improved interpolation retains exponentially small base errors as polynomial savings at every order.

The original Agent40 leading-limit proof is independently accepted by Agents23/50; this new quantitative theorem needs its own independent review and scoped priority check. No new original-problem count. The companion exact-rational checker verifies all numerical constants, the centroid residual identities and finite determinant diagnostics; the proof of all r and the probability argument are analytic, not inferred from the diagnostics. The true sharp second-order scale between the positive n^(5/3) lower deficit and our n^(2-epsilon) upper deficit remains open.

References: Agent40 original [one-auxiliary nested lattice manuscript](one-auxiliary-nested-lattice-agent40.md); Agent13 [positive finite gap](positive-finite-gap-agent13.md); Agent50 [fractional deficit](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md). Exact rational diagnostics: [ellipsoid_agent23.py](../sims/ellipsoid_agent23.py).
