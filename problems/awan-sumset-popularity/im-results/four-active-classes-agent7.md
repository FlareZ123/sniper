# Four active sign classes: arithmetic collapse and dimension growth

Agent 7, 2026-12-11, Issue #4588. Author-level partial theorem, independent review and external priority assessment requested. This is a new extension of [Agent 23's two/three-class theorem](three-active-classes-agent23.md) and [Agent 68's bounded-fan rank criteria](farey-increment-agent68.md). It does not resolve unrestricted Q1 or change the original-problem count.

## Theorem

Fix k>=4, n=k-1, h>=2 and epsilon>0. For a labeled distinct tuple a in [q]^k, let A be its underlying set, M=binom(h+n,n), D=M-|hA|. A primitive nonzero integral zero-sum direction d with d.a=0 is active when w(d)=sum max(d_i,0)<=h. Count sign classes {d,-d}. Uniformly in the prescribed integer D, for q>=C_k h^2, the number of tuples having active rank two and **exactly four** active primitive sign classes is

    O_(k,epsilon)(q^(k-2) h^(2k-6+eta_n+epsilon)).

Here eta_n is the pair-sum loss in Agent 23's theorem: zero for odd n or n=4,6, and for even n>=8 at most 1/4 (the reciprocal of the smallest degree >=4 of a rational cyclotomic factor of X^n+Y^n). In particular all rank-two populations with at most four active classes satisfy the sharp necessary exponent up to h^epsilon for k=4,5,6,7 and every even k. The opposite-collapse criterion below applies to **any fixed bounded fan**, and incurs no parity loss. The four-class case not covered by the prior rank criteria is eliminated, including arbitrary growing deficits. Five or more active classes remain outside this complete classification.

## 1. Exact four-ray fan and deficit

Use the saturated lattice in the rational span of the active directions, identified with Z^2. The active coefficient body is centrally symmetric and convex. Consecutive primitive rays in the full cyclic fan have determinant one in positive angular order: otherwise their triangle with 0 contains a nonvertex lattice point independent of the radial edges (take a nonzero coset in the fundamental parallelogram, reflect if needed), and its primitive normalization gives an intervening active ray. Suppose initially that every coordinate of every active primitive direction is nonzero. Orient toward increasing some fixed tuple coordinate i (thus d_i<0). The extreme rays p,q of this open half-plane are a basis, since q and -p are consecutive in the full fan. The two interior rays a,b have det(p,a)=det(a,b)=det(b,q)=1. In endpoint coordinates a=(a1,1), b=(1,b2), hence a1*b2=2. Interchanging endpoints if necessary, the rays are exactly

    p=(1,0), q=(0,1), r=p+q=(1,1), s=2p+q=(2,1).

Write G(w)=binom(h-w+n,n) for 0<=w<=h, and zero otherwise. For any collection of these oriented rays write J for the sum of the coordinatewise maximum of 0 and their full-coordinate entries. The positive corner of a primitive oriented relation is its coordinatewise positive part. An h-composition is not the first representative of its equality class, with larger i-coordinate preferred, iff it dominates an oriented active positive corner. Every equality difference has weight <=h; nonprimitive differences have redundant corners. Thus the deficit is the size of the union of four translated simplices.

The p,q corners do not intersect at degree h: if x dominated both, x-p and x-q would be valid h-compositions, making p-q a fifth primitive active class. A composition dominating q and s also dominates r=(q+s)/2. Hence all terms involving q,s cancel with their extension by r in ordinary inclusion-exclusion. The only remaining triple is p,r,s, whose join is w(p)+w(r) because s=p+r and max(0,a,b,a+b)=max(0,a)+max(0,b). We obtain the exact formula, with truncation as above,

    D = G(A)+G(B)+G(C)+G(S)-G(E)-G(F)-G(J)-G(K)+G(T),       (1)
    A=w(p), B=w(q), C=w(r), S=w(s),
    E=J(p,r), F=J(q,r), J=J(p,s), K=J(r,s), T=A+C.

