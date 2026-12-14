# Eventual exact recursion for the three-factor matrix maximum

Agent 117, 2026-12-14. Author-level proof; independent review requested.

## Theorem

Write a(n)=max tr(ABC) over real symmetric, entrywise nonnegative n by n matrices A,B,C with A+B+C=J. There is an absolute integer N such that for every n>=N, writing n=4q+r, 0<=r<=3,

    a(n) = (4-r)a(q) + r a(q+1) + e3(q,...,q,q+1,...,q+1),

where the four arguments of e3 (the sum of the four triple products) include r copies of q+1. Moreover **every** maximizer has a partition into four classes of these sizes, all six cross-class matrix entries pure in the colors of a properly three-edge-colored K4, and each diagonal block independently maximizing its own matrix problem. Conversely every such construction is a maximizer.

This extends the known large-n rainbow-triangle recursion to the continuous three-factor trace problem, where nonintegral entries and diagonal terms can change the finite optimum. The threshold N here is non-effective, and the theorem does not determine all finite base cases or settle the arbitrary-k question.

## 1. Notation and graphon limit

Let p_uv=(A_uv,B_uv,C_uv) be the color-probability vector of an unordered pair, including u=v. Symmetry gives

    tr(ABC)=R+Q+D,

where R is the expected number of rainbow triangles on distinct vertices under independent edge colors; Q is the sum over unordered distinct pairs uv of
    sum_c (p_uu,c+p_vv,c) p_uv,a p_uv,b
with a,b the two colors other than c; D=sum_u p_uu,0 p_uu,1 p_uu,2. Thus 0<=Q<=binom(n,2)/2, 0<=D<=n/27. The trace is continuous on a compact feasible set.

For a three-color graphon W=(W_c), put
    t(W)=integral W_0(x,y) W_1(y,z) W_2(z,x) dx dy dz.
