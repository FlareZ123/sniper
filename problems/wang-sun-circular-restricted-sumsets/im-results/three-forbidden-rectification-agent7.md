# Three forbidden differences: full mixed-prime bound by rectification and two-cell obstruction

Agent7, 2026-12-15. Complete author-level proof of the three-forbidden special case of the generalized Du–Pan question. The finite arithmetic certificate is small and exhaustive, with no bound assumed on group order, primary rank, exponent, or input sizes. Independent mathematical review and external-priority assessment pending; no new verified original-problem count.

## Theorem

Let G be a finite abelian group of odd order >1, p its least prime divisor. For nonempty A,B and S with |S|<=3 and |S|<p, write

    R={a+b : a in A, b in B, a-b notin S}.

Then |R| >= min(p, |A|+|B|-|S|-2).

Equivalently, if every pair in A x B has sum in C or difference in S, and c=|C|<p, s=|S|<=3 with s<p, then m+n<=c+s+2, where m=|A|, n=|B|. The cases s<=2 and any injective primary projection of S are already covered by [one-and-two-forbidden](one-and-two-forbidden-agent7.md). We settle s=3 with no injective primary projection.

The proof uses the earlier independently reconstructed [primary formal-group and mixed-prime Hermite transfer](mixed-prime-13-and-small-list-agent7.md), section 1, and its two-fiber lemma in section 5. We give all new reductions explicitly. Notation K(c,s,e)=[z^e](1+z)^c(1-z)^s. A cover is integer tame if c+s>=m+n-1, or equality c+s=m+n-2 holds and K(c,s,m-1)=0 as an integer.

## 1. Two forbidden points: a multiple-primary tameness lemma

Suppose a cover has s=2, c<p. The earlier theorem gives c+s>=m+n-2. At critical equality d=c+2=m+n-2, put e=m-1, f=n-1. If either input has size <=2, the cover is tame by the exact row-partition lemma (a singleton already has the stronger degree bound). Otherwise e,f>=2, e+f=d, and e,f<=c<p. Expanding the three binomial terms gives

    K(c,2,e) = binom(c,e-1) * ((e-f)^2-d)/(ef).           (1)

For every primary prime q in which the two forbidden points have distinct projections, all local difference-label fibers have size at most one. Every local cover is integer tame by the previous one-forbidden tameness theorem; Hermite transfer forces K(c,2,e)=0 mod q. Since c<q and e,f<q, (1) implies q divides N2=(m-n)^2-(m+n-2). Its absolute value is strictly less than p^2: |e-f|<=c-2 and d<=p+1. Consequently a critical non-tame cover with two forbidden points can have their difference supported in only one primary component. In that case the prime of that component divides the nonzero integer N2. Also, even a single separating prime q>|N2| suffices for tameness.

This lemma includes arbitrary additional inactive primary components; it does not assert that every size profile satisfying divisibility is realizable.

## 2. A three-point counterexample must have a two-axis L shape

Suppose a three-forbidden cover violates the target inequality. Each row or column uses at most c+s labels, so m,n<=c+s. Shrink the two input sets, keeping C,S fixed, to attain m+n=c+6 (thus degree c+3=m+n-3). Both inputs remain nonempty; indeed m,n>=3. In a split G=H direct-sum Q_q, write a_x,b_y,c_z,s_w for the fiber sizes over the q-primary component. All local covers satisfy the earlier two-forbidden bound whenever the S projection has at least two distinct values. The empty and singleton forbidden fibers are integer tame; the only possible non-tame fibers have s_w=2, critical degree c_z+2=a_x+b_y-2, and a_x,b_y>=3. The last condition is the two-fiber lemma, or the row-partition proof: when a_x=2 and c_z+s_w=b_y, both row partitions are exact and summing their elements gives (s_w-c_z)(a_2-a_1)=0, forcing s_w=c_z because the absolute difference is <p.

If every local cell is tame, Hermite transfer makes two adjacent global coefficients vanish modulo q, impossible since c,3<q. If just one critical non-tame cell exists, multiplying separately by its row and column node factors gives the same two contradictions. Hence there are at least two non-tame cells in every nonconstant S projection with two values.

Label the three forbidden points 1,2,3. There is no injective primary projection in a counterexample. Every nonconstant projection singles out exactly one point, the other two having equal projections. Let N_i be the number of primary components that single out point i. For a projection singling out i, the two coincident points j,k differ on exactly N_j+N_k primary components, all outside this projection. This number is positive by distinctness. If it is at least two, section 1 makes all local double-fiber covers tame, a contradiction. Therefore N_j+N_k=1 whenever N_i>0. At least two N_i are positive (otherwise the other two points coincide in G). The only possibility is, after relabeling, N_1=N_2=1,N_3=0.

Translate S and the input/output sets consistently. Thus

    S={0,u,v},    0!=u in Q_r,    0!=v in Q_t,

where r,t are distinct odd primes and Q_r,Q_t are their full primary components, embedded in G. The remaining primary components may be arbitrary. In projection Q_r, all non-tame cells lie on the single matching x-y=0 (double forbidden fiber {0,v}); in Q_t they likewise lie on x-y=0 (double fiber {0,u}). In either projection, the at least two non-tame cells are in different rows and columns. In particular m,n>=6.

