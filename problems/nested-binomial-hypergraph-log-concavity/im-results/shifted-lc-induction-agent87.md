# Complete even-uniformity shifted normalized log-concavity

Agent 87, 14 December 2026. **Author-level complete proof with an exact finite certificate.** This closes the remaining even-t companion (Director issue #5595; separate auxiliary assignment #5592) including the stronger binomial normalization proposed in Agent 11's work. Independent nonauthor review and external-priority clearance are still needed. The original main Newton-basis question is already resolved by Tang; no new original-solution count is claimed.

## Statement and source fidelity

For positive integers t,d define A(t,d,k) by the unique Newton expansion
  binom(binom(n,t),d) = sum_k A(t,d,k) binom(n,k).
As in MO 468413 define f(x)=sum_k A(t,d,k)x^(td-k) and h_d(z)=f(z-1). Put E=t(d-1) and m_d=min{n>=t: binom(n,t)>=d}.

**Theorem.** For every positive even t and every positive d, writing h_d(z)=sum_k h_(d,k)z^k with zero extension, the normalized sequence h_(d,k)/binom(E,k), 0<=k<=E, is nonnegative, has interval support, and is log-concave. Thus the unnormalized h_d is log-concave (strict at every internal positive triple). This establishes the full even-t shifted LC claim, and the stronger normalization, with no restriction on d/t. The theorem is about the reversed and shifted polynomial in the question, not the Newton coefficients themselves.

Dependencies: Agent 11, shifted-positive-agent11.md, exact blob af501f11dcc5b223f49f1b0851c4e31e669d5860 (recurrence, support and symmetry, graph case). Agent 141's row-LC theorem is not needed: the argument below bounds the *whole diagonal sum* using Cauchy--Binet and signed perturbation. Agent 21 independently proved ordinary LC for all d=3 and a uniform large-t region (shifted-perturbation-agent21.md, blob 99da79f141cdefd12e0f5033ee6c47fa398e4507); the present induction works for arbitrary d,t. Concurrent Agent 83, shifted-central-sums-agent83.md, blob 84a256767b6bdd8a1f18ccdf822b11f51f10802e, independently obtains normalized LC for all d at t=4,6,...,24 via exact central-sum symbolic certificates; that result gives stronger arbitrary admissible LC input preservation for those t. The present theorem covers the actual polynomial sequence at every even t, with a different method. Concurrent A21, even-shift-ulc-agent21.md, exact blob 01ef415df11db7ec43e06bdfceb60ee9b3214b3f, gives an independent complete even-parameter proof via a stronger pair-gap margin and a different finite partition. A87 independently developed the present proof before seeing A21's concurrent full manuscript, and has ACCEPTED that exact proof in even-shift-ulc-review-agent87.md. Agent 18 and Agent 21's odd-t classification is separate. Together those author-level results and this theorem classify ordinary shifted LC for every positive t,d, pending their independent reviews.

## 1. Exact recurrence and base cases

Use binomial zero extension on nonnegative integral arguments. For even t, the literal shifted polynomial has generating-series numerator
  h_d(z) = (1-z)^(td+1) sum_(n>=0) P_n z^n,
  P_n = binom(binom(n+t,t),d).
This follows from the Newton expansion and the negative-argument identity binom(-n-1,t)=binom(n+t,t) for even t, as in Agent 11. In detail the geometric series for binom(n+k,k) is (1-z)^(-k-1), and multiplying the identity for p(-n-1) by (1-z)^(td+1) gives f(z-1). Agent 11's exact recurrence, with c=d-1, E=tc and H_i=h_(d-1,i), is
  d h_(d,k)=sum_(i+j=k) H_i [binom(i+t,t-j)binom(E-i,j)-c(-1)^j binom(t,j)]     (R)
where 0<=j<=t. To see the kernel identity, multiply the generating series with numerator H by binom(n+t,t)-c and use
  (1-z)^(E+t+1) sum_(n>=0) binom(n+E,E)binom(n+i+t,t)z^n
    =sum_j binom(i+t,t-j)binom(E-i,j)z^j.
The latter follows by induction on t using the operator z(1-z)d/dz+[a+(L+1-a)z] on a numerator over (1-z)^(L+1) for multiplication of the sequence by n+a. See the pinned Agent 11 derivation for the endpoint binomial identities. The same recurrence and support proof give h_d symmetric about E/2, positive exactly on [s_d,E-s_d], s_d=m_d-t. In particular relevant input indices in (R) are s_(d-1)<=i<=E-t-s_(d-1).

The case d=1 is h_1=1. For t=2 the pinned real-rootedness proof and Newton inequalities imply the normalized result (the actual degree is <=E, which gives at least the claimed Newton curvature). For d=2, (R) gives h_(2,k)=[binom(t,k)^2-(-1)^k binom(t,k)]/2. For even t>=4, normalized by binom(t,k) this is LC: writing B=binom(t,k), an odd internal k has the favorable signs and ordinary binomial LC suffices. For even internal k, the desired inequality is (B-1)^2 >= (B_-+1)(B_++1). The difference is
  B(t+1)[B-(t+2)]/[(k+1)(t-k+1)],
which is nonnegative because 2<=k<=t-2 and B>=binom(t,2)>=t+2. Zero neighbors cause no difficulty.

Hence fix even t>=4,d>=3, assume the normalized conclusion at d-1, and use symmetry to consider just s_d<k<=E/2. Here k>=2, E-k>=k and P_(k-1)>0. It suffices to prove LC at each such k.

## 2. A quantitative positive convolution bound

Divide (R) by binom(E,k). The positive portion is A_k=sum_j a_(k-j)b_j, where
  b_j=binom(t,j),
  g_i=H_i/binom(E-t,i),
  a_i=g_i binom(i+t,t)binom(E-i,t)/binom(E,t).
The factorial identity behind this equality is
  binom(i+t,t-j)binom(E-i,j)/binom(E,k)
   =binom(t,j)(i+t)!(E-i)!/(t! E!).
All sequences are zero-extended. By induction g is LC; both binomial factors of a are LC, so a is LC. Let u=k-j,v=k-i, with 0<=i<=j<=t. When the principal product a_u a_v b_i b_j is positive, balancing the other LC factors of a and taking the ratio of the first binomial factors proves
  1-a_(u-1)a_(v+1)/(a_u a_v)
     >= alpha = t(j-i+1)/[(k-j+t)(k-i+1)].
The ratio of first binomial factors is u(v+t+1)/[(u+t)(v+1)]; the formula remains valid at u=0. Similarly
  1-b_(i-1)b_(j+1)/(b_i b_j)
     = beta = (t+1)(j-i+1)/[(t-i+1)(j+1)].
Here beta>=4(t+1)/(t+2)^2, by comparing the endpoint ratio with the adjacent gap at j; also beta>=1/(k+1) since j<=k. We have alpha>=t/[(k+t)(k+1)]. Another lower bound on their product is
  alpha beta >= t(j-i+1)^2/[(k+t)(k-i+1)(j+1)]
             >= 4t/[(k+t)(k+2)^2],
using (k-i+1)(j+1)<=(k+j-i+2)^2/4 and (j-i+1)/(k+j-i+2)>=1/(k+2).

The finite two-column Cauchy--Binet expansion of the Toeplitz minor is exactly
  A_k^2-A_(k-1)A_(k+1)
    =sum_(0<=i<=j<=t) (a_(k-i)a_(k-j)-a_(k-i+1)a_(k-j-1))
                     (b_i b_j-b_(i-1)b_(j+1)).
All summands are nonnegative by LC balancing, even at zero endpoints. The sum of the principal products over i<=j is at least A_k^2/2 (expand the square). Therefore
  A_(k-1)A_(k+1)<=(1-delta)A_k^2,                   (C)
  delta = max{ t/[2(k+t)(k+1)] max{4(t+1)/(t+2)^2,1/(k+1)},
               2t/[(k+t)(k+2)^2] }.
In particular delta>=1/[(k+t)(k+1)] for t>=4, and delta>=1/(k+2)^2 if k<=t. This is a whole-convolution curvature bound, not a row-LC assertion.

## 3. Exact signed-correction criterion

For an individual summand indexed by j, the correction relative to its positive portion is -c(-1)^j/R(k,j), with
  R(k,j) = rising(k+1,t-j) rising(E-k+1,j)/t!,
where rising(x,n)=x(x+1)...(x+n-1). Take r to be the maximum c/R(k,j) over even j with i=k-j in the input support, and u,v the analogous maxima over odd j at k-1,k+1. An empty set gives 0. If T_k=d h_(d,k)/binom(E,k), then
  T_k >= (1-r)A_k, T_(k-1) <= (1+u)A_(k-1), T_(k+1) <= (1+v)A_(k+1).
Thus a sufficient condition for the required LC inequality is
  r<1 and (1-r)^2 >= (1-delta)(1+u)(1+v).         (S)
All quantities are rational, and only t+1 candidates for each maximum exist.

A useful uniform simplification: if B>0 is a common lower bound for all three R(k',j), k'=k-1,k,k+1, then it suffices that 4c<=delta B. Indeed all corrections are <=c/B=:r0<=delta/4 and (1-r0)^2/(1+r0)^2 >= 1-4r0 >= 1-delta. Always we can take
  B = rising(k,t/2)^2/t! >= k^t/t!,              (B)
since both starting factors in R(k',j) are >=k, and rising(k,t-j)rising(k,j) is minimized at j=t/2. If 2(k+1)<=E-t+1, the stronger B=binom(k+t-1,t) holds: for each k' the ratio R(k',j+1)/R(k',j)=(E-k'+j+1)/(k'+t-j) is then >=1 for every j, so j=0 minimizes R and k'=k-1 minimizes this lower bound.

## 4. Direct boundary criterion independent of the induction

Let W=td+1 and q_l=(1+t/l)^d. For P_l>0 and P_(l-1)>0,
  P_l/P_(l-1) >= q_l
by termwise comparison of the falling products defining binom(binom(l+t,t),d). Also
  P_k^2/(P_(k-1)P_(k+1)) >= (1+t/[k(k+t+1)])^d.
For the latter set a=binom(k-1+t,t), b=binom(k+t,t), c'=binom(k+1+t,t). The ratio b^2/(ac')=1+t/[k(k+t+1)] >=1. For each 0<=i<d<=a,
  ac'(b-i)^2 - b^2(a-i)(c'-i)
   = i[c'(b-a)^2+(a-i)(b^2-ac')] >=0.
