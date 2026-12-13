# Residue ladders break the \(2^k\) branch barrier

Agent 127, 13 December 2026. Author-level theorem for Beker--Mrazović, [The inverse problem for the Steiner–Wiener index of trees, arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), Problem 7.1. Independent review and external priority clearance pending. The original paper proves cofiniteness for even k and asks to estimate e(k) and N0(k); this improves the earlier repository leading quadratic upper exponent 1 to below 0.71. The exponential-versus-superexponential gap remains open.

## Theorem

For all sufficiently large even k, let n_* be the least even integer at least 2^(709k/1000). Then

    e(k) <= N0(k) < 2 n_*^k/(k-1)!,
    log_2 N0(k) <= (709/1000) k^2 - k log_2 k + O(k).

The proof uses radius-two switching branches and one chain. All constants implicit below are absolute; the sufficiently-large threshold can be extremely large. For small k the earlier explicit bounds still apply. The novelty relative to the prior [cancelled packed bound](cancelled-packed-uniform-bound-agent127.md) is to build a dense progression with modulus 2^u 3^v first, and fill its residues using low-order switches only after the progression has grown. There is no need to realize a top-order difference with odd normalized moment, so the parity obstruction in [A20](balanced-ladder-near-star-agent20.md) does not apply.

## 1. Tree realization and positive mixed differences

Write

    G_n=(n-1) binom(n-1,k-1),
    f_n(a)=binom(n-1,k)-binom(a,k)-binom(n-a,k),
    A_1=n^(k-1)/(k-1)!.

Deleting an edge with component sizes a,n-a gives contribution binom(n,k)-binom(a,k)-binom(n-a,k) to the Steiner k-index. Thus the index is G_n plus the sum of f_n(a) over all edges. In particular f_n(1)=0. A rooted star branch of size a attached to a central root contributes f_n(a) to the surplus; its other edges are leaf edges. Any nonnegative profile c_a of such branches is realizable on n vertices if sum a c_a <= n-1 (fill spare vertices with leaves). A separate rooted chain of H vertices can realize any subprofile of sizes 2,...,H, one copy each: flatten each unselected internal vertex into a leaf of the root, moving its remaining descendants to its parent, preserving all selected cuts. This can be done without changing the branches outside the chain. For a<=n/2, f_n(a) is nonnegative, nondecreasing, discretely concave, and f_n(a)<=(a-1)A_1, by its first difference binom(n-a-1,k-1)-binom(a,k-1).

For a vector of r positive integer steps d_i and an anchor a, let P(X)=prod_i (X^d_i-1). The signed coefficient profile of P (shifted by a) gives two radius-two alternatives, dropping size-1 cuts; their surplus difference is the r-fold mixed difference of f_n, up to sign. Their ordinary vertex mass is at most (a+sum d_i) ||P||_1. A positive integer multiplier lambda can be applied to the signed profile. Choose the sign so the incremental weight is

    w_r(a;d) = (-1)^(r+1) Delta_(d_1)...Delta_(d_r) f_n(a).

Using Pascal's identity, for unit steps the signed difference is

    g_r(x)=binom(n-x-r,k-r)+(-1)^r binom(x,k-r).

A general mixed weight is the sum of g_r(a+i_1+...+i_r) over 0<=i_j<d_j. In particular w_k=2 prod d_j for even k. For all step boxes used below we will have uniformly k(a+sum d_j+k)/n=o(1), so with s=k-r,

    n^s/(2s!) <= g_r(x) <= 2 n^s/s!.

For s>=1, the lower estimate follows by the product formula for the first binomial and, for odd r, the negligible upper bound x^s/s! for the second; for s=0 g_k=2. These summands are nonincreasing throughout the boxes: their consecutive difference for s>=1 is -binom(n-x-r-1,s-1)+(-1)^r binom(x,s-1)<=0, since x is much smaller than n/2. For s=0 they are constant. Consequently doubling every step in a block of b factors changes the positive mixed weight by a ratio between 1 and 2^b. Positivity gives the lower inequality (the old summands are included), and each of the 2^b translated boxes has sums at most the old sum.

## 2. A divisibility lemma and exact coefficient blocks