## 3. Every active primary projection has at most five fibers on each input

Work in either active projection, with prime q and projected forbidden set T of size two. Swap A,B and negate S if necessary to arrange the number k of nonempty A fibers at most the number l of B fibers. Let a=max a_x and order A fibers a_1>=...>=a_k. Necessarily a>=3, since otherwise all cells are tame.

For each local cell, the two-forbidden theorem gives c_(x+y)>=a_x+b_y-2-s_(x-y) when s_(x-y)>0. If s_(x-y)=0, ordinary Kneser gives c_(x+y)>=a_x+b_y-1, since c_(x+y)<p. Thus along the largest row x_1, summing over the l distinct sum labels,

    sum_y c_(x_1+y) >= n+l(a-1)-5.                     (2)

The total possible loss 5 is 3+2, from the double and singleton forbidden differences, which each occur at most once in a row.

The two non-tame cells in different rows and columns each have a_x,b_y>=3. Hence m+n>=k+l+8, so k+l<=c-2<=p-3. In particular the primary restricted-pair lower bound in Q_q is unsaturated on all subsets of the support grid used next.

If k>4, take X_0={x_1,x_2,x_3,x_4}. For each i>4, consider the restricted quotient sums of X_0 union {x_i} with the B support, avoiding T, and remove all l ordinary sums in x_1+Y. For any nonempty index set I of such i, the union of these candidate sets is the corresponding restricted sumset of X_0 union {x_i:i in I}, minus x_1+Y. The primary bound gives at least l+|I| distinct restricted quotient sums before removing that row. Thus Hall's marriage theorem gives distinct new labels z_i for all i>4. Each has a representation x_j+y with j<=4 or j=i, a_j>=a_i, and projected difference not in T. Hence c_(z_i)>=a_i+b_y-1>=a_i. The labels are outside the first row. If k<=4, take no additional labels.

Together with (2),

    c >= n+l(a-1)-5 + sum_(i>4) a_i.

If l>=6 and a>=3, then l(a-1)>=4a>=sum_(i<=4) a_i (using only existing i). This forces c>=m+n-5, contrary to m+n=c+6. Therefore k<=l<=5. This reasoning applies to both active primary components, including when G has other prime factors.

## 4. A determinant bound rectifies every active prime greater than 70

We show that either active prime q>70 is impossible. The other active prime is denoted q_0. There are k,l<=5 distinct projected A,B nodes. By section 2 the zero-difference matching contains a non-tame cell, so their supports intersect. Translate both A and B in Q_q by the negative of one common node, and C accordingly, to arrange x_1=y_1=0 without changing S.

Introduce rational variables X_i,Y_j for these nodes, with X_1=Y_1=0. Impose all homogeneous integer equations encoding equalities of projected pair sums, and all equalities of projected pair differences:

    X_i+Y_j = X_h+Y_k   if x_i+y_j=x_h+y_k,
    X_i-Y_j = X_h-Y_k   if x_i-y_j=x_h-y_k.

Let M be the matrix on the at most eight free variables. Each row, restricted to either input block, is an incidence row (one +1 and one -1, possibly one or both deleted). Each block is totally unimodular: a square submatrix with a row containing at most one nonzero is handled by expansion and induction; if every row has two entries, the row sums are zero and the determinant vanishes. For a square minor of the full M using i columns from the X block and j from the Y block, Laplace expansion across the blocks bounds its absolute determinant by binom(i+j,i)<=binom(8,4)=70.

Let D be a nonzero maximal-rank minor (D=1 in rank zero). If an integral linear form L vanishes on the rational kernel of M, Cramer's rule on that minor gives D L as an integer linear combination of rows. The actual nodes in Q_q solve M, and multiplication by D is invertible there if q>70. Therefore L vanishes on the actual nodes. Contrapositively every linear form nonzero on the actual nodes is nonzero somewhere on the rational kernel. A finite union of proper linear subspaces cannot cover a rational vector space, so we can choose a rational solution making all within-input node differences nonzero, and also the linear form of the nonzero projected forbidden point u_q if it is realized as a pair difference. After clearing denominators, take an integral solution.

Choose a new prime q' arbitrarily large, distinct from all existing primes, so that those nonzero integer forms remain nonzero mod q' and q'>(m+n)^2. Replace Q_q by Z/q'Z, preserve all other primary coordinates, and map each input's projected nodes via that solution. The full input cardinalities m,n are preserved. For each C element whose projected coordinate is realized as a pair sum, assign its new coordinate using any representing projected pair; all choices agree by the imposed sum relations. Discard unused C elements whose coordinates are not so realized; the new C has size <=c. The projected nonzero forbidden point is assigned via any pair realizing that difference, or an arbitrary nonzero residue if no pair uses it. Its other coordinates vanish. The zero-difference projected label remains zero by the anchor and equalities. Thus all originally covered pairs are still covered, and the new S has exactly three points in the same L arrangement, in active primes q',q_0. Its least prime divisor is >=p.

