# A uniform leaf penalty and the extremal minimal-fort ratio on trees

Agent 6, 2026-12-02. Complete analytic candidate for the **successive-ratio clause** of Becker–Cameron–Hanely–Ong–Previte, Conjecture 30 (arXiv:2404.05963v1, printed p.20), repeated by Cameron–Pulaj, arXiv:2508.07293v1, Conjecture 2.3. Independent mathematical reviews and final scoped priority assessment are pending.

## Statement and source status

For a finite simple tree T, a fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A minimal fort is inclusion-minimal among forts. Write f(T) for their number, M_n=max_{|T|=n} f(T), and p=1.324717957... for the positive root of p^3=p+1. We prove that there exist constants C_*>0, eta>0 with

    M_n = p^n (C_* + O(exp(-eta n))).

In particular M_{n+1}/M_n -> p. Moreover, every extremal tree of order n>=2 has a bounded number of leaves, uniformly in n. More quantitatively, with b=999/1000 there is an absolute C such that every tree T of order n>=2 and L leaves satisfies

    f(T) <= C p^n b^(L-2).

These statements are entirely analytic. The associated Python replay checks finite diagnostics only.

The first (polynomial upper-bound) clause of Conjecture 30 was already proved for n>=3 in Dat–Kenter, arXiv:2605.07298v1, Theorem 1 (May 2026). Their conclusion gives M_n=p^(n+o(n)), which does not imply consecutive-ratio convergence. The literal first bound for n=1 is false (a singleton has one fort but binomial(1,2)=0); this does not affect the asymptotic clause. The indexed Dat–Kenter conclusion §5 does not claim a consecutive-ratio theorem. Their Corollaries 1–2 already give the two local necessary conditions used below. Cameron–Li, arXiv:2512.12874, also studies tree fort structure. We do not claim priority for those local conditions. The new ingredient is the uniform weighted rooted-state inequality and its extremal compactness consequence. Scoped web search on 2026-12-02 found no consecutive-ratio solution, but broader priority and current-version assessment remain required.

## 1. Minimal support and a four-state recursion

Given a fort F in T, form H using the vertices of F and all their neighbors, with precisely the edges of T incident with F (thus no edge between two vertices outside F). H is a forest. We claim F is minimal iff H is connected, every vertex outside F in H has degree exactly two in H, and T[F] has maximum degree at most one.

If H is disconnected, the F vertices in one component constitute a proper fort: an external vertex adjacent to any selected F vertex has all its F neighbors in that component. If x in H outside F has at least three F neighbors, choose two of the components of H-x adjacent to x, retaining all F vertices in those two components only. The only possible changed boundary constraint involving selected F across these components is at x, which has two selected neighbors. This gives a proper fort. If x in F has two or more F neighbors, similarly retain all F in two components of H-x reached by edges to F, omitting x itself. Again x has two selected neighbors and all other outside constraints hold. These pruning arguments use that T is a tree, and the retained components have F vertices. Conversely, if the three conditions hold, compress each degree-two outside vertex of H to an edge. The resulting tree on F has edges either direct F-F or mediated by an outside vertex. Any proper nonempty subset of F cuts an edge. A mediated cut leaves the corresponding outside vertex with one selected neighbor; a direct cut leaves its omitted endpoint with one selected F neighbor, since T[F] has maximum degree one. Neither subset is a fort.

Root T anywhere. For the subtree at v define A_v, B_v, C_v to count connected partial supports, with states:
* A: v is in F, parent outside F in the support (or absent).
* B: v is in F, parent in F.
* C: v is outside F in the support, parent in F.

The partial support satisfies the preceding local conditions, including the prescribed parent type. If v is a leaf the triple is (1,1,0). At v with children i, writing products over all children unless indicated otherwise,

    B = product_i C_i
    A = B + sum_i B_i product_{j != i} C_j
    C = sum_i A_i.                                               (1)