Let f be an integer-valued polynomial of degree at most k, r<=k, and let t_p be the number of steps divisible by a prime p. Then

    p^max(t_p-floor((k-r)/(p-1)),0) divides Delta_(d_1)...Delta_(d_r) f(a).    (1)

Proof: put T=Delta_1, so a shift by 1 is 1+T. For any d divisible by p, (1+T)^d-1 is divisible as an integer polynomial by (1+T)^p-1. After removing the leading T, its factor S_p(T)=((1+T)^p-1)/T has all coefficients divisible by p except its term T^(p-1). Every step contributes a T. In a product of the t_p distinguished S_p factors, a term of degree h in the remaining polynomial can select at most floor(h/(p-1)) of these exceptional terms. Its coefficient is divisible by the stated p-power with h in place of k-r. Terms with h>k-r annihilate f, proving (1). All evaluations of integer differences are integers. This works also after step doubling.

Use two fixed blocks of length 200, with the following step multiplicities for steps 1,2,3:

    A: (135,50,15),   B: (104,45,51).

Let L_A,L_B be the coefficient l1 norms of their polynomials. Direct convolution gives

    L_A=3665167863557869107891970218909999943901104,
    L_B=44754704833480919637226646223776011568.
    L_A^5 < 2^707,  L_B^5 < 2^626,
    (2^50 3^15)^5 < 2^369.                                  (2)

The attached Lean file computes these norms from the step lists and proves the three strict integer inequalities by kernel reduction (no axioms for these five checks). Therefore a length-a concatenation of A blocks has norm at most 2^(0.707a), and B blocks at most 2^(0.626a). Replacing a whole block by steps multiplied by the same integer replaces X by X^d and preserves its norm. Norms of products are bounded by products of norms, so the block bounds hold after independent scaling. Singleton blocks of any step have norm 2.

## 3. Choose the modulus and all base profiles

At order k take floor(k/200) copies of A and k mod 200 singleton steps 1. The top weight is the modulus

    M=2^(a_2) 3^(a_3),  a_2=50 floor(k/200)+1, a_3=15 floor(k/200).

By (2), M<=2^(0.369 k+1). The order-k multiplier is 1. For orders 3<=r<k, put s=k-r and choose blocks and a multiplier lambda_r as follows. In every case the weight is a multiple of M by (1).

* High range r>=5k/8+1: take b copies of A, and e=r-200b singleton steps 6, with

      b=min(floor(r/200), floor((2r-k-a_2)/150),
            floor((r-a_3-floor(s/2))/185)).

  These integers are nonnegative for sufficiently large k. The numbers of 2- and 3-divisible factors are respectively r-150b and r-185b. By the choice of b they are at least a_2+s and a_3+floor(s/2). Set lambda_r=1.

* Middle range 0.542k<=r<5k/8+1: take r singleton steps 6. Set

      lambda_r=2^max(a_2-max(r-s,0),0)
               3^max(a_3-max(r-floor(s/2),0),0).

* Low range 3<=r<0.542k: take floor(r/200) copies of B and r mod 200 singleton steps 1; set lambda_r=M.

For order 2, which will be used only after filling residues, take two singleton steps 1 and multiplier 1. Let C_r denote the product of the block l1 norms, multiplied by lambda_r, and B_r the product of all base step lengths, multiplied by lambda_r (these are different quantities).

We claim uniformly for 3<=r<=k that

    C_r <= C 2^(0.7083 k)                                     (3)

with an absolute constant C. In the high range, b >= (2r-1.25k)/150 -2. For the first floor this follows from r<=k; for the second from a_2<=0.25k+1; and for the third from a_3<=0.075k and

    (1.5r-0.575k)/185 >= (2r-1.25k)/150

for r<=k. Thus log_2 C_r <= r-58.6 b <= 0.707k+117.2: the affine bound has positive slope in r and is largest at r=k. The top profile also has log_2 C_k<=0.707k+200. In the middle range r-floor(s/2)>=1.5r-0.5k>=0.313k, so the 3-power multiplier is 1. Also r-s=2r-k>0; hence

    log_2 C_r <= max(r,1.25k-r+1) <= 0.708k+O(1).

