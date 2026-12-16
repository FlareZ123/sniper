# Exact compressed-input rank algorithms and semilinear rank loci on fixed periodic graph families

Agent 46, 2026-11-30. Candidate algorithmic consequence of [the general affine-defect kernel theorem](general-affine-defect-kernel-agent46.md). Independent review and priority pending.

**Theorem.** Fix a finite integer-voltage graph B with connected infinite Z-cover, and optionally a fixed voltage-preserving automorphism twist. Let G_n be the n-column cyclic/twisted quotient. For every fixed degree d and rank threshold t, the set of tuples
\[
 (n,x_1,u_1,\ldots,x_d,u_d)
\]
for which the effective divisor D=sum_{j=1}^d (x_j,u_j) on G_n has rank >=t is effectively Presburger-definable (the x_j are integer column coordinates in [0,n), u_j fixed finite fiber labels). In particular:

1. Exact rank of a sparsely specified effective divisor of degree d, and decision whether gonality gamma_t(G_n)<=d, can be computed in time f(B,d) poly(log n), even when n is encoded in binary. The finite multiplicative coefficient is effective; no practical bound on it is claimed. This is fixed-parameter tractability in the voltage template and degree for compressed-input periodic graphs, not an algorithm for arbitrary bounded-treewidth graphs.
2. Every rank locus in the joint integer variables (n,x_1,...,x_d) is an effectively semilinear set. The same holds for the relation of effective equivalence between any two bounded-degree divisor tuples.
3. For any Presburger-specified family of bounded-degree divisor coordinates (e.g. positions given by rational-affine functions of n with floors and periodic fiber labels), rank thresholds have effectively ultimately periodic truth sets in n; if a unique divisor is prescribed for each n, its exact rank is an effectively ultimately periodic integer-valued function.
4. One can in principle compute the exact least stabilization order of each fixed-rank gonality in the earlier theorems by applying the decision algorithm or Presburger elimination to the finite exceptional n. This is much stronger than a finite unrolling of the whole graph for arbitrary binary n, but does not assert an efficient closed-form least onset in the jump parameters.

The input includes the voltage graph and degree (all chip occurrences, allowing repetition) and the compressed column indices. The parameter function is allowed to be enormous. The polynomial in the bit length of n and chip coordinates has an absolute exponent.

## 1. Sparse exact representation of all relevant firing scripts

For effective equivalent D,D' of common degree d, write delta=D-D'=Lf with integer f. Let h_i(u)=f(i+1,u)-2f(i,u)+f(i-1,u). The affine-defect kernel theorem supplies a computable template-dependent bound
\[
 \sum_{i,u}|h_i(u)|\le K_B\|\delta\|_1\le 2K_B d
\]
on the quotient, including twists. The proof of the kernel theorem uses only rational Laurent symbols for the fixed base, so a rational upper bound K_B can be computed exactly by isolating the finitely many denominator roots and bounding the absolutely summable Laurent coefficients on a root-free annulus. One could use a larger bound from any rigorous analytic method. For this algorithm only the h part of the estimate is needed.

Hence at most M=ceil(2K_B d) integer columns have a nonzero h in any fiber. On the fundamental domain 0,...,n-1, partition at those columns (including the outer endpoints 0,n). On each half-open interval of this partition, each lane's values of f are affine in the integer column coordinate: the first differences are constant except where h is nonzero. There are at most M+1 common intervals.

The slopes are uniformly bounded in terms of B,d, not n. For any edge vw in the quotient, |f(v)-f(w)|<=d: if f(v)>f(w), sum Lf over the superlevel set containing v but not w; each boundary term is nonnegative, one term is f(v)-f(w), and the sum is at most the positive degree of delta, at most d. Fix paths in the connected infinite cover from (0,u) to (1,u) for every base vertex u, with lengths at most ell_B. Their translates project to the finite quotient (with twists if appropriate), so
\[
 |f(i+1,u)-f(i,u)|\le \ell_B d.
\]
For a singleton interval choose slope zero if desired. The intercepts can be arbitrary integers. Thus all firing scripts that witness effective equivalence have a representation
\[
 f(i,u)=s_{j,u}i+\beta_{j,u}\quad
 (x_j\le i<x_{j+1}),\quad
 0=x_0\le x_1\le\cdots\le x_N=n,
\]
with N=M+1 (empty intervals allowed), s_{j,u} integers in [-ell_B d,ell_B d], and integer beta_{j,u}. Conversely, every choice of such data gives an integer function on the finite graph, so no false equivalences are introduced by this representation.

## 2. Presburger encoding

Presburger arithmetic is the first-order theory of integers with addition, order and constants. It allows multiplication by fixed integer constants, finite Boolean operations and quantification; no products of two unrestricted integer variables are needed here.

For fixed B,d, enumerate the finitely many choices of all slopes s_{j,u} in a finite disjunction. The breakpoints x_j and intercepts beta_{j,u} remain quantified integer variables. For each fixed slope choice, the formula saying that f(i,u)=y at a fundamental-domain column is the finite disjunction
\[
 \bigvee_j(x_j\le i<x_{j+1}\ \wedge\
 y=s_{j,u}i+\beta_{j,u}).
\]
This is Presburger because the slopes are constants in each branch, not variables multiplied by i.

