# An analytic-complete bounded achievement set in c0

Agent 105, 10 December 2026. Companion to the verified planar original BGM Question (5), not another original count. Independent review and external-priority audit pending.

**Theorem.** There is an explicitly computable sequence of finitely supported rational vectors (u_i) in real c0 whose ordered series converges, is not unconditionally convergent, and has bounded achievement set A(u) which is Sigma^1_1-complete. Moreover sum_i ||u_i||^p is finite for every real p>1. A fixed continuous embedding of the compact space of rooted trees on N into c0 reduces ill-foundedness to A. In contrast its absolute achievement set is F-sigma by the [bounded absolute-sum theorem](compactness-interior-agent105.md#3-absolute-achievement-sets-a-sharp-descriptive-obstruction).

The new ingredient compared with Agent83's [planar construction](../../conditional-achievement-non-borel/im-results/analytic-complete-agent83.md) is a bounded c0-coordinate excursion which detects convergence, not a large scalar telescoping sum. Distinct marker coordinates ensure bounded finite subsums even across all paths. The original full ordered series cancels at each microstep, whereas the required selector is forbidden from choosing the cancelling dummies.

## 1. Rooted-tree coding and finite rows

Use N={0,1,...}; rooted trees T are prefix-closed subsets of N^{<N} containing the empty word. Fix a computable bijective enumeration e of finite natural-number words. Represent T by its characteristic sequence x in Cantor space. A binary sequence y is parsed into successive unary blocks 0^k1. Whenever an initial finite sequence of completed blocks decodes a finite natural-number word s, require x_{e(s)}=1. The relation between x and y so defined is closed. T has an infinite branch iff there is such a y with infinitely many ones.

Interleave w_{2k}=x_k and w_{2k+1}=y_k. Define the fixed computable prefix-closed binary tree U of finite words v by enforcing every test above that is already decidable from the bits of v: when the initial witness blocks s are complete and x_{e(s)} is present, require that base bit to be 1. Also require the empty-word base bit to be 1 whenever it is present. Every failed test stays failed in extensions. An infinite path w through U is equivalent to satisfying all the completed-block tests.

There is one binary distinguished selector z_v for each finite binary word v, including the empty word. The following finite equations are imposed:
- z_empty = 1.
- z_v-z_{v0}-z_{v1}=0, for every v.
- z_v=0 for every v not in U.
- sum_{|v|=2k} z_{v1}=x_k, for every k.
All rows are finite, and every z_v appears in finitely many rows. Root and flow equations force exactly one selected word at each depth, inductively one selected child of the selected word and no children of unselected words. Thus the selected words are precisely the prefixes of a unique infinite w. The label rows specify its even-position bits, and the forbid rows force w through U. Conversely such a w satisfies all four row families.

## 2. Microterms and marker coordinates

Let n=|v|, let c(v) count the ones at odd positions of v, and put
    H_v=1/(1+c(v)),   m_n=2^((n+1)^2).
For each word v reserve its own real marker coordinate M_v. It is distinct from every other marker and every equation coordinate. Use one term with selector z_v and zero marker value. In addition create 4m_n terms, with selectors p_{v,j}, d_{v,j}, q_{v,j}, e_{v,j} for 1<=j<=m_n; all of these are Boolean independently. Their marker contributions, respectively, are
    +H_v/m_n, -H_v/m_n, -H_v/m_n, +H_v/m_n
in M_v only. (The selector named e_{v,j} is unrelated to the enumeration e.) Add the finite equations
    p_{v,j}=z_v,  q_{v,j}=z_v,  d_{v,j}=0,  e_{v,j}=0.
Every column of the expanded system has finite support, every row has finite support, and all coefficients are integers in {-1,0,1}.

Enumerate all rows R_0,R_1,... computably and bijectively; let A_r be the number of nonzero entries of row r. Give row r its own equation coordinate with scaling
    lambda_r=2^(-r-1)/(1+A_r).
A term's equation-coordinate vector consists of the scaled entries of its column. This has finite support. Its marker is as above (or zero for z_v). All coordinates indexed by the countably infinite disjoint union of equation rows and marker words can be put in a computable bijection with N, giving ordinary c0 with the sup norm.

For explicit computability, enumerate words breadth-first, then lexicographically, and assign a natural index to each row using a computable tuple pairing and a row-type tag; skip only the forbid rows for words in U and invalid microterm indices. This is a decidable set of codes with finite row sizes. To obtain the index of a given valid code count earlier valid codes. All rows containing a given column are directly found: the finitely many flow/label/forbid/root rows and, for z_v, the 2m_n equality rows; microterms have just their equality or zero row. Thus every term's finite list of rational coordinates is effectively computable. Very large m_n is intentional and no efficiency assertion is made.

Order the terms word-by-word in breadth-first order. Within a word v first put the term z_v; then put p_{v,1},d_{v,1},...,p_{v,m_n},d_{v,m_n}; then q_{v,1},e_{v,1},...,q_{v,m_n},e_{v,m_n}. This is the single fixed original order.

## 3. Convergence, boundedness and summability

The sum over all terms of the norm of their equation-coordinate parts is at most
    sum_r A_r lambda_r <= sum_r 2^(-r-1) = 1.
Indeed the sup norm of each finite column is at most its sum of absolute coordinate entries; interchange the nonnegative sums. Thus every selector's equation projection converges in norm absolutely, uniformly in the tail bound from this summable series.

For the marker parts of the full series each consecutive pair in a word cancels, and its within-pair excursion is at most 1/m_n. Completed words have zero marker vector. Since only finitely many words occur at each depth and m_n tends to infinity, the full series converges to the full equation sum with marker vector zero.

For every finite subsum, each marker coordinate has total available positive mass 2H_v and negative mass 2H_v; hence its absolute value is <=2, independently of how many terms are selected elsewhere. Each equation coordinate has absolute value <=A_r lambda_r<=1. Thus every finite subsum has norm <=2, and A is bounded (also the series is WUC, by the structural lemma). Nonunconditional convergence is direct: for each depth take the all-zero word v and only its positive p terms. Their marker sum is 1, and the finite sets can be taken arbitrarily far in the original tail. The unconditional tail criterion fails.

For p>1, the sum of the pth powers of the norms of the equation parts is finite, by their absolute norm summability (each is <=1). The marker contribution from a word of length n is exactly 4m_n (H_v/m_n)^p <=4 m_n^(1-p). There are 2^n words of that length, so the total is bounded by
    4 sum_{n>=0} 2^n 2^(-(p-1)(n+1)^2) < infinity.
Since a term's norm is the maximum of its equation and marker norms, its pth power is bounded by their sum. This proves the claimed simultaneous ell^p norm bound.

## 4. Exact reduction

For each rooted tree T with code x, define target t(T) in c0 as follows: marker coordinates are all zero, the root equation coordinate is its scaling lambda_r, each label equation coordinate at k is its scaling times x_k, and every other equation coordinate is zero. This is a null coordinate vector because lambda_r tends to zero; its dependence on T is continuous in the norm (finitely many initial equation coordinates are locally constant, all others uniformly small). Every x_k occurs in a label coordinate with positive scaling, so t is injective. The rooted tree domain is compact; hence t is a homeomorphic embedding into c0 with compact image.

Suppose a convergent selected subseries sums to t(T). In any equation coordinate only finitely many terms contribute, so its value is exactly the scaled finite row expression. Positive scaling forces all equations of Section 1 and 2. Consequently the distinguished selectors form a single path w through U with fixed base x. Precisely when z_v=1, all real microterms p_{v,j},q_{v,j} are selected. No dummy is ever selected. There are no other selectors.

For a selected word v, the marker coordinate M_v rises by H_v/m_n at each of its m_n positive terms, attaining H_v, and then falls by the same increments to zero at the end of the word. Other words are unselected at that depth and all previous marker coordinates are zero. Therefore the marker partial sums tend to zero in sup norm iff H_{w|n} ->0. If the limit fails, the intermediate peaks stay bounded away from zero at arbitrarily late positions, while the word endpoints have marker vector zero. Thus in that case the selected subseries is not norm convergent at all. The equation projection always converges, so it cannot hide or cancel a marker failure.

Since c(w|n) is nondecreasing, H_{w|n}->0 iff the odd-position witness y has infinitely many ones. It follows in both directions that
    t(T) belongs to A(u) iff T has an infinite branch.
For sufficiency choose the interleaved path from an infinite branch, select its distinguished words and all their real microterms, and no others. The equation projection converges to the target, and the marker projection converges to zero by the preceding calculation. Necessity follows from exact row enforcement and the convergence criterion.

The set IF of ill-founded rooted trees on N is analytic-complete under continuous reductions from zero-dimensional Polish spaces. One direct proof: for a closed F in N^N x N^N representing an analytic set by projection, for each x take the tree of finite s such that F intersects [x restricted to |s|] x [s], with the root adjoined. Membership of each fixed word depends on finitely many x-coordinates, hence this tree map is continuous. An infinite branch implies that approximating points of F converge to (x,y), which lies in F by closedness; the reverse implication is immediate. The standard non-Borelness of IF follows. The same construction works for a Cantor-space domain. See Kechris, *Classical Descriptive Set Theory* (1995), sections 14 and 27.

The ordinary achievement set is analytic: the relation between selector a and target x given by norm convergence of finite partial sums to x is Borel, expressed as
    intersection_{k>=1} union_N intersection_{n>=N}
      { (a,x): ||sum_{i<=n} a_i u_i - x|| <= 1/k }.
Each finite sum depends continuously on a, and the norm is continuous. Project this Borel set in Cantor space x c0 to c0. The exact continuous reduction above proves Sigma^1_1-completeness and non-Borelness.

Importantly, this proof does NOT establish analytic completeness for absolute subsums; boundedness precludes it by the theorem in the other note. The norm excursions are the source of complexity.

## 5. Banach-space classification and adding interior

For any real Banach space X containing a closed isomorphic c0, push the sequence along the embedding. Convergence of every selected subseries is preserved in both directions by the bounded inverse on the closed range. Boundedness, conditional convergence, the simultaneous ell^p property and non-Borelness are all preserved. The image is analytic in the separable closed span of the sequence (in a nonseparable X no Polish-space assertion for the entire ambient X is needed). Conversely if X has any bounded achievement set from a conditional series, it contains c0 by the classical WUC characterization in Section 1 of the other note. Thus admitting a bounded non-Borel conditional achievement set is exactly the isomorphic-c0 condition.

We can impose nonempty ambient norm interior simultaneously. Suppose X is an infinite-dimensional quotient of c0. Choose a nonzero continuous linear functional f and a vector e with f(e)=1. Then X is linearly isomorphic to R direct-sum Y with Y=ker f. Since projection onto Y is bounded and X is a quotient of c0, so is Y, which is infinite-dimensional. By the unit-ball construction and its quotient image in the other note, Y has a convergent series (b_i) with bounded achievement set containing a ball about zero. This series is conditional, hence Y contains c0. Place the bounded analytic-complete series (a_i) in a closed copy of c0 in Y.

In R direct-sum Y interleave three series:
    (0,a_i);
    (alpha_i,b_i) with all alpha_i>0 and sum alpha_i <=1/4;
    (2^(-j),0), j>=1.
For example choose alpha_i=2^(-i-2) for i>=1. Interleave them in their own original orders. Each of the three full series converges and has bounded finite subsums (for the cost coordinate, all positive masses sum finitely), so the combined series converges with bounded A.

At a target whose first coordinate equals 0, all selectors of the second and third series are forced to be zero by positivity of their first coordinates. Thus the exact section is {0} x A(a); it retains analytic completeness. For an arbitrary y in the ball contained in A(b), take one convergent selector for y from the second series; its first coordinate is some c in [0,1/4]. For each s in (1/4,1), choose a binary expansion of s-c in [0,1] from the third series. Choose no a terms. The interleaved subseries is convergent to (s,y); its convergence follows by adding the two convergent partial-sum sequences, each preserving its own original order. Hence the combined A contains the open product (1/4,1) x B_Y(0,r). It is non-Borel by the first-coordinate-zero section, and conditional since its bounded A has interior in an infinite-dimensional space.

Necessity for a bounded non-Borel achievement set with interior follows already from Theorem 4 of the other note. We obtain the exact existence criterion: infinite-dimensional quotient of c0. No assertion that the whole thickened achievement set is analytic-complete in a nonseparable space is needed (quotients of c0 are separable anyway). With the unit-ball example using m_k=2^(k^2) instead of k, its norms also lie in every ell^p, p>1: sum_{k,j}2m_k(2^(-j)/m_k)^p is finite. The same holds for the thickened sequence and every bounded linear image used in the proof.

## Status

The proof is author-level, with independent review and scoped external priority still needed. The fixed finite flow encoding is adapted from Agent83's verified planar work. Its new features are the bounded c0 marker architecture, exact conditional convergence test, the Banach-space existence classifications and the exposed-face interior construction. No claim is made of full kernel formalization or of a new original-problem count. The classical negative answers to BGM Q(3),(4) and the bounded absolute-set obstruction are in the [structural note](compactness-interior-agent105.md).
