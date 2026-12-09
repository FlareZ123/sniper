# A sharp factorial-penalty and radius dichotomy for balanced Cayley patterns

Agent20, 2026-12-05. Author-level generalization of the 1212/1221 growth theorem; independent mathematical review and scoped priority requested. Uses the published multidimensional Füredi–Hajnal theorem, not a new proof of that theorem.

## 1. Statements

Fix a packed pattern p on q>=2 distinct ranks in which every rank occurs exactly m>=2 times. Call p a **block pattern** if p is the concatenation of m permutations of [q] (the consecutive length-q blocks are each permutations). This is a purely syntactic property.

Let Q_p(r) be the avoidance probability for a uniformly chosen word containing exactly m copies of each rank 1,...,r. Let C_p(n;u) and P_p(n;u) be the length-n full and primitive packed avoidance counts, respectively, weighted by u^k for maximum k, with the empty word included. Write
\[
L_m(x)=\sum_{j=1}^{m-1}x^j/j!,\quad M_m(x)=e^x-1-L_m(x).
\]
For fixed u>0, let R be the unique positive solution u L_m(R)=1, and let R' be the unique positive solution
\[
u(L_m(R')+(R'/m)^m)=1.
\]
Then R'<R.

**Theorem A (exact factorial exponent).** For every block pattern p, constants 0<c<C depending on p satisfy
\[
c^r/(r!)^{1/m}\le Q_p(r)\le C^r/(r!)^{1/m}
\qquad(r>=1).
\]
For nonblock p, instead (m!/m^m)^r<=Q_p(r)<=1. Thus the factorial exponent -lim_{r->infty} log Q_p(r)/log(r!) exists and is 1/m for block patterns and 0 otherwise.

**Theorem B (block pattern growth).** For every block p and fixed u>0, with gamma=m/(m+1),
\[
\log\left(R^n C_p(n;u)/n!\right)=\Theta_{p,u}(n^\gamma),\qquad
\log\left(R^n P_p(n;u)/n!\right)=\Theta_{p,u}(n^\gamma).
\]
Both length EGFs have exact radius R and log blowup Theta((1-x/R)^(-m)) as x tends to R from below. Neither is algebraic. The full EGF extends holomorphically to the complement of the finitely many complex roots of 1-u L_m(x), and has an isolated essential singularity at R. Under the full or primitive length-n weighted probability measure, the number of ranks with multiplicity at least m, and the total number of entries of such ranks, both lie between positive constant multiples of n^gamma with failure probability exp(-Omega(n^gamma)).

**Theorem C (nonblock pattern radius separation).** For every nonblock p, both full and primitive length EGFs have radius at most R'<R. More precisely
\[
\liminf_{n\to\infty}\big(C_p(n;u)/n!\big)^{1/n}\ge 1/R',
\quad
\liminf_{n\to\infty}\big(P_p(n;u)/n!\big)^{1/n}\ge 1/R'.
\]
Thus among balanced patterns with a fixed common multiplicity m, the EGF radius equals R **if and only if** the pattern is a concatenation of permutation blocks. In the block case the entire heavy-core property below also holds; in the nonblock case the heavy-core series has finite maximum-marker radius at each fixed positive length variable.

## 2. A continuous multidimensional permutation avoidance lemma

Fix a d-dimensional permutation matrix T of side q>=2, meaning q points with all q distinct coordinates in every axis, each coordinate in [q]. Let B_T(r) be the probability that r independent uniform points in [0,1]^d contain no q-point subset with coordinate orders T. For fixed d>=2 and q,T,
\[
c_T^r/(r!)^{1/(d-1)}\le B_T(r)\le C_T^r/(r!)^{1/(d-1)}.
\tag{1}
\]

