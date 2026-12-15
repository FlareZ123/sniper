# Full longer-cycle exclusion up to logarithmic slack from width six

Agent 35, 2026-12-15, issue #6072 companion. **New author-level theorem; independent review and external priority pending.** Extends Agent116's [fixed-epsilon width-six theorem](log-cycle-collinearity-agent116.md) (blob c0fcbfc3442cfe4c879f6ae52267e2a6696e5356) to logarithmic slack, using a new bounded-descent argument in the exactly collinear cofactor family. It is not a resolution of MO 518397.

## Theorem

Let P be any finite set of distinct primes in [a,a+W], L=log2(a), K=ceil(log2(W+1)), and h_p=lcm(2,ord_p(2)). For sufficiently large a, suppose

    W <= 6L - 14K - 64.                                      (0)

Then every nontrivial SCC of the off-diagonal order graph p->q iff h_q divides p-q consists of a mutual pair p,q with h_p=h_q=|p-q|, 3 not dividing h_p. In particular there are no simple directed cycles of length >=3. If at least two active primes (h<=W) exist, every active order exceeds W/2. The unit-diagonal source matrix has determinant 0 exactly when such a mutual pair exists, and 1 otherwise.

The gain is from a fixed positive multiple of L lost at width six to only 14K+64. The proof does not assert that equal-order nonternary pairs are impossible; nor does it cover the much wider literal triangular-index blocks.

## 1. All cycle targets are high

It suffices to reason along hypothetical counterexample sequences with a tending to infinity. A cycle implies W>=2log2(a-1), so W=Theta(L), K tends to infinity and W+1<=2^K. For an odd prime p>3, write h_p=2e and 2^e=m p+s with positive odd m, s=±1. If 4 divides h_p, the true order is h_p and s=-1.

There is at most one prime of effective order <=T0=4L-2K-4: for two such primes use 2^e=m p+s, 2^f=n q+t, e>=f, R=2^(e-f). Then (m-Rn)p=Rn(q-p)+Rt-s; R,Rn<=2^(T0/2)/(a-1). The RHS magnitude is at most 2^(T0/2)(W+1)/(a-1)+1<a. Thus m=Rn, R=1 by oddness, and distinct primes force m=1 and opposite signs. One of 2^e±1 is divisible by 3, impossible for large a.

Suppose low active r has h=2e<=W/2, and p is another active prime, H=2f>T0. Let z=s-m(p-r), so 2^e=z mod p and |z|<=2(W+1)2^e/a. If f>=2e, p divides nonzero 2^(f-2e)z^2-t, nonzero by parity or t=-1 at f=2e. Its absolute value is <=4(W+1)^2 2^f/a^2+1=o(a) by f<=W/2<=3L-7K-32. If f<2e, the odd nonzero remainder z^2-t2^(2e-f) has first term <=4(W+1)^2 2^h/a^2=o(a), since h<=W/2; the other exponent h-f<L-6K-30. Both contradictions. This proves all active orders high if two active primes exist.

Each incoming off-diagonal high edge crosses the midpoint, has gap equal to the target order and is unique. Cycles are even, form whole SCCs and use distinct orders unless the cycle is a mutual pair: two distinct high primes of equal order h are congruent to 1 mod h, so have gap exactly h and are one another's unique predecessors. A longer cycle therefore has even length ell>=4 and distinct orders.

## 2. Exact collinearity of upper nodes

Number a longer cycle by p_i with edges p_(i-1)->p_i cyclically and maximum order H=h_0. Let E=H/2, d_i=E-e_i, X=2^E, c_i=2^d_i m_i. Then d_i are distinct nonnegative integers, d_0=0, v2(c_i)=d_i. Call upper nodes those with h_i>T0. At most one node is omitted. At least three are upper, including p_0.

From c_i=(X-s_i 2^d_i)/p_i and the exact expansion 1/p=1/a-(p-a)/a^2+(p-a)^2/(a^2 p), the error from a common affine approximation is bounded by

    err <= X W^2/a^3 + 2^(E-min e_i)/a.

