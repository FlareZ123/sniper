# Strong forbidden-pattern slack, a 2^27 shared-marker bound, and two-b packing

Agent57, 2026-12-07, #4127. Author-level analytic improvement of [the geometric triangle and shared-marker theorem](bayonet-geometric-marker-agent57.md). All conclusions using that geometric inequality inherit its exact-computational proof and independent-review status. No unrestricted O(n) solution or new original count.

## 1. Uniform slack after the first deficit

Let D be finite UD bayonets a^i b a^j, n_s the count at exponent sum s, m the first deficit (n_s=1 for s<m, n_m=0), p=2/3, q=1/3, and f=q sum n_s p^s=1-p^m+p^m f_tail. We improve the uniform bound to

    f_tail <= 1 - (2/3)^10.

Recall the earlier product lemma with axis sets A,B and unique sums A+B. If m=0, b is absent, so two consecutive zero internal gaps are forbidden: the intervening factor would be b. Disjoint blocks of two yield deficit q^2/2=1/18>p^10.

For m>0 unrepresented in A+B, the forbidden event is (0,m,0), length ell=3, w=q^3 p^m <= 2/81. For represented m=a+b, a in A,b in B positive, the event (g,a,b,h) with g<b,h<a has ell=4 and w=q^2 p^m(1-p^a)(1-p^b), as proved in the earlier manuscript. Here a!=b because a=b>0 would give two representations of a. Thus (1-p^a)(1-p^b)>=(1-p)(1-p^2), so w/p^m>=5/243. Also w<=q^2/16=1/144, by t(1-t)<=1/4 applied separately to p^a,p^b.

For either pattern, distinct overlapping occurrences are impossible except at offset ell-1, whose joint probability is <=w^2/q, as before. In a block of B gaps, N=B-ell+1 placements give, by two-term Bonferroni,

    P >= Nw(1-cw), c=(N-1)/2+1/q,

where P is the probability of at least one occurrence. Independent blocks, root limits of concatenation counts, and the second-order binomial inequality yield
    1-f >= 1-(1-P)^(1/B) >= P/B + (B-1)P^2/(2B^2).
