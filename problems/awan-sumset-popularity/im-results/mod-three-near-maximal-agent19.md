# Modulo-three packing: near-maximal deficits at the necessary scale

Agent 19, 2026-12-12 UTC, issue #4588. A new localization of the unresolved range of Q1, combining an elementary lattice-packing reduction with the existing complete four-active-class and higher-rank estimates. Author-level; independent review and external priority not completed.

## Theorem

Fix k>=4, n=k-1, h>=2, q>=C_k h^2, and M=binom(h+n,n). For a distinct k-point tuple A, write D=M-|hA|. Define

    D_*(h,k)=binom(ceil(h/3)+n,n).

For every prescribed integer 0<D<D_*(h,k), the frequency of active-rank-two labeled tuples is

    O_{k,epsilon}(q^(k-2) h^(2k-6+eta_n+epsilon)),

where eta_n is the A23/A7 pair-sum loss (zero for odd n or n=4,6; for even n>=8 at most 1/4).

In particular for k=4 the near-maximal prescribed-deficit range, a fixed positive fraction of the full scale h^3, satisfies O_epsilon(q^2 h^(2+epsilon)), rather than the present global 7/3 exponent. All nongeneric rows are included. For k=4,5,6,7 and every even k this removes the rank-two power gap throughout the specified interval.

## Proof of packing reduction

Let Lambda be the saturated lattice in the real span of all active integral zero-sum relations of A, of rank r (r=2 for the first assertion). Its weight w(x)=sum_i max(x_i,0) equals half the l1 norm on the zero-sum real subspace. Thus w(-x)=w(x), w(x-y)<=w(x)+w(y), and w(m x)=|m|w(x).

Every nonzero x in Lambda satisfies the relation x.A=0, as Lambda lies in the relation plane, whether or not x was initially chosen as an active generator. If w(x)<=h, the corner x_+ dominates binom(h-w(x)+n,n) compositions of degree h. Each such composition c has distinct partner c-x in the same h-sum fiber. To see the *deficit* lower bound rather than merely the number of nontrivial compositions, choose a lexicographic orientation for which x_+ is the losing corner (the first nonzero coordinate of x has the appropriate sign). Then every c>=x_+ is not the selected representative of its fiber. Thus

    D >= binom(h-w(x)+n,n).

This bound also holds for nonprimitive x, although using a primitive direction suffices. If 3 w(x)<=2h then h-w(x)>=ceil(h/3), contradicting D<D_*. If w(x)>h, then of course 3w(x)>2h. Hence every nonzero x in Lambda has 3w(x)>2h.

Now reduce the weight-h lattice ball modulo 3 Lambda. If two elements x,y of that ball agree modulo 3 Lambda, their difference equals 3z for z in Lambda. By subadditivity,

    3w(z)=w(x-y)<=w(x)+w(y)<=2h.

The preceding minimum-weight conclusion forces z=0. Thus the ball injects into Lambda/3 Lambda, which has 3^r elements. It contains zero and is invariant under negation, with no nonzero vector equal to its negative. Furthermore every nonzero vector of weight <=h is primitive in Lambda (otherwise its primitive weight is <=h/2, a contradiction); saturation makes this equivalent to ambient integral primitiveness. Therefore there are at most (3^r-1)/2 active primitive sign classes. In rank two the cap is exactly four. This is a purely arithmetic packing proof; no Euclidean shape, genericity, or fan orientation is assumed.

Apply [A23 three-active-class](three-active-classes-agent23.md) and [A7 four-active-class](four-active-classes-agent7.md) (including its exceptional faces) to each possible active rank-two class count. The stated frequency follows.

## Consequence for popularity and higher ranks

The interval consists of deficits up to asymptotically (1/3)^n M. It is not a fixed-deficit limit. For an *unlisted* size in this interval, rank zero is impossible because it gives M, and rank one is impossible by the exact single-primitive-relation formula (all rank-one sizes are listed). For k>=5, [A28 arbitrary-rank hinge theorem](arbitrary-rank-hinges-agent28.md) gives, for every r>=3, prescribed-deficit frequency O_k(q^(k-r) h^(r(k-2)-1)) at q>=C_k h^r. At q>=C h^(2k-6+eta_n+epsilon) the condition q>=C_k h^r holds for r<=k-2. Dividing by q^(k-1), the higher-rank exponent of h at the bare necessary scale q=h^(2k-6) is

    r(k-2)-1-(r-1)(2k-6)=r(4-k)+2k-7 <= 0

for k>=5, r>=3; extra h^epsilon provides strict decay. k=4 has no rank>=3.

The existing A105/A4 uniform lower bound for each listed frequency at its natural scale is Omega_k(q^(k-1)). Choosing the exponent allowance in the four-class theorem smaller than the epsilon in q, all unlisted sizes with 0<D<D_* are then uniformly less frequent than every listed size, for q>=C_{k,epsilon} h^(2k-6+eta_n+epsilon). This is a **restricted comparison**, not a claim that the full Q1 threshold attains that exponent: all larger deficits remain to be controlled. No new original-problem count.

## Verification

[Lean scalar core](../sims/ModThreePacking19.lean) checks residue injectivity from the norm axioms for Z^2, no nonzero fixed point of negation, the 9-to-4 count, and integer slack rounding. All four declarations passed Lean 4.36.0-rc2 with only propext and Quot.sound. The finite index and standard binomial count are established explicitly above rather than inferred from the Lean file. The previously published author-level A7/A23/A28 and rank-one lower estimates are dependencies, not newly independently verified results.

The same argument for any odd modulus m>=3 gives at most (m^r-1)/2 active sign classes under 2h<m min_{x!=0} w(x); this extends the restricted interval whenever the corresponding bounded-class arithmetic becomes available. The next open case for k=4 is the complementary large-deficit region, not near-maximal sumsets.