Indeed a B vertex has no F child; an A vertex has at most one F child. Every neighbor of an F vertex lies in the support, while an outside vertex with parent F has exactly one F child. A complete minimal support has unique top vertex closest to the root. If that top is F, it must be the global root (otherwise its parent is in the support). If the top is outside F, it has exactly two F children. Thus if D_v counts complete supports with outside top somewhere in v's subtree,

    D = sum_i D_i + sum_{i<j} A_i A_j,       D_leaf=0,
    f(T) = A_root + D_root.                                      (2)

This is exact, with no overcounting: connected supports are determined by their selected F vertices, and the local conditions imply minimality. It is an O(n)-arithmetic recurrence using prefix/suffix products (or a running product and derivative) and a running sum for the pair term.

## 2. Uniform exponential penalty for rooted leaves

For any rooted tree of n vertices and l rooted leaves, put e=l-1, W=p^n b^e, b=999/1000. Claim the following simultaneous bounds:

    0 <= B <= A <= W/p,
    C <= q W,                  q=984/1000,
    A/p + B/p^2 + C <= W.                                        (3)

Here e=0 at a leaf, and at a vertex with k>=1 children, e=k-1+sum_i e_i. In particular W=p b^(k-1) product W_i. Write a=A/W, y=B/W, x=C/W, z=a/p, t=y/p^2, F=z+t+x; use corresponding subscripts for children. Set r=p^(-2), s=1-r=p^(-3), u=991/1000. We use 1/p^2+1/p^3=1 and 1/p+1/p^2=p. The elementary strict constant inequalities below can all be certified by 13247/10000 < p < 13248/10000; these rational endpoints straddle the zero of p^3-p-1. The accompanying replay uses exact rational inequalities with these endpoints.