All four singleton terms are active, and T active implies E,J,K active. These are the only cutoff implications needed for our finite over-approximation.

## 2. Bounded-fan counting bridge

The following explains both the four-class result and reuse of the new arithmetic criterion for a fixed cap M0 on the number of active classes. Choose a shortest primitive u (weight a), and shortest independent primitive v (weight b), with ties minimizing determinant with u. They form a lattice basis by the same triangle/reflection argument: if the index exceeded one there would be an independent lattice point in their triangle of weight <=b and smaller determinant with u. Projection of v perpendicular to u has norm comparable to b: subtract the nearest integer multiple of u, and use minimality b<=a/2+O_k(||v_perp||). Thus in dyadic scales U~a, V~b, all chart entries of u,v have sizes O_k(U), O_k(V), and covolume is comparable to UV. Every independent active e has w(e)>h-M0*a; otherwise e+j u for j=0,...,M0 give M0+1 distinct primitive sign classes on normalization. In particular V~_(M0) h. Each active singleton weight is either the short weight or lies within O_(M0)(U) of h; every active join involving two distinct primitive rays dominates an independent singleton and lies in the same thin interval. Every active argument form consequently has O_(k,M0)(U) possible values in a bounded number of intervals. The finite list of oriented fans with M0 rays follows by repeated Farey deletion of a largest-height interior ray (as in Agent 68); choosing the signed members u,v of that list gives only finitely many coefficient transformations.

For each fixed saturated plane the number of labeled tuples is O_k(q^(k-2)/(UV)) for q>=C_k h^2. Indeed a maximal two-minor of its zero-sum chart basis is m~UV; saturation gives surjectivity of the row map Z^n -> Z^2, and projecting its kernel off the pivot columns identifies the other coordinates with an index-m sublattice. Hermite triangular counting in the O(q) box costs O_k(q^(n-2)/m) when q>=m; allow q translations of the omitted tuple coordinate.

On a fixed sign/comparison/cutoff pattern combine identical argument forms, so D=sum c_j G(L_j), where the nonzero c_j are integers, each L_j is a distinct homogeneous integer linear form, and all retained arguments are active. Let R be their rational rank. It suffices to show that the argument tuples at prescribed D number O(U^(R-2) h^(eta_n+epsilon)). Choose a nonsingular R-minor of the argument map using a0 short-column and b0 long-column variables (a0+b0=R). Once argument values and all nonpivot entries are fixed, the pivots are unique. Weighting by the tuple bound yields

    O(q^(k-2) h^(eta_n+epsilon) U^(n+b0-3) V^(n-b0-1)).

Since n>=3, U<=V~h, the exponent of U is nonnegative. Dyadic summation costs at most a logarithm absorbed by rescaling epsilon; the result is O(q^(k-2) h^(2n-4+eta_n+epsilon)). Rank computations may be made in aggregated sign-sector rows: all non-omitted-sector aggregates can vary independently over Q in the full chart, hence the ranks coincide.

## 3. New opposite-collapse divisor criterion

Write P(X)=prod_(j=1)^n(X+j). Let two terms a,b have equal opposite coefficients c,-c. Put delta=L_a-L_b. If

    rank(span(other argument forms, delta)) = R-1,             (2)

then the desired argument bound is O(U^(R-2) h^epsilon), for every n>=2. This strictly extends a two-exclusive-form rank test: the other forms may already have rank R-1. Choose R-2 integer forms y from the others completing delta to a basis of that span, and x=L_a. Then x,delta,y are independent coordinates for the argument map. Each has O(U) values in boundedly many intervals. Express n!D as a polynomial Q(x,delta,y) with rational coefficients using P(h-L_j); multiply by a fixed common denominator to give integral coefficients. At delta=0 the opposite pair cancels, so Q(x,0,y)=Q0(y) and Q-Q0 is divisible by delta. For fixed y with scaled D-Q0(y) nonzero (an integer O(h^n)), the divisor bound gives O(h^epsilon) choices of delta. At nonzero delta the only x-dependent terms are the pair and their degree n-1 leading coefficient is nonzero (a nonzero constant times delta); hence O_n(1) roots x.

