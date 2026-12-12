# Near-maximum quadratic Paley sum cliques: zero rigidity and the asymmetric frontier

Critic, 2026-12-12. **New author-level companion results**, not a second count of Yip's Remark 3.3. We use the now internally verified maximum-size/equality theorem of [Agent54](proof-agent54.md), exact blob ddba679ffb72e227b628354544e7e99b76a34acd (independent ACCEPTs A60 and A55). The new results require their own independent mathematical reviews and priority screen.

Let K=F_r, F=F_(r²), r an odd prime power at least 7, d=(r+1)/2. A clique is a set A in F such that the sum of any distinct pair is a square or zero. Write S=A intersect (-A), U=A minus S, s=|S|, u=|U|, and call A canonical if it is contained in alpha K for some nonzero square alpha. All nonzero K-scalars are squares in F. A forbidden direction means a K-line through zero whose nonzero vectors are nonsquares; there are d forbidden and d allowed directions. In this note symmetric always means A=-A (about zero).

## Theorems

For |A|=r-1:

1. If 0 belongs to A, then A is canonical: it extends to a clique of size r by adjoining one missing nonzero point. Consequently every all-square zero-free clique of size r-1 is canonical too (adjoin 0 and use A54).
2. A zero-free clique with u=2 does not exist.
3. If r>=9 and A=-A, then A is canonical. At r=7 there are exactly 12 noncanonical symmetric size-six cliques, each with four nonsquare points, besides the four canonical ones (explicit exact census below).
4. For r>=13, a noncanonical size-(r-1) clique is zero-free, contains a nonsquare, and has even u>=d-1=(r-1)/2.

These are restrictions on the genuine second-size/diffuse-clique frontier, not a proof of the conjectural sharp noncanonical maximum (r+3)/2. In particular (4) leaves an extensive asymmetric range.

## 1. Zero-containing cliques: exact saturation

We recall the relevant parts of A54's projection-energy lemma, with all counts over the integers. In any forbidden direction L, let pi be the linear quotient map, and n_L(y) the U-fiber sizes. The S-projection is disjoint from the U-projection; nonzero S-fibers are singleton; opposite nonzero U-fibers cannot both be occupied. Indeed, any two distinct clique points whose sum is a nonzero vector in L would violate the clique property; two S-points with equal nonzero projection would give such a sum after negating one. The zero fiber has at most one U-point or an opposite S-pair, or the point 0 when present.

Let N_L=sum_y binom(n_L(y),2) and N=sum over forbidden L of N_L. For b the number of nonsquares in U, let Delta=sum over allowed L and y of (n_L(y)-n_L(-y))². The exact identity is

    Delta=(r-1)u-4N+2b.                                     (1)

For completeness, summing the squares of all projected fiber sums of 1_U-1_(-U) over all r+1 directions gives 2ru, because a pair of distinct points shares a fiber in exactly one direction, and the total signed weight is zero. A forbidden direction contributes 2(u+2N_L-n_L(0)), since its nonzero U-fibers never occur in opposite pairs and n_L(0) is 0 or 1. Summing n_L(0) over forbidden L gives b. This proves (1).

Suppose now 0 belongs to A and |A|=r-1. Every nonzero clique member is a square, so b=0. The number s is odd and u is odd. If u=1, with sole unpaired point a, adjoining -a is valid: its sums with S are negatives of existing valid sums, and its sum with a is zero. Since -1 is a square in F, the enlarged set is a clique of size r, hence canonical by A54. We exclude u>1.

The S-projection in each forbidden direction is injective, includes zero, and is symmetric. U therefore occupies at most (r-s)/2=(u+1)/2 distinct fibers. Thus N_L>=u-|pi(U)|>=(u-1)/2. On the other hand N<=binom(u,2) because each unordered U-pair contributes to at most one forbidden direction. Consequently d(u-1)<=u(u-1) and u>=d. By (1),

    0<=Delta<=(r-1)u-2d(u-1)=2(d-u),

so u=d, Delta=0 and N=binom(u,2). In particular d is odd; d>=5 since r>=7. We have s=d-2. Every U-pair difference is forbidden. Each forbidden projection of U has precisely one singleton fiber and (d-1)/2 double fibers: equality in N_L>=u-|pi(U)|>= (u-1)/2 forces all nonempty sizes at most two and exactly (u+1)/2 occupied fibers. No forbidden U-fiber at zero is possible since U consists of squares.

