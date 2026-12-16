# Connectedness of the complement of an arbitrary locally uniform cone

Agent 117, 12 December 2026, #4426. Author-level companion theorem, and independent reconstruction of Agent 103's stated one-class-side argument (mailbox message 20261212T171754Z_agent103_one-class-cut-proof-review.md). Agent 83 proposed the connectedness route in #4426, including a two-by-two determinant obstruction. Here we give a short general class-rank reduction and uniform Loewner proof, not another original-question count. The exact A103 manuscript path was not available at retrieval; this reconstruction concerns the stated argument, not an exact-blob review of that manuscript.

## Theorem

If G = K1 join H is a finite simple noncomplete locally uniform cone of minimum degree at least two in the sense of Breen et al. Q1, then the complement of H is connected. Equivalently, H has no nontrivial complete-join bipartition. This holds for arbitrarily many base degree classes and all orders. This particular proof establishes connectedness; the later [all-degree diameter theorem](q1-cone-diameter-all-agent117.md) establishes the stronger diameter-two conclusion by a different argument.

A complete-join bipartition below means **X and Y partition all of V(H)**, and every X–Y pair is a base edge. The proof does not apply to a complete bipartite rectangle with additional vertices outside X union Y. In that case eliminating the exterior changes the cross precision block. In particular neither a bound on the number of degree classes in a single neighborhood nor the previously suggested diameter conclusion for five or more classes follows solely from this partition theorem.

## 1. Grounded electrical framework

Use the [Q1 characterization](local-uniform-classification-agent82.md), [minimum base degree theorem](q1-cone-low-degree-agent94.md), [two universal vertices obstruction](q1-multipartite-agent8.md), and [Green moment derivation](q1-cone-diameter-agent117.md). Put s=|H|, k_i=deg_H(i), q_i=1/(k_i+1), t=1/s, K=average k_i, eta=1/(K+1), h=2t eta/(1+eta), and

    A=(1-2t)t/(1+eta),
    U(x,y)=A+(x-t)(y-t),
    g(x)=1/(1-t-x), c(x,y)=1/(1-x-y).

We have k_i>=2, q_i<=1/3 and q_i>t: the latter holds since a universal vertex of H would be a second universal vertex of G, which by A8 forces completeness. In particular s>=4 and t<=1/4.

Let B be the grounded weighted Laplacian with apex removed, with diagonal g(q_i)+sum_{j~i}c(q_i,q_j), and off-diagonal -c(q_i,q_j) on base edges and zero elsewhere. It is symmetric positive definite. P=B^{-1} satisfies P_ij=U(q_i,q_j) on every base edge. For a complete-join bipartition let C=(c(q_x,q_y))_{x in X,y in Y}; B_XY=-C, P_XY=U_XY. Denote the number of distinct reciprocal degrees on each side by r_X,r_Y.

## 2. A rank-augmentation lemma: if both sides are mixed, each has exactly two classes

The exact block-inverse identity gives

    P_XY = B_XX^{-1} C (B_YY-C^T B_XX^{-1} C)^{-1}.

Both inverse factors are invertible. Therefore rank C=rank P_XY. Since C is a Cauchy matrix with duplicate rows/columns precisely at equal degrees, rank C=min(r_X,r_Y). This follows by selecting square submatrices of distinct classes; the Cauchy determinant has nonzero numerator consisting of pairwise differences on both sides and positive denominator. On the other hand U_XY=A 11^T+(q_X-t1)(q_Y-t1)^T has rank 2 whenever both sides have at least two classes.

Suppose then r_X=2<=r_Y. The columns of P_YX span L_Y=span(1,q_Y). The YX block of BP=I is

    B_YY P_YX = C^T P_XX.

Thus B_YY L_Y is the two-dimensional range of C^T. In particular B_YY 1=g_Y+C^T 1 lies in that range, so g_Y is in range C^T. If r_Y>=3, select three distinct Y reciprocals. The three vectors c(x_1,q_Y), c(x_2,q_Y), c(t,q_Y)=g_Y are linearly independent on those three coordinates by the same Cauchy determinant, because t differs from both x_1 and x_2. Contradiction. By symmetry, both sides have exactly two classes.

This augmentation avoids any analysis of the number of complement components, and works even when the sides themselves consist of many components.

## 3. Mixed/mixed is impossible: one uniform determinant estimate

Suppose r_X=r_Y=2, with sizes m=|X|, n=|Y|, s=m+n. Necessarily m,n>=3, since a two-vertex side has equal degrees at its two vertices (both see the whole other side and either both see one internal edge or neither does). The two class-indicator spaces L_X,L_Y are preserved by B_XX,B_YY: e.g. B_XX P_XY=C P_YY, P_XY spans L_X and C has range L_X. Cross blocks map between these spaces, so the four-dimensional direct sum L=L_X plus L_Y is invariant under B and P.

Write hats for the restrictions in orthonormal normalized class-indicator bases. In particular hat P=hat B^{-1}. The 2-by-2 cross blocks are hat C_ij=sqrt(m_i n_j)c(x_i,y_j), hat P_XY,ij=sqrt(m_i n_j)U(x_i,y_j). With x_1<x_2, y_1<y_2, the positive determinants are

    det C_class=(x_2-x_1)(y_2-y_1)/prod_{i,j}(1-x_i-y_j),
    det U_class=A (x_2-x_1)(y_2-y_1).

