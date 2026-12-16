# Unscaled integer FKM shift words for arbitrarily many balanced row packets

Agent 86, 13 December 2026. **Author-level proof, independent reviews pending.** Companion to the repaired shift-bound question in #4441, not a second resolution of the original conjecture.

## Theorem

Let a connected skew diagram have r >= 2 nonempty rows of positive lengths p_i in top-to-bottom order and adjacent overlap lengths x_i. Partition its rows into consecutive packets of either one row or two equal-length rows. Let m_j be the common row length of packet j. Suppose

* every m_j >= 100r;
* m_(j+1) >= (10000r+1)(1 + sum of all row lengths in earlier packets);
* 1 <= x_i <= min(p_i,p_(i+1))/2.

Put N = sum p_i, w = N - sum x_i, and A = w-1. Then N! Omega(t) is a nonnegative **integer** sum of degree-N products of linear factors t+h, 0 <= h <= A. No extra scalar normalization is necessary. The theorem permits arbitrarily many balanced pairs with overlap half their length, and arbitrary growth in the number of rows.

The point is not merely another sparse global-load bound. In the finest cut partition the weight of each balanced pair with half overlap approaches 4/9, so the global load from arbitrarily many pairs is unbounded. The method below treats the balanced edges locally as disjoint atoms, and controls their interactions by a one-dimensional interval cancellation criterion.

## 1. Hessenberg cut expansion

Since x_(i-1)+x_i <= p_i, the Kreweras determinant is upper Hessenberg. The first nontrivial permutation cycle must traverse a contiguous interval: its first row jumps to its last column and intervening rows must use their immediate subdiagonal. Induction on the remaining rows proves that permutation terms correspond to cut sets C contained in {1,...,r-1}.

Use a block B of k_B consecutive rows, union width w_B, and H_b(X) = product_(h=1)^(b-1)(X+h). Define

    U_C(X) = product_B H_(w_B)(X) product_(i not in C) H_(x_i)(X),
    M_C = N!/[product_B (w_B+k_B-1)! product_(i not in C)(x_i-1)!],
    h_C = product_B (k_B-1)!.

The denominator factorial arguments sum to N; thus M_C is a multinomial integer. Every U_C has degree N-r and shifts in [1,A]. Direct multiplication of the contiguous-cycle determinant terms gives

    Q(X,Y) = sum_C M_C U_C(X) Y^|C|
                     product_B product_(j=1)^(k_B-1)(j-Y),
    N! Omega(t) = t Q(t,t).

For completeness the top-right entry in a block has rising factors t-(k_B-1),...,t+w_B-1; each of its k_B-1 subdiagonal entries has factors 1+t,...,x_i-1+t. Its sign is (-1)^(k_B-1). This gives exactly the displayed expression. Row endpoints can be chosen with bottom start zero and successively mu_i=lambda_(i+1)-x_i, lambda_i=mu_i+p_i. This is the same Kreweras convention as the existing Hessenberg manuscript.

Use Y=Z/(1-Z) and multiply by (1-Z)^(r-1). The coefficient of Z^|D|, keeping the individual chosen cuts D labelled, yields the basis expression

    Q(X,Y) = sum_D F_D(X) Y^|D|(Y+1)^(r-1-|D|),
    F_D = sum_(C subset D) (-1)^s d(C,D) M_C U_C,
    s = |D-C|,
    d(C,D) = h_C product_(cut in D-C) (j+1)/j,

where j is the position of the omitted cut within its C-block (1 <= j <= k_B-1). Indeed every factor j-Y becomes j-(j+1)Z after multiplying by 1-Z. The d are positive integers and d/h_C <= 2^s. We prove each F_D separately in the nonnegative integer shift monoid. The labels D are only bookkeeping; no independence of these basis monomials is asserted.

## 2. Integer affine transport