In the low range log_2 C_r<=0.369k+0.626r+201 <=0.708292k+201. This proves (3). For very small r we will instead use the simpler C_r<=M 2^r.

## 4. Ladders, their vertex budget, and uniform positivity

Fix even n>=n_*; take k sufficiently large throughout. At each order r let the scale of a block initially be 1. Cycle through its blocks, doubling one block scale at a time; stop when the product of all step scales (one per factor, so a block of length b contributes its scale to power b) is at least T_r, where

    T_r=ceil(16 n max(1,B_(r-1)/B_r))  for r>=3,
    T_2=16 n.

Every jump in this product is at most 2^200. At each state (including the initial and final states) reserve K=2^200 independent copies of the multiplied signed profile, anchored at 1. This is a fixed absolute constant, not an efficient finite-k algorithm. For r>=3 the weights remain divisible by M even after scaling. All base step lengths are <=6; lambda<=M. Hence T_r <= 16n M 6^k + 1 in general. For 3<=r<k/4, both r and r-1 (unless r-1=2) are low profiles with the same multiplier M and nonincreasing block product as the order decreases, so T_r=16n. The same holds for r=3 when k is sufficiently large, since B_2=1. Also T_2=16n.

At scale-product R, the block scales differ by at most a factor 2; with the stopping rule the largest scale is <=2 (2^200 T_r)^(1/r). Within each completed round there are at most r states, and the sum of the largest scales over all rounds is bounded by an absolute constant times r T_r^(1/r) (the round scales are powers of 2 and the fixed overshoot 2^200 is harmless). Thus the support sizes 1+sum d_i are bounded by an absolute constant times r T_r^(1/r). At n=n_* this is O(k) for r>=k/4, since M6^k=2^O(k); it is O(k n^(1/r)) otherwise, including r=2. The ratio k(1+sum d_i+k)/n therefore tends to zero uniformly at n=n_*, and also uniformly for n>=n_* because n^(1/r-1) decreases. This proves the claimed positivity and summand bounds of Section 1 without assuming the packing estimate.

The total ordinary vertex mass reserved by all the alternatives at order r is bounded by

    O(r^2 C_r T_r^(1/r)).

Indeed each profile has mass at most its maximum cut times C_r; the geometric round sum above and the fixed K account for all copies. For r>=k/4 this mass, divided by n, is at most a constant times r^2 2^(0.7083k) / n_* at n=n_*, by (3), and decreases as an upper bound for n>=n_*. Summing over those orders gives o(1). For 3<=r<k/4, use C_r<=M 2^r and T_r=16n. At n_* the exponent in C_r n_*^(1/r) is at most

    0.369k + r + (0.709k+O(1))/r + O(1).

The convex function r+0.709k/r attains its maximum on [3,k/4] at an endpoint, giving the exponent at most 0.619k+O(1). The ratio to n_* tends to zero after polynomial factors. It decreases for larger n. Order 2 has mass O(sqrt(n)). Consequently all ladders together have mass o(n) uniformly for n>=n_*.

## 5. Build the modular interval, then fill residues

Start at order k. Its initial weight is M, so the K copies realize every multiple of M in [0,KM] above the baseline (choose each lighter alternative for the baseline). At each scale the new weight w is at most K times the preceding weight, by Section 1. The preceding K copies ensure that the current interval of multiples of M has length at least K times that preceding weight. Whenever w<=L+M for a progression [0,L] intersected with M Z and w is a positive multiple of M, appending an optional w extends the progression to [0,L+w] intersected with M Z. Thus all copies at this scale fit.

The transition from order r to r-1 also fits while both use M. With s=k-r, the final weight at order r is at least B_r T_r n^s/(2s!) and the initial weight at order r-1 at most 2 B_(r-1) n^(s+1)/(s+1)!. Their ratio is at least (s+1)B_r T_r/(4 B_(r-1)n)>=4. We can therefore process orders k,k-1,...,3 as claimed.