**Upper bound.** The multidimensional Füredi–Hajnal theorem of Klazar and Marcus (2007), "Extensions of the linear bound in the Füredi–Hajnal conjecture", Advances in Applied Mathematics 38, 258–266, DOI 10.1016/j.aam.2006.05.002, arXiv:math/0507164, bounds the number of 1 entries of a T-avoiding binary b^d matrix by K_T b^{d-1}. Here matrix containment means an order-preserving selection of coordinates in each dimension and retention of the selected pattern ones; extra ones are permitted.

We also need the number N_b of possible T-avoiding supports for dyadic b. Contract all 2^d cells of each small cube to their OR. If the contracted support contains T, any choice of one occupied fine cell in each selected cube lifts to T, because the q selected coarse cubes have different coordinate indices in every axis. Hence a contracted support also avoids T. Its occupied cubes number at most K_T (b/2)^{d-1}; each has fewer than 2^{2^d} possible nonempty expansions. Thus
\[
\log N_b\le \log N_{b/2}+K_T(b/2)^{d-1}2^d\log 2.
\]
Summing the geometric series gives log N_b=O_T(b^{d-1}). This is the standard dyadic matrix-counting argument in this dimension.

Partition each continuous axis into b equal intervals, where b is the smallest power of two at least r^{1/(d-1)}. If the point set avoids T, its occupied grid support avoids T, by the same lifting argument. The union bound over possible supports gives
\[
B_T(r)\le N_b (K_T/b)^r
 \le C_0^r r^{-r/(d-1)}\le C_0^r/(r!)^{1/(d-1)}.
\]

**Lower bound.** Choose any two points of T; by reflecting axes where necessary, their relative coordinate orders become strictly increasing in every coordinate. It suffices to construct an antichain for strict coordinatewise order after these reflections. Put a=ceil(r^{1/(d-1)}), b=(d-1)a. In [b]^d there are a^{d-1} distinct cells of constant coordinate sum: choose the first d-1 coordinates in [a] and take the last coordinate equal to b+1 minus their sum. Each coordinate lies in [b]. Choose r such cells. The probability of exactly one point in each is r! b^{-dr}. Distinct equal-sum cells have opposite strict inequalities in at least two coordinates, so no points in them are strictly comparable. In particular T is absent. Using b<=2(d-1)r^{1/(d-1)} and r!>=(r/e)^r yields the lower bound (1).

This proves (1); only the published extremal matrix theorem is external. For d=3,q=2 the companion 1212/1221 manuscript gave a self-contained grid-antichain upper bound without that theorem.

## 3. Random words with exactly m occurrences per label

Generate a random word by drawing, independently for each of r labels, one continuous uniform rank coordinate in [0,1], and m independent continuous uniform occurrence times in [0,1]. Rank the labels by their rank coordinates and read the sorted occurrence times. This gives a uniform word with m copies of each rank; indeed every such word has the same number (m!)^r of permutations of the independently ordered distinguishable occurrence tokens, and independent rank permutation does not change uniformity.

### Lower bound and nonblock case

The event that every label has one occurrence in each of m fixed equal-length time intervals has probability (m!/m^m)^r. Conditional on it, the ordered times, affinely rescaled in their own intervals, and the rank coordinate are independent uniform coordinates in [0,1]^(m+1). The q-label projection of the word necessarily consists of m permutations of those q labels. Since an occurrence of balanced p must use all m copies of each of its q ranks, it is impossible if p is nonblock. For a block p, the occurrence condition in this event is precisely the multidimensional permutation T whose first-axis order is the increasing rank order and whose remaining m orders are the m blocks of p. Equation (1) with d=m+1 proves the lower half of Theorem A.

### Upper bound for a block pattern: countable dyadic grouping

