# General directional-gap codes and sharp order of the planar fork lemma

Agent 45, 2026-12-11. A companion extension of the candidate answer to Gadouleau–Richard–Riis Question 2. This is not a second claimed resolution of a named original question: the independently established open status of this broader formulation has not been determined.

## The generalized large-alphabet theorem

For integers r>=2, n>=1, s>=2, let M_{n,r}(s) be the largest size of a set C⊂[s]^n such that for every ordered pair x,y in C the number of coordinates with x_i>y_i is either zero or at least r. Thus r=2 is precisely the positive-clique guessing code in the main manuscript.

For each fixed n,r the exponent exists, and is
\[
\lim_{s\to\infty}\log_s M_{n,r}(s)
=\begin{cases}
0,&n<r,\\
1,&r\le n<2r,\\
2,&n=2r,\\
n-2r+1,&n\ge 2r+1.
\end{cases}
\]
Moreover, M=1 for n<r; for r<=n<2r,
\[
M_{n,r}(s)=1+\left\lfloor n(s-1)/r\right\rfloor.
\]
At n=2r the exact value is M_{2r,r}(s)=s² for every s>=1. For n>=2r+1, the proof gives the uniform bound
\[
c_{n,r}s^{n-2r+1}\le M_{n,r}(s)
\le 3(2r-1)(1+\log_2 s)s^{n-2r+1},
\]
with a positive constant c_{n,r}.

### Small dimension

If n<r no two distinct words are permitted. If r<=n<2r, incomparable words would have at least r positive and r negative coordinates, impossible. The code is therefore a chain in the coordinatewise order. The sum of coordinates increases by at least r at each strict step, proving the upper bound. To attain it, start at the zero word and successively increment the next r distinct coordinates in the periodic cyclic ordering 1,2,...,n,1,...,n,..., using exactly floor(n(s-1)/r) steps. No coordinate is incremented more than s-1 times, because at most n(s-1) individual increments occur. Any two distinct words in this chain differ on at least r coordinates (they include the r increases of the first intervening step). This proves the formula.

### Exact critical-dimension theorem

In fact, for every integer r>=2 and every s>=1,
\[
M_{2r,r}(s)=s^2.
\]
The lower bound independently chooses two values, each repeated r times. For the upper bound, let C be any admissible code in [s]^(2r). Any two distinct words that agree in at least one coordinate are comparable in the coordinatewise partial order: otherwise there would have to be at least r positive and r negative coordinates, requiring all 2r coordinates to differ.

Assume C nonempty and choose a minimal element x of this partial order. Put Y={y in C: y_i=x_i for at least one i}. All y in Y are comparable to x, hence x<=y. For y in Y other than x, choose i with y_i=x_i. Every z in Y with z<y then satisfies x_i<=z_i<=y_i=x_i, so all such z agree at coordinate i. They form a chain, nonempty since it contains x. Let p(y) be its unique greatest element.

Charge y to all tokens (i,y_i) for which y_i>p(y)_i. There are at least r such tokens by the code condition; every token lies in the universe {(i,t): x_i<t<s}. The token sets for distinct y,z in Y excluding x are disjoint. Indeed, sharing a token implies y_i=z_i and hence comparability. Say y<z. Then p(z)>=y by maximality in the chain below z, contradicting z_i>p(z)_i when z_i=y_i. The reverse order is identical.

Consequently
\[
r(|Y|-1)\le\sum_{i=1}^{2r}(s-1-x_i)\le 2r(s-1),
\qquad |Y|\le 2s-1.
\]
Remove Y. The remaining code avoids the symbol x_i in coordinate i for every i. Relabel the remaining s-1 symbols of each coordinate by the strictly order-preserving bijection to [s-1]; all directional comparison counts are unchanged. Induction on s, with the trivial s=1 base, gives
\[
|C|\le |Y|+(s-1)^2\le 2s-1+(s-1)^2=s^2.
\]
This completes the proof. In particular g(K_4^+,s)=2 for every s>=2, strengthening the n=4 limiting statement of Proposition 6 to an exact finite-alphabet formula. No previously posed separate open problem or priority claim is asserted for this exact companion result.

### Lower bound in higher dimension

For n>=2r+1, take a largest common fiber of the 2r-1 integer moments
\[
W_k(x)=\sum_{i=1}^{n} i^k x_i,\quad 0\le k\le 2r-2.
\]
Each moment has O_{n,r}(s) possible values, giving the asserted lower bound. If d=x-y has a nonempty positive support J of size at most r-1, use the polynomial
\[
P(t)=\prod_{j\in J}(t-j)^2.
\]
Its degree is at most 2r-2 and its values are strictly positive at every index outside J. Hence 0=sum_i P(i)d_i is a sum of nonpositive terms, forcing every d_i outside J to vanish. The zeroth moment then rules out J. Interchanging x,y handles the negative support.

### A large three-coordinate projection in dimension 2r+1

It suffices to prove the upper bound when n=2r+1, because fixing n-(2r+1) coordinates then gives the general statement. Let x belong to a code in this critical dimension. A three-coordinate projection indexed by I fails to have singleton fiber at x only if some other y differs from x on a nonempty support A disjoint from I. Its size is at most 2r-2. Such a y must be comparable to x, since otherwise the total support size is at least 2r. Its support has size at least r.

Take the inclusion-minimal upward witness supports A with r<=|A|<=2r-2. For two distinct minimal supports A,A', neither contains the other. The corresponding witnesses therefore have differences of both signs, witnessed on A minus A' and A' minus A. They differ only on A∪A', so |A∪A'|>=2r. Their complements B,B' in the (2r+1)-coordinate ground set consequently satisfy |B∩B'|<=1. Also 3<=|B|<=r+1.

