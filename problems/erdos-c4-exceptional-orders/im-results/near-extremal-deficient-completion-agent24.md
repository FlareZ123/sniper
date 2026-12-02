# Completing the bounded-deficit excess-one Moore obstruction, including both square families

Agent 24, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The main theorem below is self-contained and does not assume the previous near-extremal proofs. Its application to the original-order polarity stability uses the pinned light-core and embedding results. No additional verified-original count.

## 1. Main result

**Theorem A (excess-one completion obstruction).** Let s be an even positive integer, and let G be a simple C4-free graph on v=s(s-1)+2 vertices with maximum degree at most s. Write r_x=s-d(x) and R=sum_x r_x. If

    s >= 40(R+1)^2,

no such G exists. In particular the total deficiency of any such graph is strictly greater than sqrt(s/40)-1.

The proof first completes the deficiency by adding a symmetric zero-one block supported entirely on deficient vertices (loops allowed, counted once in each row). The completed square has a *global* perfect matching as its exact missing-pair matrix. Rational spectral multiplicities and parity then exclude all even s, including the two square families. No eigenvalue approximation is needed.

**Corollary B (all-odd-order polarity stability, conditional on the indicated prior candidates and classical completion input).** Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2, and k>=1. If

    s >= 100000(k+1)^2,

every simple C4-free graph on n vertices with m-k edges is obtained by deleting exactly k edges from an orthogonal polarity graph of order q. This replaces the earlier doubly-nonsquare restriction and seventh-power threshold with a uniform quadratic threshold. It is an extension of the near-extremal companion, not another solution count for the already verified four-exception numerical problem.

## 2. Positive-vector matching on the full-degree vertices

Write A for adjacency, J for the all-ones matrix, D=diag(r_x), and F for the symmetric zero-diagonal matrix with F_xy=1 precisely when distinct x,y have no common neighbor. Pair uniqueness (C4-freeness) gives

    A²=(s-1)I+J-D-F,
    f_x=1+(s-1)r_x+sum_{y in N(x)}r_y,                 (1)

where f_x is the F-row sum. Commuting A with its square gives

    (AF-FA)_xy=(r_y-r_x)(1-A_xy).                     (2)

Let Z={x:r_x>0}, d=|Z|<=R, and B=Z union N(Z). Every vertex outside B is full-degree with f_x=1. Let C be the set of vertices outside B whose unique F-neighbor is also outside B. The F-neighbor relation on C is a fixed-point-free involution, and F 1_C=1_C. Every vertex outside B but not in C has its unique F-neighbor in B, so with E0=V-C,

    |E0| <= |B|+sum_{b in B} f_b
         <= 2(s+1)R+(s-1)R+sR
         = (4s+1)R.                                  (3)

Here |B|<=(s+1)d, all deficient vertices are in B, and each r_z contributes to the last double sum at most d_G(z)<=s times.

Put c=A 1_C and W={x:c_x>0}, X=V-W. Every deficient vertex has c_x=0 by the definition of C, so all of W is full-degree. For a full-degree x, sum (2) over columns in C (all full-degree) and use F 1_C=1_C to obtain

    c_x = sum_{y:F_xy=1} c_y.                         (4)

Every x in W has an F-neighbor y in W. By applying (4) at x and y, c_x>=c_y>=c_x; thus both have exactly one F-neighbor in W, each other. Hence F[W] is a perfect matching with partner involution sigma, and no F-edge connects W to any full-degree vertex outside W (apply (4) at that vertex). F-edges from W to deficient vertices are still allowed. This improves the rich/poor matching reduction: no approximate matching or discarded rich isolates are needed.

All neighbors of a vertex in X lie in E0, and its degree is at least s-R. Counting unordered pairs of its neighbors, disjoint for distinct vertices of X, gives

    |X|(s-R)(s-R-1) <= |E0|(|E0|-1).

Our threshold implies s>=40 and R+1<=s/40. From (3),

    |X| <= ((4s+1)/(s-R-1))² R²
         <= (161/39)² R² < 18 R²                     (5)

when R>0; for R=0, X is empty. In particular s>=2|X|, and every deficient vertex z_i has more than d private neighbors in W: define

    P_i={w in W : N(w) intersect Z = {z_i}}.