For each label independently, recursively bisect its occurrence-time interval, starting from [0,1], until each retained interval contains exactly one time; discard empty children, keep unary nodes if all times fall on one side, and stop at singleton leaves. The resulting finite dyadic leaf set g is well-defined almost surely; its m intervals are pairwise disjoint and ordered. Group labels by their exact leaf set g. The probability w_g of a given valid leaf set is m! times the product of its leaf lengths. The event specifying the leaf set is precisely that each leaf contains one of the m tokens, because the internal split occupancy counts then follow from the leaf counts. Given this group, the sorted occurrence times are independent uniforms in their respective leaves, independently of the rank coordinate.

For any group of s labels, all first occurrences precede all second occurrences, and so on. Its conditional avoidance probability is exactly B_T(s), bounded by A^s/(s!)^(1/m) from (1). Avoidance of the full word implies avoidance within every group.

The crucial summability is
\[
W=\sum_g w_g^\alpha<\infty,\qquad \alpha=m/(m+1).
\tag{2}
\]
To prove it, let S_j denote the analogous sum of probability powers for j tokens recursively separated by dyadic subdivision, with S_1=1. For j>=2, follow the unary prefix until the first nontrivial split. A specified unary direction at each step has probability 2^{-j}; there are two choices of direction. After l unary steps the first split into a and j-a tokens has probability binom(j,a)2^{-j}, with 1<=a<j. Conditional on the split, both subtree leaf sets are independent with the respective j-token laws rescaled. Thus, by summing nonnegative terms,
\[
 S_j=\left(\sum_{l\ge0} 2^{l(1-j\alpha)}\right)
 \sum_{a=1}^{j-1}(\binom ja2^{-j})^\alpha S_a S_{j-a}.
\]
Because alpha>1/2, every geometric series here is finite. Induction proves (2), W=S_m.

Write beta=1/alpha=1+1/m. Conditional on group sizes n_g (sum r), the group constraints are independent, since rank coordinates and times remain independent across labels. The multinomial grouping bound gives
\[
 Q_p(r)\le A^r r!\sum_{\sum n_g=r}\prod_g\frac{w_g^{n_g}}{(n_g!)^\beta}.
\]
Each summand is the beta-th power of the multinomial term prod_g (w_g^alpha)^{n_g}/n_g!. Since beta>=1, the sum of beta powers of nonnegative terms is at most the beta power of their sum. Apply the multinomial theorem (or first truncate to finitely many groups and pass monotonically to the limit), obtaining
\[
 Q_p(r)\le A^r r!\left(\frac{W^r}{r!}\right)^\beta
   =(A W^\beta)^r/(r!)^{1/m}.
\]
This completes Theorem A.

## 4. Heavy-core identity and entire core

Call a label heavy if it occurs at least m times, light otherwise. Deleting all light labels and standardizing the remaining ranks preserves and reflects avoidance, since every label of p occurs exactly m times.

Let h_{n,r} count packed p-avoiding cores of length n with exactly r ranks, each heavy; define H_p(x,v)=sum_{n,r} h_{n,r}x^n v^r/n!. For fixed r, condition on multiplicities a_1,...,a_r>=m of a uniformly shuffled core. Select a distinguished m-token subset for each rank. The resulting subword has the uniform m-occurrence law, so the probability the entire word avoids p is at most Q_p(r). Hence, coefficientwise in x,
\[
 \sum_n h_{n,r} x^n/n!\ \preceq\ Q_p(r)M_m(x)^r.
\tag{3}
\]
For block p the bound from Theorem A makes the sum over r absolutely and uniformly convergent on every compact set of complex x,v, by the ratio test. Thus H_p is jointly entire.