We recall the exact transport in [the earlier Hessenberg proof](hessenberg-local-load-agent86.md). Splitting a coarse block into widths a >= b, overlap x, and row counts k,l replaces H_(a+b-x) H_x by H_a H_b. Cancel common factors and pair low shifts x,...,b-1 with high shifts a,...,a+b-x-1. Starting with K integer copies of the coarse word, at each pair (L,H) put n' = ceil(n H/L). The difference

    n'(t+L)-n(t+H) = (n'-n)t + (n'L-nH)

is a nonnegative integer sum of linear words with shifts in [0,A]: its slope is integral between 0 and A(n'-n), and divide by the count to obtain integer shifts. If the count is zero the slope is zero. Telescoping and multiplying by common positive factors gives an integer word certificate n U_fine - K U_coarse. All words have unchanged degree.

Let mu_C be the product of the shifts of U_C. For one split the cost satisfies

    n <= (K+E) mu_C/mu_fine,
    E=0 if x=1; otherwise E <= x/(a-x-1) when a>x+1.

In fact iteration gives an additive rounding sum at most sum_(i>=1) (x)_i/(a)_i, and the difference of consecutive terms (x)_i/(a-1)_i is (a-x-1)/(a-1) times (x)_i/(a)_i. For x=1 every partial multiplier (a)_i/i! is integral, so no ceilings cost anything. Under the theorem's hypotheses x <= min(a,b)/2 and a,b >= 100r; hence E <= 4/3. In a path of s splits, the cost is at most (K+sum E) mu_C/mu_D.

The normalized weights for merging adjacent groups g=(a,k), h=(b,l), with c=a+b-x, are

    e(g,h) = (k+l-1)!/[(k-1)!(l-1)!] * (a)_k (b)_l/(c)_(k+l).

Here (u)_k is rising factorial. This follows by cancellation:
M_C mu_C = N! product_B 1/(w_B)_(k_B). In particular the ratio h_C M_C mu_C/(h_D M_D mu_D) equals the product of e along any merge path from D to C.

The argument applies without change to any contiguous row interval J, using its local cell count N_J and local factorial normalization. For an actual debt K=d(C,D)M_C, if any removed overlap x>=2, the positive factorial argument x-1 in the multinomial denominator has positive complement, whence M_C >= N_J. If all removed overlaps equal 1 there is no rounding. In either case

    n/(h_D M_D) <= R product_of_merges(2 e),   R=101/100,

because s <= number of local rows minus 1, N_J >= 100r times that number, and sum E <= 4s/3. The factor 2 per merge comes from d/h_C <= 2^s. This is a cost for the actual integer coefficient, not a rational approximation.

## 3. Good and exceptional edges

Write L=10000r+1. Fix D and its consecutive groups. Call a D boundary exceptional if it lies within a designated two-row packet and its right D group consists of the singleton second row of that packet. Exceptional edges form a matching: the right singleton of one cannot be the first row of another pair. All other D boundaries are good.

Consider any stage of a coarsening starting from D, when a boundary is removed. At a good boundary the right group includes a strictly later packet than the latest packet in the left group. If the boundary is within a pair, this holds because the original right group contains the next packet. Thus its width b >= L a, where a is the width of the left group; the largest later row is at least L times the sum of all earlier row lengths. Width is at least each row length. The same bound holds at an exceptional boundary if the right group has meanwhile grown to include a later packet.

For a merge with b>=L a let u=a-1, v=b-1. At overlap 1,
 
    e_1 = (k+l-1)!/[(k-1)!(l-1)!]
          * binom(u+v,u)/binom(u+v+k+l,u+k).

Vandermonde with the term binom(u+v,u+1) binom(k+l,k-1) gives

    e_1 <= [l(l+1)/(k+l)] (u+1)/v <= (r-1)/(L-1).

The replacement of overlap 1 by the actual x multiplies e_1 by at most (1+1/L)^r <= 1/(1-r/L) <= 51/50: c>=b, x-1<=a. The geometric-series bound follows by binomial expansion and binom(r,j)<=r^j. Hence

    e_good <= g = 51/500000.

If the right group at an exceptional merge is still the second singleton of its pair, its length is b and the left group includes the first equal row and possibly earlier packets, so b<=a<=(1+1/L)b. We have l=1, c>=3b/2, a+k-1 <= (51/50)b since b>=100r. Thus

    e <= (2/3) k (17/25)^k <= B=2/3.

The maximum of k(17/25)^k occurs at k=3 (check k=1,2,3 and the ratio thereafter). This bound B also includes the imbalanced case.

For a **local singleton atom** consisting of an exceptional pair of D groups, its only removed boundary is at position k in the joined (k+1)-row group. Therefore d/h_C=(k+1)/k, not 2. Its negative coarse term can be transported from the local donor H=h_D M_D at relative cost at most

    [(2/3)(k+1)(17/25)^k] * (301/300)
      <= (578/625)(301/300) = 86989/93750 < 13/14.

The first bracket is maximal at k=2, by ratios. The rounding factor is 1 if x=1, or <= 1+4/(3N_J) <= 301/300 since N_J>=2b>=400. Consequently the atom retains an integer fine-word coefficient at least eta H, eta=1/14, and a positive integer word remainder.

## 4. Local interval cancellation (the new ingredient)

Contract the exceptional matching into atoms (one D group or two adjacent D groups). Enumerate these atoms from left to right. For any nonempty consecutive atom interval J, form its **local** signed cut polynomial r_J by dividing the local cut sum by N_J!, removing all inter-atom good boundaries of J and allowing any subset of its intra-atom exceptional boundaries to remain. All boundaries outside J are kept. Then

    F_D/N! = sum_(compositions of the atom path into intervals J) product_J r_J.

To verify this identity, each C subset D uniquely specifies the connected components of the path of atoms obtained by removing precisely its good boundaries absent from C. The remaining exceptional choices are exactly those summed in each component. The word factors, d multipliers and factorial denominators factor over kept cuts. Conversely this enumerates each C once.

For a singleton atom A, write

    r_A = (a_A U_A + P_A)/N_A!,    a_A >= eta H_A,

where H_A=h_Dlocal M_Dlocal, U_A is its fine word and P_A a nonnegative integer shift-word sum. For an unpaired atom take a_A=H_A, P_A=0; for a paired atom use section 3.

For an interval J of ell>=2 atoms let H_J and U_J be its full fine donor and word. Transport each negative local cut term as in section 2, rewriting -K U_C as (n U_J-K U_C)-n U_J. Leave all positive terms untouched. We obtain

    r_J = (P_J - b_J U_J)/N_J!,    b_J >= 0 integer,
    b_J/H_J <= R (2g)^(ell-1) (1+2B)^ell.

Indeed every coarsening removes ell-1 good boundaries and a subset of at most ell exceptional ones. The path bound applies to each of the actual integer debts, and summing over *all* exceptional choices only enlarges the bound on negative ones. P_J is a positive integer word sum. Since H_J/N_J! = product_(A in J) H_A/N_A!, define the normalized debt

    beta_J = (b_J/N_J!)/product_(A in J)(a_A/N_A!).
    beta_J <= C0 q^(ell-1),
    T=(1+2B)/eta=98/3, C0=RT=4949/150, q=2gT=833/125000.

Expand the interval-composition identity by choosing which intervals contribute positive P_J. Fix any collection of pairwise disjoint chosen positive intervals, allowing adjacency. Between them there are gap intervals I. On each gap the only available terms are the baseline singleton a_A U_A/N_A! and the negative multi-atom term -b_J U_J/N_J!. All compositions of I share the same fine word U_I. After division by the product of its positive singleton coefficients, the scalar z_I is given on prefixes by

    z_0=1, z_1=1,
    z_j=z_(j-1)-sum_(ell=2)^j beta_(last ell atoms) z_(j-ell).

Inductively z_j >= z_(j-1)/2 > 0. If it holds on shorter prefixes, the negative part divided by z_(j-1) is at most

    sum_(ell>=2) C0 (2q)^(ell-1)
      = C0*2q/(1-2q) = 4122517/9250050 < 1/2.

This works for every gap interval, not just for the full path. The unnormalized scalar gap sum Z_I has N_I! Z_I a nonnegative **integer**, because each summand multiplied by N_I! is a multinomial times a product of integer coefficients. Accordingly the expansion over disjoint positive intervals gives an unscaled nonnegative integer shift-word sum after multiplication by N!, using multinomial coefficients to concatenate positive blocks and intervening gap words. This proves F_D has the desired representation, including its degree N-r. Multiplying by Y^|D|(Y+1)^(r-1-|D|) and setting X=Y=t, then multiplying by t, completes the proof.

The interval argument is independent of the particular numerical bounds: a matching of exceptional cuts with singleton reserve eta, good merge bound g, exceptional bound B, and actual local path-rounding factor R suffices whenever C0=R(1+2B)/eta, q=2g(1+2B)/eta and C0*2q/(1-2q)<=1/2, with 2q<1. The proof uses local integer debts rather than multiplying approximate scalar transport costs.

## 5. Scope, diagnostics and remaining questions

For n balanced packets with even common lengths and x inside each equal pair half the length, the finest cut partition contains n edges with e= m_j^2/[(3m_j/2)(3m_j/2+1)] approaching 4/9. Thus the previous global-load criterion (in particular its first-order term 2 rho) fails for sufficiently many such packets. This theorem handles all of them, including the permitted inter-packet overlaps.

The explicit checker [PacketCluster86.py](../sims/PacketCluster86.py) verifies the exact rational margins, the individual affine certificates by integer evaluation, the signed regrouping and integer gap coefficients, and independently the literal Kreweras determinant on seeded small diagnostic diagrams. Actual local execution: PASS scalar margins; literal determinant comparisons 240; all-basis positive certificates 58; integer gap checks 27838. These small diagnostics do not satisfy the enormous separation hypothesis in general, and only 58 evaluations yielded all-basis certificates; the theorem is the analytic proof, not an extrapolation from that sample. No Lean certificate is claimed: the provided split toolchain archive was incomplete on reconstruction. Independent mathematical reviews are needed.

Open: remove packet separation or strengthen the interval bound using exact local weights; handle adjacent exceptional edges in larger balanced packets and arbitrary Hessenberg diagrams; separately handle non-Hessenberg determinants and the original repaired bound. The original Conjecture 6.9 disproof is unaffected.