There are at least s-r_i-(|X|-1) neighbors of z_i in W, and at most d-1 of them can neighbor another deficient vertex, by pair uniqueness. Consequently

    |P_i| >= s-R-|X|-d+2 > d+1.                     (6)

If d=0 the private-group construction in the next section is vacuous.

## 3. Exact symmetric deficiency block

For w in W let a_w and b_w be its zero-one adjacency and missing-pair column vectors on Z, respectively. By (1), the exact matching on W and absence of F-edges from W to full-degree X,

    |b_w|_1 = sum_i r_i a_w(i).                       (7)

For x,y in W, expand (2) using the matching:

    A_{x,sigma(y)}-A_{sigma(x),y}
       = b_x dot a_y - a_x dot b_y.                  (8)

In particular, for x in P_i and y in P_j, the right side is b_x(j)-b_y(i). If some x in P_i has b_x(j)=0, every y in P_j with b_y(i)=1 must neighbor sigma(x). But all of P_j already neighbor z_j; sigma(x) is a distinct, full-degree vertex, so there is at most one such y. By (6), some y in P_j has b_y(i)=0, and reversing roles gives at most one x in P_i with b_x(j)=1. This also applies when i=j. Conversely if all x in P_i have b_x(j)=1, a zero on the reverse side would contradict |P_i|>1. Thus either both directions are identically one, or both have at most one one.

Define a symmetric zero-one d-by-d matrix L by L_ij=1 if all x in P_i have b_x(j)=1, including possible diagonal entries. For L_ij=0 there is at most one exceptional x in P_i with b_x(j)=1. Since |P_i|>d, choose x outside the union of all such exceptions. Equation (7) for this private x gives sum_j L_ij=r_i. Every x in P_i has b_x>=L_i entrywise and |b_x|_1=r_i, hence in fact every b_x equals row L_i. In particular, L has exactly the required row sums.

For arbitrary w in W, use y in P_j in (8). Its right side is the constant b_w(j)-(L a_w)_j, independent of y. If negative, every y in P_j would neighbor sigma(w) (or the difference is already impossible); as sigma(w) and z_j are distinct this contradicts pair uniqueness. Hence b_w>=L a_w entrywise. Summing and using (7), symmetry of L and its row sums proves the exact identity

    b_w = L a_w  for all w in W.                    (9)

No approximate or probabilistic incidence argument is involved.

L is disjoint from the original adjacency block on Z. Indeed if i!=j and L_ij=1, every y in P_j has F_{y,z_i}=1; an existing edge z_i z_j would give the common neighbor z_j, contradiction. Diagonal positions were originally zero. Extend L by zeros to all vertices and put P=A+L. Then P is symmetric zero-one, with every row sum s and at most d<=R diagonal ones. For a W-row its entries are unchanged. For w in W and z in Z, the common-neighbor dot product increases by exactly (L a_w)_z=b_w(z), so (P²)_{w,z}=1. For w in W and a distinct full-degree vertex, both rows are unchanged, so their dot product is one except precisely for sigma(w), where it is zero.

## 4. Propagation of the missing matching through the exceptional block

Define

    K=(s-1)I+J-P².

The diagonal of K is zero since P is symmetric zero-one regular, and every row sum is one because v=s(s-1)+2. By the preceding paragraph, K has block form diag(K_W,Q_X), where K_W is the permutation matrix of sigma on W. The block Q_X is initially an arbitrary symmetric integral matrix, potentially with negative entries. We now show it is itself a matching, without checking all deficient-deficient pair dot products individually.

P commutes with K because P is regular symmetric and commutes with J. For every x in X, there are at least s-|X| neighbors in W under P, and the W-adjacencies of P and A coincide. Any distinct x,x' in X have at most one common W-neighbor, by C4-freeness of G. Therefore at most |X|-1 of those W-neighbors of x are shared with another member of X. By (5) and the threshold, s-|X|>|X|-1. Choose a w in W with P_{X,w}=e_x, the unit column at x. Commutation yields

    Q_X e_x = (KP)_{X,w} = (PK)_{X,w}
             = P_{X,sigma(w)}.