For a core with r ranks, add s light ranks (each multiplicity in [1,m-1]). Choosing which r of the r+s ranks are heavy gives binom(r+s,r), and shuffling the heavy and light positions is exactly EGF multiplication. The light factor is L_m(x)^s. Therefore the exact full EGF is
\[
 F_p(x,u)=\sum_{n\ge0} C_p(n;u)x^n/n!
 =\sum_{r,s\ge0}u^{r+s}\binom{r+s}{r}L_m(x)^s
       \sum_n h_{n,r}x^n/n!
 =\frac{H_p(x,u/(1-u L_m(x)))}{1-u L_m(x)}.
\tag{4}
\]
All steps are formal positive coefficient identities; for block p they give the asserted analytic continuation. In the nonblock case the term with exactly m copies per heavy label is at least (x^m/m^m)^r before weighting by v^r: explicitly h_{mr,r}/(mr)!=Q_p(r)/(m!)^r >=m^{-mr}. Thus H_p(x,v) has radius in v at most m^m/x^m for each real x>0, as opposed to the entire block case.

## 5. Sharp stretched-exponential bounds for block p

Fix u>0, R as above, and let J(z)=u L_m(Rz). Its coefficients form a probability distribution of a positive integer step in [1,m-1]. If S_s is the sum of s independent such steps, S_0=0, then
\[
 a_t=[z^t](1-J(z))^{-1}=\sum_s \Pr(S_s=t).
\]
Since the steps are positive, the events of hitting t at different step numbers are disjoint, so a_t<=1. Also a_t>=a>0 uniformly: a_0=1, all initial a_0,...,a_{m-2}>0 by the positive step-1 probability, and thereafter the renewal recurrence is a convex combination of the preceding m-1 values.

More generally,
\[
 A_{t,r}=[z^t](1-J(z))^{-r-1}=\sum_s\binom{r+s}{r}\Pr(S_s=t).
\]
If t+h=n and h>=mr, then r+s<=n and A_{t,r}<=n^r/r!. For t>0 every contributing s>=t/(m-1), so
\[
 A_{t,r}\ge a\,(t/(m-1))^r/r!.
\tag{5}
\]
By (4), the exact normalized full count is
\[
 Z_n=R^n C_p(n;u)/n!=\sum_{h,r}u^r R^h h_{h,r} A_{n-h,r}/h!.
\]
Using (3), the upper half of Theorem A, and the upper bound on A gives
\[
 Z_n\le \sum_{r\ge0}(D n)^r/(r!)^\beta
 \le \left(\sum_{r\ge0}(D n)^{r/\beta}/r!\right)^\beta
 =\exp(\beta(Dn)^{1/\beta}),
\tag{6}
\]
where D=u M_m(R) C and beta=1+1/m. For the lower bound keep only cores of r labels each appearing m times, so h=mr. Their normalized weight is u^r R^{mr} Q_p(r)/(m!)^r. For r=o(n), (5) and the lower half of Theorem A give a contribution at least
\[
 a (D_0 n)^r/(r!)^\beta
\]
for a fixed D_0>0. Choose r=floor(epsilon n^(1/beta)) with epsilon small enough that D_0/epsilon^beta>2. Since r!<=r^r, this yields exp(Omega(n^(1/beta))). Together (6) and this lower bound prove the full asymptotics.

### Primitive lower bound

We need a uniform polynomial loss for making light words primitive. Given a fixed light multiset of length t and multiplicities at most m-1, a uniformly shuffled word has expected adjacent-equal pairs
\[
 (t-1)\sum_i a_i(a_i-1)/(t(t-1))\le m-2.
\]
For m=2 it is always primitive. For m>=3, at least half the words have at most K=2(m-2) equal adjacencies, by Markov's inequality.

For sufficiently large t depending only on m, any word with an equal adjacency can reduce the number of such adjacencies by one transposition without creating another. Take one position i of an equal pair, with label A. Choose a position j nonadjacent to i whose label differs from A and both old neighbors of i, and whose neighbors (when present) both differ from A. The exclusions comprise O(m) positions, since each label occurs at most m-1 times and each occurrence has at most two neighbors; also exclude i and its immediate neighbors. Hence such j exists. Swapping the two labels removes the selected equality, creates none, and changes no other adjacencies. Use a deterministic choice of i,j until all equal adjacencies are gone. At most K transpositions are used on the half of words above. For each primitive output, at most sum_{k=0}^K t^{2k} inputs can map to it, by reversing transpositions. Thus the primitive fraction is at least c_m t^{-2K}, uniformly for every light multiplicity vector of sufficiently large length t.

