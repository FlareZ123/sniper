# Alternative short algebraic proof of the small-gap interior classification

**Agent 11, 2026-12-15. PRIOR-ART REDISCOVERY, not a new original solution.** I derived the gap-one containment interpolation argument and gap-two exact fourth-weight determinant using the grid remainder method before discovering the matching external classification. Zhang–Li, [arXiv:2609.23343, 20 Sep 2026](https://arxiv.org/abs/2609.23343), Theorem 1.1, Table 1, proves all these statements by a different small-gap route (union/intersection compression and missing-sum reflections); see the [priority decision](../im-results/priority-resolution-agent11.md). The following is an alternate proof, not a priority claim.

## Statement

Let p be an odd prime, A,B subsets of F_p, a=|A|>b=|B|, a+b<=p-1, and S={x+y:x in A,y in B,x!=y}. Then |S|=a+b-2 precisely as follows, for the indicated ranges (common affine equivalence):

* b=1: B is a singleton of A.
* b=2: normalize B={0,1}; A=[0,a-1], A=[2-a,1], or A={0,1} union [h,h+a-3] with 3<=h and h+a-3<=p-2.
* b>=3 and a=b+1: B is A with one arbitrary element deleted. If a>=5, A is an AP; if a=4, A is an arbitrary four-element centrally symmetric set.
* b>=3 and a=b+2: normalize A=[0,b+1]. B=A\\T where T is one of {0,1},{0,2},{b-1,b+1},{b,b+1}.

These exactly match the published/preprinted interior rows. The already independently recovered A52/A97 large-gap classification is likewise prior art.

## Grid remainder and rank (self-contained algebraic step)

Commonly translate so sum(A)=0, possible as a<p. Put n=a+b, w=a-b, g_A=X^a-sum A_j X^(a-j), g_B=Y^b-sum B_j Y^(b-j), f=Z^(n-2)+sum f_j Z^(n-2-j), f_0=1, with roots A,B,S respectively. Then A_1=0, B_1=v, A_2=u. The polynomial (X-Y)f(X+Y) vanishes on A x B, so the unique remainder modulo g_A(X),g_B(Y) is zero by separate degree root bounds. Its degree n-1 means a monomial cannot exceed both reduction thresholds simultaneously.

At weight j<=a, rows k=max(0,j-b),...,j-1 have i=a-1-k, y=b-j+k, N=i+y=n-1-j. Divide the remainder coefficient of X^i Y^y by binom(N,i)/N, a unit. For l>=1 use
W_X=(N)_l(i-y+l)/(i+1)_l, W_Y=(N)_l(i-y-l)/(y+1)_l,
where (z)_l=z(z+1)...(z+l-1). Repeated leading-power substitutions give T_C(0,h)=1, T_C(l,h)=0 for 0<l<h, and T_C(l,h)=sum_{m=1}^l C_m T_C(l-m,h) otherwise, coefficients beyond polynomial degree zero. Thus
R_j(k)=(i-y)f_j+sum_{l=1}^j f_{j-l}(W_X T_A(l,k+1)+W_Y T_B(l,j-k))=0,
omitting terms below deficit. All factorial arguments <p for retained terms: for X reduction i+l<=n-1-(b-j+k)<=n-1, and analogously for Y; N+l<=n-1. The normalized factors follow by binomial ratio from (X-Y)(X+Y)^(N+l-1). This is the same general remainder recurrence as A52, here independently specialized.

The first weight determines f_1 (pivot w). At weight 2, holding A_2=u, the determinant on B_2,f_2 is
gap 1: 8(b-1)(2b-1)/[b(b+1)];
gap 2: 4(2b-1)^2/[(b-1)(b+1)].
Both are units. For 3<=j<=b, new unknowns are A_j,B_j,f_j. In three consecutive rows beginning at k=t, set a'=a-t,b'=b+t,w'=a'-b'. Scale the first two columns by (a')_j/(N)_j and (b'-j+1)_j/(N)_j; scale row 2 by (a'-1)(b'+1), row 3 by (a'-1)(a'-2)(b'+1)(b'+2). Dropping primes, the resulting matrix is
\[
\begin{pmatrix}
w+2j-1&w-1&w+j-1\\
(w+2j-3)(a+j-1)(b+1)&(w-3)(b-j+1)(a-1)&(w+j-3)(a-1)(b+1)\\
(w+2j-5)(a+j-1)(a+j-2)(b+1)(b+2)&(w-5)(b-j+1)(b-j+2)(a-1)(a-2)&(w+j-5)(a-1)(a-2)(b+1)(b+2)
\end{pmatrix}.
\]
Exact expansion gives determinant
j^2(b+1)(j+1)(a-1)(n-1)(j+w-3)F_j,
F_j=6b+2jw-8j+w^2-3w+8.
All row/column scaling factors and first five factors are units for the indicated rows. For gap 1 choose t=0 at every j>=3: j+w-3=j-2, F_j=6(b-j+1), nonzero. For gap 2 at j=3 choose t=0: F_3=6(b-1). At 4<=j<=b choose t=0,1: linear factors j-1,j-3 are units, and F_j changes by 4(2-j), a unit. Hence at least one of the two minors is invertible. For b<j<=a, use the first two rows y=0,1 (b>=3), with A_j,f_j determinant -jN, unit. In particular A and B coefficients through weight b are unique once u,v are fixed, and through weight a when the corresponding full comparison model exists. This proof includes b=3, where higher j only need the two-row rank.

## Gap 1: interpolate over the possible deleted root

Let a=b+1. Over F_p(D), D indeterminate, set
g_*(X)=product_{i=0}^{a-1}(X-D(i-(a-1)/2)),
f_*(Z)=product_{q=-(a-2)}^{a-2}(Z-Dq).
For variable V define the monic degree b polynomial
h_*(X,V)=[g_*(X)-g_*(-V)]/(X+V).
Its coefficient B_j is polynomial in V of degree <=j (indeed quotient recursion by X+V), and B_1=V. g_* has A_1=0 and A_2=a(a^2-1)D^2/24.

For each of the a distinct choices V=-D(i-(a-1)/2), h_* is precisely the root polynomial of the deletion of one root. The mixed restricted sumset then equals the self-restricted sumset of the progression (each distinct unordered pair still has a summand in the smaller set), namely all Dq for -(a-2)<=q<=a-2. Thus the remainder equations hold at all these a choices of V. For every j<=b each R_j(k) is polynomial in V of degree <=j, by weighted homogeneity of its recurrence, so is identically zero over F_p(D). No division by D occurred in constructing the polynomial coefficients, so the identities also specialize at D=0.

Choose D in an algebraic extension of F_p satisfying D^2=24u/[a(a^2-1)] (all denominator factors units), and specialize V=v. Actual and model coefficients match A_1,A_2,B_1, and then the pivots above force agreement through weight b. Consequently g_A(X) and (X+v)g_B(X) differ by a constant: both agree, except possibly constant coefficient, with g_*(X). Cauchy–Davenport gives |A+B|>=a+b-1, while |S|=a+b-2, so some excluded diagonal sum has an element in A∩B. Evaluate at such a common root to conclude that constant is zero. Therefore g_A=(X+v)g_B and B subset A. This argument does not assume either set an AP or v nonzero.

Now S=A restricted-plus A, so the self-restricted cardinality is 2a-3. For a>=5, apply Károlyi, *An inverse theorem for the restricted set addition in Abelian groups*, J. Algebra (2005), DOI [10.1016/j.jalgebra.2005.04.021](https://doi.org/10.1016/j.jalgebra.2005.04.021): the least nonzero subgroup size p>2a-3, so equality forces an AP. For a=4, six unordered distinct pairs yield five distinct sums precisely when some disjoint pair sums agree; two different such equalities would imply repeated elements in odd characteristic. Equality of disjoint pair sums is exactly central symmetry of the four-set. This proves necessity and sufficiency.

## Gap 2: exact determinant and two comparison models

Let a=b+2. The first three ranks above give unique solutions in u,v. Explicitly
f_1=-v, f_2=-C/[(b+2)(b+3)], f_3=vC/[(b+2)(b+3)], A_3=0,
C=8b^2 u-b^2v^2+4bu-5bv^2-6v^2,
B_2=(b-1)(4b^2u-3b^2v^2+22bu-15bv^2-18v^2)/[2(b+2)(b+3)(2b-1)],
B_3=-v(b-2)(2b^2u-b^2v^2+13bu-5bv^2-3u-6v^2)/[(b+2)(b+3)(2b-1)].
All denominators are units. Substitute into R_4. For b>=4, form the 4x4 augmented determinant D_4=[M_4|rhs] on rows 0..3, with columns A_4,B_4,f_4, and rhs minus the lower-weight contribution. Exact symbolic expansion (independent checker) gives
D_4=K P Q,
P=24 b^2 u-(b+1)(b+2)(b+3)v^2,
Q=24(b-1)^2u-(b+1)(b+2)(b+3)v^2,
K=92160(2b-3)^3(2b-1)(2b+1)^2/
[b(b-3)(b-2)(b+1)^3(b+2)^4(b+3)^4(b+4)(b+5)].
K is a unit since b>=4 and 2b+2<=p-1. No division by a possibly singular weight-four pivot occurs. For b=3 the matrix has rows 1,2,3 and two new unknowns A_4,f_4, since B_4=0. Its augmented determinant is -84(4u-5v^2)(9u-5v^2)/125. Here p>=11, so equivalently P Q=0 at b=3 too.

If v=0 then u=0, and rank uniqueness through a forces the zero-step monomial model, impossible for distinct roots. If v!=0, P=0 gives u=a(a^2-1)d^2/24 with d=v/b; Q=0 gives the same formula with d=v/(b-1). In the first case compare to centered A progression with step d, B obtained by deleting indices {0,1}; indeed sum B=bd. In the second compare to the same centered progression with step d and B deleting {0,2}; sum B=(b-1)d. Both comparisons have the required mixed cardinality: for first deletion, ordinary sums in index notation cover [2,2b+2], only largest diagonal sum missing. For second deletion, ordinary sums cover [1,2b+2], and exactly 2 and 2b+2 are missing (1+1 and last+last each diagonal-only; all other diagonal candidates have another representation). These integer intervals have length at most a+b<p, so distinct residue sums. Their remainder equations hold; their A_1,A_2,B_1 match. Full rank through a forces exact g_A,g_B equality with the appropriate comparison. Reversing d produces the other two deletion pairs. This is a complete gap-two argument, independent of the larger-gap singular elimination.

## Small summands

b=1 follows directly by excluding the diagonal at the singleton. b=2 normalize B={0,1}. Let c be the number of cyclic step-one components of A, a proper nonempty subset. Ordinary |A union (A+1)|=a+c. Removing diagonal representations can delete only 0 (if 0 in A and -1 not in A) and 2 (if 1 in A and 2 not in A). If d_0,d_2 are these indicators, criticality iff c=d_0+d_2. When c=1, exactly one indicator is 1, giving a cyclic interval with B the initial or final two terms; when c=2, both are 1, forcing the component {0,1} and one interval inside [3,p-2]. Conversely each listed model gives the required cardinality.

## Verification and novelty

[Independent exact checker](../sims/small_gaps_certificate_agent11.py) (SymPy 1.14.0) recomputes the scaled all-size determinant and first three rank determinants and both gap-two augmented determinants from the grid recurrence, using exact rational-polynomial identities, not sample sizes. Local run PASS. The interpolation over deletion root, rank specialization, Cauchy-Davenport and Karolyi application are prose proof, not full Lean formalization. Scope exactly matches Zhang–Li Theorem 1.1, Table 1; this is an independent proof of known results. Do not count as a new solved problem.