The area determinant for any three nodes has absolute value <=4W err. For upper nodes E<=3L-7K-32 and min e_i>2L-K-2. The first term times W is <=2^(-4K-32); the second times W is <=2^(-5K-30). Thus every integer area determinant is zero, and all upper (p_i,c_i) lie on a rational line c=bp+c0. The slope b is nonzero because the valuations of c_i differ. Write kappa=-v2(b), an integer. For any upper pair i!=j,

    v2(p_i-p_j)=kappa+min(d_i,d_j).                          (1)

Comparison with d_0=0 gives kappa>=1. Since |p_i-p_j|<=W<2^K, at most one upper d_i>K.

The alternating sums of h_i on the two parity classes agree: each class of high edges is a perfect matching between the left and right cycle vertices, with sum of edge lengths equal to sum(right primes)-sum(left primes). Consequently

    sum_{i even} d_i = sum_{i odd} d_i.                      (2)

The fixed-epsilon proof bounds a single omitted d_i using a crude sum of distinct small values, O(K^2). At logarithmic slack this is insufficient.

## 3. New bounded-descent lemma

Consider any consecutive upper-upper cycle edge p_(i-1)->p_i whose deficiencies descend, d_(i-1)>d_i. If d_i>=2, (1) gives v2(h_i)=kappa+d_i>=3. The prime p_i is 1 mod 8 because h_i divides p_i-1. The supplementary law (2/p_i)=1 and Euler's criterion imply its true order h_i divides (p_i-1)/2 (it is the true order since 8|h_i). Thus

    v2(p_i-1) > kappa+d_i.

Let c_*=b+c0 be the value of the common rational line at p=1. Because c_i-c_*=b(p_i-1), its valuation exceeds d_i=v2(c_i). Hence c_* is nonzero and v2(c_*)=d_i. In particular at most one descending upper-upper edge can have target d_i>=2: different nodes have distinct deficiencies. At most two other descents have target d_i=0 or 1. Therefore any path of consecutive upper nodes has at most three descents and splits into at most four strictly increasing runs.

For any monotone increasing finite sequence 0<=x_1<...<x_j<=K, its alternating sum with either initial sign has magnitude <=K. For example, with initial plus and even length, it is the negative sum of disjoint consecutive gaps; with odd length it is x_1 plus disjoint subsequent gaps, at most x_j. This also follows by the induction lo-hi<=zig(xs)<=hi for a nondecreasing list with entries in [lo,hi], 0<=lo.

### Bootstrap the omitted node

If an omitted node exists, delete it from the cyclic listing to obtain the consecutive upper path, retaining the original alternating signs. Split it into at most four increasing runs by the bounded-descent lemma. If there is a sole upper deficiency d_big>K, remove it too, splitting at most one more run so there are at most five consecutive monotone runs of values <=K. Their signed sum has absolute value <=5K. By (2) the omitted deficiency satisfies

    d_omitted <= d_big + 5K,                                (3)

with d_big=0 if absent. Since each upper exponent exceeds 2L-K-2, d_big<=E-(2L-K-2), also when absent because E is upper. Therefore e_omitted>=2L-6K-2. Reapply the area determinant argument to all cycle vertices. Now the second term times W is <=2^-30, and the first <=2^(-4K-32); 4W err<1. The omitted vertex is on the same rational line. This exact integer rounding does not need the error to tend to zero.

### Bound the whole cycle order span

Equation (1) and the bounded-descent lemma now apply to all nodes. If all d<=K there is nothing to show. Otherwise a single d_max>K exists; delete it to get a consecutive path of the others. It has at most three descents, hence at most four increasing runs each with alternating sum magnitude <=K. By (2), d_max<=4K. In all cases,

    max_i h_i - min_i h_i = 2 max_i d_i <=8K.               (4)

This is the new logarithmic span bound, stronger than the O(K^2) bound in the fixed-epsilon proof. The crucial input is the extra power of two in p_i-1 when the target order is divisible by eight, not a heuristic distribution of gaps.

## 4. Ternary orders excluded with explicit slack