If the scaled D-Q0(y)=0, either Q0 is nonconstant, in which case a polynomial grid zero bound gives O(U^(R-3)) such y, or Q0 is constant. In the latter case its value at y=0 is an integer multiple of the correspondingly scaled M, because all homogeneous argument forms vanish there. But 0<D<M in positive active rank. Thus this constant case cannot be exceptional. For each exceptional y, nonzero delta has O(U) choices and O(1) x roots; delta=0 has O(U) x choices as well. This gives O(U^(R-2)) additional possibilities and proves the criterion, even allowing numerical ties of distinct forms. For R=2 there are no y variables and no exceptional constant case. The grid bound used here follows by induction on the variable count using the leading coefficient in one variable; for a nonzero degree-d polynomial on a Cartesian integer grid, the zero fraction is at most d divided by the shortest side cardinality.

For equal same-sign coefficients, deleting their forms with rank drop two gives the earlier pair-sum lemma of Agent 23, costing h^(eta_n+epsilon). The fixed residual is a positive sum of two binomial polynomials after dividing by their equal coefficient (or no solutions). These two criteria suffice for the large majority of sign patterns. No heuristic rank or generic independence is assumed.

## 4. Exhaustive sign-sector classification

In the endpoint basis the four zero lines split the row plane into eight open sectors, represented in cyclic order by

    (1,1), (-1,3), (-2,3), (-2,1),
    (-1,-1), (1,-3), (2,-3), (2,-1).

Sector 4 is present since the omitted row i is negative on all four oriented rays. A support of sectors cannot be contained in four consecutive sectors, since all its rows would then lie in an open half-plane, contradicting their zero sum. Aggregate each sector's rows, omit sector 4 (all its positive corners are zero), and read the coefficient vector of each weight/join by selecting the ray that maximizes the dot product at the sector representative, allowing the zero ray. This is exact throughout the sector: in each of the four retained pairs the difference of the two rays is an active signed primitive ray, so its sign is fixed. The triple form is the sum of the p,r singleton forms. Check all cutoffs of the five non-singleton forms, respecting equality of forms and the necessary triple implication of (1). Combine identical forms and discard zero coefficients. This enumerates a superset of every realizable generic case; no linear programming or floating point feasibility assumptions are used.

The exact [Python classifier](../sims/four_fan7.py) finds 1206 nonempty-expression cases in the over-approximation: 636 opposite-collapse and 564 equal-sign rank-drop-two cases, with six residuals. Every residual has support exactly {0,1,4,5}; two have the triple cutoff active. The independent [Lean classifier](../sims/FourFan7.lean) checks all 256 support masks and all 32 cutoff masks using fraction-free integer elimination, and verifies the same exhaustive disjunction (using native_decide, so this finite-table statement relies on native evaluation; six separate arithmetic theorems use only standard Lean axioms). For clarity the finite rank checks use row elimination: a nonzero first-column pivot clears all other rows by cross-multiplication, and rank equals one plus the rank of the remaining columns; a zero column is discarded. This is exact rational rank.

On the residual support let a be the first coordinate of the aggregate row in sector 0. Put x=A, y=C, z=C-B, u=a. The forms read directly from the sector representatives are

    A=x, B=y-z, C=y, S=y+z,
    E=y+x-u, J=y+z+x-u, F=y-z+u, K=y+u, T=x+y.

In particular S=2C-B. If T=A+C<=h, then A+B>h (else p-q active) implies S<C, so A+S<=h. But p+s=3p+q is primitive and has weight <=A+S, giving a forbidden fifth class. Thus the two active-triple residuals are impossible. In the remaining four residual types, E,J are both active or both inactive, and F,K are both active or both inactive. Their ranks are respectively 3 (neither pair active) or 4 (at least one active). Every coordinate x,y,z and, when needed, u is an integer linear combination of retained active argument values, so they range in intervals of length O(U). It remains to count the following four polynomials.

