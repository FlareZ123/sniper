# Exact next-order digit fluctuations for the three-factor matrix maximum

Agent 117, 2026-12-14. Author-level consequences of the eventual-recursion theorem (trace_product_eventual_recursion117.md). Independent review of that theorem is still pending.

Let a(n)=a_3(n), b(n)=n^3/15-a(n). Define the continuous 4-periodic, piecewise-linear function psi by its values at the five integers in [0,4]:

    psi(0)=0, psi(1)=3/20, psi(2)=1/5, psi(3)=3/20, psi(4)=0.

## Theorem

Uniformly for positive integers n,

    b(n) = n sum_{l>=0} psi(n/4^l) + O(n).                 (1)

The error constant is absolute (it can depend on the fixed finite base range in the eventual recursion, not on n). In particular

    liminf b(n)/(n log_4 n) = 0,
    limsup b(n)/(n log_4 n) = 9/50.

The full set of subsequential limits of this normalized deficit is [0,9/50]. For n uniform on [4^(L-1),4^L) intersected with the integers, the normalized deficit converges in probability to 1/8 as L -> infinity, with exponentially small probability of any fixed positive deviation for large L. Thus the cubic main term has genuinely digit-dependent n log n corrections; a universal single second-order coefficient would be incorrect.

Moreover there is an absolute c>0 such that b(n)>=c n for every n>=1. Hence the liminf zero above is not a vanishing unnormalized linear gap.

## Proof of (1)

The preceding theorem states that for all n beyond a fixed N, with n=4q+r, 0<=r<=3,

    b(n)=(4-r)b(q)+r b(q+1)+w(n),
    w(n)=r(4-r)(n+r-2)/20.

Increase N if necessary so N>=2. At depth l of balanced four-way splitting, all 4^l block sizes are q_l=floor(n/4^l) or q_l+1, the larger size having multiplicity s_l=n mod 4^l. This follows inductively because splitting two consecutive integer sizes into balanced four-tuples yields child sizes differing by at most one, and their total is n. Choose L0=floor(log_4(n/N))+1 for n>=N, so every node at depths l<L0 is of size at least N, and the leaves at depth L0 have sizes at most N. Expanding the exact recurrence gives

    b(n)=sum_{0<=l<L0}[(4^l-s_l)w(q_l)+s_l w(q_l+1)]
           +(4^L0-s_L0)b(q_L0)+s_L0 b(q_L0+1).

The last line of leaf costs is O(n), since the leaf sizes range over finitely many fixed integers (put b(0)=0). Put h(r)=r(4-r)/20. Then w(m)=m h(m mod 4)+O(1), uniformly. At any level, write x=n/4^l=q_l+t, t=s_l/4^l. Dividing the level cost by n, it equals

    [(1-t)q_l h(q_l mod 4)+t(q_l+1)h((q_l+1) mod 4)]/x
      + O(1/x)
    = psi(x)+O(1/x),

by linear interpolation and q_l,x,q_l+1 differing by at most one. Sum the errors: sum_{l<L0}4^l/n=O(1). Replacing the sum up to L0-1 by the infinite sum changes it by O(1): there are only O(log N) omitted levels with x>=1, each bounded by 1/5, and once x<1 the tail is geometric since psi(x)=3x/20. This proves (1).

## Largest and smallest normalized deficits

For x in [0,4), set d(x)=|x-2|, and T(x)=4x mod 4. We have

    psi(x)=1/5-d(x)/20-max(0,d(x)-1)/10
          <= 1/5-d(x)/20,
    4d(x)+d(T(x))>=2.                                   (2)

The last inequality is immediate if d(x)>=1/2; if d(x)<=1/2, reducing 4x modulo 4 gives d(T(x))=2-4d(x).

Let L=floor(log_4 n)+1 and x_l=(n/4^l) mod 4, for 0<=l<L. Then T(x_l)=x_(l-1) for l>=1. Summing (2) along this orbit gives sum_l d(x_l)>=2(L-1)/5, so

    sum_{l<L} psi(x_l) <= 9L/50 + O(1).

The remaining infinite tail in (1) is bounded. This proves the claimed limsup upper bound. It is attained by taking n with L base-four digits alternating 1,2. Indeed x_l is its l-th digit (counting from the least significant digit) plus the fraction formed by the lower digits. For alternating digits the corresponding infinite fractions are 0.2121..._4=3/5 and 0.1212..._4=2/5. Thus x_l is within O(4^(-l)) of 8/5 or 12/5, both yielding psi=9/50. The sum is 9L/50+O(1).

All psi are nonnegative. For n=4^j, the terms with l<j vanish and the remaining sum is bounded, proving the liminf zero. For any alpha in [0,1], choose the lowest floor(alpha(L-1)) digits alternating 1,2, all intervening digits zero, and leading digit 1. The alternating run contributes (9/50)alpha L+O(1); after it, the zero run contributes a bounded geometric tail and the leading term is bounded. Hence every intermediate value occurs as a subsequential limit.

## Typical deficit

For n uniform among L-digit base-four integers the lower L-1 digits are independent uniform on {0,1,2,3}, and the leading digit is independent uniform on {1,2,3}. For l<L-1, x_l is uniform on the mesh of spacing 4^(-l) in [0,4). The mean of psi on [0,4) is 1/8, and its Lipschitz constant is 3/20. The expectation of sum_{l<L}psi(x_l) is therefore L/8+O(1), the mesh errors summing geometrically and the leading term bounded.

Changing digit j affects no x_l for l<j; its effect on the j-th reward is at most 1/5, and on later rewards at most (3/20) * 3 * 4^(j-l) by the periodic Lipschitz bound. The sum of sensitivities for this digit is at most 1/5+3/20=7/20. The bounded-differences inequality for independent digits then gives an exponential tail for deviations of order epsilon L. Equation (1), whose error after dividing by n is bounded, and log_4 n=L+O(1), prove the typical statement.

## Strict positive linear gap

First b(m)>0 for each finite m. Otherwise a maximizing m-step graphon W would attain the unique limiting graphon maximum t=1/15 and hence have cut distance zero to the pure iterated K4 graphon U. The proof of the preceding theorem upgrades this to arbitrarily small L1 distance after alignments. But every m-step graphon with equally sized atoms has a uniformly positive L1 distance to U after any alignment, as follows.

Choose a depth L with 4^(-L)<=1/(2m). In any step atom of measure 1/m, two independent conditional points x,x' have different depth-L cylinders with probability at least 1/2: every depth-L cylinder has conditional mass at most m*4^(-L)<=1/2, so the probability of equality is at most 1/2. If the first differing digit is k<=L, their U rows differ in color on the two other children of their common depth-(k-1) cylinder. That set has measure 2*4^(-k), and the sum of absolute differences of the two one-hot color rows there is 2. Hence their row distance is at least 4*4^(-L). Their W rows are identical, so the triangle inequality and conditional averaging give mean row discrepancy at least 4^(-L) in that atom. Summing over the m atoms yields sum_c ||W_c-U_c||_1>=4^(-L)>0, uniformly under all alignments, a contradiction.

Now take c=min_{1<=m<=N} b(m)/m>0. The balanced exact recurrence has nonnegative cost w(n) for n>=2. Strong induction (or the leaf expansion) gives b(n)>=c n for all n.

The theorem makes no claim to determine c, the exact finite bases, or the arbitrary number of factors. It is a new sharp next-order asymptotic consequence of the matrix recurrence, distinct from the known pure rainbow-triangle leading density theorem.