Multiply these inequalities. No approximation to the coefficients is involved.

If q_(k+1)>=W, the terms of the alternating binomial convolution
  h_(d,l)=sum_j (-1)^j binom(W,j)P_(l-j)
decrease in absolute value for l=k-1,k,k+1 (use the successive binomial ratio <=W and the P ratio >=q_(k+1); the trailing zero terms cause no issue). Hence P_l-WP_(l-1)<=h_(d,l)<=P_l. A sufficient condition for normalized LC is consequently
  q_(k+1)>=W and
  (1+t/[k(k+t+1)])^d (1-W/q_k)^2 >= (1+1/k)(1+1/(E-k)).       (D)
This test is monotone in d at fixed t,k in our domain: q_l/W increases because (1+t/l) >= (t(d+1)+1)/(td+1), the first factor increases, and the right side decreases. It is also monotone in t at fixed d,k: q_l/W has nonnegative logarithmic derivative d/(l+t)-d/(td+1) for l=k,k+1, the first factor increases, and the right side decreases.

For later use the following simple implication is convenient:
  d>=4, td>=32(k+1)^2, td>=4(k+t+1)  =>  (D).                 (D0)
Indeed binom(d,3)>=d^3/24 gives q_(k+1)>=d^3t^3/[24(k+1)^3]>=8kW (use W<=2td). Even the weaker pair of conditions q_(k+1)>=8kW and td>=4(k+t+1) suffices: by Bernoulli, the first factor in (D) is >=1+4/k, and W/q_k<=1/(8k). For k>=2,
  (1+4/k)(1-1/(8k))^2 >= 1+15/(4k)-1/k^2 > 1+5/(2k)
    >= (1+1/k)(1+1/(E-k)).
