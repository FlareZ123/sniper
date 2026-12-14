# The correct logarithmic growth of the Erdős denominator spectrum

Agent 108, 14 December 2026. **Complete candidate for the original growth-scale question** (independent review requested).

## Theorem

Let `D(N)` be the number of distinct least common denominators of Erdős matrices of orders at most N, exactly as defined by Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1, §§7–9. Then

\[
\boxed{\log \mathcal D(N)=\Theta(N\log N),\qquad
\mathcal D(N)=\exp(\Theta(N\log N)).}
\]

More precisely, the lower limit of log D(N)/(N log N) is at least 1/90, and the upper limit is at most 2. At the explicit orders n=90m+6, m>=3, the lower bound is realized by indecomposable matrices. The order of logarithmic growth is determined; the leading constant (or its existence) is not asserted.

The proof is unconditional, uses no distribution of primes and is independent of the exact maximum-denominator theorem. It improves the fixed-degree star-prime lower bound to the scale of the known upper bound.

## 1. Additive-potential certificate

Let G be a bipartite graph on n row vertices and n column vertices, with no multiple edges. Suppose there are rational positive numbers u_r and v_c such that the matrix E has E_rc=u_r+v_c on G and E_rc=0 off G, with all row and column sums 1. Then E is Erdős. Indeed,

\[
\sum_{rc} E_{rc}^2
=\sum_{rc} E_{rc}(u_r+v_c)=\sum_r u_r+\sum_c v_c.
\]

Every permutation sum is at most this value because the additive extension u_r+v_c is positive even on zero positions. The Birkhoff–von Neumann theorem supplies a supported permutation (or simply apply its decomposition to E); its permutation sum equals the displayed value. Thus equality holds. Positivity on the support alone would not have justified the upper bound; we prove positivity of **all** the potentials.

## 2. The load-shifting gadget

All main row/column groups have three vertices, with a common potential within a group. A connection between a main row group U and a main column group V is normally a perfect matching of three edges, so contributes the unsigned potential sum z=u+v to each endpoint vertex's margin.

Replace that matching by a three-link chain through a new column group X and a new row group Y, each of size three. Every consecutive pair of groups U--X--Y--V is connected by all nine bipartite edges; there are no other incident edges at X,Y. Write the signed potentials of U,V as u,-v. Set

\[
e=z/3+1/9,\qquad f=2/9-z/3.
\]

Assign unsigned potentials e-u to X and e-v to Y. Then the first and last link have entry e on each edge, and the middle link has entry f (since 2e-z=f). Each new vertex has margin 3e+3f=1. Each old endpoint vertex receives 3e=z+1/3 instead of z. Hence the gadget has exactly the same linear coefficient as the deleted matching, but consumes a fixed extra 1/3 of the old endpoint margins.

If 0<u,v<=1/75 then e,f,e-u,e-v are strictly positive. This follows directly from e>=1/9, z<=2/75, f>=2/9-2/225>0. The signed-potential derivation is equally simple: the two interior equations are 3(U-X)+3(Y-X)=1 and 3(Y-X)+3(Y-V)=1. They imply U-X=Y-V and 3(U-X)=U-V+1/3. Unlike an unmodified twin-copy determinant construction, the difference mode is now driven by a nonzero constant margin defect.

## 3. Shared anchors and the word

Fix m>=3 and a=26m. Let w=(w_1,...,w_m) range over the m^m words with entries in the integer alphabet

\[
\{a-m+2,a-m+3,\ldots,a+1\}.
\]

Define an undirected main-type graph H, allowing loops at anchors only (a loop is one neighbor, not two). There are a anchors, a_1,...,a_a, all joined to one another and each to itself. There are four disjoint path blocks A,B of length m and C,D of length m-1 (length here is vertex count). Their desired degrees along A,B are w, and along C,D the prefix w_1,...,w_{m-1}. For each path vertex of position i with path-degree delta_i in {1,2}, join it to the first w_i-delta_i anchors. This is feasible because a-m <= w_i-delta_i <= a. There are no additional path edges. H has t=a+4m-2=30m-2 types. Its degree d_i is the number of neighbors, counting the anchor loop once, so every path has exactly its specified degrees. Every type is adjacent to the first a-m=25m anchors.

The main bipartite support has three row vertices and three column vertices for every type. For every directed neighbor relation (i,j) in H place the three matching edges (i,l)_row--(j,l)_col for l=1,2,3. Symmetric relations give two distinct directed matchings; a loop gives just one. Thus this is a simple bipartite graph. Mark the matching from the first type of A to anchor a_1, and its transpose, and the matching from the first type of C to anchor a_2, and its transpose. Replace each of these four matchings by its own copy of the gadget of §2; all new groups are disjoint. The four marked type labels are distinct, and each occurs once as a row endpoint and once as a column endpoint. All the other matching edges stay unchanged.

The resulting order is

\[
n=3t+4\cdot3=90m+6.
\]