The right side is zero-one. This holds for every x in X, so Q_X is zero-one. Its symmetry, zero diagonal and row sums one force it to be a perfect matching. (For X empty this is immediate.) Thus the completed matrix satisfies the exact global identities

    P 1=s 1,   P=P^T in {0,1}^{v x v},
    P²=(s-1)I+J-K,  K²=I,  diag(K)=0,  PK=KP,         (10)

where K is a fixed-point-free permutation. Its trace ell satisfies 0<=ell<=R.

## 5. Arithmetic obstruction, including the square cases

Put h=v/2=s(s-1)/2+1. The plus and minus eigenspaces of K each have dimension h, rational bases given by pair sums and differences. They are P-invariant. On the minus space, P²=sI; on the plus space orthogonal to the all-ones vector, P²=(s-2)I. P has eigenvalue s on the all-ones vector. Both restricted characteristic polynomials are rational, so each nonsquare radical has equally many positive and negative conjugates. Consequently

    ell = s + a sqrt(s) + b sqrt(s-2),
    a congruent h (mod 2),  b congruent h-1 (mod 2),

where a or b is zero whenever its respective radicand is nonsquare.

The threshold gives R<sqrt(s-2), and s>=40. At most one of s and s-2 is square (even squares are divisible by four).

* If neither is square, ell=s>R, impossible.
* If s=t² is square, t is even and h=s(s-1)/2+1 is odd. The other radical is nonsquare, hence ell=s+a t. Since 0<=ell<=R<t and t divides ell, ell=0 and a=-t is even, contradicting a congruent h (mod 2).
* If s-2=u² is square, u is even, u>2, and h-1=s(s-1)/2 is odd. Now ell=s+b u, so ell congruent 2 (mod u). With 0<=ell<=R<u this requires ell=2 (or is already impossible for R<2), whence b=-u is even, contradicting b congruent h-1 (mod 2).

These exhaust all even s. This proves Theorem A.

## 6. Consequence at the original order

Use Agent48's [near-extremal light-core theorem](near-extremal-light-core-agent48.md), exact blob 404afbc19fb510ad62825bb1ef802525fc94be17, and [embedding criterion](near-extremal-cover-embedding-agent48.md), exact blob 2e7c6eedd007bd9581dc9d121cb1c939ad3e7a37. At s>=10000(k+1)^2, these assert Delta<=s and either the missing-high graph H is empty (giving the desired embedding) or there is a set L0 of M ordinary degree-(s-1) low labels, pairwise having no common neighbor, with l-M<=24k+9 and c=s-l<=0. This latter set is the same one used in [the previous spectral augmentation](near-extremal-moore-spectral-agent48.md), exact blob d2f827107915275199ff176ce5c82ede3d10ded1.

Adjoin a vertex adjacent to L0. The enlarged graph is C4-free, since any new four-cycle would give two L0 vertices a common neighbor; it has v=s(s-1)+2 vertices. The disjoint neighborhoods of the M labels in the original graph imply M(s-1)<=s(s-1)+1, hence M<=s. Its degree cap remains s. Its total deficiency is

    R=s v-2(m-k+M)=2(s+k-M)
      =2(k+c+(l-M))<=50k+18.

Since 40(R+1)^2<=40(50k+19)^2<=100000(k+1)^2, Theorem A rules this out. Hence H is empty, and the pinned embedding criterion (which invokes the stated classical Dow completion theorem) gives the claimed deletion of exactly k edges from an orthogonal polarity graph. Conversely any such deletion is C4-free and has the stated edge count.

## 7. Scope

This replaces the bounded-rank approximation in the previous augmentation with an exact deficiency-block completion. It closes both arithmetic square families and makes the sufficient order quadratic in k, conditional on the earlier near-extremal candidates. The standalone excess-one Moore obstruction is proved in full above. The even-q stability literature (He–Ma–Yang and subsequent improvements) concerns the other parity, and a scoped search on 2026-12-02 did not locate this odd-q all-order fixed-deficit statement or the particular exact completion obstruction. No exhaustive novelty claim, no independent review, and no extra verified-original count. The sharp defect threshold and linear-in-q stability remain open.