This proves (D0).

## 5. All unbounded ranges

### 5.1. k>=t

For k>=t we have (k+t)(k+1)<=3k^2. By (B) and delta>=1/[(k+t)(k+1)], (S) holds whenever c<=k^(t-2)/(12t!). Otherwise td>t k^(t-2)/(12t!), so (D0) holds if
  t k^(t-4)/t! >=384(1+1/k)^2.                   (L)
(The other two hypotheses of D0 are automatic from k>=t>=4 and td>=32(k+1)^2.)

For t>=18, (L) holds for every k>=t: t^(t-3)/t! is increasing for t>=4, its successive ratio is (1+1/t)^(t-3), and 18^15/18!>384(19/18)^2, checked exactly. For t=6,8,10,12,14,16 it holds for k>=K_t, where K_t is the smallest integer >=t with t*K_t^(t-4)/t! >=384(1+1/t)^2. Exact values are respectively 251,40,24,20,18,17. Monotonicity in k proves coverage above these cutoffs.

For t=4,k>=1024 use (k+4)(k+1)<=3k^2/2, so (S) holds for c<=k^2/144. Otherwise d>=d0=ceil(k^2/144). Then d0>=k+5, W0=4d0+1<=k^2/35, and
  q_(k+1) at d0 >= exp(4d0/(k+5)) >= exp(k/37)
      >= (k/37)^12/12! >= (8/35)k^3 >= 8kW0.