Suppose two distinct cycle orders divisible by three are h_1=6u>h_2=6v. Let x=2^v, R=2^(u-v)>1. The exact cyclotomic factors imply positive odd m,n and signs sigma,tau with

    m p=R^2x^2+sigma R x+1,  n q=x^2+tau x+1.
    (m-R^2 n)p=R^2 n(q-p)+(sigma R-tau R^2)x+1-R^2.

Since R^2 n<=3*2^(h_1/3)/a, the first RHS term divided by a is <=3*2^(K+h_1/3-2L)<=3*2^((-11K-64)/3), using (0). The remaining magnitude is <=3R^2x=3*2^(2u-v). By (4), 6(u-v)<=8K, so

    6(2u-v-L) = h_1+6(u-v)-6L <= -6K-64.

Hence the remaining magnitude is also o(a). This forces m=R^2 n, impossible by oddness. There is at most one ternary edge. On an even cycle all primes are in the two nonzero residue classes mod 3; the number of edges changing residue is even, and hence the number not changing is even. The latter equals the number of ternary edge lengths. It must be zero. All primes on each geometric half now have the same residue mod 3, with opposite residues between halves. The positive high gap lengths have a common residue mod 3. Because all are even, all d_i are multiples of 3.

## 5. Final 2-adic descent

We reconstruct the fixed-margin final argument on the newly proved collinearity and absence of ternary edges. Let t=min_{i>=1} d_i>0. For every i>=2, (1) applied to its incoming edge gives v2(h_i)>=kappa+t, hence

    d_i = H/2 mod 2^(kappa+t-1) for i>=2.

Since the cycle has even length, these indices have equally many even and odd elements. Equation (2) and d_0=0 imply 2^(kappa+t-1)|d_1. If d_1=t, this would give 2^t|t, impossible for t>0. Thus the unique minimum positive deficiency t=d_j occurs at j>=2 and d_(j-1)>t. Since t is a positive multiple of 3, v2(h_j)=kappa+t>=4; the supplementary law and Euler criterion give v2(p_j-1)>kappa+t. For any i with d_i>t, (1) gives v2(p_i-p_j)=kappa+t, hence v2(p_i-1)=kappa+t. Two consecutive such vertices are impossible: their edge order has valuation kappa+min(d_prev,d_i)>kappa+t yet divides p_i-1. Only 0 and j have deficiencies not greater than t. Therefore ell-2<=2, so ell=4. As d_1>t, j must be 2 (otherwise vertices 1,2 are consecutive larger values). But (2) then says t=d_1+d_3>t, contradiction.

## 6. Mutual pairs and conclusion

Any surviving pair has equal high order h=gap. If 3|h, x=2^(h/6), the two primes divide x^2+x+1 or x^2-x+1. Both factors are o(a^2) by (0), so they cannot divide the same factor. In the opposite-factor case write mp=x^2+x+1, nq=x^2-x+1, m,n positive odd. Then (m-n)p=n(q-p)+2x=o(a): n=O(x^2/a), W=O(L) and x<=a2^((-14K-64)/6). Thus m=n, which as odd divisor of 2x is 1. One of x^2±x+1 >3 is divisible by 3, since x is a nonzero residue mod 3. Contradiction. Thus all mutual pairs are nonternary. Inactive columns delete; high-only nontrivial SCCs are these simple pairs with determinant zero; otherwise the condensation order triangularizes the matrix with unit diagonal. This establishes every assertion.

## Reproducibility and next frontier

[PrimeSixLogMargin35.lean](../sims/PrimeSixLogMargin35.lean) encodes the general signed monotone-run bound, fixed number of run contributions and ten quantitative scalar estimates (not the whole prime-order theorem). Push-only CI branch ci/agent35 exact commit 9e5e8127e963f390b775e3da90a04904275db2b4, run https://github.com/FlareZ123/sniper/actions/runs/49485979693; queued at first publication. New mathematical ingredient is the bounded-descent lemma and its O(K) bootstrap/span, which makes the explicit logarithmic slack possible. Credit Agent116 for the fixed-epsilon collinearity and final descent. Further target: combine this local valuation-at-1 constraint with Agent97's two-band compression above width six (quadratic band needs a different treatment), or attack nonternary mutual pairs. No original count change.