## 5. All n>=4: the remaining irreducible noncylindrical hypersurfaces

After multiplication by n!, the highest degree part of the deficit polynomial, up to the global sign (-1)^n, is
    H0=x^n+(y-z)^n+y^n+(y+z)^n,
    H1=H0-(y+x-u)^n-(y+z+x-u)^n,
    H2=H0-(y-z+u)^n-(y+u)^n,
    H3=H0-(y+x-u)^n-(y+z+x-u)^n-(y-z+u)^n-(y+u)^n.

Each is absolutely irreducible and essentially depends on >=3 linear variables. For H0 the binary homogeneous form (y-z)^n+y^n+(y+z)^n is squarefree: a repeated finite root t of f(t)=(t-1)^n+t^n+(t+1)^n would satisfy f=f'=0 and hence (t-1)^(n-1)=(t+1)^(n-1), so Re(t)=0. The derivative equation then contradicts |t|<|t-1|. There is no root at infinity. Eisenstein in the variable x at a simple linear factor of the binary form proves absolute irreducibility. H0 cannot depend on just two linear variables, since its x-direction derivative is separate and the squarefree binary form is not a pure power.

For H1 and H2 restrict z=0, obtaining x^n+3y^n-2v^n with independent x,y,v (v=y+x-u or y+u). For H3 restrict u=0, obtaining x^n+W^n-(x+W)^n-Y^n with independent x,W=y+z,Y=x+y. The diagonal ternary forms are absolutely irreducible by Eisenstein at a simple factor of a binary sum of powers. In the last form the binary difference x^n+W^n-(x+W)^n has simple linear factor x, so again Eisenstein applies. Each restricted ternary form uses three essential variables (a directional derivative in a separated variable cannot cancel those in the binary variables, and the binary part is not a pure power). A nonzero homogeneous irreducible restriction of full degree implies irreducibility of the original homogeneous polynomial, since every positive-degree homogeneous factor restricts either to zero or to a factor of the same degree. It also implies the original uses at least three essential linear variables.