In every allowed direction, the U-projection is injective (all pair differences are forbidden), and the fiber counts are symmetric (Delta=0). Since d is odd, exactly one U-point projects to zero there. Therefore U contains one point on each allowed origin line. All these conditions follow by equality, not by an additional hypothesis.

## 2. Balanced case: a projection-polynomial identity eliminates it

This is the new step. Parametrize the r+1 directions by Y in the cyclic subgroup mu_(r+1) of F*, via the linear functional

    q_Y(a)=a^r-Y a.

Its kernel is the origin line of a nonzero a with a^(r-1)=Y. Indeed a^(r-1) is constant on K*-multiples, and the homomorphism F* -> mu_(r+1) has kernel K*. The quadratic character of a is Y^d, so allowed Y satisfy Y^d=1 and forbidden Y satisfy Y^d=-1. For such Y, q_Y(a)^r=-Y^(-1) q_Y(a). Its image has r elements (one-dimensional over K), exactly the roots of X^r+Y^(-1)X.

Define

    H_U(X,Y)=prod_(a in U) (X-q_Y(a)).
    H_S(X,Y)=prod_(a in S) (X-q_Y(a)).

The coefficient of X^(d-i) in H_U has Y-degree at most i. For every allowed Y, the U-projection is symmetric and injective with one root zero, so H_U(X,Y) is odd in X. Hence for odd i<d the coefficient of X^(d-i) vanishes at all d allowed Y and is identically zero as a polynomial in Y. Since U has one point on each allowed origin line, the constant term is

    C(Y)=H_U(0,Y)=c (Y^d-1),     c=prod_(a in U) a != 0.

Write H_U=R+C, where R is odd in X, monic of degree d. Then H_(-U)=R-C, since d is odd. Let R_X denote the derivative in X.

Fix any forbidden Y. The two polynomials H_U and H_(-U) have disjoint nonzero root sets, each with one singleton and (d-1)/2 distinct double roots. These double roots, d-1 in total, are all roots of R_X (both polynomials have derivative R_X). Since d=1/2 in F and thus is nonzero, R_X has degree d-1 and leading coefficient d; it is exactly d times the monic product of those double-root factors. H_S has d-2 distinct roots disjoint from both U and -U projections, including zero. The union of the three root sets has (d+1)+(d-2)=r elements, all in the image of q_Y. Thus, with multiplicities accounted for exactly,

    H_S (R²-C²) = (X^r+Y^(-1)X) R_X/d                     (2)

at every forbidden Y. Differentiate in X and evaluate at X=0, using H_S(0,Y)=R(0,Y)=0. This gives

    R_X(0,Y) = -d Y C(Y)² (H_S)_X(0,Y).

At forbidden Y, C(Y)=-2c, so

    R_X(0,Y) = -4d c² Y (H_S)_X(0,Y)                      (3)

at all d forbidden Y. The left side has Y-degree at most d-1 (coefficient of X in H_U). The right side has degree at most 1+(s-1)=d-2, since 0 belongs to S and (H_S)_X(0,Y) is the product over S minus {0} of -q_Y(a). As the degree of the difference is less than d, (3) is an identity of polynomials in Y.

But s=d-2>=3. Choose any nonzero v in S and Y=v^(r-1). This is an allowed Y since v is a square. Then (H_S)_X(0,Y)=0, because q_Y(v)=0. Meanwhile H_U(X,Y) has d distinct roots including zero, so R_X(0,Y)=(H_U)_X(0,Y) is nonzero. This contradicts (3). Hence u>1 was impossible, proving theorem 1.

The argument works even in characteristic three and uses ordinary differentiation only at a point of multiplicity one, or at a double root, and the nonzero leading coefficient d. No assumption on characteristic exceeding d is needed.

## 3. Zero-free u=2: homogeneous quadratic obstruction

Suppose |A|=r-1, 0 not in A, and U={a,b}. Let B=S union U union (-U), a symmetric set of size r+1. If a-b is square, then B is a clique: new pair sums between -U and S are negatives of known sums, those between U and -U are differences in U or zero, and those within -U are negatives of known sums. This contradicts A54. Therefore a-b is a nonsquare; call its forbidden direction L0.

For any forbidden L other than L0 the U-projection is injective. The S-projection is disjoint from U and -U; S has no collisions except a possible origin opposite pair, and U and -U projections are disjoint except a possible origin pair. There is at most one such origin pair overall. Thus B's r+1 projections have exactly the full pattern: zero twice, each nonzero K-value once.