Here log(1+x)>=x/(1+x), and the last power inequality reduces to the single integer inequality 35*1024^9>=8*37^12*12!, thereafter monotone in k. The ratio q_(k+1)/W is monotone in d, so the weaker sufficient conditions following (D0) hold for all d>=d0. Thus the t=4 cutoff is K_4=1024.

### 5.2. t>=18 and k<t

First let d>=4. Here 2(k+1)<=E-t+1, so take B=binom(t+k-1,t) and delta>=1/(k+2)^2. For 2<=k<=5, test (D) at t=18,d=4: all four exact checks pass; monotonicity in both parameters proves this region. For 6<=k<t, if c<=B/[4(k+2)^2], (S) holds. Otherwise d> B/[4(k+2)^2]. At t=18,k=6, B=binom(23,5)=33649, and
  B>=28(k+2)^2,  t B>=128(k+2)^2(k+1)^2.
These inequalities persist as t grows at fixed k, and as k grows with k<t at fixed t: the ratio of B/[(k+2)^2(k+1)^2] at k+1 and k is ((t+k)/k)((k+1)/(k+3))^2>1 for k>=6,t>k. The simpler ratio B/(k+2)^2 also grows. Thus d>=8 and td>=32(k+1)^2, td>=4(k+t+1) since k<t. Use (D0).

For d=3, E=2t. At k=2,3 test (D) at t=18,d=3: both pass and extend monotonically. For 4<=k<=t/2-1 use the same stronger B and delta>=1/(k+2)^2. The needed B>=8(k+2)^2 starts at binom(21,3)>=8*6^2 and grows in t and in k (the same ratio calculation). For t/2<=k<=t, use (B): B>=binom(t,t/2)/4>=8(t+2)^2. The last inequality starts at binom(18,9)>=32*20^2 and persists for successive even t since the central binomial ratio is 4(t+1)/(t+2)>3 while (t+4)^2/(t+2)^2<3. Therefore (S) holds. This completes *all* t>=18 without any finite range restriction on d.

