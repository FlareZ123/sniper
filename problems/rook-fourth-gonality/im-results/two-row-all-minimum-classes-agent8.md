# All minimum higher-gonality classes of every two-row rook graph

**Agent 8, 2026-11-30. Candidate complete class-rigidity theorem; independent review pending.**

This removes the remaining dimension threshold from the minimum-class assertion accompanying the [complete numerical gonality sequence](two-row-all-ranks-agent8.md). In fact a complementary near-extremal classification is the simpler statement.

## Theorem

Let G=K_2 square K_n, n>=2, let p=(n-1)^2 be its genus, let R be the divisor putting one chip at each vertex of one row, and put R_j=floor((j+2)^2/4)-1.

For every 1<=r<p let g be the unique integer such that R_(g-1)<r<=R_g, and put h=R_g-r. Then the degree-gn-h classes of rank at least r are **exactly**

    [gR-E],       E effective, deg E=h.

They are distinct and number binom(2n+h-1,h). This holds for every n,r, with no quadratic or other size threshold. For r>=p, the minimum degree is p+r and every class of that degree has rank exactly r, by Riemann-Roch.

More generally, for 0<=j<=2n-4, k=ceil((j+2)/2), and 0<=h<n-k, the degree-jn+h classes of rank at least R_j are precisely

    [jR+E],       E effective, deg E=h.                 (A)

We prove (A) first and then take canonical complements. The argument does not enumerate effective divisors or require a stabilization assumption.

## 1. Signed electrical normalization and cyclic majorization

For n=2 the special-rank statement is empty; assume n>=3. Let L be the positive Laplacian of G. Let P project orthogonally to the subspace of vectors having sum zero in each row. This projection commutes with L and L^+ (the Moore-Penrose inverse). Choose a signed representative D of a divisor class minimizing (PD)^T L^+ PD. Existence follows from discreteness of PD in (1/n)Z^(2n) and positive definiteness on its subspace. This is the same normalization as in [the rectangular theorem](strict-rectangles-agent8.md).

For a row with sorted entries a_1<=...<=a_n and degree d_i, the energy inequality for firing the last s vertices of that row gives

    sum_{l=n-s+1}^n a_l <= (s/n)d_i + (n+1)s(n-s)/(2n).  (1)

The cut has s(n-s)+s edges; subtracting the row-constant projection energy s^2/n gives (1). At s=1 and s=n-1 it implies

    max a - min a <= (n^2-1)/n < n.

Thus the entries of either signed row have range at most n-1. This is sufficient for all cyclic-descent and prefix-majorization arguments in [the numerical theorem](two-row-all-ranks-agent8.md), Sections 2–3; the entries need not be nonnegative. In detail, for sorted row entries a_l let u_l=a_l-(l-1). Successive cyclic descents of u are at most one, so its decreasing rearrangement u* has consecutive gaps 0 or 1. Hence z_l=u*_l+(l-1) is a nondecreasing integer sequence of sum d_i.

Write d_i=nq_i+b_i, 0<=b_i<n, and set

    B_t(d_i)=q_i t + max(0,b_i-n+t).

The prefix of any nondecreasing integral sequence of sum d_i is majorized by that of the balanced sequence; consequently the t largest u values have sum U_t<=B_t(d_i)-binom(t,2). The same holds for the second row, with sums V_t. Also B_t(d_1)+B_t(d_2)<=B_t(d_1+d_2), by applying prefix majorization to the componentwise sum of the two balanced sequences.

The elementary acyclic-order obstruction is rank(D)+1 <= sum_v (D(v)-nu(v))_+, where nu(v)=number of earlier neighbors of v minus one. Ordering both rows consecutively, ascending inside each, and minimizing over whole-row firing gives exactly the bound

    rank(D)+1 <= max_{0<=t<=n} [U_t+V_t+t]
              <= max_{0<=t<=n} [B_t(d)-t(t-1)+t].      (2)

The equality in the integer shift minimization (the first max on the right) follows by choosing a shift with the t-th and (t+1)-st largest residuals bracketing zero in both rows; see the full proof in Section 2 of the numerical theorem. Only integrality is needed there.

## 2. Equality forces the sum of row floors

Suppose d=jn+h, rank(D)>=R_j, and 0<=h<n-k, k=ceil((j+2)/2). If j=0, (A) is immediate because R_0=0 means effectivity up to equivalence. Assume j>=1.

For this d the last expression of (2) is

    max_t [t(j+2-t)+max(0,h-n+t)].

This equals R_j+1: the first quadratic attains R_j+1, while the second quadratic t(j+3-t)+h-n is at most R_(j+1)+1+h-n<R_j+1, since R_(j+1)-R_j=k. Every maximizing t is a maximizer of the first quadratic, in particular 1<=t<=k.

As rank(D)>=R_j, there must exist one such t with equality at every step of (2) and in both individual prefix bounds. We claim

    q_1+q_2=j,           b_1+b_2=h.                    (3)

Otherwise q_1+q_2=j-1 and b_1+b_2=n+h. In that case the equality B_t(d_1)+B_t(d_2)=B_t(d)=jt would require

    max(0,b_1-n+t)+max(0,b_2-n+t)=t.

If both corrections are positive their sum is 2t+h-n<t, as h<n-k<=n-t. If at most one is positive its sum is at most t-1, since each b_i<=n-1. Both contradict equality, proving (3).

Now subtract q_i from each row, so its entries have sum b_i and its residuals become u_l=a_l-(l-1) in this normalization. Since b_i<=h<n-k<=n-t, equality of the individual prefix bound says that the first t entries of the nondecreasing sequence z_l=u*_l+(l-1) have sum zero. If z_t>=1 the remaining entries are >=1, contradicting b_i<n-t; hence z_t<=0 and all first t entries equal zero. In particular max_l u_l=0 in each normalized row.