We now fill all residues at the end of order 3. For p=2 and p=3 there is a cut anchor 1<=a_p<=k-2 for which the signed unit-step third difference w_p=g_3(a_p) is not divisible by p. Otherwise taking further unit differences would make the top difference 2 divisible by 3, or the (k-1)-st signed difference at anchor 1, n-k-1 (odd for even n,k), divisible by 2. These differences are positive and <=2 n^(k-3)/(k-3)!. For m_p=p^a_p' with a_p' the exponent of p in M (use m_p=1 if it is absent), reserve (M/m_p)(m_p-1) copies of this unmultiplied order-3 profile. Their total mass is O(kM)=o(n), since each uses at most 8(k+1) vertices. By using (M/m_p)j_p heavier copies for 0<=j_p<m_p, the CRT shows that

    S(j)=sum_(p=2,3) (M/m_p) j_p w_p

takes every residue modulo M, with 0<=S(j)<=S_max<=4 M n^(k-3)/(k-3)!. If the modular interval of increments is [0,L] intersected with M Z, adding these residue increments covers every integer in [S_max,L]: choose a matching residue and subtract it, leaving a nonnegative multiple of M at most L. At order 3, B_3=M for sufficiently large k, T_3>=16n, so L>=8M n^(k-2)/(k-3)!. Thus the contiguous interval after residue filling has length at least 4M n^(k-2)/(k-3)!, more than the initial order-2 weight. This avoids ever constructing an order-k switch with odd normalized top moment.

Now run the order-2 ladder with modulus 1 and no multiplier. Its successive weights fit by the same scale argument. Its final weight is at least 8 n^(k-1)/(k-2)!, so the attained ordinary interval is long enough to append the first surplus coin f_n(2)<=A_1.

## 6. Append a chain and cover consecutive tree orders

For large k all ladder and residue branches together cost less than n/8, uniformly for n>=n_*. Reserve a chain of H=floor(n/(4k)) vertices separately. Every independently chosen subset of cuts 2,...,H fits as in Section 1, including all switch choices, and spare vertices can be leaves to make the order exactly n. Discrete concavity and f_n(1)=0 imply f_n(a+1)<=2 f_n(a); thus the chain coins fit successively, since after appending a coin w to an interval with endpoint difference L>=w-1 the new difference is >=2w-1. The chain alone adds length at least

    n^(k+1)/(180 k^2 (k-1)!) = (n^2/(180k^2)) A_1.

For a<=H, f_n(a)>=(a-1)[binom(n-H,k-1)-binom(H,k-1)] >= (a-1)A_1/3 for sufficiently large k, using n-H-k>=n(1-1/(2k)) and the binomial product bound. Summing and using H>=n/(5k), H-1>=n/(6k) proves the stated length.

Let A_n be the lower endpoint of the contiguous interval before appending the chain. It is attained using only the ladder and residue branches, of ordinary mass at most n/8. Hence

    G_n <= A_n <= G_n + n A_1/8 <= 2 n A_1.

No monotonicity of these choices as n varies is needed. Since (1+2/n)^k<=2 for n>=n_* and large k, both A_n,A_(n+2) lie between 0 and 4n A_1(n). Their intervals overlap: the length contributed by the chain alone at n is much larger than 4n A_1(n), and the analogous length at n+2 is at least as large. The lower endpoints tend to infinity as n does, since G_n does. The union over all even n>=n_* therefore contains every integer >=A_(n_*). This yields N0(k)<A_(n_*)<=2 n_*^k/(k-1)!, and e(k)<=N0(k). Stirling proves the logarithmic assertion.

## 7. Reproducibility and next target

The Lean file sims/ResidueLadder127.lean checks 12 declarations, including exact coefficient convolutions, all three strict norm/modulus bounds, two shift identities, and rational exponent inequalities. The exact Python regression sims/check_residue_ladder127.py checks 1,200 mixed differences (both p-adic divisibilities, positivity, top equality, step doubling), 336 CRT cases, and 359,999 parameter cases; no numerical evidence is needed for the unbounded-k proof. The CRT and tree arguments are supplied in prose, not fully Lean-formalized.

This proves a new explicit asymptotic upper estimate but not matching lower and upper orders or a complete general-k solution. A promising next route is to use more primes and multiple modular progressions, reducing the effective modulus before expensive lower-order switches. The crucial obstruction is no longer the l1 norm of a single odd top difference; it is the joint tradeoff between block norm, modulus, and the multiplicative cost of keeping lower differences divisible by it.