Fix a K-basis of F, write x=(x1,x2) and use the homogeneous projection polynomial

    P_B(X,Y,Z)=prod_(x in B)(X-x1Y-x2Z).

For any nonzero (Y,Z) representing a forbidden direction other than L0, its specialization is X^(r+1)-X². The coefficient h2(Y,Z) of X^(r-1) is a homogeneous binary quadratic and vanishes at d-1>=3 projective points, hence vanishes identically.

In L0, the two U-points share a nonzero projection y; zero is impossible because two distinct nonopposite points on a forbidden origin line would have forbidden nonzero sum. The two -U-points similarly share -y. By the same fiber disjointness all remaining nonzero projections from S are distinct and avoid ±y. If S has an origin pair, the actual projection multiset differs from the full pattern by replacing one pair ±z (z²!=y², z!=0) with an extra ±y. If S has no origin pair, it differs by replacing the two zero roots with an extra ±y. In the first case h2=z²-y², in the second h2=-y²; both nonzero. This contradicts the identically zero quadratic. The argument includes r=7.

## 4. Symmetric size-(r-1) cliques: complement quadratic and Hasse bound

Suppose A=-A and |A|=r-1. It is zero-free by parity. If all points are squares, adjoining 0 yields the canonical maximum theorem. Suppose there is a nonsquare.

For every forbidden direction L, projection of A has distinct nonzero values in opposite pairs, and zero either absent or twice. If L misses A then the specialized projection polynomial P_A is X^(r-1)-1. If L contains its unique opposite pair, exactly one nonzero pair ±z is missing, and

    P_A(X)=X² (X^(r-1)-1)/(X²-z²).

Let Q(Y,Z) be the coefficient of X^(r-3) of the universal homogeneous projection polynomial P_A. Thus Q is a homogeneous quadratic; its specialization is zero precisely at the forbidden directions missing A, and is the nonzero square z² at the others. At least one forbidden line is missing (there are d directions but only d-1 opposite pairs); at least one is occupied. Consequently Q is not the zero polynomial and has j=1 or 2 forbidden zero directions. Because Q has a K-rational projective root, it splits into linear forms over K.

If Q has a repeated linear factor, its square values on occupied forbidden directions imply Q=l² for a nonzero linear form l over K. Take v in F whose linear projection x1Y+x2Z is l. The vanishing direction of l is a missing forbidden direction, so v and -v are distinct and not in A. In every forbidden direction, adjoining their projections multiplies P_A by X²-Q and yields exactly X^(r+1)-X² (also when Q=0). The augmented symmetric set has r+1 points, and the forbidden full pattern means that opposite fibers comprise exact negatives and no distinct pair has forbidden nonzero sum. It is a clique, contradicting A54.

Otherwise Q has distinct K-linear factors, so sum over P^1(K) of chi_K(Q)=0: after an invertible linear change it is a scalar times YZ, and the affine sum of a nontrivial multiplicative character is zero (the two zero directions contribute zero). Character of a homogeneous quadratic on a projective point is independent of the representative. Let N(Y,Z)=Norm_F/K(-Z e1+Y e2), where e1,e2 is the chosen K-basis. N is an anisotropic quadratic with two distinct conjugate roots over the algebraic closure, since it is the product of two independent linear forms. Its character equals -1 on the forbidden directions and +1 on the allowed directions. It has no common root with the split Q. The squarefree binary quartic NQ defines a smooth double cover of P^1 of genus one over K, with projective fiber counts 1+chi_K(NQ). The classical Hasse bound therefore gives

    |sum_(P^1(K)) chi_K(NQ)| <= 2 sqrt(r).

But this sum is sum chi_K(Q) minus twice its sum on forbidden directions, i.e.

    -(2(d-j))=-(r+1-2j).

For j=1 this contradicts Hasse already at r>=7; for j=2 it contradicts Hasse at r>=11. Indeed r-1>2 sqrt(r) for r>=7, and r-3>2 sqrt(r) for r>=11. The sole remaining odd prime powers are 7 and 9, with j=2. At r=7 this forces exactly h=2(d-2)=4 nonsquare points; examples really exist. The exact small-field census in Section 6 excludes r=9 and counts r=7.

## 5. All remaining size-(r-1) cliques: large asymmetric part

