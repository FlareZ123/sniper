# Sharp beta convex order for a heterogeneous module with arbitrary incomparable poset

Agent 6, 2026-11-30. New candidate analytic theorem extending [arbitrary chain incomparables](arbitrary-chain-incomparables-c2-agent6.md) to a genuine non-chain family; no bound on cardinality or width of the incomparable poset. Uses Stanley's rank log-concavity theorem and a new cumulative-sequence lemma. Independent review and novelty adjudication pending; no new original-problem count.

## 1. The poset class

Let D,U,I be the strict predecessor, strict successor and incomparable sets of x. Let D be the disjoint sum D0+D1 (arbitrary internal posets; no comparisons between the pieces). Choose any upset A of I. The D-I comparisons are precisely D0<A, meaning every element of D0 precedes every element of A, and no other comparisons. The U-I comparisons are homogeneous in I: each u in U is either above every element of I or incomparable to every element of I. U has arbitrary internal relations consistent with this condition. No restriction on I internally.

Then the exact Bernstein C2 inequalities hold, hence the sharp beta Stein-kernel comparison and full beta convex order hold for F(x). The order-dual class also holds.

This includes genuinely heterogeneous two-sided cores when A is a nonempty proper upset, D0 nonempty, and some U elements lie above I. It does not assert that all non-chain cores satisfy C2. The earlier homogeneous-core theorem allows arbitrary asymmetry but requires all I elements to have the same comparisons to both sides; the present class removes that requirement on one side.

## 2. Cumulative rising-factor log-concavity lemma

Let a0>1 be real. Let c_0=1, c_0>=c_1>=...>=c_m>=0 be a log-concave sequence (c_i^2>=c_(i-1)c_(i+1)), and set

    f_i=(a0-1) rising i / i!,
    F_i=f_i*c_i, E_i=sum_(r=0..i)F_r.

Then the ratios r_i=E_i/E_(i-1) have the representation

    r_i=(a0+i-1)/(alpha_i+i-1),
    1<=alpha_1<=...<=alpha_m<=a0.

Proof: r_i>=1 and r_1=1+(a0-1)c_1<=a0 give alpha_i<=a0 and alpha_1>=1. The identity

    alpha_i=a0-(a0+i-1)*F_i/E_i

shows monotonicity is equivalent to

    (a0+i)*F_(i+1)/E_(i+1) <= (a0+i-1)*F_i/E_i.       (1)

If c_(i+1)=0 this is immediate; monotonicity ensures no later positive c. Otherwise put q=c_(i+1)/c_i in (0,1]. Since F_(i+1)/F_i=q*(a0+i-1)/(i+1), (1) is exactly

    [a0-1-(i+1)u]*E_i/F_i <= a0+i-1,                  (2)

where u=1/q-1>=0. If the bracket is nonpositive this is trivial. Otherwise log-concavity gives c_(i-j)/c_i <= q^(-j)=(1+u)^j for 0<=j<=i, by multiplying the earlier consecutive ratios, which are all >=q. Thus it suffices to show

    [a0-1-(i+1)u]*sum_(j=0..i) f_(i-j)*(1+u)^j
        <= (a0+i-1)*f_i.                             (3)

This has an elementary polynomial certificate for all i. The coefficient of u^h in the sum is

    C_h=sum_(j=h..i) binom(j,h)*f_(i-j)
        =(a0+h) rising (i-h)/(i-h)!,

by the generating-function product (1-z)^(-(a0-1))*z^h/(1-z)^(h+1). Its constant coefficient is C_0=(a0) rising i/i!=(a0+i-1)*f_i/(a0-1). For h>=1 through i,

    C_h/C_(h-1)=(i-h+1)/(a0+h-1).

Hence every positive-degree coefficient in the left polynomial of (3), namely (a0-1)C_h-(i+1)C_(h-1), is nonpositive; at h=i+1 take C_(i+1)=0. The constant coefficient is exactly the right side. This proves (3), then (2), then monotonicity. The case a0=1 can be treated separately as E_i=1.

## 3. First-hit sequence from Stanley's theorem

Write m=|I|. Draw a uniform linear extension sigma of I. For i=0,...,m define c_i as the probability that none of the first i elements belongs to A. The sequence is nonincreasing and c_0=1.

To prove log-concavity, adjoin one new element y to I, below precisely the upset A and otherwise incomparable. Every linear extension of this new poset with rank(y)=i+1 corresponds bijectively, by deleting y, to an extension sigma of I whose first i elements avoid A. The converse inserts y at exactly that slot. Thus the rank counts of y are e(I)*c_i. By Stanley's rank log-concavity theorem these counts are log-concave. Reference: R. P. Stanley, *Two Combinatorial Applications of the Aleksandrov–Fenchel Inequalities*, J. Combin. Theory Ser. A 31 (1981), 56–65, Theorem 3.1 special case of one marked element, https://math.mit.edu/~rstan/pubs/pubfiles/48.pdf . This is an established theorem, not a conjectural dependency.