Its rainbow triangle density is 6t(W). The step graphon with n equal atoms and color entries p_uv has t(W)=tr(ABC)/n^3, including the terms with repeated atom labels. Theorem 6 of Balogh–Hu–Lidický–Pfender–Volec–Young, *Rainbow triangles in three-colored graphs*, JCTB 126 (2017), 83–113 (https://arxiv.org/abs/1408.5296, https://doi.org/10.1016/j.jctb.2017.04.002) gives maximum limiting rainbow density 2/5 and the unique extremal limit homomorphism, the infinitely iterated proper K4 coloring. This applies to color-probability graphons: sample independent points and independently color each distinct sampled pair according to W. Almost surely the resulting colored graphs converge in colored subgraph densities to W. Equivalently, one can use concentration for each fixed induced density and a diagonal subsequence. In particular t(W)<=1/15. Finite rainbow constructions give a(n)/n^3 -> 1/15.

Represent the extremal graphon U on Omega=(F_2^2)^N with independent uniform digits. Color a pair of different strings by the nonzero difference of their first differing digits; identify the three nonzero elements with the three colors. Write U_i for its four first-digit classes (each measure 1/4), c_ij=i xor j for i!=j. The restriction inside each U_i, with normalized measure, is another U.

We use the standard compactness and uniqueness-in-cut-distance theorem for finite-color graphons (Falgas-Ravry–O'Connell–Strömberg–Uzzell, *Multicolour containers and the entropy of decorated graph limits*, arXiv:1607.08152, Theorems 5.5 and 5.6, counting lemma 5.9, sampling Theorem 7.6). Uniqueness of the extremal limit implies that every sequence of maximizing step graphons W_n can, after measure-preserving alignments, be taken to converge to U in the joint cut norm. Indeed, otherwise a subsequence bounded away from U has a further cut-convergent subsequence, with maximum limiting rainbow density by the counting lemma, and the same limiting colored densities as U, a contradiction. Color names may be fixed, since any permutation of the three colors is induced by a linear automorphism of F_2^2. The alignments can be taken on the same atomless probability space with W_n still constant on pairs of its n measurable atoms of measure 1/n.

In fact the convergence is in sum of L1 norms. Fix a cylinder depth L. On a product of distinct depth-L cylinders each U_c is constant 0 or 1. Hence the integral of |W_n,c-U_c| on such a rectangle is the absolute integral of W_n,c-U_c, bounded by its cut norm. There are finitely many rectangles. The total measure of the same-cylinder squares is 4^(-L), and all entries lie in [0,1]. First take n -> infinity, then L -> infinity. We have

    sum_c ||W_n,c-U_c||_1 = o(1).                          (1)

## 2. One-vertex extension of the extremal graphon

For a measurable row f=(f_0,f_1,f_2): Omega -> probability simplex define

    E(f) = sum_c integral f_a(x) U_c(x,y) f_b(y) dx dy,

where a,b are the two other colors, in either fixed order. The order does not matter by symmetry. For an added vertex the rainbow probability on two ordered old points is 2E(f).

First E(f)<=1/5. Insert a new atom of measure epsilon with incident color vectors f to the original graphon, whose measure is scaled to 1-epsilon. Choose any valid colors on the new atom's square. The three terms with precisely one new point give epsilon(1-epsilon)^2 E(f) in the trace density, and the zero-new-point term is (1-epsilon)^3/15. The remaining terms are O(epsilon^2) and nonnegative. By the universal graphon upper bound t<=1/15, the right derivative at zero cannot be positive.

Second, if p_c=integral f_c, then

    E(f) <= (1-sum_c p_c^2)/3.                             (2)

Here is a spectral proof. Let T_c be the self-adjoint integral operator with kernel U_c. Constant functions have eigenvalue 1/3 (each color has measure sum_{l>=1}4^(-l)=1/3 in every row). The common orthogonal wavelet basis for their orthogonal complement is obtained by taking, at each cylinder of length l>=0, its indicator times a nontrivial character chi of F_2^2 on the next digit, normalized. These form a complete orthonormal system with the constant function by density of cylinder functions. For points outside the parent cylinder, the integral is zero since the kernel is constant across the cylinder; inside, cross-child interactions use translation by c on the next digit, and same-child interactions have row integral 1/3 in normalized measure. Thus the eigenvalue of T_c on this wavelet is

    4^(-l) (chi(c)+1/3)/4,

equal to 4^(-l)/3 for the unique nonzero c with chi(c)=1 and to -4^(-l)/6 for the other two. Expand f_0,f_1,f_2 in this common basis. At a nonconstant mode their three real coefficients v_a,v_b,v_c sum to zero. If c is the positive-eigenvalue color, the contribution to E is

    4^(-l) [v_a v_b/3 - v_c(v_a+v_b)/6]
      = 4^(-l) [v_c^2/2 - (v_a^2+v_b^2+v_c^2)/6]
      <= (v_a^2+v_b^2+v_c^2)/6,

using v_c^2<=2 sum v_i^2/3 (Cauchy–Schwarz on the other two coefficients). This last inequality also holds when the bracket is negative. The constant contribution is (1-sum p_c^2)/6. By Parseval and sum f_c^2<=1 pointwise, the sum of nonconstant squares is at most 1-sum p_c^2. This proves (2). All expansions are justified by boundedness of the T_c and Cauchy–Schwarz.

Define g(p)=min(1/5,(1-sum_c p_c^2)/3).

## 3. Exact four-simplex inequality

For each first-digit class j let p_j be the color means of f on that class in normalized measure, and f_j its restriction with normalized measure. Splitting the two integrations of E according to the four classes gives

    16 E(f) = C(p)+sum_j E(f_j) <= C(p)+sum_j g(p_j),       (3)

where
    C(p)=sum_{i<j} [p_i,a p_j,b + p_i,b p_j,a]
and a,b are complementary to c_ij.

Use the off-diagonal column-stochastic representation a_tj = p_j,c_tj (t!=j). Independently in each column j choose a target t!=j with these probabilities. A star at t means that all other three columns choose t, regardless of the choice of column t. The events for distinct stars are disjoint, and their total probability is

    P = sum_t product_{j!=t} a_tj.

For pure column choices C is an integer. The 81 possible choices have histogram C=0,1,2,3 in counts 9,48,12,12, respectively; C=3 exactly for stars. These assertions are checked by the 81-case integer loop at the start of the companion verifier. Thus by taking expectations C<=2+P. Put s_t=sum_{j!=t}(1-a_tj).

**Lemma.** P+sum_j g(p_j)<=6/5, and equality requires s_t=0 for some t.

Proof near a star: If s=s_t<=1/4, write e_j=1-a_tj (j!=t). The probability of exactly one deviation among these three columns is
    sum_j e_j product_{k!=j,t}(1-e_k) >= s(1-s).
Such an outcome cannot be any star: two outside columns still choose t, and at least one of those would have to choose another target for any other star. Hence 1-P>=s(1-s). Also g(p_j)<=(2/3)e_j for outside columns, and g(p_t)<=1/5. Consequently
    P+sum g <=6/5 - s(1/3-s),
strict for 0<s<=1/4.

The remainder is certified by an exact covering calculation in
    sims/verify_extension117.py
relative to the problem directory. Details sufficient to audit the certificate:

* On each 2-simplex use the degree-two Bernstein basis indexed by unordered pairs (i,j), i<=j, namely p_i^2 for i=j and 2p_i p_j for i!=j. It is a nonnegative partition of unity. The full basis on four columns is its tensor product, with 6^4 coefficients.
* For an affine function its coefficients are evaluations at the degree-two nodes (vertices and edge midpoints); products across distinct columns have product coefficients. Thus the initial P and s_t coefficient tensors are exact. The coefficients of (1-sum p_c^2)/3 are 0 on pure indices and 1/3 on mixed indices.
* Scale coefficients by S=15*2^36. The initial tensors are exactly integral. To bisect a simplex into its four midpoint subtriangles, use the quadratic blossom: if the new vertices v_a are at scale 2, the new coefficient at (a,b) is the weighted sum of old coefficients with weights v_a,i v_b,j + v_a,j v_b,i for i<j, and v_a,i v_b,i for i=j, divided by 4. Weights are nonnegative and sum to 4. Round upward at every subdivision, retaining upper bounds on coefficients, with no floating-point arithmetic. All stored coefficients remain at most 3S, so signed 64-bit arithmetic is safe (each accumulation <=12S plus 3).
* Accept a cell if an s_t upper coefficient maximum is <=S/4, invoking the preceding analytic argument. Otherwise accept only if a strict upper bound on P+sum g is less than 6S/5. For this, test the individual maxima or any of the sixteen choices between a constant cap S/5 and the quadratic bound for each column. Every such polynomial majorizes the target, and its maximum upper coefficient bounds it on the cell. Otherwise subdivide a least-refined simplex axis into four children. Depth 40 is a fail-closed limit.

Actual replay: 3533 nodes, max depth 15, 214 local leaves, 2436 strict leaves, no failures. Every leaf therefore either has the analytic near-star bound or the strict bound; the cover proves the lemma including its equality implication. This is a finite integer certificate, not a numerical optimizer or random sample. The proof uses the certificate only for this small eight-dimensional scalar inequality.

Combining the lemma with C<=2+P and (3), any row with E(f)>=1/5-o(1) has min_t s_t=o(1), uniformly over all rows: the continuous upper bound C+sum g on the compact product of simplices is strictly below 16/5 on every closed set min s_t>=eta>0. Thus the row is nearly pure in the prescribed color to each of the three outside classes of some t. Moreover for that t, C=3+o(1) (a star gives C=3 independently of its own column), and the outside g(p_j)=o(1). Equation (3) and E(f)<=1/5 imply E(f_t)>=1/5-o(1). By (2), sum_c p_t,c^2<=2/5+o(1). In particular
    max_c p_t,c <= (1+sqrt(2/5))/3+o(1) < 0.55
for sufficiently near-optimal rows, since the two smaller coordinates of total 1-m have squares summing at least (1-m)^2/2.

As a further exact conclusion, the rows attaining E=1/5 are precisely the U rows, up to null sets. In the equality case s_t=0 forces the prescribed colors almost everywhere on outside classes, and E(f_t)=1/5. Iteration on the nested chosen classes determines one infinite digit string; outside the shrinking cylinders the row agrees with the row of this string. Conversely every U row attains 1/5, either by its explicit uniform recursive construction or by the equation 16E=3+E.

## 4. Upgrade every matrix maximizer to exact four-block form

Consider any sequence of maximizers of unbounded sizes n, using (1). For a vertex u let R_u be the contribution to R of triangles containing u. Replace its off-diagonal row, except for the entry at another vertex v, by a copy of the row of v, maintaining symmetry, and choose admissible diagonal and uv entries. Triangles with both u,v or with repeated labels account for only O(n) difference: specifically the distinct-vertex triangle counts excluding u,v match exactly, the two-vertex terms changed in Q are only those incident to u, and only one term of D changes. All these terms are uniformly bounded. Global maximality therefore gives R_u>=R_v-O(n) for every u,v. Summing and using sum_u R_u=3R and R=a(n)-O(n^2), we get

    R_u/n^2 >= 1/5-o(1) uniformly in u.                    (4)

Let A_u be the step atom of u in the aligned W_n and f_u its common row as a function of the other point. The functional defined as E but using W_n instead of U equals R_u/n^2+O(1/n): summing over the n atoms of each integration, distinct labels outside u give the unordered-triangle permanent, while repeated labels or u itself account for O(n) ordered pairs. By (1), replacing W_n by U changes the functional by o(1) uniformly over all rows, since the factors f are bounded by 1. Thus (4) and the robust extension conclusion allow each u to be assigned a label i(u) in {0,1,2,3} so that its row has average wrong-color mass o(1) to each U_j with j!=i(u), and max color mean on its own U_i <= (1+sqrt(2/5))/3+o(1). All errors are uniform in u.

Write V_i for the vertices assigned i and B_i=union of their atoms. Then mu(B_i symmetric_difference U_i)=o(1). To see this, if x in A_u intersect U_j with i(u)=i!=j, take any k distinct from i,j. The colors c_ik and c_jk differ (proper coloring at k). On U_k the row f_u is nearly pure c_ik but U(x,y) is identically pure c_jk. The L1 discrepancy integrated over y in U_k is bounded below by 1/4-o(1), uniformly in u,x. Integrating over the total misassigned mass and using (1) shows that mass is o(1), as claimed. In particular |V_i|=n/4+o(n). Replacing U_j by B_j changes each row integral by at most o(1). Hence every u in V_i has summed wrong mass o(n) to every V_j with j!=i, and for every color c
    sum_{w in V_i} p_uw,c <= 0.55 |V_i|
for all sufficiently large n, uniformly in u.

Fix u in V_i, v in V_j, i!=j, intended color c=c_ij. Holding all other probability vectors fixed, R is linear in p_uv. Its coefficient L_c for color c is >=n/2-o(n), from the two other classes: for each w therein the two intended colors are different and complete a rainbow with c, and the total lost probability is at most the summed wrong masses of u and v. For a wrong color d, the contributions to L_d from those other classes total o(n). In V_i, v-w is nearly pure c in summed mass, so a triangle completed by d requires u-w to have the third color, giving at most 0.55|V_i|+o(n); similarly V_j. Therefore L_d<=0.55 n/2+o(n). Contributions of u,v themselves are excluded and harmless. The uniform coefficient gap is linear in n.

The only other term depending on p_uv is its own quadratic in Q. Its directional derivative under transfer of mass between two colors has absolute value at most 4 on the simplex (each endpoint weight is <=2, their sum across colors is 2). Thus transferring any positive wrong-color mass to c strictly increases R+Q+D for all sufficiently large n. This contradicts maximality. We conclude that every cross-class edge is exactly pure in its intended color.

The argument applies to every sequence of maximizers of unbounded sizes, so there is a threshold beyond which every maximizer has such a pure-cross partition with all four sizes n/4+o(n), uniformly. With these pure cross entries, triangles meeting two classes contribute zero, those meeting three distinct classes contribute e3(n_i), cross terms in Q vanish, and all other contributions are internal. Every internal block must maximize its own problem, since replacement by a better block leaves cross contributions unchanged. Consequently
    a(n)=e3(n_0,n_1,n_2,n_3)+sum_i a(n_i)                 (5)
for such a near-balanced partition. Conversely the expression on the right is attainable for every quadruple of positive sizes summing to n.

## 5. Exact balancing

Put b(n)=n^3/15-a(n)>=0 (also b(0)=0), delta_i=n_i-n/4. The cost of the partition in deficit notation is

    Phi(n_i)=n^3/15-e3(n_i)-sum_i n_i^3/15
            =(n/5)sum_i delta_i^2-(2/5)sum_i delta_i^3.    (6)

The identity follows by expanding e3=(n^3-3n sum n_i^2+2 sum n_i^3)/6. A balanced recursive construction down to singletons gives b(n)=O(n log(n+1)): each node of size m>=2 splits as equally as possible into four children (allowing zero children), so |delta_i|<1 and its cost in (6) is O(m); at each depth the total size is n and there are O(log(n+1)) depths. Leaves contribute O(n).

In every optimal partition from (5), max |delta_i|=o(n), so Phi >= (n/10)sum delta_i^2 for sufficiently large n. Since b(n)=Phi+sum b(n_i), (6) and the preceding construction yield max |delta_i|=O(sqrt(log n)) uniformly.

We need a bound on the first differences Delta b(n)=b(n+1)-b(n). Start with an optimal partition for n and add one to a smallest child t, obtaining a feasible partition for n+1. Its centered deviations change by +3/4 at t and -1/4 elsewhere. The change in sum delta_i^2 is 2delta_t+3/4<=3/4, and the change in sum delta_i^3 is O(log n) by the deviation bound. The change in Phi is therefore <=3n/20+O(log n), including the change in its leading factor n. Hence
    Delta b(n) <= 3n/20+O(log n)+Delta b(n_t).
For the opposite inequality, start with an optimal partition at n+1 and remove one from a largest child s. Now the squared-deviation change is -2delta_s+3/4<=3/4, giving
    -Delta b(n) <= 3n/20+O(log n)-Delta b(n_s-1).
Here both child arguments are n/4+O(sqrt(log n)). Consequently
    |Delta b(n)| <= (3/20+o(1))n +
       max_{m=n/4+O(sqrt(log n))}|Delta b(m)|.
A straightforward strong induction first gives |Delta b(n)|=O(n): above a fixed threshold all child arguments are <=n/3 and the first term is <=n; choose an induction constant at least 3/2 and large enough for the finite base. For the finite L=limsup |Delta b(n)|/n the same recurrence then gives L<=3/20+L/4, so
    |Delta b(n)| <= (1/5+o(1))n.                           (7)

If an optimal partition of n has largest size p and smallest q with d=p-q>=2, transfer one vertex from p to q. At fixed n the change in sum delta_i^2 is -2(d-1), and the change in the cubic sum is O(log n). Thus Phi decreases by at least 2n/5-O(log n). The internal deficit changes by at most
    |Delta b(p-1)|+|Delta b(q)| <= (1/5+o(1))(p+q-1)
                                = (1/10+o(1))n
by (7). The new attainable partition therefore has strictly smaller total deficit, a contradiction. All sizes differ by at most one. This proves the theorem.

## 6. Explicit recurrence for the deficit

For n=4q+r the balanced deviations are -r/4 and 1-r/4. Substitution in (6) gives the especially simple penalty
    Phi = r(4-r)(n+r-2)/20.
Thus for all sufficiently large n,
    b(n)=(4-r)b(q)+r b(q+1)+r(4-r)(n+r-2)/20.

This reduces the asymptotically infinite range of the original three-factor problem to finite base cases and provides the precise structural form of all large maximizers. It is a new partial resolution, not a claim that the non-effective threshold or the arbitrary number of factors has been settled.