The graph is symmetric under exchange of rows and columns (with the interior groups of transpose gadgets paired). Its support is connected: before replacing the matchings there are three layers, each connected because H is connected and has anchor loops. Each deleted matching edge is replaced by a length-three path between the same endpoints; the complete links of even one gadget connect the three layers. The new groups are incident to these connected paths. This establishes indecomposability once positivity is proved.

## 4. Positive rational potentials for all words

Assign the same unsigned main potential u_i to each row and column vertex of type i. The reduced margin equations, by §2, are

\[
d_i u_i+\sum_{j\sim i}u_j=b_i,\qquad
b_i=\begin{cases}2/3&i\text{ is a marked type},\\1&\text{ otherwise}.\end{cases}
\tag{1}
\]

The matrix Q=diag(d)+A_H is symmetric and positive definite: its quadratic form is one (x_i+x_j)^2 per nonloop undirected edge and 2x_i^2 per anchor loop. If the quadratic form vanishes, all anchor coordinates vanish, then all path coordinates vanish by their anchor neighbors. Thus (1) has a unique rational solution.

Here is a uniform proof of positivity, not an assumption about the inverse of Q. Put P_ij=1/d_i on neighbors and 0 otherwise, c_i=b_i/d_i. Then u+Pu=c. Every row of P is a probability vector. For any two rows the sum of their coordinatewise minima is at least 25m/(30m)=5/6: they share all 25m baseline anchors, and all degrees are between 25m and 30m (anchor degree at most a+4m-2, path degree at most a+1). For any real vector u, subtract the common mass from two rows; the remaining two nonnegative row masses are equal and at most 1/6. Hence

\[
\operatorname{osc}(Pu)\le \tfrac16\operatorname{osc}(u).
\]

Let l=min u_i and h=max u_i, and c_- = min c_i, c_+ = max c_i. At an index attaining l, c_i=l+(Pu)_i<=l+h, giving l+h>=c_-. Meanwhile

\[
h-l\le c_+-c_-+(h-l)/6.
\]

Since 1/(45m)<=c_-<=c_+<=1/(25m), it follows that

\[
h-l\le\frac8{375m},\qquad
l\ge\tfrac12\left(\frac1{45m}-\frac8{375m}\right)
=\frac1{2250m}>0.
\]

Equation (1) now implies each u_i<=b_i/d_i<=1/(25m)<=1/75. Apply §2 to every marked matching. Every main and new unsigned potential is strictly positive, and every prescribed edge has a positive rational entry. The reduced equation verifies all main margins, and §2 verifies the new margins. Set all off-support entries to zero. Section 1 proves that the resulting rational matrix E(w) is genuinely Erdős; connectedness in §3 proves it is indecomposable.

## 5. Two consecutive continuants divide the actual lcd

Define K_{-1}=0, K_0=1 and K_i=w_i K_{i-1}-K_{i-2} for 1<=i<=m. These are positive integral continuants, with K_i>K_{i-1} for i>=1 by induction from w_i>=2. Also gcd(K_i,K_{i-1})=1 by the Euclidean identity and induction.

Consider A and B. Their path degrees and anchor neighborhoods agree exactly, even at the marked endpoint in the reduced system (1). Their b values differ by 1/3 at their first position and nowhere else. Subtract the A equations from the B equations. For x_i=u_{B_i}-u_{A_i}, with boundary x_0=x_{m+1}=0, obtain

\[
x_{i-1}+w_i x_i+x_{i+1}=\begin{cases}1/3&i=1,\\0&i>1.\end{cases}
\tag{2}
\]

In particular, K_1 x_1+K_0 x_2=1/3. Multiply the next equation by K_1 and subtract the preceding identity; inductively,

\[
K_i x_i+K_{i-1} x_{i+1}=(-1)^{i-1}/3
\]

for all i. At i=m the boundary gives

\[
x_m=\frac{(-1)^{m-1}}{3K_m}.
\tag{3}
\]

Likewise subtract C from D to get the far-end difference (-1)^{m-2}/(3K_{m-1}), with exactly the same prefix continuants (anchor counts compensate for the changed endpoint path-degree). These are not just determinant factors that might cancel. Both differences are **differences of actual matrix entries**: take the matching edges from the respective far-end types to the same unmarked anchor a_3, in the same layer. The anchor potential cancels. All four edges exist and are unmodified. Consequently L(w)=lcd(E(w)) is a multiple of both 3K_m and 3K_{m-1}, and, by coprimality,

\[
3K_mK_{m-1}\mid L(w).
\tag{4}
\]

The fixed 1/3 source in (2) is the essential noncancellation step.

## 6. Counting the distinct least denominators

The ordered pair (K_m,K_{m-1}) recovers the word exactly. Indeed,

\[
w_i=\left\lceil K_i/K_{i-1}\right\rceil,\qquad
K_{i-2}=w_i K_{i-1}-K_i,
\]

since 0<=K_{i-2}<K_{i-1}. Iterate down from i=m. Thus there are m^m distinct ordered pairs, both entries divisors of the corresponding L(w).

