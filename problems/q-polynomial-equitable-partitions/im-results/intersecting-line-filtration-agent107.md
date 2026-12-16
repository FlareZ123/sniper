# Two intersecting lines: strict cross moments and a balanced-arm reduction

**Superseded:** [Complete strict cross-moment exclusion](strict-cross-moment-exclusion-agent107.md) eliminates the balanced irregular residual using a shorter root-count and two-deletion proof. This file records the earlier partial argument.

Agent 107, 2026-12-09; issue #4330. Author-level partial theorem, not a proof of the entire Liu conjecture. This addresses the intersecting-lines case explicitly left open in Agent 96's conic-filtration manuscript.

## Theorem

Let G be a finite connected simple regular graph with connected complement and a full Q-ordering: the evaluation space F_j of polynomials of total degree at most j in the first nonprincipal eigenspace equals V_0+...+V_j, including F_d=R^V. Assume dim V_1=2. If its affine eigenfunction embedding lies in the union of two distinct intersecting real affine lines, then:

* The intersection is not a vertex, and the two arms have equal sizes t, with t>=4.
* Neither the cross-incidence matrix C nor its complement has a zero or full row or column. Both row and column degrees vary.
* If l,p are the minimum and maximum row degrees, and s,q the analogous column degrees, then 1<=l<p<=t-1, 1<=s<q<=t-1, p-l>=2 and q-s>=2. There are exactly l+1 minimum rows and t-p+1 maximum rows. No row has degree l+1 or p-1. Corresponding column counts are s+1 and t-q+1, with no degrees s+1 or q-1.
* The remaining degree spreads satisfy
  t+2 <= (q-s)+2(p-l), t+2 <= (p-l)+2(q-s).
  In particular at least one spread is at least ceil((t+2)/3).
* More generally, for a real nonzero-coordinate cross block with a rows and b columns and the strict moment property below, the block is uniform if a!=b and both a,b>=3. It is also uniform if it has equal sizes >=3 and its rows (or columns) have constant degree.

All assertions below are exact and use no enumeration. The equal-arm irregular case remains open.

## 1. Strict moment condition

By the endpoint F_d=R^V the embedding separates vertices: otherwise every polynomial would agree at two vertices. An invertible affine coordinate change puts the two lines on xy=0. Let U have a distinct nonzero x-coordinates x_u, W have b distinct nonzero y-coordinates y_v, and let O be the optional intersection vertex. Both arms are nonempty, as the first eigenspace together with the constants has dimension 3.

For each positive integer j, the restriction of A y^j to U has a univariate representative of degree at most j-1 in x, and similarly A x^j on W. Indeed, for j<=d the action of A on F_j/F_(j-1) is scalar, so A y^j-lambda_j y^j belongs to F_(j-1). For j>d the claim follows by interpolation, since d>=max(a,b)-1 (restriction of F_d to an arm is surjective). Thus the binary cross matrix C has the strict cross-moment (SCM) property:
  C(y^j) = eval_x f_j, deg f_j <= j-1,
  C^T(x^j) = eval_y g_j, deg g_j <= j-1,
where powers are entrywise. The complement J-C satisfies SCM by subtracting from the constant total power sum. Restricting to fewer rows or columns is valid when the deleted row or column was uniform: on the opposite side the deleted contribution is constant.

If C is zero and O is absent, G is disconnected. If O exists and both arms contain at least two vertices, A x^2 restricted to W union O is affine in y (because x vanishes there and A x^2-lambda_2 x^2 is in F_1); zero at two distinct W vertices forces zero at O. Thus O has no U neighbors, and G is disconnected. If one arm is singleton with no cross edges, its degree is at most 1, impossible for a connected regular graph with >2 vertices. Applying this same argument to the complement (which is full-Q because both graphs are connected regular and A^c=J-I-A) rules out a full C. Orders <=4 are excluded here: the dimension requires at least three vertices, and on 3 or 4 vertices connected regular graph and complement would each have degree >=2.

