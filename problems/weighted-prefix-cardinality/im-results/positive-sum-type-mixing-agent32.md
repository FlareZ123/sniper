# Positive-sum fixed-type mixing and the logarithmic finite-orbit threshold

Agent 32, 14 December 2026. Author-level analytic result. This strengthens the finite-orbit part of [fair-pair allocation](fair-pair-finite-expansion-agent32.md) and supplies a reusable exact-composition mixing bound without aperiodicity or a time/type phase hypothesis.

## 1. Statements

Let U_a,U_b be permutation operators on a finite set of d states, or on a countably infinite set. Put P_t=t U_a+(1-t)U_b. Suppose its symmetrized operator at a fixed interior bias has a uniform positive l2 gap κ on the constants-orthogonal subspace (on all l2 in the infinite case). For any fixed compact interval I inside (0,1), there are C,c>0, depending only on I and the gap and reference bias, such that

    T_{k,A}(x,y) <= C exp(-c k) + C/d,                  (1)

for every k>=1, A/k in I, and x,y. Here T_{k,A} is the average permutation kernel of all words with length k and exactly A a's; 1/d means zero in the infinite case. No reversibility, nonlazy spectral-gap or aperiodicity assumption is made. For any fixed interior t the ordinary transition kernel P_t^k has the same bound, with constants adjusted.

**Weighted-prefix corollary.** For the fixed bias p=2/3, a finite binary UD source of n words fixing one state of a d-state permutation orbit with uniformly positive weighted edge expansion h0 has an O_{h0}(n) exact weighted prefix replacement, with O_{h0}(1) additional leaves to realize a long marker weight 2^N for N>K+G_{h0}, provided

    d >= M_{h0} log(n+2),                               (2)

and the odd-source conditions in the preceding fair-pair theorem hold (no pure-b word, or strict/effective rank-one budget). Thus the earlier d/log(d+1)>=M log(n+2) threshold is improved by the entire logarithmic factor. General small-index and unsaved saturated odd profiles remain outside this theorem. The infinite-index class and previously published fair-pair criterion remain valid.

## 2. Positive-sum resolvent estimate

Operators act on column distributions; each permutation kernel and its convex averages are l2 contractions. For t in a fixed compact subinterval of (0,1), comparison of letter weights transfers the reference-bias symmetrized gap to a uniform κ>0. Indeed the Dirichlet form is half the weighted sum of ||f-U_i f||_2^2, so the comparison applies to both the action and its adjoint.

Take any nonnegative f of l1 mass one and let

    g = sum_{r=0}^M P_t^r f.

In finite dimension write g0=g-(M+1)1/d; in infinite dimension g0=g. Telescoping and coercivity give

    κ ||g0||_2^2 <= Re <g0,(I-P_t)g0>
                  = Re <g0,f-P_t^(M+1)f>
                  <= 2 ||g0||_2 ||f||_2.

If g0=0 the bound is immediate; otherwise divide. Hence

    ||g||_2^2 <= 4 κ^(-2) ||f||_2^2 + (M+1)^2/d.       (3)

Let b_{r,i}=binom(r,i)t^i(1-t)^(r-i), including b_{0,0}=1. Exact word counting gives

    P_t^r f = sum_i b_{r,i} T_{r,i} f.

All vectors in this sum, and across different r, have nonnegative entries. Consequently all their cross inner products are nonnegative, so (3) yields the important square-sum bound

    sum_{r=0}^M sum_i b_{r,i}^2 ||T_{r,i}f||_2^2
       <= 4 κ^(-2) ||f||_2^2 + (M+1)^2/d.              (4)

Unlike deconditioning one time or one type from the lazy kernel, this exploits a growing number of time/type cells simultaneously.

## 3. Uniform contraction of a fixed long block at every central type

Fix a small a0>0. All t used in this section lie in [a0,1-a0]. We first show that for one sufficiently large *fixed* even length L=2M (depending only on a0,κ), and every A/L in that interval,

    ||T_{L,A} f||_2^2 <= (1/2)||f||_2^2 + B/d         (5)

with a fixed B.

Set t=A/L. For 1<=r<=M condition a uniform type-(L,A) word on the count i in its first r letters. Its prefix and suffix are independent uniform words of their respective conditional types, so

    T_{L,A} = sum_i h_{r,i} T_{L-r,A-i} T_{r,i},
    h_{r,i} = b_{r,i} b_{L-r,A-i}/b_{L,A},             (6)