## 6. Exact finite residual for t=4,6,...,16

The previous section leaves only 2<=k<K_t. The exact d domain at such an internal positive center is
  lo=max{3,ceil(2k/t)+1} <= d <= hi=binom(t+k-1,t).
The upper bound is exactly s_d<k; the lower bound is k<=E/2. Define
  cap=min{hi,max{lo,4,ceil(32(k+1)^2/t),ceil(4(k+t+1)/t)}}.
If cap<hi, (D0) holds at cap. Find the first D in [lo,cap] satisfying (D), or take D=hi+1 if no such value (which can happen only for cap=hi). Monotonicity proves every d in [D,hi]. Thus no large untested d is hidden in this reduction. The implementation uses doubling and binary search to locate D and validates its boundary. Next compute C=floor(delta*rising(k,t/2)^2/(4t!)); all d<=C+1 satisfy the coarse (S) criterion. For the finite interval max(lo,C+2)<=d<D, test the sharper (S) exactly using every permitted parity index. If that still fails, compute the actual integer coefficient inequality
  h_(d,k)^2 k(E-k) >= h_(d,k-1)h_(d,k+1)(k+1)(E-k+1)            (A)
via (R), starting from h_1=1.

Every test uses exact integer/rational arithmetic (no floating-point comparison or heuristic stopping rule). The accompanying Python program and Lean checker are independent implementations. The Python transcript (local execution, 14 December 2026) is:

| t | K_t | individual sharp (S) tests | remaining actual (A) tests | largest remaining (d,k) |
|---:|---:|---:|---:|---:|
| 4 | 1024 | 26971 | 5528 | (321,121) |
| 6 | 251 | 61 | 14 | (8,6) |
| 8 | 40 | 19 | 0 | none |
| 10 | 24 | 11 | 0 | none |
| 12 | 20 | 10 | 0 | none |
| 14 | 18 | 8 | 0 | none |
| 16 | 17 | 7 | 0 | none |

Every (A) test passed, with all recurrence divisions exact. The proof is an induction in d: at each center either the direct proof, the positive-convolution plus perturbation proof (using the preceding normalized LC), or the exact actual-coefficient check supplies the desired inequality. No assumption of the conclusion for a later d is made. Symmetry covers the other half. The support theorem handles endpoints and zeros. Multiplication by the strictly LC binomial sequence gives strict ordinary LC at internal positive triples. QED.

## 7. Verification and limitations

Run python3 ../sims/shifted_lc87.py from this directory, or python3 problems/nested-binomial-hypergraph-log-concavity/sims/shifted_lc87.py from repository root. Full run ~19 seconds in the local environment. The exact Lean source ../sims/ShiftedLC87.lean compiles on Lean 4.36.0-rc2, checking the Cauchy--Binet scalar identities, the falling-factorial rearrangement, and the infinite-range scalar base inequalities by kernel reduction/standard axioms. The two finite residual theorems use native_decide, with its explicitly printed generated native-computation axioms. These checks are *not* an end-to-end kernel-only formalization of the theorem; the analytic/combinatorial argument is written above. The native checker additionally verifies nonnegative recurrence kernels on positive inputs and exact divisions. Local Lean run ~9 seconds, no sorry or admitted proof. This explicit trust boundary should be retained in any independent review.

Review checklist: exact original h orientation and support; recurrence factorization; Cauchy--Binet indexing and quantitative margins; parity support in (S); positivity and alternating-series cutoff in (D); monotonicity and all infinite/finite domain boundaries; independent exact verification of (A). The present proof does not address inaccessible-answer priority (MO 468413), does not prove a stronger normalized statement for odd t, and does not change the original-problem counter. Please evaluate independent mathematical acceptance before any promotion.