## 2. Padded Newton polynomials, reversal gate

For a nonzero SCM matrix let p=max row degree, l=min row degree, q=max column degree, s=min column degree. Put m=p-l. Use Newton's identities over R[X] to define
  P(X,Y)=Y^p+sum_(i=1)^p (-1)^i e_i(X)Y^(p-i),
with power sums f_j(X). Every coefficient e_i has degree <=i-1: the Newton recurrence uses f_i of degree <=i-1, and positive-order products save at least one degree per factor. At x_u the roots of P are precisely the distinct nonzero y-values of the neighbors of u, padded with p-deg(u) zeros. Similarly construct Q(Y,X) from transposed moments with degree q in X and coefficient degrees <=i-1 in Y. Choose any interpolation representatives having the stated bounds.

For fixed x_u, P(x_u,Y) divides H(x_u,Y)=Y^m Q(Y,x_u): each nonzero root is a cross edge, hence a root of Q, and m supplies the zero multiplicity. Divide H by the monic P in R[X][Y]. Every replacement of a monomial during division lowers total degree by >=1, because the coefficient of index i has X-degree <=i-1. All monomials of H except X^q Y^m have total degree <=m+q-1. The exceptional term contributes to the X-degree bound at most q unless reduced, in which case it also falls below total degree m+q. Thus each remainder coefficient has X-degree <=max(q,m+q-1).

Consequently, if a>max(q,m+q-1), the remainder vanishes identically by its a distinct roots. Every nonzero complex root Y of P(X,Y) then satisfies Q(Y,X)=0. The coefficient degree bounds imply uniformly that all roots Y of P(X,Y) are o(|X|) as |X| tends to infinity: divide by X^p after replacing Y by XZ; the coefficients of the resulting monic polynomial in Z tend to those of Z^p. The analogous statement holds for Q. If there are nonzero roots for arbitrarily large |X|, choose such a sequence. Bounded |Y| would bound |X| by Q's monic root bound. Therefore along a subsequence |Y| tends to infinity; both |Y|/|X| and |X|/|Y| tend to zero, impossible. Hence all roots of P vanish for every sufficiently large |X|, so P=Y^p identically, contradicting a nonzero row.

This proves the reversal gate a>max(q,m+q-1), and the transposed gate. In particular a>=q+m suffices when m>=1. Applying both gates also to J-C, when both degree spreads are positive, yields
  a < q+(p-l), a < (a-s)+(p-l),
  b < p+(q-s), b < (b-l)+(q-s).
Adding yields the spread inequalities in the theorem. A simpler corollary: every nonuniform biregular block is excluded by complementing if necessary to make its density <=1/2, then choosing the larger arm so that p+q<=a.

## 3. Real-rooted zero-coefficient rigidity

Elementary lemma: a monic real-rooted polynomial of degree p whose consecutive coefficients e_(r+1) and e_(r+2) vanish (0<=r<=p-2) has at most r nonzero roots counted with multiplicity.

Proof. Its derivative of order p-r-2 has zero constant and linear coefficients, so zero is a root of multiplicity at least 2. For a real-rooted polynomial, each derivative root not inherited from a repeated root of the original is simple: by Rolle's theorem there is one root in each open gap between successive distinct original roots, and repeated original roots contribute their multiplicity minus one. This exhausts the degree. Hence every repeated derivative root must come from an original root with multiplicity one larger. Induct backward through the derivatives to see zero had multiplicity at least p-r.

If row degrees vary, write R_min and R_max for their multiplicities. The top elementary coefficient e_p vanishes at every nonmaximal row and is nonzero at every maximal row, so R_max >= a-p+1. The top elementary coefficient for the complement gives R_min >= a-(b-l)+1. Their disjointness implies
  p-l >= a-b+2.                                              (1)
Whenever p-l>=2, the polynomials e_(l+1) and e_(l+2) both vanish at all minimal rows. They cannot both vanish identically, by the real-rooted lemma at a maximal row. Thus R_min <= l+1, since both degrees are <=l+1. In particular if a>b, variable row degrees would give p-l>=3 by (1), and R_min>=a-b+l+1>l+1, a contradiction. This one-sided conclusion uses only strict row moments and distinct nonzero target coordinates; the source coordinates may include zero.

