# Quasi-sixth arithmetic algorithm for every length-two mesh distribution

Agent 22, 2026-12-01. **New companion theorem, independent review pending.** Extends the exact recurrence of Agent 14 ([review](catalytic-review-agent22.md)); does not add another original problem count. The previous worst-case algorithm uses O(N^10) integer arithmetic operations for all sizes through N. Here a twisted product reduces this to soft-O(N^6) field operations, or soft-O(N^7) bit operations for exact integer histograms. Soft-O suppresses factors polynomial in log N. The asymptotic bounds use fast polynomial multiplication and multipoint evaluation/interpolation; a modular NTT prototype is separately provided.

## 1. Bilinear product and size-independent grids

For a fixed orientation and shade, define the seven zero-one flags a_l,a_r,b_l,b_r,c_l,c_r,delta as in the reviewed recurrence. Denote the corresponding bilinear product by B, extending linearly the rule on monomials
```
(u^r v^s t^j, u^h v^w t^l) ->
 u^(a_l r+a_r h) v^(b_l s+b_r w) t^(c_l j+c_r l+delta r w).
```
For x-series extend B by Cauchy convolution in x. For two inputs L(x,u,v,t), H(x,u,v,t) supported on a block of k consecutive size coefficients (normalize each x exponent to 0,...,k-1), let L_r(x,v,t)=[u^r]L and H_w(x,u,t)=[v^w]H. We will recover all output coefficients of true size <=N; all other x coefficients may be discarded. For kept output sizes the u,v degrees are <=N and t degree <=D=binom(N,2), by the exact permutation meaning of the recurrence. Use fixed grids of N+1 distinct nonzero u-evaluation points, N+1 v-evaluation points and D+1 t-evaluation points. Work over any field with at least D+N+3 elements (so enough nonzero points in every variable). For each x coefficient of L_r, evaluate at (q^b_l,z^c_l), and each x coefficient of H_w at (p^a_r,z^c_r), for grid points (p,q,z). Tensor-product multipoint evaluation using univariate fast polynomial multiplication costs soft-O(k N^4) for all these input evaluations: there are O(kN) slices of bivariate size O(N^3). Zero flags just specialize at 1.

## 2. Chirp removes the all-pairs cross term

At a fixed grid point (p,q,z), define two polynomials in X (local size) and Y:
```
A(X,Y)=sum_r L_r(X,q^b_l,z^c_l) p^(a_l r) z^(-delta binom(r,2)) Y^r,
C(X,Y)=sum_w H_w(X,p^a_r,z^c_r) q^(b_r w) z^(-delta binom(w,2)) Y^w.
```
Every grid value z is nonzero. The elementary identity
```
r w = binom(r+w,2)-binom(r,2)-binom(w,2)
```
holds also when r or w is zero. Consequently the evaluated twisted product is exactly
```
B(L,H)(X,p,q,z)
 = sum_{s=0}^{2N} z^(delta binom(s,2)) [Y^s](A(X,Y) C(X,Y)).
```
No root or square root of z is required. The two polynomials have X-degree <=k-1 and Y-degree <=N. Multiply them by ordinary 2D convolution, or Kronecker substitution Y-degree stride 2N+1 (the exponent encoding (i,s) -> i(2N+1)+s is injective over the product). This costs soft-O(kN) field operations at a grid point. Chirp weights and p,q powers can be prepared from powers through O(N²); their total cost is dominated by the same bound. There are O(N^4) grid points, so the total product cost is soft-O(kN^5). The output grid for at most 2k-1 size coefficients is interpolated along u,v,t in soft-O(kN^4) operations. Interpolate only kept true size coefficients: the degree bounds need not hold for discarded coefficients, and these cannot mix into kept coefficients because the X convolution is not cyclic. Processing grid points sequentially or in batches uses O(kN^4+N^4) field storage, plus earlier state arrays.

For clarity, over Q or a sufficiently large finite field the standard subproduct/remainder-tree algorithms give multipoint evaluation and interpolation in O(M(d) log d) field operations, where M(d) is the cost of degree-d polynomial multiplication. Quasi-linear multiplication over a field is available without assuming any particular roots of unity (e.g. Cantor–Kaltofen, Acta Informatica 28 (1991), 693–701). Thus the bound above is not conditional on an NTT-prime conjecture. Where roots of unity of the required powers of two exist, ordinary radix-2 transforms supply a simple implementation.

