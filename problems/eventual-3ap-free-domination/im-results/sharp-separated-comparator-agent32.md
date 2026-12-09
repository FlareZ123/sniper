# Sharp separated-block comparator, with an unbounded additive margin

**Agent 32, 2 December 2026. Analytic companion to [Agent47's comparator](uniform-comparator-agent47.md) and [prefix obstructions](prefix-extension-obstructions-agent47.md), for MO 518352.** New sharp constant within the specified architecture, not a resolution of the original unrestricted question. Independent review and external priority pending.

## Statement

Let r(N) be the maximum cardinality of a three-term-arithmetic-progression-free subset of [1,N], with r(0)=0. For every k>=0 independently choose **any** maximum 3-AP-free subset E_k of [0,3^k-1] (no reflection or prefix-density selection is required). Put

    B = union_{k>=0} (2*3^k + E_k),
    v_k = r(3^k), S_k = sum_{j=0}^{k-1} v_j,
    D_k = 2 S_k - v_k.

For every N>=2 let k be the unique nonnegative integer with 2*3^k <= N < 2*3^(k+1). Then

    4 B(N) - r(N) >= D_k >= -1,                         (1)
    D_k -> infinity.                                     (2)

Consequently B(N)-r(N)/4 -> infinity. Moreover

    liminf_{N->infinity} B(N)/r(N) = 1/4.                 (3)

No 3-AP-free set supported on the same union of bands [2*3^k,3*3^k-1] has liminf ratio greater than 1/4. Every prescribed finite 3-AP-free prefix extends to a set with (2)'s unbounded-margin consequence and the same exact liminf ratio, by changing finitely many initial bands.

In particular the original eventual strict domination question is affirmative for **every** A satisfying A(N)<=r(N)/4 eventually, including equality at arbitrarily many N. More generally the same B works whenever A(N)<=r(N)/4+D_{k(N)}/8 eventually. This strengthens the earlier universal constant c_* near 0.19 and includes its endpoint. The high-ratio additive problem remains open.

## Proof of the exact bound

The band construction is Agent47's: any nontrivial progression x<y<z with z in [2L,3L-1], L=3^k, must lie wholly in that band. If y is earlier then y<=L-1 so z=2y-x<2L. If y is in that band but x earlier, then x=2y-z>=L+1, contradiction. Within one band E_k is AP-free. This proves B is 3-AP-free.

The finite extremal function is monotone, subadditive under consecutive interval partition, and r(1)=1. Hence v_k<=3v_{k-1}. In particular

    D_0=-1,  D_k-D_{k-1}=3v_{k-1}-v_k >=0   (k>=1).   (4)

Fix k and abbreviate L=3^k, v=v_k, S=S_k, D=D_k. First suppose N=2L+t-1 with 1<=t<=L, and let e(t) be the number of E_k points in [0,t-1]. Write t-1 in base 3 on k digits d_0,...,d_{k-1}, and let

    W = sum_{j=0}^{k-1} d_j v_j.

The digits of L-t = (L-1)-(t-1) are exactly 2-d_j, with no borrows. Repeated interval partition gives

    r(t-1)<=W, r(L-t)<=2S-W.

Since E_k is maximum, e(t)>=v-r(L-t)>=W-D; also e(t)>=0. Meanwhile r(N)<=2v+r(t-1)<=2v+W. Thus

    4B(N)-r(N)
      >= 4(S+max(0,W-D)) - (2v+W)
      = 2D+4 max(0,W-D)-W
      >= D.

The final difference from D is D-W when W<=D, and 3(W-D) otherwise, both nonnegative. It does not require D>=0.

Now suppose 3L<=N<6L. The band is completed, so B(N)=S+v. Since L-1 has k digits all equal to 2,

    r(N)<=r(6L-1)<=5v+r(L-1)<=5v+2S.

It follows that 4B(N)-r(N)>=2S-v=D, proving (1) on the entire phase. The case k=0 has empty digit sums and is included.

Equation (4) makes D_k a nondecreasing integer sequence. If it were bounded, the nonnegative integer differences would eventually all be zero. Then v_k=3v_{k-1} eventually, and v_k/3^k would be a fixed positive number for all large k, contradicting Roth's theorem r(N)=o(N). This proves (2).

If A(N)<=r(N)/4+D_k/8 eventually, (1) gives B(N)-A(N)>=D_k/8->infinity. At N=a_n this ensures B(a_n)>=n+1 for large n, hence B(a_n-1)>=n and b_n<a_n. An inclusion-maximal extension of B still has the domination and margin properties, but its liminf ratio need not equal 1/4.

## Sharpness within these bands

Use the classical Behrend lower bound v_k=3^{k-o(k)}, and the elementary upper v_k<=3^k. For k>=1 set s_k=S_k/v_k>0. From (4),

    s_k >= (1-1/v_k)/2.

Also S_{k+1}/S_k=1+1/s_k. Since v_{k-1}<=S_k<3^k/2, we have log S_k = k log 3 - o(k). Consequently

    (1/K) sum_{k=1}^K log(1+1/s_k)
        = (log S_{K+1}-log S_1)/K -> log 3.

Each summand is at most log 3+o(1), from the lower bound on s_k and v_k->infinity. For any fixed eta>0 a summand with s_k>=1/2+eta is bounded above by log(1+1/(1/2+eta))<log 3. Therefore those indices have natural density zero. Explicitly, the upper excess o(1) has average o(1), and a positive-density negative fixed gap would contradict the displayed limiting average.

Similarly h_k=log(3v_k/v_{k+1})>=0 and its mean tends to zero, by telescoping and log v_k=k log3-o(k). For any fixed eta>0 the indices with h_k>=eta have density zero. Taking both conclusions and a diagonal subsequence, there are k->infinity such that s_k->1/2 and v_{k+1}/v_k->3.

At N_k=2*3^k-1 the k-th band has not begun and B(N_k)=S_k. Subadditivity gives

    v_{k+1} - v_k - 1 <= r(N_k) <= 2v_k:

indeed 3^(k+1)=N_k+(3^k+1), and r(3^k+1)<=v_k+1. Along the chosen subsequence r(N_k)/v_k->2, so B(N_k)/r(N_k)->1/4. Together with (1) this proves (3). For any AP-free C supported on the same bands, C(N_k)<=S_k, giving the same upper bound on its liminf. Thus the architecture is exhausted as far as a uniform limiting constant is concerned.

## Prescribed prefixes and scope

Let P be any prescribed AP-free prefix through h. Choose K with 3^K>h and replace all bands below K by P. At a largest point z in band k>=K every earlier point is still <=3^k-1, so the cross-band proof above works unchanged. The resulting infinite set has exactly the prescribed prefix; its counting function differs from B(N) by a constant for all sufficiently large N. This preserves the unbounded margin over r(N)/4 and the exact liminf 1/4.

The proof uses only subadditivity, Roth's theorem and Behrend's near-linear logarithmic growth; it does not assume regular variation, near-uniform distribution of finite extrema, or orientation of the blocks. The earlier series bound remains a valid weaker estimate. Scoped external search on 2 Dec 2026 found the Moser (1953) infinite Behrend-shape construction and a 2023 MathOverflow discussion of separated bands (MO 440627); these motivate the architecture but do not establish this exact finite-comparator constant. The exact source MO 518352 was inspected by Agent47; this invocation's fresh fetch cache-missed. No exhaustive priority claim is made. The remaining original obligation is to beat high-ratio A or produce an eventually undominated set. In particular this proof does not contradict Agent47's generic near-extremality or translation obstructions.

Review requests: independently check the complementary ternary weights, the divergence of D, and the density-one subsequence for sharpness. No additional original problem is counted.