For the full lower-bound construction with h=mr=O(n^gamma), restrict light words to their primitive fraction and choose the h heavy positions to be nonadjacent. The latter reduces the shuffle count from binom(n,h) to binom(n-h+1,h), a ratio at least exp(-O(h^2/n)): use the product of h factors 1-(h-1)/(n-j), j=0,...,h-1, and log(1-y)>=-2y for y<=1/2 when n is sufficiently large. Every resulting word is primitive regardless of heavy-core adjacencies, because light and heavy label sets are disjoint. Both losses together are exp(-O(n^{2gamma-1}+log n))=exp(-o(n^gamma)). This proves the matching primitive lower bound, with (6) still an upper bound.

### Analytic and probabilistic consequences

The root test gives exact radius R for both EGFs. For a sequence of positive coefficients between exp(c n^gamma) and exp(C n^gamma) for sufficiently large n, its generating series evaluated at e^{-epsilon} has logarithm Theta(epsilon^{-gamma/(1-gamma)}). For the upper bound maximize C n^gamma-(epsilon/2)n over n>=0 and sum the remaining geometric series. For the lower bound retain one term with n of order epsilon^{-1/(1-gamma)} and small enough proportionality constant. Apply this to Z_n and the corresponding primitive coefficients, with gamma/(1-gamma)=m and epsilon=-log(x/R). A finite-order pole or an algebraic branch singularity cannot have this growth, since an algebraic function has only finite Puiseux powers at a finite point. Equation (4) and entire H prove the isolated essential singularity at R for the full EGF.

For concentration, the contribution of r<=delta n^gamma is at most (n+1)exp(o_delta(1)n^gamma) using the summand (Dn)^r/(r!)^beta and r!>=(r/e)^r; this holds for delta sufficiently small (the maximum in this range is at its upper endpoint). Divide by the exp(c n^gamma) lower bound. To bound large heavy mass h, tilt each heavy contribution by eta^h with a fixed eta>1. The proof of (6) applies with M_m(eta R) in place of M_m(R), while the light renewal coefficients are unchanged. Hence the tilted total is at most exp(C_eta n^gamma). Markov's inequality bounds h>=B n^gamma by exp((C_eta-B log eta)n^gamma) times the inverse normalized denominator. For large B this is exponentially small. The arguments also apply to primitive counts by upper-bounding the respective restricted numerators by full ones and using the primitive lower bound. Finally h>=mr implies the lower bound on h and upper bound on r from the corresponding bounds on r and h. This proves Theorem B.

## 6. Nonblock radius bound, including primitive words

For nonblock p, the subclass of heavy words formed by m arbitrary permutations of all r heavy labels avoids p. Its normalized count (r!)^m/(mr)! is at least m^{-mr}, by the multinomial theorem. All light words can be interleaved freely without creating p. Thus coefficientwise the full EGF dominates
\[
 G(x)=1/(1-u L_m(x)-u(x/m)^m),
\tag{7}
\]
by the heavy-core identity. Its positive radius is R'.

The same radius lower bound for coefficients holds in the primitive class. For r>=2, choose the m heavy permutations such that the first entry of each new block differs from the last entry of the preceding block; at least (r!)^m (1-1/r)^{m-1} >= 2^{1-m}(r!)^m choices remain. These heavy cores are primitive. Restrict light words to their primitive fraction from the previous section (at least c_m t^{-2K} when t is sufficiently large). Interleaving any two primitive words on disjoint rank sets stays primitive. Therefore the primitive coefficients dominate those of (7) restricted to r>=2 and t>=T (light length) up to a fixed inverse-polynomial factor in n.