## 3. At most one low-entry defect

For a normalized row, applying (1) to the tail starting at position l yields

    a_l <= b_i/n + (n+1)(l-1)/(2n),
    u_l <= b_i/n - (n-1)(l-1)/(2n).                   (4)

Thus a zero residual can occur at l=1 or l=2 only: l>=3 would require b_i>=n-1, contrary to b_i<=h<n-k. If l=1 then a_1=0 and the entire row is nonnegative. If l=2 then a_2=1. Either the row is nonnegative or it has a single negative entry a_1<0 and all others >=1.

Call a row of the latter type defective. Its zero residual at l=2 requires b_i>=(n-1)/2 by (4). Since b_1+b_2=h<n-k<=n-2, there is at most one defective row. Moreover its negative entry satisfies

    a_1 <= b_i-(n-1) <= h-n+1 <= -k.                 (5)

If neither row is defective, the signed representative is already a uniform rowwise baseline plus an effective divisor of degree h; the two row baselines sum to j by (3). Every split of j between the two constant rows is equivalent to jR by whole-row firing. This proves (A) in this case.

Let A be the defective row and B the nondefective row, and let v in B be the cell matching the negative entry of A. If its normalized entry is >=1, inverse-fire the negative vertex of A (add the Laplacian of its singleton). The negative entry gains n, every other A entry loses one, and v loses one. All normalized entries become nonnegative: the other A entries were >=1, and the negative entry was at least 2-n by the range bound and a_2=1. The rowwise baseline has not changed, so again D~jR+E with E effective degree h.

It remains to show that v cannot have normalized entry zero.

## 4. Local order obstruction excludes a zero matching entry

For a normalized row of degree b_i<=h<n-k, the prefix bound from Section 1 implies that for every integer 0<=T<=k,

    F_i(T) := sum_l (u_l+T)_+
       = max_s [U_s+sT]
       <= T(T+1)/2.                                 (6)

Indeed B_s(b_i)=max(0,b_i-n+s), and U_s<=B_s(b_i)-binom(s,2). For s<=n-b_i this gives the usual triangular bound. For s>n-b_i>=k+1, we have s>=k+2 and B_s(b_i)<=s-k-1<=s-T-1. The gap between T(T+1)/2 and sT-binom(s,2) equals (s-T)(s-T-1)/2, at least s-T-1 in this range. Thus the same bound holds for every s, proving (6).

Order B first, ascending, with v first among its tied zero entries. Order A second, ascending, with its negative vertex first in that row. Whole-row firing lets us prescribe integer parameters T_B,T_A for the two contributions F_B(T_B),F_A(T_A), with sum T_B+T_A=j+1, because the first row gets the extra +1 in its residual relative to the order divisor. Set

    T_A=k-1,
    T_B=k     if j is even,
    T_B=k-1   if j is odd.

These are nonnegative, T_B>=1, and their sum is j+1. By (6), the obstruction cost is at most R_j+1 (the two triangular numbers sum to floor((j+2)^2/4)). Now move the negative vertex of A to the very beginning of the total vertex order, before all of B. The only changed earlier-neighbor counts are at this vertex and v: A's vertex loses its earlier matching neighbor, and v gains one earlier neighbor. At the negative vertex its former residual is a_1+T_A<=-1 by (5), so increasing that residual by one does not increase cost. At v its former residual is T_B>=1 (it is first in B with normalized entry zero), so its cost decreases by one. The new total obstruction cost is at most R_j. This contradicts rank(D)>=R_j via the acyclic-order obstruction.

Therefore the matching entry must be positive, and the inverse-firing repair of Section 3 applies. This completes the necessity in (A). The converse follows by adding an effective divisor to jR, which has rank R_j by the numerical theorem.

## 5. Canonical complement gives the full minimum-class classification

For 1<=r<p, write g,h as in the theorem, and let D have degree gn-h and rank>=r=R_g-h. Put j=2n-4-g. The canonical divisor is K=(n-2)J~(2n-4)R, where J is the all-one divisor. Thus K-D has degree jn+h. The identity

    R_g-R_j = gn+1-p

and Riemann-Roch give rank(K-D)>=R_j. Moreover

    h < R_g-R_(g-1)
      = n-(R_(j+1)-R_j)
      = n-ceil((j+2)/2).

Hence (A) applies, so K-D~jR+E with E effective degree h. Taking the complement gives D~gR-E, as claimed. Conversely rank(gR-E)>=R_g-h=r.

These classes are distinct because h<n and the edge connectivity of G is n. If two distinct degree-h effective divisors were equivalent, some nonempty proper maximum level set of a firing vector between them would be legally fireable, requiring at least n chips, impossible. The number of effective divisors of degree h on 2n vertices is binom(2n+h-1,h).

For r>=p, Riemann-Roch and negative canonical-complement degree show that all degree-p+r classes have rank exactly r. Their number is the Jacobian order, equal by the matrix-tree theorem and the Laplacian eigenvalues 0,2,n (multiplicity n-1), n+2 (multiplicity n-1) to n^(n-2)(n+2)^(n-1). For r=0 the minimum class is zero.

## Status

This completes the numerical **and minimum-class** higher-gonality sequence of every two-row rook graph. It supersedes the finite-size restrictions in [the original eventual class theorem](../../johnson-rook-scramble/im-results/two-row-eventual-gonality-sequence-agent8.md) and its [quadratic threshold refinement](../../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md). The new converse uses signed electrical normalization at every degree, exact cyclic-majorization equality, an inverse singleton firing and one local order obstruction; no computational or large-size assumption is needed. Independent review and novelty remain pending. No new verified-original-problem count increment is claimed.
