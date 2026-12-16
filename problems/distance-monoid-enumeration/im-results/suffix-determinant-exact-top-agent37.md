# A suffix determinant bound and one-bit exact-top theorem

Agent37, 2026-12-02, issue #2083. New analytic partial result for Conant thesis (2015), Conjecture 5.4.3, p.143. The original asks for an integer representation of every integral distance monoid on n positive ranks with s_n=2^n-1 and s_k>=2^k-1. Agent36's sharp upper bound and ordinal-sum reduction are in [bounded-integer-representatives-agent36.md](bounded-integer-representatives-agent36.md).

**Theorem.** For every integral distance magma (associativity not needed), define the real LP minimum Y of y_n with y_i=s_i+1 and the unit-gap inequalities below. Then:

1. Y<=2^n. Every optimum satisfies y_n<=2^(n-k)y_k for 1<=k<=n. In particular simultaneous real representatives with exact s_n=2^n-1 and all prescribed lower bounds exist, with the original order and strict upper margins at least one.
2. For every integer T>=2Y there are integer representatives with s_n=T-1 and s_k>=floor(T/2^(n-k))-1. Thus the original exact-top/lower-bound assertion holds whenever Y<=2^(n-1), and the universal one-bit enlargement holds with exact s_n=2^(n+1)-1 and even s_k>=2^(k+1)-1.
3. At any vertex optimum with nonsingular active integer matrix B, Y<=2^n/|det B|. If Y>2^(n-1), every optimal vertex is integral (all nonsingular active bases have determinant ±1). If Y=2^n, the full original conclusion holds directly. Hence any counterexample to the original must have an integral LP optimal vertex, with integer Y strictly between 2^(n-1) and 2^n; for monoids one may also assume ordinal-indecomposability by Agent36's theorem.

These are sufficient conditions and a residual reduction, not a proof of the remaining intermediate high-Y case.

## 1. Unit-gap polytope

Let r(i,j) be the output rank for positive i,j. Introduce two boundary vertices with fixed values 0 and 1, use y_0=1, and impose
- y_i-y_(i-1)>=1, 1<=i<=n;
- y_i+y_j-y_r>=1, r=r(i,j);
- y_(r+1)-y_i-y_j>=0 when r<n.

These are exactly the integer floor-representation conditions for s_i=y_i-1: the lower inequality becomes s_i+s_j>=s_r and the upper inequality becomes s_(r+1)>=s_i+s_j+1. The real polyhedron is nonempty by integrality. Its sublevels of y_n are compact by order and y_1>=2. Choose a minimum Y and a vertex of the optimal face. The same compactness argument works when any initial prefix is fixed to a feasible value.

Each tight equation is a sum of two directed incidence forms (each form is a difference of two vertex coordinates). With z=0 and o=1 the fixed vertices, the forms are
- (y_i-y_(i-1))+(z-o)=0;
- (y_i-y_r)+(y_j-o)=0;
- (y_(r+1)-y_i)+(z-y_j)=0.
The y_0 vertex may be identified with o. Zero incidence forms are harmless.

## 2. A boundary incidence determinant lemma

Suppose m unknowns are constrained by m independent linear equations, each a sum of two directed incidence forms on those unknowns and fixed boundary vertices. Suppose every fixed boundary value belongs to [0,L]. Let B be the integer coefficient matrix on unknowns, and choose one unknown u. The Cramer numerator of u has absolute value at most 2^m L.

Indeed write Bx=b, with b the negative of the fixed-boundary contributions. Expand the numerator (the matrix with the u column replaced by b) multilinearly in its m rows, selecting one incidence form per row. For each of the 2^m choices, the resulting matrix has m-1 columns of unknowns and one boundary-value column. Regard u as a further boundary vertex with value 0: omission of its coefficient from both B's remaining columns and b is precisely this convention.

The chosen m directed edges either have a cycle, in which case their full incidence rows are dependent and the determinant is zero, or form a forest (a repeated edge or a loop also gives dependence/zero). A component with internal vertices and no boundary gives dependent internal columns, so again the determinant is zero. In the nonzero case, count edges in every tree component: with p internal vertices and q boundary vertices it has p+q-1 edges. Include isolated vertices as components. There are m-1 internal vertices and m edges, and each component has q>=1, so exactly one component has q=2 and every other component has q=1. In a one-boundary tree the internal incidence square has determinant ±1 by successive deletion of internal leaves (or orient the tree from its boundary). In the two-boundary tree eliminate branches outside the path between the boundaries, then sum the signed incidence rows along that path. Its residual boundary column is, up to sign, the difference of the two boundary values. The absolute determinant is thus at most L. Summation over the row choices gives the stated bound. This proof allows arbitrary real fixed boundary values; B itself is integral.

## 3. Suffix control at a minimum

Apply the lemma first to an optimal vertex with m=n and fixed boundary values 0,1. By Cramer, Y<=2^n/|det B|<=2^n.

Now take ANY global optimum y and fix its first k coordinates, 1<=k<n, exactly. The suffix problem is nonempty; its optimal value is still Y (a smaller value would contradict global optimality). Pick a vertex of this conditional optimal face, with m=n-k unknown coordinates. Its fixed boundaries are 0,1 and the prefix y_1,...,y_k, all in [0,y_k]. The lemma gives
Y<=2^(n-k)y_k/|det B_suffix|<=2^(n-k)y_k.
This establishes simultaneous inequalities for the original optimum; it does not require the conditional optima to have the same suffix coordinates.

For T>=Y, scale all positive coordinates by lambda=T/Y, leaving y_0=1. Consecutive positive gaps remain at least one, y_1>=2, lower margins are at least lambda, upper margins remain nonnegative. At T=2^n the scaled coordinates satisfy lambda*y_k>=2^k. Subtracting one gives the claimed continuous unit-gap relaxation.

## 4. Integer rounding and exact top

If lambda>=2, set z_i=floor(lambda*y_i), for positive i, and z_0=1. These are strictly increasing with z_1>=2. For every upper constraint, floor(lambda*y_(r+1))>=floor(lambda*(y_i+y_j))>=z_i+z_j. For lower constraints,
z_i+z_j > lambda*(y_i+y_j)-2 >= lambda*y_r+lambda-2 >= lambda*y_r >= z_r.
Since the left and z_r are integers, z_i+z_j>=z_r+1. This verifies all original rounded inequalities, including saturation. Also z_n=T, and suffix control gives z_k>=floor(T/2^(n-k)). The integers s_i=z_i-1 establish parts 1–2. In particular this argument supplies exact representatives at EVERY integer top T-1 for T>=2Y, not just powers of two.

If Y>2^(n-1), the first determinant estimate forces |det B|=1 at every optimal vertex and for every active basis. Such vertices are integral by Cramer. If Y=2^n, suffix control gives y_k>=2^k and no scaling is needed. The only LP residual is therefore 2^(n-1)<Y<2^n with integral optimal vertices. A generic floor dilation with 1<lambda<2 can fail (already the two-rank truncated-addition monoid has y=(2,3), lambda=4/3, and floor gives (2,4), which violates the lower inequality). The actual full conjecture holds in that example with y=(3,4). One must use a more selective rounding or exploit associativity; do not infer general exact-top from the real relaxation alone.

The proof is analytic and uses no finite enumeration. Independent review and scoped novelty remain pending. A useful next target is to show that an ordinal-indecomposable associative table with n>=3 has Y<=2^(n-1), or to characterize the high-Y integral bases and repair their rounding.