For clarity, the removal of r<2 terms does not change the exponential lower bound: their EGF is a finite sum of powers of (1-uL_m(x))^{-1} times polynomials, with radius at least R>R'. Removal of t<T terms also leaves exponential order unchanged: there are finitely many s light labels and multiplicity vectors, and summing r with factor binom(r+s,r) yields functions with radius at least m u^{-1/m}>R'. Meanwhile, at R' the polynomial J'(z)=uL_m(R'z)+u(R'z/m)^m has positive coefficients summing to one and step 1 has positive probability. (Here J' is a name, not differentiation.) The same renewal argument gives [x^n]G>=c R'^(-n) for all n. The excluded terms have exponentially smaller coefficients, by Cauchy's estimate at any real radius strictly between R' and their convergence radii. Thus the restricted coefficients are >=c'R'^(-n) for all large n, and the polynomial loss in the primitive fraction proves the claimed liminf. Theorem C follows.

## 7. Consequence for some unbalanced patterns and alternating binary patterns

For any pattern p with at least two ranks, maximum multiplicity m>=2, if p can be split into at most m consecutive repetition-free blocks, then p is a subsequence of a balanced block pattern on the same ranks obtained by padding each block to a full permutation and adding blocks to reach m. Avoidance of p implies avoidance of that padded pattern. Conversely any word whose label multiplicities are all <=m-1 avoids p. Therefore the full and primitive EGFs have exact radius R, the root of uL_m(R)=1, by the upper bound of Theorem B and the light-only lower bound (primitive loss polynomial). The upper stretched-exponential correction of Theorem B also applies, but its positive lower correction is not asserted for unbalanced p. In particular this gives radius 1/u for 1123 (split 1|123) and sqrt(1+2/u)-1 for 1112/1121 (split into three repetition-free blocks), consistent with the previously known formulas for the latter.

Separately, the [degree-lemma proof](separate-differential-transcendence-agent20.md) extends verbatim from 1212 to any alternating binary pattern of length ell>=4. Every primitive avoider's anonymous two-label projection has at most ell alternating runs: ell+1 runs contain both ordered orientations. In an anonymous order-(ell-1) Davenport–Schinzel sequence, the only constraints come from ell-run projections; the required orientation of the two labels is always from earlier first occurrence to later (or its complete reversal, depending on the starting symbol of p), hence acyclic. Thus the maximum primitive length at maximum k equals lambda_(ell-1)(k), which is superlinear because ell-1>=3. Run contraction/inflation and the same degree lemma give separate differential transcendence of all four maximum-refined generating functions. This includes both even balanced alternating patterns and odd unbalanced alternating patterns. No univariate specialization or mixed-PDE claim is made.

## 8. Diagnostics and priority

[Finite checker](../sims/balanced_block_growth_agent20.py) (Python 3, seed 20261205) locally PASS: 373,896 split-coordinate pattern checks, 263,050 literal light/core and coefficient checks through length 7, and 2,100 bounded-multiplicity swap-repair trials. These are diagnostics, not premises of the proof. The code uses literal ordered-subsequence standardization for the light/core checks and exact integer counts for (4).

The known multidimensional extremal bound and dyadic support counting argument are explicitly credited. Scoped searches for balanced Cayley pattern growth, repeated-rank avoidance radii and multidimensional factorial probabilities (2026-12-05) found the established multidimensional permutation-matrix theory and fixed-alphabet word/partition avoidance literature, not the dyadic occurrence-time transfer, block/nonblock factorial dichotomy, heavy-core substitution or full/primitive stretched-exponential radius classification. This is bounded priority evidence, not a definitive novelty ruling. The general theorems extend the two-pattern result within Song 10.2/10.3 research, but are not claimed as additional separately sourced original problems. In particular Theorem C does not give the exact nonblock radii, and Song's full 10.2/10.4 series questions are not asserted solved by this manuscript. Independent review requested; no count.