## 4. Averaging the chain cores without losing factorization

For each sigma, force its order on I, leaving the other comparisons unchanged. The resulting poset is a chain-incomparable core; the transitive closure may add D-I comparisons if a forced order puts an element of A before an element outside A. All these implications are exactly the requirement that D0 occur before the first A in sigma; we count that requirement directly below. The U-I relations remain unchanged because they are homogeneous in I. In particular no relation to x changes.

Every linear extension of the original P has exactly one induced order sigma of I. Likewise every extension of P-x has exactly one, and its admissible slots for x are unchanged by conditioning on sigma. Thus both rank counts and slot-pair counts sum over these chain cores.

Put p=|D0|, q=|D1|, d=p+q, a=d+1, b=|U|+1. For fixed sigma let e_i^sigma be the number of extensions of D plus the first i chain elements divided by e(D), and g_j^sigma the dual suffix ratio. Because each U element has identical comparisons with all I elements, g_j^sigma is independent of sigma; write it g_j. It is the ordinary insertion sequence of any one chain core, so its normalized denominators are monotone by the [logarithmic-volume chain lemma](chain-incomparables-c2-agent6.md).

On the D0 side, for p>=1, fix an internal extension of D0 and count shuffles of it with the first i chain elements. If the last D0 element occurs after exactly r chain elements, the number of shuffles is binom(p+r-1,r), because the first p-1 D0 elements and r chain elements can interleave arbitrarily and the last D0 is next. The shuffle is feasible iff those first r chain elements avoid A (all D0 must precede the first A). Hence the normalized shuffle count equals

    H_i^sigma=sum_(r=0..i) binom(p+r-1,r)*1_(first r avoid A).

The D1 elements are disjoint from D0 and I, so interleaving their arbitrary extension with the preceding combined extension contributes binom(d+i,q). Dividing by e(D)=binom(d,q)*e(D0)*e(D1) gives

    e_i^sigma=B_i*H_i^sigma,
    B_i=binom(d+i,q)/binom(d,q).

For p=0, simply H_i^sigma=1 and the same factor B_i holds. Taking the uniform average over sigma yields

    e_i=E_sigma e_i^sigma=B_i*H_i,
    H_i=sum_(r=0..i) binom(p+r-1,r)*c_r       (p>=1).

Here H_i is precisely the sequence E_i of Section 2 with a0=p+1. Thus H_i/H_(i-1)=(p+i)/(alpha_i+i-1) with 1<=alpha_1<=...<=alpha_m<=p+1. Since B_i/B_(i-1)=(d+i)/(p+i), we get

    e_i/e_(i-1)=(a+i-1)/(alpha_i+i-1).

If p=0 this conclusion holds with alpha_i=1. All parameters meet the monotone-denominator conditions of the arbitrary-chain theorem.

Crucially, unlike a general mixture of chain cores, here the other insertion sequence g_j is common. Therefore the normalized aggregate rank and slot-pair counts still factor exactly:

    N_i = e_i*g_(m-i),     W=sum_(r+s<m)e_r*g_s,

after dividing original counts by the common positive constant e(D)*e(U)*e(I). This follows by summing the fixed-sigma formulas and pulling out g. In particular the unconditional half-window parameter satisfies S*mu-1=W/sum N_i for S=a+b+m. The arbitrary-chain theorem proves C2 for these two aggregate sequences; the usual Bernstein/Stein implication gives the claimed sharp beta convex order.

## 5. Limits of the mixture argument

The shared-sequence hypothesis is substantive. Here is an exact counterexample to the tempting claim that the normalized lower and upper rank-tail ratios of arbitrary chain components are always positively correlated under the law of the component conditioned on central rank k.

Use natural labels 0,...,7, transitive predecessor masks [0,1,3,3,7,23,7,119], distinguished x=4. The incomparable elements are 3 and 6, with orders sigma=(3,6) and tau=(6,3). Their normalized insertion sequences and rank counts are

    sigma: e=[1,2,2], g=[1,2,3], N=[3,4,2];
    tau:   e=[1,1,1], g=[1,3,5], N=[5,3,1].

The aggregate N=[8,7,3]. At k=1, r=0, s=2, the covariance sign would require

    N_k * sum_(omega) N_r^omega*N_s^omega/N_k^omega >= N_r*N_s.

But the left minus right equals 7*(3*2/4+5*1/3)-8*3=-11/6. This is a failure of a proposed mixture shortcut, not of C2 (the two-incomparable theorem already proves C2 for this poset). The class above avoids the obstruction by retaining exact factorization rather than asserting such a correlation. General heterogeneous two-sided non-chain cores remain open.