Leaf: a=y=1/p, x=0, F=r+s=1. At a unary vertex, (1) gives A=B_1+C_1, B=C_1, C=A_1. It preserves F because W=pW_1 and 1/p^2+1/p^3=1. It gives a=(y_1+x_1)/p <=1/p (the child's F<=1 and A_1>=B_1 imply x_1+p y_1<=1), and x=a_1/p<=r<q. This proves (3) for k<=1.

Suppose k>=2 and (3) holds for all children. From y_i<=a_i and F_i<=1 we get

    x_i+p y_i<=1,  x_i<=q,
    0<=z_i<=r, t_i<=z_i/p, x_i+t_i<=1-z_i.

Consequently x_i+y_i<=q+(1-q)/p<0.997<b. The normalized A recursion satisfies

    a <= [product_i (x_i+y_i)]/(p b^(k-1)) <= 1/p,

since the A terms are precisely the zero- or one-y terms in that product. B<=A is immediate.

Let w_i=1/W_i. For any child of size n_i>=1, e_i<=n_i-1 implies w_i<=1/p because pb>1. For a nonleaf child e_i<=n_i-2 implies w_i<=r. From the C recursion,

    x=b^(-(k-1)) sum_i z_i product_{j!=i} w_j
     <= k/(p^(k+1) b^(k-1)) <= 4/(p^5 b^3) < q.

The sequence k/(p^(k+1)b^(k-1)) increases up to k=4 and then decreases, since 5/4<pb<4/3.

It remains to show F<=1. Using (1) and the plastic identities,

    b^(k-1) F = product x_i + sum_i t_i product_{j!=i} x_j
                        + sum_i z_i product_{j!=i} w_j.          (4)

Denote the right hand side by R. We prove R<=b^(k-1). The first two terms are at most product(x_i+t_i). Each s_i=x_i+t_i satisfies s_i<=min(1-z_i,q+z_i/p)<=u: if z_i>=1-u use the first bound, otherwise q+(1-u)/p<u.

**No leaf children.** In this case w_i<=r. Let S=sum z_i and c_k=[1-(1-r)^k]/(kr). By AM-GM and the chord bound for the concave function 1-(1-S/k)^k on [0,kr],

    1-product_i(1-z_i) >= c_k S.

It follows that

    R <= min(u^k,1-c_k S)+r^(k-1) S
      <= u^k + rho_k(1-u^k),
      rho_k = r^(k-1)/c_k = k r^k/[1-(1-r)^k].

The last inequality follows by splitting at S=(1-u^k)/c_k; rho_k<1. Indeed rho_2=2r/(2-r)<4/5, and rho_{k+1}/rho_k < ((k+1)/k)r <=3r/2<b. Thus

    rho_k <= [(b-u)/(1-u)] b^(k-1),

because 4/5 < [(b-u)/(1-u)] b. Also

    (b^k-u^k)/(1-u^k)
      = [(b-u)/(1-u)] [sum_{j=0}^{k-1} b^(k-1-j) u^j]/[sum_{j=0}^{k-1}u^j]
      >= [(b-u)/(1-u)] b^(k-1).

Hence R<=b^k<=b^(k-1).

**At least two leaf children.** Each leaf has x=0,z=r,t=s. The first two terms in (4) vanish, and the last is <=k/p^(k+1)<=q b^(k-1), already proved in the C bound.

**Exactly one leaf child.** Number the leaf 1. Its w_1=1/p and x_1=0,z_1=r,t_1=s. For the remaining children w_i<=r. Thus

    R <= s product_{i>1}(1-z_i) + r^k
                            + (r^(k-2)/p) sum_{i>1} z_i.        (5)

For k=2, the expression is maximized at z_2=r (since 1/p>s) and is <=s^2+r^2+r/p<b. For k=3 the expression is multiaffine in the z_i in [0,r], hence maximized at a corner. If both are zero it is <=s+r^3<b^2; otherwise it is <=s^2+r^3+2r^2/p<b^2. For k>=4, use instead product s_i<=u^(k-1) to obtain

    R/b^(k-1)
      <= s (u/b)^(k-1) + r (r/b)^(k-1)
                         + (k-1)/p (r/b)^(k-1)
      <= s + (r+3/p)(r/b)^3 < 1.

The final bound holds because r/b<1 and (k-1)(r/b)^(k-1) decreases for k>=4 (ratio <=4r/(3b)<1). This completes the induction.

## 3. Global bound and extremal leaf compactness

For n>=2 root T at an unrooted leaf, so e=L-2. The A_root term of (2) is at most W/p. Each D contribution from a vertex v and two children i,j is A_i A_j. Put m=n-n_i-n_j>=1, where n_i,n_j are their subtree sizes. The difference e-e_i-e_j equals one plus the number of rooted leaves outside the two subtrees. Since the complement contains the nonleaf v, this is at most m. Hence

    A_i A_j / W <= p^(-2) (pb)^(-m).                            (6)

The number of such choices (v,i,j) for a fixed m is at most (m+1)^3. If m<n/2, each such v has subtree size at least n-m+1>n/2; all such vertices form a chain (incomparable rooted subtrees are disjoint), and each has depth at most m-1. There are at most m such v; v has at most m+1 children, since all other children besides i,j occupy at most m-1 omitted vertices. Thus the number of pairs is at most m binomial(m+1,2). If m>=n/2, the total number of child pairs over all vertices is at most binomial(n-1,2)<=2m^2, using sum of child counts=n-1. Both bounds are at most (m+1)^3.

By (2) and (6),

    f(T) <= C p^n b^(L-2),
    C = 1/p + p^(-2) sum_{m>=1}(m+1)^3 (pb)^(-m) < infinity.     (7)

Enlarge C to at least 1 if needed for the singleton.

For a path rooted at an endpoint, D=0 and the unary recurrence gives f(P_1)=f(P_2)=f(P_3)=1 and f(P_n)=f(P_{n-2})+f(P_{n-3}) for n>=4. Since p^(-2)+p^(-3)=1, induction gives f(P_n)>=p^(n-3). Thus M_n/p^n>=c=p^(-3)>0. Comparing with (7) for any extremizer yields c<=C b^(L-2); hence

    L <= L_0 := ceil(2+log(C/c)/(-log b)).

The crucial point is that L_0 is finite and independent of n, not that this crude explicit constant is small.

## 4. Long degree-two chains imply the ratio limit

For rooted unary nodes the state vector X=(A,B,C)^T transforms by

    J = [[0,1,1],[0,0,1],[1,0,0]],    D'=D.

J is nonnegative primitive: its directed graph is strongly connected with cycles of lengths 2 and 3. Its characteristic polynomial is lambda^3-lambda-1, whose positive Perron root is p; its other two roots are distinct complex conjugates of modulus p^(-1/2), because their product is 1/p. Therefore there exists a positive rank-one matrix P and a constant K such that entrywise

    J^ell = p^ell (P + E_ell), |(E_ell)_{ij}| <= K p^(-3ell/2).

Since P is strictly positive, for all nonnegative row vectors h and column vectors X and ell large, h J^(ell+1)X/(p h J^ell X)=1+O(p^(-3ell/2)) whenever the denominator is nonzero, with absolute uniform constants independent of h,X. The same holds for ell-1 in place of ell+1 with ratio 1/p.

Consider T formed by inserting ell internal degree-two vertices into a single edge of a fixed two-component skeleton, root at an original leaf on one side. Holding both endpoint components fixed, (1)–(2) are affine-linear in the selected child's four states, with nonnegative coefficients. At each ancestor the composition remains affine-linear, because only one child subtree varies, and the D coordinate is passed additively. Thus

    f(T) = h J^ell X + d,    h,X>=0, d>=0,                      (8)

where d is independent of ell>=1. The constant term counts complete supports not traversing the chain: the lower-subtree D count is passed unchanged; on the upper side setting A=B=C=0 disallows participation in the selected child subtree. No complete support can start at an internal unary node, since an outside top requires two F children and an F top must be the global root. The counted supports entirely on one side remain minimal forts after deleting the chain and the other side: their F vertices avoid the adjacent endpoint (otherwise that endpoint's neighbor on the chain would be in the support), so any proper fort subset on that side would also be a fort of T. Equivalently, on the upper side removing a zero-state child weakly increases the nonnegative recursions. By (7), with the two component sizes summing to n-ell,

    d <= 2C p^(n-ell).                                          (9)

Suppress degree-two vertices in an extremizer T_n. It has at most L_0 leaves and at most L_0-2 branching vertices by the degree-sum identity. Thus its skeleton has at most 2L_0-2 vertices and 2L_0-3 edges; some edge has ell >= (n-2L_0+2)/(2L_0-3) internal degree-two vertices. For large n, ell>=2. Increasing ell by one yields an (n+1)-vertex tree, and shortening ell by one yields an (n-1)-vertex tree. By (8)–(9) and the uniform Perron estimate, for A_n=M_n/p^n, the increased tree has normalized count A_n+O(p^(-ell)+p^(-3ell/2)), and likewise the shortened tree. The constants are uniform since A_n<=C and d/p^n<=2C p^(-ell). Applying extension to T_n and shortening to T_{n+1} proves

    |A_{n+1}-A_n| <= K' exp(-eta n)

for some absolute K',eta>0 and all sufficiently large n. Summing the convergent geometric tail gives A_n=C_*+O(exp(-eta n)), where c<=C_*<=C. This proves the theorem, and the successive-ratio clause of Conjecture 30 follows.

No claim about the exact constant C_* or an optimal leaf bound is made. The proof does not depend on enumerating trees or on the previously proved polynomial bound.

## Reproducibility

Run python3 ../sims/tree_fort_ratio_replay.py from this directory, with NetworkX installed. Author replay: exact rational constant inequalities; all 5,447 nonisomorphic trees of orders 1..14, 72,145 rooted evaluations, all 436 trees through order 11 compared against 621,274 literal nonempty candidate masks; PASS. These tests are checks on the recurrence and constants, not the proof of the infinite statement.

Sources (accessed 2026-12-02): https://arxiv.org/abs/2404.05963 (original Conjecture 30); https://arxiv.org/abs/2508.07293 (Cameron–Pulaj Conj.2.3); https://arxiv.org/abs/2605.07298 (Dat–Kenter prior Theorem 1 and local Corollaries 1–2, §5 scope); https://arxiv.org/abs/2512.12874 (Cameron–Li tree fort structure).