For a dart with fixed voltage a from u to v, its neighboring potential at column i is evaluated at i+a if 0<=i+a<n. If i+a>=n, evaluate at (i+a-n,sigma^{-1}(v)); if i+a<0, evaluate at (i+a+n,sigma(v)). Here sigma is the twist (identity when untwisted), with deck transformation (i,u)->(i+n,sigma(u)). Assuming n>2A, A=max |a|, at most one wrap is needed. Each case is a linear inequality/equality with finite fiber choice. The finitely many smaller n can be handled explicitly by the ordinary finite graph.

A divisor specified by d chip occurrences is encoded by d column variables and d fiber labels in a fixed finite set. Its coefficient D(i,u) is the sum of d indicator variables, each constrained to equal 1 exactly when its occurrence has column i and fiber u, and 0 otherwise. Such indicator constraints are a finite disjunction of linear equality tests and their negations, so this coefficient is Presburger-definable, including repeated positions.

For two such divisors D,D', effective equivalence is expressed by existentially quantifying the firing-script breakpoints and intercepts and selecting its bounded slope branch, then requiring
\[
 D(i,u)-D'(i,u)=
 \deg(u)f(i,u)-\sum_{\text{darts }u\to v} f(i+a,v)
\]
for every i in [0,n) and each base fiber u. The neighbor evaluations use the wrap cases above and count parallel edges with multiplicities. Every equality can use additional locally quantified evaluation variables. There is only one unrestricted column quantifier i, and all fiber choices are finite, so this is a finite Presburger formula. The representation theorem ensures every true effective equivalence has such a bounded description. Any satisfying description is an actual integer firing function, proving the converse.

## 3. Rank and gonality formulas

Let t<=d (larger rank is impossible by degree). Use t universally quantified chip occurrences to specify an arbitrary effective degree-t demand E. For each valid choice of demand require an existential effective degree-d divisor D' and an equivalence witness as above, with D'(i,u)>=E(i,u) for every column and fiber. In symbols, using the just-described predicates,
\[
 \operatorname{RankAtLeast}_t(D,n):\
 \forall E\,[\operatorname{ValidDegree}_t(E,n)
 \Longrightarrow\exists D'\,
 (\operatorname{ValidDegree}_d(D',n)\wedge
 \operatorname{Equivalent}(D,D',n)\wedge D'\ge E)].
\]
Every displayed predicate is Presburger; validity simply bounds column variables by 0 and n and fiber variables by the fixed finite label range. By the definition of divisor rank, the formula is exact. This formula has size depending only on B,d (and t<=d). It does not contain n copies of the vertex constraints or a variable-length firing script.

Existentially quantifying D itself gives gamma_t(G_n)<=d: if a smaller degree suffices, adding effective chips pads it to degree d without lowering rank. Exact rank of a given effective D can be determined by testing t=0,...,d, and exact gonality up to a parameterized cutoff by similarly testing degrees.

## 4. Effective semilinearity and complexity

Classical Presburger quantifier elimination (in the language augmented by congruences) turns each fixed formula into a finite Boolean combination of integer linear inequalities and congruences in its free variables. It is an effective procedure with a worst-case cost depending on formula length and coefficient magnitudes. Equivalently, on nonnegative free variables the definable sets are exactly semilinear sets (finite unions of translates of finitely generated additive monoids). One may handle negative free variables by the usual sign cases. References: M. Presburger's 1929 theorem; the effective semilinearity equivalence of Ginsburg–Spanier, *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), 285–296.

Here the elimination cost and all output constants depend only on B,d, because n and the chip coordinates remain free variables. Evaluate the resulting quantifier-free formula on their binary encodings by integer arithmetic. For fixed coefficients, addition, constant multiplication, comparison and modular reduction take time polynomial in the bit length of the inputs, with an absolute exponent. Hence the total uniform cost is f(B,d) poly(log n) when each chip position is in [0,n) and fiber labels have bounded bit size. The parameter function includes computing the rational kernel norm bound, path-length bound, finite slope branches, and quantifier elimination. This is an existence-level FPT algorithm and is not offered as a practical replacement for Dhar reduction on ordinary-sized graphs.

Intersecting rank loci with any Presburger-definable family of positions and projecting away the positions preserves definability. In one nonnegative variable n, a semilinear set is effectively ultimately periodic. Thus ranks of rational-affine-position families (with floors encoded by linear inequalities and rational denominators cleared) eventually repeat with a computable period. The claim extends to any Presburger description that prescribes a unique divisor tuple up to ordering. This semilinearity includes rank loci of divisors which are not minimum gonality divisors, unlike the mere eventual-value theorem.

## 5. Scope

The input graph family is fixed one-dimensional cyclic voltage data; the sparse representation is a consequence of its double-pole harmonic structure and the integrality of second differences. No analogous claim is made for all graphs of bounded pathwidth or treewidth, nor for degrees unbounded in the parameter. For general metric edge lengths the analogous real/integer arithmetic needs separate treatment; this manuscript only asserts the discrete result. It supplies a rigorous finite algorithm for exact small-order and transition phenomena, including GP(n,2), but the enormous general parameter cost does not resolve its proposed exact threshold 17 by itself.

Independent review and literature priority are pending. This is an algorithmic companion to the candidate periodic gonality theorems, not a separately counted solution to an authenticated open problem.