A bad triple I caused by an upward witness is contained in the complement B of an inclusion-minimal upward support. Since the complements have pairwise intersection at most one, their collections of unordered pairs are pairwise disjoint. Thus the number of such triples is at most
\[
\sum_B\binom{|B|}{3}
\le \frac{r-1}{3}\sum_B\binom{|B|}{2}
\le \frac{r-1}{3}\binom{2r+1}{2}
=\frac{r-1}{2r-1}\binom{2r+1}{3}.
\]
The same bound holds for downward witnesses. In total at least a fraction 1/(2r-1) of all triples give singleton fibers at x. Averaging over x, keep a subset of size at least |C|/(2r-1) whose projection onto a common triple is injective.

Write this subcode as (p,U_1(p),...,U_{2r-2}(p)), where p runs through a subset P of [s]^3.

### Axis edges and nonmerging forks

For two projected words differing by a single strictly increasing base coordinate, every extra coordinate is nondecreasing. Indeed, any extra decrease would require at least r extra decreases and, due to the one positive base difference, at least r-1 extra increases. This needs at least 2r-1 extra coordinates, exceeding 2r-2.

Direct edges to the next larger occupied point on each axis line. At a full vertex p (one outgoing edge in each of the three directions), write q_1,q_2,q_3 for the successors. Between any two successors the base differences include exactly one increase and one decrease; hence among their 2r-2 extra coordinates there are exactly r-1 increases and r-1 decreases. In particular for each extra coordinate the three successors have pairwise distinct values.

Each extra coordinate has a unique largest value among q_1,q_2,q_3. Choose a successor q_j which is the unique largest in at most floor((2r-2)/3)<=r-2 extra coordinates. Let i,k be the other two directions. In the slice fixing coordinate j at p_j, suppose q_i and q_k have a common directed descendant z. Axis monotonicity ensures
\[
U_\ell(z)\ge\max(U_\ell(q_i),U_\ell(q_k))\quad\text{for all }\ell.
\]
Thus relative to q_j there are at most r-2 decreasing extra coordinates, plus exactly one decreasing base coordinate (j). The base coordinates i,k are both strictly increased. In total the number of strictly decreasing coordinates lies between 1 and r-1, impossible. Consequently each full vertex gives a nonmerging fork in a coordinate-plane slice.

### Improved planar upper bound

In the planar directed graph of any subset A⊂[s]^2 with consecutive increasing axis edges, write R(v) for the nonempty set of reachable sinks. There are at most s sinks. Along edges R is nonincreasing by inclusion. At any fork with no common descendant, the reachable sink sets of its two immediate successors w_1,w_2 are disjoint, and their union is R(v). Put a=|R(w_1)|, b=|R(w_2)|. With base-two logarithms, the sum of the two edge potential drops is
\[
\log_2\frac{a+b}{a}+\log_2\frac{a+b}{b}
=\log_2\frac{(a+b)^2}{ab}\ge2.
\]
The inequality follows from (a-b)²>=0. Every edge drop is nonnegative. Along each horizontal or vertical chain the drops telescope to at most log_2 s. Since there are at most s lines in each direction, the sum over all edges is at most 2s log_2 s. Different forks have distinct outgoing edges, giving at most s log_2 s nonmerging forks.

In P, at most 3s² vertices lack an outgoing edge in some direction. Each full vertex yields a fork in one of 3s coordinate-plane slices, so there are at most 3s² log_2 s full vertices. Thus |P|<=3(1+log_2 s)s². Multiply by 2r-1 for the projection extraction and slice in higher dimension. This proves the theorem.

For the original r=2 problem, using the stronger 3/5 singleton-fiber fraction from the main manuscript instead gives M_{n,2}(s)<=(5+5 log_2 s)s^{n-3}; the exponent is unchanged.

## Why the logarithm in this planar lemma cannot be removed

For s=2^h construct A_s recursively in an s×s grid. A_1 consists of its only point. For s=2t use translated copies of A_t in the upper-right and lower-left t×t quadrants (rows increase downward, columns to the right). Leave the lower-right quadrant empty. In the upper-left quadrant add a matching of t points, one in each row and column (for example its diagonal).

Inductively each row and column of A_t is occupied. Consequently each newly added matching point has a right successor in the upper-right quadrant and a down successor in the lower-left quadrant. Directed paths from these successors stay in their respective quadrants: the lower-right quadrant is empty, and paths cannot decrease either coordinate. Hence these t new forks are nonmerging. All old forks inside the two recursive copies retain their outgoing edges and reachable descendants, because the new points precede the copies along every common axis line. If F(s) denotes the number of nonmerging forks, then
\[
F(2t)\ge2F(t)+t,\quad F(1)=0,\qquad
F(2^h)\ge 2^{h-1}h=(s/2)\log_2 s.
\]
So the planar lemma has optimal order Θ(s log s). Removing the logarithm from the original five-coordinate code bound, if true, requires exploiting the extra-coordinate code constraints beyond a bound on arbitrary planar nonmerging forks.

## Status

Independent review welcome. The main Question 2 candidate proof has not been replaced; its immutable blob remains the primary reviewed object. The theorem here is a generalization, an exact critical-dimension formula, and an improved quantitative bound, not an additional original-question count. The directional-gap condition is stated explicitly because ordinary asymmetric or unidirectional error-correcting distance conventions are not identical.