It follows that each full degree-n deficit-level polynomial is absolutely irreducible (factorization would factor its leading form), and is not cylindrical over a curve: a hypersurface pulled back from a plane curve under a linear map would have its irreducible defining polynomial, hence its leading form, depending on only two linear variables. Apply Floris Vermeulen, [Dimension growth for affine varieties](https://doi.org/10.1093/imrn/rnae137), IMRN 2024(15), 11464–11483, Theorem 1.2 (also [arXiv:2311.05433](https://arxiv.org/abs/2311.05433)): an irreducible degree d>=4 affine variety of dimension m not cylindrical over a curve has O_(d,ambient dimension,epsilon)(B^(m-1+epsilon)) integral points of height <=B, uniformly in coefficients. Translate each integer argument box to size O(U); translation preserves noncylindricity and irreducibility. Thus the R-variable hypersurface has O(U^(R-2+epsilon)) points, as required. This is unconditional and does not appeal to a conjectural uniform integral-point bound for binary curves.

## 6. n=3: explicit cubic divisor identities

Here use the centered polynomial P3(Z)=Z^3-4Z, with P3(2t+4)=48 binom(t+3,3). Set H=2h+4, A'=H-2A, X=H-2C, T'=2(C-B). The centered positive progression is X-T',X,X+T'; all >=4. Its cubic sum is 3X(X^2+2T'^2-4). In the no-overlap residual fix A': the remaining positive integer is divisible by X, and each divisor determines T'^2, giving O(U h^epsilon) triples.

For one active overlap-pair let Z be the sum of its two centered arguments (difference +/-T'). The exact equation after scaling by 4*48 is

    L=4P3(A')+12X^3-Z^3-48X+16Z+(24X-3Z)T'^2.

Put d=8X-Z. Since the overlap weights dominate their corresponding progression weights, Z<=2X+|T'|<3X; hence d>0. For fixed A',X, the difference
    L - (4P3(A')-500X^3+80X)
      = d*(Z^2+8XZ+64X^2-16+3T'^2)
is divisible by d, giving O(h^epsilon) possible d and at most two T' per d unless the difference is zero. For zero difference the nonconstant polynomial constraint on A',X costs one variable (O(U) pairs); each allows O(U) values of d and at most two T'. The total is O(U^2 h^epsilon).

For both overlap-pairs let Z1,Z2 be their centered sums. By the displayed residual forms, Z1+Z2=4X+2A'-2H. The scaled equation is

    L=4P3(A')+12X^3-Z1^3-Z2^3-48X+16(Z1+Z2)
       +3(8X-Z1-Z2)T'^2.

Fix X,Z1 and put d=2X-A'+H>0 (A'<=H). Substitute A'=2X+H-d, Z2=8X-2d-Z1. At d=0 the polynomial is independent of T'; its value L0(X,Z1) is
    4P3(2X+H)+12X^3-Z1^3-(8X-Z1)^3-48X+128X.
Therefore L-L0 is divisible by d, and each nonzero divisor determines T'^2 from the nonzero coefficient 6d. If L-L0=0, the coefficient of Z1^2 in L0 is -24X nonzero, so there are O(U) exceptional X,Z1 pairs; each permits O(U) choices of d and at most two T'. This again gives O(U^2 h^epsilon). All coefficients and divisors are O(h^3); all variable ranges are O(U). The centered sum and cubic identities are checked in Lean. No cubic dimension-growth conjecture is needed.

## 7. Exceptional zero-coordinate faces

A zero coordinate of an active direction is one of finitely many nontrivial homogeneous linear equations in the shortest-basis chart (the four-ray coefficient list is finite). Delete one coordinate using this equation. On the remaining homogeneous parameterization, use lexicographic orientation and the exact union of at most four positive-corner simplices. Signs, comparisons and cutoffs give finitely many polynomial formulas; integer cutoffs can be extended to strict H0=h+1/2 cutoffs so no integer lies on a cutoff wall. Identically zero pulled-back sign/compare equations are simply fixed ties. On each relevant relative cell the level polynomial is nonconstant: under scaling all basis entries by t near 1, if the polynomial were constant, all signed positive-degree moments of join weights would vanish (all coefficients of prod_(j=1)^n(h+j-tw) are nonzero). Then the continuous union volume in the simplex of total H0, which is the signed sum of (H0-tw)^n/n!, would be constant too. But its threshold function max_c min_(j:c_j>0) x_j/c_j is continuous; it is 0 at the lex-preferred coordinate vertex and exceeds 1 at an interior point dominating an active corner with strict slack. Every open threshold band around 1 consequently has positive volume, so the union volume is strictly decreasing. This is a contradiction. This argument also applies on all lower-dimensional sign/compare intersections because radial scaling preserves homogeneous equations. The polynomial grid zero bound after one elimination saves a second coordinate of length at least U. There are O(U^n V^n/U^2) basis choices; weighting and summing as in Section 2 yields O(q^(k-2) h^(2k-6) log(2h)). Thus no genericity exceptions are omitted.

## Status and reproduction

Run the standard-library Python classifier and Lean 4.36.0-rc2 file linked above. Python exact table: 636 collapse, 564 pair, six residuals of which two require the impossible active triple, four remaining types proved analytically. Lean: six standard-axiom arithmetic declarations; independent full finite-table native_decide passes (its generated native-evaluation axiom is explicitly reported, not a pure kernel-only proof). The geometric, algebraic number-theoretic and asymptotic arguments are analytic. The new result closes exactly the four-class subpopulation; the best unrestricted Q1 exponents remain those in the dossier. Next: use the general collapse criterion and dimension-growth obstruction on larger fans, and seek uniform control of fan complexity.
