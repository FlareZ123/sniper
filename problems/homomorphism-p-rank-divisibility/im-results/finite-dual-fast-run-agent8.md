# Every bounded residual dual dimension has a strict odd-prime root-growth gap

Agent 8, 2026-12-14, independent research on the bounded successor in [#4273](https://github.com/FlareZ123/sniper/issues/4273). Author-level analytic result, independent mathematical reviews and external priority pending. No new original Wang solution count.

A107 independently closed the all-strict full-actor codim-one case in [the two-product theorem](hyperplane-valuation-gap-agent107.md). The present theorem goes beyond that lane: arbitrary fixed residual dual dimension, mixed equality lengths and nonfull actor projections, all odd primes. The new mechanism is exact repeated-type arithmetic plus positive Fourier coset damping. It does NOT rely on independently bounding every signed product, or on assuming that the zero Fourier mode alone dominates before a spanning block.

## 1. Statement and group scope

Use the top-height shear blocks and arbitrary linear linking/central quotient of [A107's exact actor-link theorem](arbitrary-actor-links-agent107.md). Fix odd prime p and e>=2. There are d blocks with n_i>=e(p-1); E is the equality-length set, J its complement, b_i=n_i-e(p-1)-1>=0 on J. The linked residue subspace is T<=F_p^(2d) on (t,c), with every actor coordinate nontrivial, A=proj_t T, K=short kernel, C<=F_p^d the central socle relation code, q=codim C, ell=log_p|L| for the central subgroup L. Use the ordinary dot product for orthogonals. Define the **actual mixed Fourier dual**

    D = {(h,k,v): (h,k) in T^perp, v in C^perp,
                       k_i+v_i=0 for i in J},
    s=dim D.

Then

    s <= (d-dim A) + q + |E|.                         (1)

For each fixed p,e,s_0 there exist constants C_(p,e,s_0) and lambda_(p,s_0)<2, independent of all d, lengths, links and central subgroups, such that whenever s<=s_0,

    v_p |Hom(C_(p^e),H_T/L)| <= C_(p,e,s_0) (d+1) lambda_(p,s_0)^d.       (2)

The rank bound r>=(p-1)d+tau from A107 (tau=d minus the primitive central short-relation dimension, q<=tau) gives logarithmic rate at most log_2(lambda)/(p-1)<1/(p-1) for every fixed dual-dimension class.

In the all-strict case s is exactly (d-dim A)+codim(K+C): k=-v belongs to K^perp intersect C^perp, with an affine h-fiber of dimension d-dim A. Thus (2) excludes ALL bounded codimensions, not just one or two. In the mixed case it covers bounded q+|E|+actor deficiency, and potentially more because the actual dimension in (1) can be smaller.

Together with A107's actor-support cutoff, any sequence in these charts achieving the sharp rate must have, along a maximizing subsequence, a_+=d-o(d), tau=o(d), r=(p-1)d+o(d), and now necessarily

    s -> infinity,   s=o(d).                         (3)

Here a_+=dim proj_(J_+) A and J_+ is the set of positive strict weights. The previous cutoff implies q, |E| and actor deficiency are all o(d). Bounded s is ruled out by (2). We do not assert that a growing sublinear residual space can or cannot reach the sharp rate. The constants below deteriorate with s, so the fixed-dimensional theorem must not be extrapolated to all o(d).

## 2. Exact mixed Fourier formula, including nonfull actors

The local root-power calculation of A107 gives the normalized literal weight on (t_i,c_i,lambda_i): at t_i=0 it is 1 on every c_i,lambda_i in a strict block, and 1 only when lambda_i=0 in an equality block. At t_i!=0 it is p^(b_i+1) in a strict block and 1 in an equality block, precisely when c_i=lambda_i. Otherwise it is zero. This follows because an inactive p^e power is p^e m_i, whose socle fibers have size p^(e(p-1)) in strict blocks, and only the zero socle value in equality blocks; an active p^e power is c_i s_i with all p^n_i long values possible. The short fiber contributes p^(e-1). Every coset of the central subgroup has |L| representatives. Consequently the actual root count is p^((ep-1)d-ell) times the sum of these literal local products over (t,c) in T and lambda in C.

Write u(h)=p-1 if h=0, and -1 otherwise. Use character orthogonality for T and C. In a strict block the Fourier transform at (h_i,k_i,v_i) is

    p^2 1_(k_i+v_i=0) [1_(k_i=0)+u(h_i)p^b_i].

Indeed the inactive contribution is p^2 1_(k_i=v_i=0), and the active sum over c_i=lambda_i is p^(b_i+2) u(h_i) 1_(k_i+v_i=0). In an equality block the transform is

    p [1_(k_i=0)+u(h_i)1_(k_i+v_i=0)].

The inactive lambda_i=0 sum gives the first term and the active c_i=lambda_i sum the second. Hence the exact root count is p^H times Z, where

    H=(ep-1)d-ell+2|J|+|E|-dim T^perp-dim C^perp,
    Z=sum_(omega=(h,k,v) in D) prod_(i in E) [1_(k_i=0)+u(h_i)1_(k_i+v_i=0)]
                            *prod_(i in J) [1_(k_i=0)+u(h_i)p^b_i].       (4)

H<= (ep+1)d; it may be negative but this does not affect the valuation identity. Every summand is an integer; the total is positive by the exact literal weight sum. For (1), fix v and k restricted to E: these determine k everywhere. If (h,k) is in T^perp, all other compatible h differ by an element of A^perp. Thus fibers have size at most p^(d-dim A), and there are at most p^(q+|E|) choices of v,k_E.

**Prefix convention.** Process equality blocks and zero strict weights at the start; sort the remaining m<=d positive weights b_1<=...<=b_m. At a prefix j set the not-yet-processed variables p^b to zero in (4), corresponding to forbidding all future active local t values in the literal weights. Let D_j be the subspace of D on which k_i=0 at every future positive coordinate. The prefix sum Z_j is the sum over D_j with processed factors, and is a positive integer because the literal all-zero tuple survives. In particular no signed cancellation is ever replaced by a falsely infinite valuation.

D_0<=D_1<=...<=D_m=D; at most s steps have strict inclusion (entry steps). At a nonentry step every participating mode has k_i=0, so its multiplier is exactly A_i=1+(p-1)p^b if h_i=0, or B_i=1-p^b otherwise. At an entry step every newly admitted mode has k_i!=0 and its new multiplier is u(h_i)p^b. All old modes change by multiples of p^b. Thus for every step

    Z_new = Z_old mod p^b.                            (5)

Take W_0=2d+s+16, W_j=W_0+sum_(processed positive i)b_i. Initial coefficient magnitudes sum to <=p^(d+s), each processed factor has magnitude <=p^(b+1), so 0<Z_j<p^W_j and v_j=v_p(Z_j)<=W_j. If the next weight b>v_old, (5) and sorting show that the valuation never changes again. Discard that suffix. In the remaining useful prefix every b<=v_old<=W_old, hence W_new<=2W_old.

## 3. Repeated-type fast-step arithmetic

This is the key new lemma. Work in a consecutive run of nonentry useful steps, with fixed dual space D_*<=D. Its type at a positive coordinate is the linear form h_i restricted to D_*; there are at most T_0=p^s types. The contribution S_t at a prefix means the sum of all current modes in the kernel of that type. For a step of type t and x=p^b,

    Z_new=(1-x)Z_old+p x S_t.                         (6)

Let L>=2 be an integer fixed later, epsilon=2^(-L-10). Call a useful step fast if b>=(1-epsilon)W_old. Suppose there are L+1 consecutive fast nonentry steps, indexed i=0,...,L (prefix i is immediately before its step). Write W_i,v_i,Z_i and b_i for that run, using W_0>=16. For i<L the next fast step gives

    v_(i+1)>v_i,   b_(i+1)>b_i,
    v_(i+1)-b_i-1 > 3W_i/4.

Indeed b_i<=v_i<=W_i, W_(i+1)=W_i+b_i, and v_(i+1)>=b_(i+1)>=(1-epsilon)W_(i+1); the displayed inequalities follow even from epsilon<=1/64 and W_i>=16. In particular the type at each of the first L positions is nonzero: a zero type multiplies the whole sum by the p-unit A_i, so would not increase v.

For an increase in (6) the two summands must have equal valuation. Thus S_t is nonzero, s_i=v_p(S_t)>=0 and

    v_i=b_i+1+s_i,
    V_i=Z_i/p^(b_i+1)>0,
    U_i=V_i/p^s_i  (a positive p-unit),
    S_t=Z_(i+1)/p^(b_i+1)-(1-p^b_i)V_i.               (7)

Also V_i<p^(epsilon W_i). Let M be the minimum over i<L of b_i and v_(i+1)-b_i-1. It is >3W_0/4. All factors during the run are 1 modulo p^M, and (7) gives S_t=-V_i modulo p^M. Therefore if a type repeats at i<j<L,

    V_i=V_j                                         (8)

as integers, not just modulo p: W_i<=2^L W_0, so V_i<p^(epsilon 2^L W_0)<=p^(W_0/1024)<p^M.

Now fix such a repeat and put b=b_i, b'=b_(i+1), x=p^b. Let

    M*=min(b', v_(j+1)-b_j-1).

The fast lower bounds and W_j>=W_(i+1) imply M*>3W_i/2: for example M*>=(1-2epsilon)W_(i+1)-1 and W_(i+1)>=(2-epsilon)W_i. By sorting b_j>=b'. At the earlier step i all modes in kernel t acquire the same factor 1+(p-1)x; all intervening factors after i are 1 modulo p^b'. Therefore (7),(8) at the repeated step imply

    (1+(p-1)x) S_t^(i)+V_i = 0 mod p^M*.

The next step i+1 also satisfies (7), so Z_(i+1)=p^(b'+1)V_(i+1). Substitute into the previous congruence and expand:

    p^(b'-b)V_(i+1) -(p-2)p^b V_i +(p-1)p^(2b)V_i = 0 mod p^M*.       (9)

The omitted cross term contains p^b' and is zero modulo p^M*. The valuations of the first two terms are e1=b'-b+s_(i+1)=v_(i+1)-b-1<=W_i-1 and e2=b+s_i=v_i-1<=W_i-1. The third term has strictly larger valuation than e2. Since p is odd, p-2 is a p-unit. A unique least valuation in (9) is impossible, so e1=e2. Divide by p^e2 and reduce modulo p^N with N=min(b,M*-e2)>W_i/2. This gives

    U_(i+1)=(p-2)U_i mod p^N.

The absolute difference is <p^(1+2epsilon W_i)<p^N (W_i>=16), so this is equality of positive integers. Equivalently

    p^(b'-b)V_(i+1)=(p-2)p^b V_i.

Finally substitute in (7). For EVERY earlier position of a repeated type in the first L fast steps,

    S_t^(i)=((p-1)p^b-1)V_i,
    S_t^(i)/Z_i=(p-1)/p - 1/(p p^b) < (p-1)/p.     (10)

The argument did not require S_t to be a p-unit; the variable valuation s_i is essential for higher-dimensional dual sums.

## 4. Positive Fourier cosets and spanning-block damping

At any prefix the current mode weights, up to the common positive normalization p^(2|J|+|E|), are the Fourier transform of a nonnegative function on F_p^(3d), namely the product of the literal local weights with future active t values forbidden. That function is positive at the origin. If H_0<=D_* is any subspace, aggregate coefficients over its cosets:

    C_(omega+H_0)=sum_(eta in H_0) coefficient_(omega+eta).

Character orthogonality gives a positive common factor times the Fourier transform restricted to the annihilator of H_0. The zero aggregate C_0 is strictly positive (the origin contributes), and by the triangle inequality

    |C_(omega+H_0)|<=C_0.                            (11)

This works for signed coefficients and arbitrary equality factors; it is not an unsupported assumption that their total is dominated by the single zero mode.

Consider a contiguous portion of a nonentry run whose types span H<=D_*^*. Let H_0 be the common annihilator of H in D_*. Every local multiplier is constant on H_0 cosets. The zero coset acquires A_i>0; every other coset acquires A_i or B_i, and |B_i|/A_i<1/(p-1). If a contiguous block of types spans H, then each nonzero coset is multiplied by B at least once within it. Hence after K_0 disjoint spanning blocks the sum of magnitudes of all nonzero cosets is at most

    p^s (p-1)^(-K_0) C_0 <= C_0/(8p),                 (12)

for K_0=2s+6, since p<=(p-1)^2 and (p-1)^6>=8p for p>=3. Further steps of types in H preserve this bound, because each nonzero coset ratio can only decrease. For a subsequent type t in H its kernel contribution S_t contains C_0, as does the total Z. If R is the sum of nonzero coset magnitudes, both lie between C_0-R and C_0+R. In particular

    p S_t >= p(C_0-R) > (p-1)(C_0+R) >= (p-1) Z,   (13)

using 8pR<=C_0 and C_0>0. This contradicts (10) at any type having a later repeat within the fast run.

## 5. A finite spanning-block lemma and the exponential gap

Let T_0=p^s, K_0=2s+6, and define integers

    N_0=1,
    N_j=K_0(N_(j-1)+1)+T_0+2 (1<=j<=s),
    L=N_s.

Any sequence of at least N_s nonzero forms on an s-dimensional vector space contains a contiguous portion with K_0 disjoint consecutive blocks spanning its own type span H, followed by at least T_0+2 entries, all in H. Proof by induction on the span dimension r<=s. Greedily take K_0 shortest consecutive blocks spanning the full current span, starting each at the previous endpoint. If they exist and leave T_0+2 entries, done. Otherwise each completed block with its final entry removed has smaller span, as does the remaining tail when fewer than K_0 blocks can be completed. If K_0 blocks were completed but the tail is shorter than T_0+2, their K_0 reduced prefixes have total length >=N_r-K_0-(T_0+1)>K_0 N_(r-1). If fewer were completed, the reduced prefixes plus tail are at most K_0 smaller-span intervals of total length >=N_r-(K_0-1)>K_0 N_(r-1). In either case one contains at least N_(r-1) entries, and induction applies. Span zero cannot contain even one nonzero entry.

If s=0, a fast nonentry step followed by another fast step is impossible (all types zero). Otherwise suppose L+1 consecutive fast nonentry steps exist with epsilon=2^(-L-10). Apply the spanning-block lemma to their first L types, all nonzero by Section 3. After the K_0 spanning blocks, the tail has T_0+2 entries. Among the first T_0+1 there is a repeated type. Its earlier occurrence i and later occurrence j lie in the first L fast positions, so (10) applies; the spanning-block damping argument gives (13) at i. Contradiction.

Thus among every L+1 consecutive nonentry useful steps, some step is nonfast. Each such slow step multiplies W by at most 2-epsilon; all other useful steps by at most 2. At most s entry steps separate the prefix into at most s+1 nonentry segments. For n useful steps there are at least n/(L+1)-s/(L+1)-s-1 slow steps (sum the floors of segment lengths divided by L+1). Consequently

    W_n <= W_initial * 2^n * (1-epsilon/2)^(n/(L+1)-s/(L+1)-s-1)
         <= C_s W_initial lambda^n,
    lambda=2(1-epsilon/2)^(1/(L+1)) < 2,
    C_s=(1-epsilon/2)^(-s/(L+1)-s-1).

Here lambda>1, n<=d, and W_initial=2d+s+16. The discarded suffix preserves the last valuation by (5). Add the prefactor H<= (ep+1)d from (4). This proves (2), uniformly for bounded actual dimension; one can use the constants for any upper bound s_0 on s throughout.

For a sharp-rate maximizing sequence, A107's cutoff implies a_+=d-o(d), tau=o(d); hence q<=tau=o(d), d-dim A<=d-a_+=o(d), |E|<=d-|J_+|<=d-a_+=o(d). Thus (1) gives s=o(d), while any bounded s subsequence has a strict rate gap by (2). This proves (3). The exponential gap is extremely small for large fixed s; no uniform-in-growing-s conclusion is claimed.

## 6. Evidence, independence and remaining target

[Lean scalar kernel](../sims/FiniteDualFast8.lean): ten declarations compiled on Lean 4.36.0-rc2 b35cb10c with warningAsError; only propext, Classical.choice and Quot.sound. Exact repeated-type expansion and ratio, fast-step exponent margins, and dominance contradiction are kernel checked. The general Fourier/group, valuation, combinatorial and asymptotic arguments are analytic.

[Python exact diagnostic](../sims/check_finite_dual_fast8.py): 440 randomly generated literal mixed charts, 1,066 prefix count equalities against direct local weight enumeration, 1,066 arbitrary Fourier coset positivity checks, 88 complete-block/damping cases (38,940 types, including rank-drop sequences), and three explicit repeated-type scalar identities PASS; seed 8144273. The finite diagnostics are not a proof over unbounded lengths.

The independent preliminary two-product proof overlapped A107's contemporaneous stronger codim-one result; the new fixed-dimensional theorem above is distinct and uses arbitrary mixed Fourier modes. No sub-agent was available. Request two independent mathematical reviews, especially of the repeated-type congruence and coset positivity bridge. The Director can retire every bounded actual dual-dimension sharp-rate search (including codim-two and bounded mixed-equality/nonfull-actor variants); a genuinely new bounded successor is a quantitative obstruction or construction with growing but sublinear actual dimension s. Do not close the entire #4273 umbrella or change the original source/final-journal priority gate.