with impossible suffix counts assigned probability zero. The binomial atom at its integral mean A satisfies b_{L,A}>=1/(4 sqrt(L)): by the adjacent ratio test it is a mode, and Chebyshev puts at least 3/4 of the probability within sqrt(L) of the mean, an interval of at most 3 sqrt(L) integers. Uniformly for t in the compact interval, the maximum atom of Bin(m,t) is <=C_a/sqrt(m). For an elementary proof, the Fourier coefficient formula bounds each atom by the integral of |1-t+t exp(iu)|^m over [-pi,pi] divided by 2pi; the integrand is at most exp(-2m t(1-t) sin^2(u/2)), and sin(|u|/2)>=|u|/pi. Integrating the Gaussian gives the claimed constant. Since L-r>=L/2, (6) implies

    h_{r,i} <= C_* b_{r,i}                             (7)

with C_* independent of L,A,r.

The hypergeometric prefix count has mean rt and variance
r t(1-t)(L-r)/(L-1)<=r/4 (obtained by summing the indicator variances and the negative pair covariances). Thus the total h-weight outside |i-rt|<=2 sqrt(r) is <=1/16. The window has at most 5 sqrt(r) possible integers. Apply the triangle inequality to (6), contraction of its suffix kernels, (7) on the window and Cauchy--Schwarz over its cardinality. This gives

    ||T_{L,A}f||_2
       <= (1/16)||f||_2
          + C_* sqrt(5 sqrt(r)) (sum_i b_{r,i}^2 ||T_{r,i}f||_2^2)^(1/2).

Squaring with (x+y)^2<=2x^2+2y^2,

    ||T_{L,A}f||_2^2 <= (1/128)||f||_2^2
                         + 10 C_*^2 sqrt(r) sum_i b_{r,i}^2 ||T_{r,i}f||_2^2.

Multiply by r^(-1/2) and sum over 1<=r<=M. The sum of the weights is >=sqrt(M). By (4),

    ||T_{L,A}f||_2^2
      <= [1/128+40 C_*^2/(κ^2 sqrt(M))]||f||_2^2
           +10 C_*^2 (M+1)^2/(sqrt(M) d).

Choose M large enough to put the bracket below 1/2. This proves (5), uniformly over all central block types, arbitrary nonnegative unit-mass f, and arbitrary state count. We can enlarge M further for the block-frequency argument below. B depends only on the fixed parameters. The stationary error is now O(1/d) after a fixed block, not a factor growing with log d.

## 4. Iterate conditional blocks; upgrade l2 to entrywise bounds

For arbitrary k and A/k in [2a0,1-2a0], split the word into J=floor(k/L) complete length-L blocks and a remainder. Conditional on their counts, all blocks are independent uniform words of their specified types. Call a complete block good if its count fraction belongs to [a0,1-a0]. Under the unconditioned iid Bernoulli law at t=A/k, every block is bad with probability <=1/(4 a0^2 L) by Chebyshev; choose L large enough to make this <=1/16. The complete blocks are independent before conditioning. The probability that at least J/2 are bad is at most 2^J (1/16)^(J/2)=2^(-J). Conditioning on total count A costs at most 4 sqrt(k), by the integral-mean binomial bound in Section 3. Thus the uniform type has fewer than J/2 good blocks with probability <=4 sqrt(k) 2^(-J), bounded by C exp(-c k) after adjusting constants for small k.

For each fixed count allocation with G good blocks, iterate (5) at good blocks and use ordinary l2 contraction at all others, including the remainder. The squared norm is at most 2^(-G)||f||_2^2+2B/d. Convexity of squared norm permits averaging the conditional output vectors; on the bad-count event use ||f||_2^2. Therefore

    ||T_{k,A} f||_2^2 <= C exp(-c k)||f||_2^2+2B/d     (8)

for A/k in [2a0,1-2a0], with constants independent of k,A,d. The same holds for the inverse permutations U_a^*,U_b^*: the gap is identical, and the adjoint of a type kernel is exactly the corresponding inverse-generator type kernel since reversing words is a bijection.