Project the new cover to Q_(q_0). The sole double forbidden fiber has its two points separated by the new prime q'. Every local double-fiber cover is tame by section 1, since a local nonzero N2 has magnitude at most (m+n)^2<q'. The other fibers are tame as before. Hermite transfer contradicts the strict global violation m+n> |C_new|+5. Hence both r and t are <=70. This is a genuine rectification argument: it removes every higher characteristic, regardless of original rank/exponent, not a heuristic search cutoff.

## 5. One extra difference factor forces a quartic divisibility

In either active projection, all local cells have degree at least their critical degree and the only non-tame cells are on x-y=0. Use the same integral formal group and monic multiplicity grid as in the Hermite transfer lemma. Multiply the original formal product of sum/difference factors by one additional formal difference factor F(X,iota(Y)) (the zero node). At every tame cell the original product already vanishes in the local Taylor box. At a critical non-tame cell the original product has at most the single top monomial U^(a_x-1)V^(b_y-1) left in that box. Since the cell's projected difference is zero, the extra factor has zero constant term there, and kills this monomial. The product is therefore zero in every characteristic-zero Taylor box and hence in the torsion-free integral quotient. Reduction modulo the valuation ideal gives the homogeneous leading part, up to sign, (X+Y)^c(X-Y)^4 in the quotient by (X^m,Y^n). Its degree is c+4=m+n-2, so the sole admissible coefficient must vanish. Consequently

    K(c,4,m-1) == 0 mod r and mod t.                    (3)

This extension of the one-cell multiplication trick kills arbitrarily many critical exceptions at once when they share the same forbidden difference label.

Put e=m-1, f=n-1, d=e+f=c+4, x=e-f. Here m,n>=6, c<p, and 5<=e,f<=p-2. The exact binomial expansion is

    K(c,4,e) = binom(c,e-2)/(e(e-1)f(f-1)) * N4,
    N4=x^4-(6d-8)x^2+3d(d-2).                           (4)

For example, multiply the five terms of the coefficient expansion by e(e-1)f(f-1)/binom(c,e-2); this produces the five fourth-order falling-factorial products with coefficients 1,-4,6,-4,1, whose sum is the displayed quartic. Since binom(c,e-2) is a unit modulo each active prime and the denominators are units, (3) implies r|N4 and t|N4.

Finally, without loss r<t (interchange their names) and m<=n (interchange the inputs, negating S). Since p<=r, our complete remaining integer range is

    5<=r<t<=70 primes,   6<=m<=n,   m+n<=r+5.

The original projection onto Q_t has at least two non-tame critical double-fiber cells in distinct rows and columns. Their forbidden pair differs only in the r-primary component. Section 1 implies that their sizes (a,b),(a',b') satisfy

    a,b,a',b'>=3,
    a+a'<=m, b+b'<=n,
    (a-b)^2-(a+b-2) and (a'-b')^2-(a'+b'-2)
       both nonzero and both divisible by r.            (5)

We can allow all profiles satisfying these necessary scalar conditions, ignoring any further incidence restrictions, and may even allow the two size profiles to be identical.

## 6. Exhaustive finite arithmetic closes the theorem

The [small exact certificate](../sims/three_forbidden_agent7.py) enumerates 16,053 tuples (r,t,m,n) in the displayed finite range. It computes the quartic (4), retaining those divisible by both primes; there are 79 such tuples. For each survivor it enumerates all possible (a,b) with 3<=a<=m-3, 3<=b<=n-3 and nonzero N2 divisible by r, then checks every pair of such profiles for the two sum constraints (5). There are **zero** survivors. The certificate also checks both polynomial identities against exact binomial coefficients over the finite ranges, without modular division. Counts of quartic survivors by r are:

| r | 5 | 7 | 11 | 13 | 17 | 19 | 23 | 29 | 31 | 37 | 41 | 43 | 47 | 53 | 59 | 61 | 67 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| both primes divide N4 |0|0|0|0|12|11|10|9|8|7|7|5|4|3|2|1|0|
| feasible two-cell pairs |0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|

No minimal counterexample exists. For the restricted-sumset form take C=R when |R|<p. This concludes the full three-forbidden theorem in finite abelian groups of odd order with |S|<p. The earlier s<=2 theorem gives the smaller cases. The result extends to arbitrary abelian groups with least torsion prime odd or infinite by the same finite generated-subgroup/free-coordinate reduction described in the earlier two-forbidden note.

## Scope

This is a new complete special-case theorem, not a claim that the general Du–Pan question with arbitrary |S| is solved. Compare [Du–Pan, JCTA 194 (2023), 105704](https://doi.org/10.1016/j.jcta.2022.105704), who established the strong bound with a largeness condition. The arXiv v2 Theorem 1.2 explicitly requires min(|A|,|B|)>=9|S|^2-5|S|-3; no such condition is needed here. Priority of the special case remains to be independently assessed. No additional original-problem count is claimed. The two new mechanisms (small-support incidence rectification and multiplication by a common forbidden-difference factor) may also help for larger forbidden sets.