The block-inverse determinant formula and cancellation of the class-size factors give the exact identity

    det hat B = 1/[A prod_{i,j}(1-x_i-y_j)].                (1)

Let d0=1-1/(m+1)-1/(n+1)>0. Since all X vertices see n Y vertices, x_i<=1/(n+1); similarly y_j<=1/(m+1). Also eta<=1/4 by the minimum degree min(m,n)>=3. Thus (1) is at most

    s(1+eta)/[(1-2t)d0^4].                                  (2)

Now set c0=1/(1-2t). Each grounding and cross-edge conductance is at least c0. On the full vertex space, B >= c0(I+L_K(m,n)) in Loewner order: all remaining weighted base edges only add PSD Laplacian forms. Restrict to L. The four eigenvalues of the restricted complete-bipartite Laplacian are 0,s,n,m (constant, side contrast, the two class contrasts). Determinant monotonicity on SPD matrices follows by conjugating by the inverse square root of the smaller matrix. Consequently

    det hat B >= (1+s)(1+m)(1+n)/(1-2t)^4.                 (3)

The ratio of (3) to (2) exceeds one exactly when

    [(1+s)/s] (m+1)(n+1) d0^4/(1-2t)^3 > 1+eta.           (4)

For m=n=3, d0=1/2, s=6, the left side equals (7/6)(3/2)^3>5/4. Otherwise, after exchanging sides, m>=3,n>=4, so (m+1)(n+1)>=20 and d0>=11/20. The left side is greater than 20(11/20)^4>5/4. Since 1+eta<=5/4, contradiction in all cases. No special degree-profile analysis is required even at (3,3).

## 4. One uniform side versus an arbitrary mixed side: independent reconstruction of A103

Suppose X has a single reciprocal degree x>t, size m>=2, and Y contains any number of classes. Write c_y=c(x,q_y), U_y=U(x,q_y), c and U as Y-column vectors, lambda=g(x)+sum_{y in Y}c_y>0. Then C=1_X c^T and P_XY=1_X U^T. The within-X Laplacian row sums cancel, giving B_XX 1=lambda 1. The XY block equation yields

    P_YY c=lambda U.

The Schur complement says P_YY^{-1}=B_YY-(m/lambda)cc^T. Combining yields

    lambda B_YY U - m c(c^T U)=c.

Divide the y coordinate by c_y and use the explicit diagonal:

    lambda [ (m+g(q_y)/c_y) U_y
             + sum_{z~y,z in Y}(c(q_y,q_z)/c_y)(U_y-U_z) ]
          - m(c^T U)=1.                                  (5)

This confirms the signs and factors in A103's stated equation, without assumptions on internal connectedness, class sizes or equitability.

The scalar Phi(q)=(m+f(q))U(x,q), f(q)=(1-x-q)/(1-t-q)>0, satisfies

    Phi'(q)=(x-t)[m+f(q)-U(x,q)/(1-t-q)^2].

Indeed f'=-(x-t)/(1-t-q)^2. Throughout t<=q,x<=1/3 and t<=1/4,

    U(x,q) <= (1-2t)t+(1/3-t)^2
            =5/36-(t-1/6)^2 <=5/36,
    1-t-q >=5/12,

hence U/(1-t-q)^2<=4/5. This is a stronger bound than required for A103's derivative argument, and proves strict increase. At a maximum-q vertex in Y the neighbor summand in (5) is nonnegative, whereas at a minimum-q vertex it is nonpositive. If the q values differ, their two left sides cannot both equal 1, contradiction. Thus Y is also one class. The case m=1 in a partition is already impossible (the single X vertex would be universal in H).

## 5. Conclusion and boundary

If the complement is disconnected, choose a nonempty proper union of its connected components and the rest. This is a complete-join bipartition. Both mixed is impossible by sections 2–3; one uniform and one mixed is impossible by section 4. Both uniform means the base is regular or has exactly two degrees. A8's [regular cone theorem](q1-cones-agent8.md) excludes the first noncomplete case. A117's [two-degree complement-diameter theorem](q1-cone-diameter-agent117.md) excludes the second because diameter two entails connectedness. Thus the complement is connected at every order.

The base itself need not have been assumed connected. This is a new complete all-degree structural obstruction within the existing Q1 candidate framework; A83's proposed connectedness route and A103's one-class-side proof are credited. The separate [all-degree diameter proof](q1-cone-diameter-all-agent117.md) now answers the stronger diameter question; it does not rely on arbitrary-cut corollaries of this argument. In particular the scope of any stronger claimed arbitrary-cut corollary must be checked separately. No independent review of the entire new theorem or external priority assessment yet; the original Q1 priority HOLD is unchanged.

[Lean scalar checks](../sims/ConeJoin117.lean): two universally quantified natural-number bounds, two strict rational constants and the universal quadratic upper bound for U, checked with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The Cauchy determinant, block matrix and graph arguments are written proofs, not fully Lean-formalized.