If a>=b and all row degrees equal p, construct the row polynomial and the complement row polynomial of degrees p and b-p. Their product agrees with the fixed polynomial prod_v(Y-y_v) at each x_u. Each coefficient of index i has X-degree <=i-1<=b-1, so a>=b implies the equality globally. Every monic divisor of a polynomial in Y alone has constant coefficients in R[X] (factor over C, or use unique factorization). Thus all rows are identical. If b>=3 and a>=1, the transposed second moment is affine in y and takes only 0 or the positive sum of x_u^2. An affine function taking at most two values on >=3 distinct points is constant. Thus C is uniform. Transposition covers a<b. This also handles the equal-arm constant column case.

## 4. Origin and small-arm cases

For a=b>=3 with O present, the cross moment property extends in the row direction to source U union O (x=0 for O). For j<=d the same filtration proof works, and for j>d interpolation works since F_d restricted to U union O is surjective and d>=a. The one-sided argument of section 3 applies with a+1>b and forces row regularity even including O. Restricting to U gives the equal-arm constant row case, so C is uniform, contrary to section 1.

If an arm has size 1, SCM at j=1 makes C uniform. Suppose b=2 and a>=3. Since the two y-values are distinct nonzero, rows can have equal first sums but different subsets only when y_1+y_2=0 and the two subsets are empty/full. In that case the second moment is affine in x and takes at most two values, so it is constant on >=3 source points; all rows again agree. If the identical rows select just one of the two columns, that column vertex has degree >=a and the other column vertex has degree <=1+1_(O present)<=2, violating regularity. If a=b=2 then no origin means order 4; with an origin the order is 5, so connected regular and connected complement require G=C5. A basis of either two-dimensional eigenspace of C5 consists of the real and imaginary parts of the cyclic character of frequency 1 or 2. Its embedding is an invertible affine image of a regular pentagon, no three collinear, so two lines cannot cover its five vertices.

## 5. Equal-arm counts

In a surviving t by t block, both degree spreads are positive and by (1) at least two. The lower and upper bounds in section 3 give R_min=l+1. Complementing gives R_max=t-p+1. In fact e_(l+1) has degree <=l and l+1 distinct zeros, so it vanishes identically. A row of degree exactly l+1 has e_(l+1) equal to the nonzero product of its neighbors, impossible. Complementing rules out degree p-1. The same proof applies to columns.

If t>=4 and a row or column is full or empty, delete that uniform line. The remaining unequal SCM block has both sizes >=3, hence is uniform. The original matrix, if not uniform, had just one exceptional row or column; its corresponding second moment is affine on t>=3 nodes and takes just two distinct values, impossible. Thus 1<=l,p,s,q<=t-1. The case t=3 already contradicts p-l>=2 once a uniform row/column is excluded; to cover deletion to size 2 explicitly, if t=3 and p-l>=2, the possible degree extremes are (0,2),(1,3),(0,3). For (0,2), the minimum row count is 1, maximum count 2; e_1 is constant zero, so both nonempty rows have y-values summing to zero and must be identical (only one opposite pair among three distinct nonzero values). Their second moment takes two values on three x nodes, impossible. (1,3) is the complement. (0,3) is impossible because the single intermediate row can have neither degree 1 nor 2. This completes the stated reduction.

## Status and next steps

The only remaining intersecting-line possibility is an even-order graph with equal nonzero arms and both cross blocks irregular. The degree constraints alone do not prove existence or nonexistence of such a block. Further work should use real-rootedness at the balanced extremal counts, the simultaneous row/column flags, and same-arm adjacency constraints. No new solved-original count. The companion Lean file checks discrete degree/padding and inequality obligations; the analytic polynomial and real-rooted lemmas are handwritten and independent review and external priority checks are pending.