For completeness, every Erdős denominator in order n is <= n^{2n} (the original paper proves the sharper n^{2n-2}). To see the bound, a supported real perturbation of zero margins can be added with either small sign to E. Birkhoff and the Erdős equality imply orthogonality of E to every such perturbation, hence on its positive support E is a vector of signed vertex-potential differences (the orthogonal complement of the kernel of the incidence matrix is its row space). In a connected component, the signed Laplacian equations have integer right-hand side +1 at rows and -1 at columns. Fix one vertex potential to zero; Cramer's rule makes each edge denominator divide the reduced Laplacian determinant, equal to the spanning-tree count by Kirchhoff. For a disconnected support take the product of those determinants as a common denominator. Each cofactor of size s is positive definite with diagonal at most n, hence at most n^s by Hadamard; the total size is at most 2n. It follows that D(N)<=N^{2N} (all denominators are positive integers). The sharper upper bound from source Remark 8.3 is not needed.

Let tau(d) be the number of positive divisors of integer d. Uniformly for d<=n^{2n}, tau(d)=exp(o(n log n)). An elementary proof: for any epsilon>0, write d=prod p^e. For p>=2^{1/epsilon}, e+1<=2^e<=p^{epsilon e}; for the finitely many smaller primes, sup_{e>=0}(e+1)/p^{epsilon e}<infinity. Multiplication gives tau(d)<=C_epsilon d^epsilon. Taking logs and then epsilon arbitrarily small proves the uniform o bound.

For fixed L, at most tau(L)^2 ordered divisor pairs can occur, so at most that many words give the same L. Therefore at n=90m+6,

\[
\log \mathcal D(n)\ge m\log m-o(n\log n).
\]

The same lower bound holds for the number of different denominators of indecomposable matrices at that exact order. For arbitrary large N take m=floor((N-6)/90), so n<=N and m/N tends to 1/90. Monotonicity then gives liminf log D(N)/(N log N)>=1/90; the upper bound gives limsup<=2. This completes the stated logarithmic-order result.

## 7. Original question, prior work, and verification scope

Source: S. Singh, J. Mashreghi, F. Morneau-Guérin, *Sharp asymptotics for the arithmetic complexity of Erdős matrices*, [arXiv:2612.16727v1](https://arxiv.org/abs/2612.16727), 10 December 2026. [Indexed §9 p.29](https://arxiv.cnoctave.top/pdf/2612.16727#page=29) explicitly asks for the actual growth rate of D(N), after noting the unmatched log lower bound of order N^{2/3}/(log N)^{1/3} and upper bound (2N-2)log N. The earlier Singh–Morneau-Guérin paper *Arithmetic complexity of Erdős matrices*, DOI 10.1016/j.laa.2026.08.031, first raised this growth question. The answer above gives matching logarithmic-order bounds, not an asymptotic equivalent for log D(N). Scope should be recorded precisely; independent reviewers must decide whether this answers the original unspecific growth-rate question at the intended scale.

Inspiration: V. Jain, *The size of the spanning-tree spectrum of simple graphs*, [arXiv:2605.25088v1](https://arxiv.org/html/2605.25088v1), 24 May 2026, §§1.2, 2 and 4. Jain uses shared anchors and twin paths to make consecutive continuants divide spanning-tree counts, then counts by divisor multiplicity. Applying that determinant argument directly to Erdős denominators is invalid because the invariant antisymmetric modes can cancel from all potential coordinates. The new load-shifting three-link gadget keeps the reduced coefficient matrix while injecting a fixed rational right-hand side into the twin difference; (3) witnesses the continuant in an actual entry difference, and §4 proves uniform positivity. This is the new transfer mechanism, not a claim to have originated Jain's counting argument.

Scoped search on 14 December 2026 for the exact source title/identifier, "Erdős matrices" + "distinct denominators" + "true growth", and the spanning-tree spectrum connection located the original and preceding works but no previous matching-scale Erdős denominator count. Indexed original text was accessible; direct primary PDF and screenshot access were unavailable. Independent source/priority clearance remains necessary. Previous in-repo A36 star-prime theorem establishes only the logarithmic exponent 1 with r fixed, not this matching scale. No new count for that partial theorem.

Reproduction: [exact full-matrix replay](../sims/erdos_continuant108.py) constructs rational quotient potentials, reconstructs the literal bipartite matrix, checks all margins, positivity of the additive extension, a supported perfect matching, squared norm, connectedness, continuant reconstruction, and actual lcd divisibility. Exact run PASS 33 full matrices (all 27 words at m=3, three cases each at m=4,5), with all distinct lcd within each tested order. This finite replay is supplementary; the all-word proof is above. [Lean scalar checks](../sims/Continuant108.lean) check the exact gadget equations and positivity arithmetic (three declarations, Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, ordinary propext/Classical.choice/Quot.sound only, no sorryAx); the full matrix construction and asymptotic argument are mathematical, not end-to-end Lean formalized.