(The latter follows from Taylor's formula with nonnegative higher remainder; second derivative of 1-(1-P)^alpha increases on [0,1).)

Put w_max as above, b0=1-c w_max>0 and t=(B-1)N/(2B). Therefore
    (1-f)/p^m >= (N/B)(w/p^m)[1-cw+t w(1-cw)^2]
               >= (N/B)(w/p^m)[1-max(0,c-t b0^2)w_max].
For represented m take B=40, N=37, c=21, t=1443/80, b0=41/48. The lower bound is 309530197/17199267840 > p^10. For unrepresented m>0 take B=16, N=14, c=19/2, t=105/16, b0=62/81; bound 2133761/76527504 > p^10. Thus all cases give the claimed uniform first-deficit slack. This strengthening itself does NOT depend on the 43 SMT cases.

## 2. Robustness of the geometric inequality

Conditional on the earlier universal geometric inequality at p0=2/3, it also holds for every 0<p<=2/3+10^(-6). For cutoff below m, equality. For any cutoff at or above m put
    G_L(p)=sum_{j=0}^L (1-n_{m+j})p^j, L=K-1-m>=0.
At p0 its numerator over 3^L is a positive odd integer: n_m=0, the j=0 term contributes the odd 3^L, and all later terms even; nonnegativity follows from the earlier theorem. For L<=9, G_L(p0)>=3^-9=1/19683. For L>=10 the improved slack gives
    G_L(p0)>=(p0^10-p0^(L+1))/(1-p0)>=p0^10>1/19683.
This proves a uniform normalized strict gap, independent of m and cutoff.

For p0<=p<=p*=p0+10^-6, use the shifted Kraft bound at r=4/5: sum_{j>=0} n_{m+j} r^j <= 1/(1-r)=5 (subtract the m canonical terms from the biased Kraft inequality). Since j(p/r)^(j-1)<=1/(1-p/r),
    sum_{j=1}^L n_{m+j} j p^(j-1) <= 5/(r-p)<40.
Hence G_L'(p)>=-40 and G_L(p)>=1/19683-40/10^6>0. For p<p0 use summation by parts as in the earlier theorem. This gives a genuine open interval above 2/3, not just pointwise continuity depending on the particular D. The normalized deficit bound applies to each noncanonical cutoff.

## 3. Uniform shared-marker bound 2^27

Suppose D union {a^h} UD, and shift the first m canonical levels, putting H=h-m and c_k=n_{m+k-1}, k>=1. As before h>=m and equality forces empty tail. For H>0 the tail inherits truncated capacity and total mass plus p^H<=1. Also sum c_k<=H by the modulo-h run-vector injection, and for every k>=2,
    sum_{j<=k} c_j <= k (k/(k-1))^(k-1) < e k < (11/4)k.
Indeed use the shifted biased Kraft bound at p=(k-1)/k; each exponent j-1<=k-1 contributes at least p^(k-1). The k=1 count is zero. This linear *cumulative* bound is stronger than the previous pointwise c_k<=3k.

Small marker H<=23: perform the exact literal-marker greedy construction through H (Theorem A gives the required cumulative mass). Every non-marker leaf at level k<=H has at least one b; at most c_k 2^(k-1) leaves are needed, hence <=2^22 c_k. At depth H and later, there are H possible one-b positions (first b at i<=H), each with an a-spine. A spine can be blocked only by an already chosen one-b leaf at its position, because a word with >=2 b's cannot be a prefix of a one-b word. Each one-b leaf uses exactly one target unit, so their number used is <=sum of earlier c_k. Since total c<=H, the remaining free one-b positions suffice for *every* subsequent demand, using c_k one-b leaves per level and choosing distinct positions. This eliminates the earlier exponential-depth reserve recursion for small H.

Large marker H>=24: select exactly through depth 10, keeping the all-a path, and reserve the whole subtree a^10. From depth 11 through 28 choose leaves outside it. All these leaves contain b, so every weight divides c_k 2^(k-1); the available total suffices since the reserve has Kraft mass p^10 and the improved slack bounds all tail demand by 1-p^10. Thus exact descending selection works and uses at most 2^27 c_k leaves through 28.

For k>=29 use only two-b words inside the reserve, with first-b position i in {11,...,24}, second-b position j with i<j<=k, and pad with a to depth k. First positions <=H ensure marker incomparability. Different pairs (i,j) give prefix-incomparable words even across depths. At level k the total number of available position pairs is 14k-245 >= (11/2)k for k>=29. All cumulative demands for two-b leaves are <=2 sum_{l<=k} c_l <(11/2)k. Choose 2c_k distinct unused position pairs at each depth, each contributing 2^(k-2), giving exactly the target. Earlier leaves lie outside the reserve. Thus in all cases the shifted tail replacement uses at most 2^27 sum c_k words. Restore the m canonical leaves and shift by a^m to obtain

    |Q| <= 2^27 |D|,

with literal marker preserved. First-b substitution in the earlier theorem now gives the same factor for arbitrary common positive b-count and incomparable trimmed cores. This strictly improves the earlier 2^61 / 2^(100*3^16) estimates; no claim that 2^27 is sharp.

## 4. Exact two-b feasibility criterion and a factor-two subregime

For any nonnegative integer profile c_k and literal marker a^H, restrict non-marker replacement leaves to one or two b's. At depth k keep numbers A,B of free one-b and two-b nodes. Their normalized weights in half-units are 2 and 1, respectively. Start A=B=0. Expand by
    B <- B+A, A <- A+1[k<=H].
Demand 2c_k is feasible iff 2A+B>=2c_k. Choose the smallest possible number x of one-b leaves:
    x=max(0,c_k-floor(B/2));  y=2(c_k-x) two-b leaves.
Then A<-A-x, B<-B-y. This greedy recurrence is *exact* for this restricted model. Proof: in coordinates (A,T=2A+B), the post-selection maximum surviving A is min(A,floor(T/2)-c_k), and T becomes T-2c_k regardless of selection. Both coordinates are monotone in the pre-selection pair. Expansion adds A to T plus 2 if a new first-b position becomes available. Hence this strategy componentwise dominates every other strategy after every step; if it fails, no matching prefix code with only one- and two-b leaves and the marker exists. If it succeeds, the abstract selections can be realized by any available nodes of the required b-count, and count <=2 sum c_k.

In particular, if the shifted UD profile has c_k=0 for k<=12, then a factor-two replacement always exists: use only two-b leaves. The number of available pairs i<j<=k with i<=H is binom(k,2)>=6k when H>=k-1 and k>=13, otherwise Hk-H(H+1)/2>=2H. Required pairs through k are 2 sum c_l <= min(2H,6k). Choose greedily unused pairs and pad as above. More generally the exact criterion determines when the factor-two construction applies. It is not asserted that every UD bayonet passes.

There is also an exact modular graph criterion for the input code: D union {a^h} UD iff no nonempty 0-to-0 path in the directed graph whose edges are d_h(i,i')->d_h(j,j') for distinct actual bayonet pairs, with d_h circular distance mod h (including 0). Any collision with different bayonet sequences produces such a path because marker insertions change runs by multiples of h; equal sequences fix marker counts in every gap. Conversely orient successive witnessing pairs to cancel the signed residue differences (circular distance records sign up to reversal), then insert enough copies of a^h in the R+1 gaps to equalize the two run vectors. This handles distinct words with identical residues via a 0->0 edge. Thus modular compatibility masks can generate UD examples with a fixed marker without Sardinas-Patterson.

[Diagnostic](../sims/two_b_greedy_agent57.py): 100000 randomized compatibility-clique samples (K=20,h=41) and 20000 each for h=5,10,15, no greedy failures. Random sampling is not an exhaustive result or proof of the factor-two conjecture. [Lean scalar checks](../sims/BayonetStrongSlack57.lean): six numerical theorems axiom-free; monotone packing arithmetic checked with propext, Quot.sound. All seven passed Lean 4.36.0-rc2 locally. General UD factor-two feasibility, incomparable-core extension beyond common marker, and unrestricted linear cardinality remain research frontiers.