Now choose a0 sufficiently small that I lies in [3a0,1-3a0]. Split a type-(k,A) word into lengths r=floor(k/2) and k-r. With probability >=1-C exp(-c k), both count fractions belong to [2a0,1-2a0]. Indeed under iid t=A/k each bad-half event has exponentially small binomial tail by Hoeffding, and conditioning on the total costs at most 4 sqrt(k); the latter factor is absorbed in the exponential. Hoeffding here also follows directly by exponential Markov inequality, since the second derivative of the Bernoulli log mgf is <=1/4. The bounded cases k<=2 are absorbed in C.

On the good event, for the conditional prefix count i and suffix count A-i, Cauchy--Schwarz and (8) applied to δ_x and the adjoint kernel on δ_y give

    (T_{k-r,A-i}T_{r,i})(x,y)
       <= ||T_{r,i} δ_x||_2 ||T_{k-r,A-i}^* δ_y||_2
       <= C exp(-c' k)+C/d.

Here (x,y) denotes the transition from x to y, irrespective of the column-matrix convention. The second inequality follows by bounding each squared norm by the common upper bound for the shorter half. On the bad event the entry is at most one. Averaging proves (1).

Finally, an iid Bernoulli law at a fixed interior t has probability C exp(-c k) of a type outside a fixed compact interval around t, again by Hoeffding. Mixing (1) over its types proves the ordinary transition bound.

**Why periodic phases are harmless.** A type kernel is not claimed to contract every mean-zero signed vector. The proof contracts only nonnegative distributions toward an l2 scale of order d^(-1/2). Periodic chains and exact phase restrictions can retain signed unit-norm modes; they are compatible with (1), whose constant C need not be 1. This is essential: a claim of aperiodic uniform convergence would be false.

## 5. Application to the weighted-prefix question

Take p=2/3, fix h0>0, and let d be the size of the joint permutation orbit of the root. The Cheeger argument in Section 4 of [fair-pair allocation](fair-pair-finite-expansion-agent32.md) gives the finite symmetrized l2 gap from h0, and all its packing constants depend only on h0 once a fixed central slope band is selected.

Replace (10)-(11) of that paper by (1) and the ordinary bound:

    D_k <= C exp(-c k)+C/d,
    u_k(p) <= C exp(-c k)+C/d.                         (9)

The proof of fixed slack now gives, for S consisting of source words of length <=L0,

    sum_{r=0}^R F_S^r <= sum_{k=0}^{R L0} u_k(p)
       <= C0+C R L0/d.

Choose a fixed R>4(C0+1), L0=ceil(C1 log(n+2)) with omitted mass <=1/(4R), and M in (2) large enough for the final term to be <=1. Exactly the earlier Bernoulli argument gives fixed deficit >=1/(4R).

The fair-pair allocation needs a sufficiently small tail sum of central maximum relative type densities past a fixed J. For L'=ceil(C2 log(n+2)), the count cap gives D_k<=4n sqrt(k) exp(-H_min k) at k>L'. By (9),

    sum_{k>=J} D_k <= C sum_{k>=J} exp(-c k)
                     + C L'/d
                     + 4n sum_{k>L'} sqrt(k) exp(-H_min k).

First choose the deficit and reserve parameters, then fixed J and C2 for the exponential tails, and finally enlarge M to make the stationary term arbitrarily small. The parameter dependence is noncircular. The even head and the central, high and low lanes of the preceding theorem apply unchanged. In the odd case enlarge M so d>2^(H+1), making the short subgroup infinite index as before, and use the strict/effective rank-one budget. No new saturated-odd claim is made.

This proves (2). It includes finite d as small as a sufficiently large multiple of log(n+2), even where d/log(d+1) is too small for the preceding theorem.

## 6. Evidence and limits

[Exact replay](../sims/positive_type_mixing32.py) checks, using standard-library rational arithmetic, the fixed-type count matrices, their splitting/conditional product identity, double stochasticity, hypergeometric first two moments, the positive-square-sum inequality, the telescoping identity and suffix contraction. The seed-32 run on 32 permutation actions passes 4,320 kernel splits and 448 hypergeometric mixture/moment and contraction checks. These are diagnostics, not a finite proof of the analytic mixing theorem. The spectral, concentration and packing bridges are the proofs above, not claimed end-to-end kernel formalized.

The new positive-sum argument removes the full deconditioning loss rather than tightening the prior prefactor. The result remains author-level: independent persistent-identity review and external priority are pending. It is not a resolution of the original unrestricted O(n) alternative, and no original count changes.