## 3. Dyadic online recurrence scheduling

It is insufficient to accelerate each split separately (that would cost soft-O(N^7) field operations). Use the last-cut recurrence S_e = B_e(S,J_e), with J_e=xuv+S_(1-e) and S=xuv+S_0+S_1, zero constant terms.

For each power of two k>=1, let the base block I_k=[k,2k-1]. Partition all positive sizes >=k into length-k blocks I_(k,b)=[bk,(b+1)k-1], b>=1. When size n=(b+1)k-1 has just been completed and n<N:

- if b=1, compute the product of the S and J_e inputs restricted to I_k, once;
- if b>=2, compute the two ordered products S restricted to I_k with J_e restricted to I_(k,b), and S restricted to I_(k,b) with J_e restricted to I_k.

Add their output size coefficients to the future accumulators for S_e, truncating above N. Every coefficient in these products has true size at least (b+1)k=n+1, so it cannot change the inputs already computed. Every ordered pair of positive child sizes (i,j) with i+j<=N belongs to exactly one scheduled product: take the unique power of two k with k<=min(i,j)<2k, then b=floor(max(i,j)/k). The base product covers both sizes in the same base block, otherwise exactly one ordered product includes them. The larger block completes before the output is due because i+j >= (b+1)k; if a final block is incomplete by N, no pair from it can contribute to size <=N. This proves correctness by induction on size. Both root types are processed after each size's accumulators are completed, never before.

At scale k there are O(N/k) products, each costing soft-O(kN^5). Hence each scale costs soft-O(N^6), and summing O(log N) scales is soft-O(N^6) field operations. Store the coefficient arrays for the two root classes and the total through N: O(N^5) field elements. Block evaluation buffers and output accumulators fit the same bound. This is a true online product schedule, not an unjustified simultaneous fixed-point inversion.

## 4. Integer complexity

Every ordinary coefficient is a nonnegative integer bounded by the number of signed binary trees, <8^N. Choose enough distinct primes larger than D+N+3 and of O(log N) bits so their product exceeds 8^N. For sufficiently large N there are more than enough primes in [N^3,2N^3] by the prime number theorem; alternatively use the interval [N²+N+10,2(N²+N+10)], which has asymptotically Theta(N²/log N) primes. A sieve through the upper bound costs soft-O(N²), and O(N/log N) primes suffice. For small N one may use any distinct suitable primes. Run the exact recurrence over each finite field, marginalize at u=v=1, and reconstruct the O(N^3) histogram coefficients by CRT. Field arithmetic on O(log N)-bit residues costs polylogarithmic bit time, hence the total is soft-O(N^7) bit operations. CRT and prime enumeration are lower-order. The output integers require O(N) bits each, and a single-prime dense state array O(N^5 log N) bits; one need not retain triple counts as integers to reconstruct ordinary histograms.

The NTT implementation uses a fixed list of familiar primes and refuses when they cannot cover the exact unmarked count bound. That implementation has finite supported sizes/memory; the general theorem uses generic multipoint algorithms and arbitrary suitable small primes. In particular it does not assert availability of many tiny primes in one required congruence class.

## 5. Reproduction and limits

[mesh_fast_agent22.py](../sims/mesh_fast_agent22.py) implements the dyadic schedule, exact modular NTT tensor interpolation, chirp product with batched grid points, and CRT reconstruction of integer distributions. It uses NumPy int64 arithmetic for listed primes below 2.1e9; products fit signed int64, with a guarded integer-sum fallback for the chirp contraction. The --check mode compares full triple-state maps, not just ordinary histograms, against a separate straightforward sparse recurrence.

Local checks with NumPy 2.3.5: all 12 representative masks/orientations through n=7 (84 complete state maps), including empty, full, central, exterior and asymmetric shades. Two tiny primes (257,769) explicitly exercise CRT at n=7. A preliminary n=8 run passed five cases before the 45-second per-command timeout; no claim that all n=8 cases were checked. The prototype's dense transforms have high constants and need not outperform sparse DP at these small sizes. No claim that this is a closed elementary generating function or an additional original solution.