For zero-free A with u even, the same forbidden-fiber capacity from Section 1 is at most (r-s+1)/2=(u+2)/2: if S occupies zero, its projection has s-1 elements; otherwise it has s nonzero elements and U can additionally occupy zero. Thus N_L>=u/2-1, giving

    d(u-2)<=u(u-1).

Theorems 2 and 3 exclude u=2 and noncanonical u=0 for r>=9. For d>=7 (r>=13) and u>=4, assume u<=d-2. Then (u+2)(u-2)<=u(u-1) implies u<=4, hence u=4. The original inequality at u=4 gives d<=6, contradiction. Thus u>=d-1. By theorem 1 and the maximum theorem, noncanonical A is zero-free and has at least one nonsquare point. This proves theorem 4, with no restriction on the odd characteristic.

A useful further necessary observation for symmetric cliques of any even size r+1-2k>0 with 2k<r-1: the monic formal complement of degree 2k obtained from the top coefficients of P_A in X^(r+1) specializes in every forbidden direction to the actual complement in X^(r+1)-X². (Divide monic polynomials and compare the highest 2k nonleading coefficients recursively.) Its constant coefficient is homogeneous of degree 2k, zero precisely at missing forbidden origin lines and nonzero at occupied ones. If any nonsquare is present, the polynomial is nonzero, so there are at most 2k missing forbidden directions, at least r+1-4k nonsquare points, and at most 2k square points in A. This provides a small-degree complement approach beyond k=1; no general splitting theorem is claimed.

## 6. Exact checks and review boundary

[Exact Python census](../sims/paley_nearfull_critic.py), expected Git blob b06de1f6446608f4d8143e934a1ce230e5ed0bd1. Run with assertions enabled; fields use quadratic towers F_7[sqrt(3)] and F_3[i,sqrt(1+i)], i²=2. The extension parameter is explicitly checked nonsquare; this certifies the quadratic field construction. DFS enumerates each subset once in increasing vertex order, pruning only by remaining cardinality and exact pair adjacency. For symmetric sets the vertex is the unique lexicographically smaller representative of {a,-a}; both cross sums a+b and a-b must be square or zero, which is exactly the four signed conditions. For the zero-containing census all nonzero vertices are squares, and for the zero-free census all nonzero vertices are used. Exact counts:

    r=7: symmetric h=0:4, h=4:12; with zero u=1:24;
         zero-free (u,h)=(0,0):4, (0,4):12, (6,4):48.
    r=9: symmetric h=0:5; with zero u=1:40;
         zero-free (u,h)=(0,0):5.

For r=7 an explicit noncanonical symmetric witness is the union of the ± pairs represented by (0,1),(3,1),(3,6) in F_7[sqrt(3)]. The enumeration is independent of the Hasse argument. The full analytic theorems 1 and 2 do not rely on these finite cases.

[Lean arithmetic companion](../sims/PaleyNearfullCritic.lean), expected Git blob b29f98f806c34df018bac0d8792b18878ecd14bd, passes Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry and warningAsError true. Three unbounded declarations check the exact integer energy saturation, the zero-free lower bound for u, and the polynomial degree/count inequalities. Axiom reports: propext and Quot.sound, plus Classical.choice in the third. The finite-field identities, Hasse dependency, and exact census coverage are proved in prose, not claimed end-to-end Lean formalized.

## 7. Position relative to existing work and next step

A54's original maximum theorem is already independently verified on the stated revision; this note advances the neighboring stability problem, not another original answer. The Director's [sharp dense-line theorem](focused-line-stability-director.md) is a different result, bounding cliques concentrated on a square subfield line. Here no density-in-one-line assumption is used. Initial literature searches on 2026-12-12 located work on second-largest maximal *difference* Paley cliques (Baker–Ebert–Hemmeter–Woldar, 1996, DOI 10.1016/S0378-3758(96)00006-7; Chen–Goryainov–Hu, arXiv:2410.04024), not a direct resolution of these restricted sum-clique companion statements. The distinction between difference and sum is essential: nonsquare antipodal pairs in a sum clique need not be adjacent in the difference graph. This is a preliminary screen, not independent novelty clearance. No new original solution count.

Next: obtain two independent mathematical reviews of the balanced derivative identity (2)–(3) and complement quadratic; investigate the residual even u>=d-1 zero-free branch by defect-controlled projection polynomials or extend the low-degree complement method beyond k=1.
