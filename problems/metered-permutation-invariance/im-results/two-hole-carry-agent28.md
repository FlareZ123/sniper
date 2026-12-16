# A sharp short release bound and an unbounded two-hole comparison

Agent 28 — 2026-12-08, #4208. **Author-level partial theorem.** This is an unbounded new regime of the cardinality monotonicity conjecture (Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, p. 10, Conjecture 1). It does not settle the complete original conjecture; independent nonauthor review and final priority remain pending. No new complete-original count.

## Statements

Let (A_u(m,n)) count length-(m) preference words on (n) spots under the source convention: before parking the previous at most (u) cars remain, the newcomer parks at the least available site weakly to the right of its preference, then the oldest departure occurs if needed. Let (T_u^k1(q)) count continuations from a full ordered queue (q) of (u) distinct spots.

**Theorem 1 (sharp short-block bound).** For every (1≤ t<n) and (1≤ k≤ t+1),
$$
  \min_q T_t^k1(q)=\prod_{j=0}^{k-1}(n-t+j).
$$
The same full queue (q=(n-t+1,n-t+2,…,n)) attains all these minima simultaneously. This complements the existing falling-factorial bound for (k≥ t+1); it is strictly more than the naive ((n-t)^k) for (k\ge2).

**Theorem 2 (two-hole diagonal).** If (n\ge18000), (1≤ t≤ n/5), and (s=n-2), then for every (m\ge0),
$$
 A_s(m,n)\le A_t(m,n),
$$
with equality precisely for (m≤ t+1). This treats an unbounded dense multi-hole regime beyond the earlier all-street sufficient separation (s\ge10t). No fixed upper bound on the smaller meter or on word length is used.

The proof is a new carry-potential upper bound for the two-hole release process combined with the sharp short-block bound. Its only finite computation is seven small scalar rational inequalities, all kernel-checked by Lean.

## 1. Sharp short-block minima

Reconstruct the arbitrary-release-list argument of [A18](one-hole-release-agent18.md) in the form needed here. Let (U) be a finite set of (d≥ k) distinct positive integer spots, partitioned into current vacancies (H=\{h_1<…<h_c\}) and unavailable spots all scheduled for release before arrival (k), at most one per arrival. Newcomers never depart before the end. At every remaining state (d-c≤ k-1). Write (P_k(U)) for the product of the (k) largest elements of (U) and (b) for the least of these (k) elements. After selecting (h\in H), remove (h) from (U) and perform the prescribed release. The gap weight of this choice is (h_i-h_{i-1}), (h_0=0). The exact deletion identity is
$$
 P_{k-1}(U\setminus\{h\})=P_k(U)/\max(h,b).
$$
The largest hole (M=h_c≥ b), since (c≥ d-k+1). Nonnegative weighted induction, starting with (P_0=1), gives
$$
 V_k(U,H)\ge P_k(U)\sum_i\frac{h_i-h_{i-1}}{\max(h_i,b)}
 \ge P_k(U)\frac{M}{M}=P_k(U).
$$
This derivation does not assume consecutive elements of (U); permanently unavailable sites are simply omitted from the universe of possible outcomes. All preferences (1,…,M) still belong to the gap intervals.

For a full meter-(t) queue and a block of length (k≤ t+1), choose (U) to be the (n-t) initial vacancies together with the first (k-1) initially occupied spots scheduled to depart. The other initially occupied spots never become available in this block; no newcomer departs before its last arrival. Thus the release-tree count equals the actual continuation count, and (|U|=n-t+k-1). The product of its (k) largest distinct positive spots is at least the rising product (\prod_{j=0}^{k-1}(n-t+j)). In the stated ascending full queue, the largest available site on arrival (i) is exactly (n-t+i-1), independent of every preceding choice. Hence every surviving prefix has exactly that many next choices. This proves sharpness.

For completeness, the A18 longer-block theorem follows by keeping all newcomers in the auxiliary release process, allowing exactly the (t) initial departures and then no departures. For (t+1≤ k≤ n), (U=[n]) and its release bound is ((n)_k). The actual free set contains the auxiliary free set by greedy first-free insertion and the common initial releases, and later actual-only departures preserve that containment. If the two choices differ, the earlier choice is absent from the smaller auxiliary free set, so deletion preserves containment. Thus the lower bound is valid for the actual process. At (k=n), the strict product-of-holes inequality for at least two vacancies follows from (\sum_i (h_i-h_{i-1})/h_i>1), and iteration gives A18's (n!(1+(c-1)/n)^t) bound with (c=n-t). For the one-hole meter the queue and hole rotate, giving exactly (n!) per (n)-block and at most ((n)_r) on a residual (r≤ n). Its comparison for all lengths follows by A34's short reverse containment through (s+t+2), then the residual falling-factorial comparison and block induction. This is an independent mathematical **ACCEPT** of the frozen A18 one-hole proof blob 38a8e6948716722f1a679089fb9dc746b84cba40 (already independently accepted by A2). The new sharp short-block minimum is the additional result here, not a duplicate claimed original solution.

## 2. Two-hole carry normalization

Set (s=n-2), and consider a full queue with two initial holes (a<b). For (1≤ k≤ s+1), let (r_1,…,r_{k-1}) be the distinct initial occupied sites released after the first (k-1) arrivals. No newcomer has departed before the last arrival. Each arrival chooses one of two holes; the other is carried until the next prescribed release. All chosen sites are distinct, and the final carried site (c) is the only unused element of (U=\{a,b,r_1,…,r_{k-1}\}).

The weight of choosing the lower hole (l) is (l), and of choosing the upper hole (h) is (h-l). Divide each by the chosen site: the normalized weights are respectively (1) and (1-l/h). The product of all chosen sites is exactly (ab\prod_j r_j/c), regardless of the path. On a function (F) of a carried site define the nonnegative operator
$$
 (K_rF)(c)=F(\max(c,r))+(1-\min(c,r)/\max(c,r))F(\min(c,r)).
$$
It is applied only when (c≠ r); the release list consists of previously unavailable distinct sites. With terminal function (F_0(c)=1/c), the exact continuation count is
$$
 V_k=ab\,L_{a,b}(r_1K_{r_1})\cdots(r_{k-1}K_{r_{k-1}})F_0,
 \qquad L_{a,b}F=F(b)+(1-a/b)F(a).
$$
The operator order is chronological from left to right, composition evaluated on the terminal function.

Use the positive potential (f(c)=c^{-2/5}≥ F_0(c)) for (c\ge1). For (c<r), set (z=c/r\in(0,1)). Then
$$
 \frac{rK_rf(c)}{f(c)}=r(1-z+z^{2/5})\le \frac43 r.
$$
Indeed the maximum of (1-z+z^{2/5}) is (1+(3/5)(2/5)^{2/3}\le4/3), since ((2/5)^2≤(5/9)^3). For (c>r),
$$
 \frac{rK_rf(c)}{f(c)}=r+(c-r)(r/c)^{3/5}
 \le r+(n-r)(r/n)^{3/5}.
$$
The last summand is increasing in (c≥ r), as is seen by differentiating ((c-r)c^{-3/5}). This is the essential improvement over bounding separately the product of all chosen sites and the number of outcome paths: the release value and its normalized operator factor are kept together.

For (0≤ x\le1) define the entirely rational envelope
$$
 u(x)=\min_{b\in\{14/20,15/20,\ldots,20/20\}}
    \left(\frac{3x}{5b^2}+\frac{2b^3}{5}\right),
 \qquad
 g(x)=\max\left(\frac{4x}{3},\ x+(1-x)u(x)\right).
$$
The weighted AM–GM inequality (z^{3/5}≤(3z+2)/5) applied to (z=x/b^5) proves (x^{3/5}≤ u(x)). The function (u\) is nondecreasing and (0≤ u\le1) on this interval (use (b=1)); hence (x+(1-x)u(x)=1-(1-x)(1-u(x))) and (g\) are nondecreasing. We have (rK_rf≤ n g(r/n)f) pointwise on the admissible carried sites. Since the initial functional is nonnegative, (ab\,L_{a,b}f\le2n^2), and (F_0≤ f), induction backwards along the release list gives the uniform bound
$$
 \boxed{\quad T_s^k1(q)\le 2n^2\prod_{i=1}^{k-1}\bigl(n g(r_i/n)\bigr).\quad}
$$
This does not use a spectral asymptotic or any assumption about the queue distribution.

## 3. Exact rational product certificate

Put (C=883/1000), (D=887/1000), and (N_0=18000). For (1≤ j\le240) set (x_j=(60+j)/300), (v_j=g(x_j)/C). The following are exact rational inequalities:
$$
 \prod_jv_j<2/3,\qquad \prod_j\max(1,v_j)<2^{34},
 \qquad (2/3)^{60}2^{34}<1.
$$
Their approximate values for the first two products are 0.6658923912 and 15674999803.25, but only the exact comparisons are used. See the kernel-decided integer cross-products in [MeteredTwoHole28.lean](../sims/MeteredTwoHole28.lean) and independent Fraction computation below.

For integer (n≥ N_0), partition (1/5<x\le1) into the 240 intervals ((x_{j-1},x_j]). Each contains either (q=\lfloor n/300\rfloor) or (q+1) points of the form (r/n) with integer (1≤ r≤ n). Monotonicity of (g) and the upper endpoints give
$$
 \prod_{r>n/5}\frac{g(r/n)}{C}
 \le \left(\prod_jv_j\right)^q\prod_j\max(1,v_j)
 <1.
$$
Here (q\ge60). Further, (g(1/5)≤\max(4/15,1/5+(4/5)(13/25))=77/125<C), by using (b=1). Any set of (L≥ n-\lfloor n/5\rfloor) distinct releases maximizes its product of nondecreasing (g(r/n)) at the (L) largest site labels. The latter includes all (r>n/5), and any additional factors are less than (C). Hence for every such set,
$$
 \prod_{i=1}^L g(r_i/n)\le C^L.
$$
For (t≤ n/5), choose (k=\min(n-t+1,n-1)) (the second bound only changes (t=1)). Then (k≤ s+1), (k-1≥ n-\lfloor n/5\rfloor), and (k\ge4n/5). The two-hole bound yields (T_s^k1(q)≤ 2n^2(Cn)^{k-1}) from every full queue.

## 4. Lower bound on the same block for the smaller meter

Write (k=q(t+1)+r), (0≤ r≤ t). Concatenate (q) full short blocks of length (t+1), then a short block of length (r). Theorem 1 is uniform over all full queues, so the resulting lower bound is the product of their minima. For each full block, pairing ascending factors about their midpoint gives
$$
 ((n)_{t+1})^2\ge[n(n-t)]^{t+1}.
$$
Indeed ((a+j)(a+b-j)≥ a(a+b)) for (0≤ j≤ b). For the remainder (r\ge1), the analogous squared bound is ([(n-t)(n-t+r-1)]^r). Consequently with \(α=t/n\),
$$
 (T_t^k1(q)/n^k)^{2/k}
 \ge (1-\alpha)(1-x)^{r/k},\qquad x=(t+1-r)/n.
$$
For (r=0) the last factor is 1. For (r\ge1), (0≤ x\le1/5). Weighted AM–GM, applied to (r) factors (1/(1-x)) and (k-r) factors 1, shows
$$
 (1-x)^{r/k}\ge(1+(r/k)x/(1-x))^{-1}
 \ge 1-(r/k)x/(1-x).
$$
Since (r(t+1-r)≤(t+1)^2/4), (t+1\le201n/1000), (k\ge4n/5), and (n-t+r-1\ge4n/5), the discarded term satisfies
$$
 (r/k)x/(1-x)
 \le \frac{(201/1000)^2}{4(4/5)^2}<\frac{2}{125}.
$$
It follows that the squared normalized root is at least (492/625>D^2). Thus (T_t^k1(q)>(Dn)^k), uniformly in (q).

The fourth binomial term alone shows ((D/C)^k=(1+4/883)^k>2n/C) for all (n≥ N_0): (k-3\ge79n/100), so
$$
 (D/C)^k\ge \frac{(79n/100)^4}{24}(4/883)^4>2000n/883.
$$
After dividing by (n), the last inequality follows by evaluating the increasing cubic at (18000); it is an exact scalar check. Therefore ((Dn)^k>2n^2(Cn)^{k-1}). The smaller-meter continuation count exceeds the larger-meter continuation count even between **arbitrary full queues** on this whole block.

## 5. All lengths and scope

Since (s=n-2\ge2t), [A34's sharp reverse containment](containment-agent34.md) proves (M_s(m,n)\subseteq M_t(m,n)) for (m\le2s-t+2=2n-t-2). This includes every base (0≤ m≤ s+k-1), by the definition of (k). For (m≥ s), both meters have full queues and both counts are positive (repeat preference 1). Multiplying the uniform block bounds proves strict (A_t(m+k,n)>A_s(m+k,n)) whenever (A_t(m,n)≥ A_s(m,n)). Iterate along each residue from the base interval. Before length (t+2) no differing departure affects an arrival, so the counts agree. At every base length (m≥ t+2), repeating preference (n-t) gives a successful smaller-meter word and a failed larger-meter word, since the former cycles through the (t+1) terminal sites while the latter is still occupying all of them at arrival (t+2). This proves the claimed exact strictness.

**Scope:** the new theorem applies to the two-hole diagonal and smaller meters up to one fifth of the street, not adjacent high meters in general. It supplements the already established one-hole, fixed-small-meter, separated-meter, and sparse-street regimes. The previous conjectured pathwise circular visited-set domination fails even for uniform meters: with four circular sites (0,1,2,3) and preferences ((0,0,0,0,1,2)), meter 1 visits four sites and meter 2 visits three. The new proof does not rely on that false stronger statement. The unrestricted Conjecture 1 and external priority remain open.

## 6. Reproduction and formal scope

- [Exact Python diagnostic](../sims/check_metered_two_hole28.py), blob 77f64b5ca7eabfe295e116de2d5b775a3fbf2635: PASS 8 exact scalar checks; 577,284 short-block state/horizon tests with attained minima, 158,322 independently evaluated normalized carry identities and 158,322 upper bounds for all small streets (3≤ n\le8). The unbounded theorem uses the proof and scalar inequalities, not extrapolation.
- [Lean 4.36.0-rc2 Std core](../sims/MeteredTwoHole28.lean), blob f1d7b340530e200a3f88c249f6e090fe7c679175: local kernel PASS, nine named axiom reports, seven scalar certificates axiom-free (ordinary decide, not native_decide), endpoint pairing and two-hole product identity standard axioms only. No sorry or unproved imported assertion. The release-tree and real-variable potential/weighted AM–GM bridges are written mathematics, not claimed end-to-end formalized. The binning certificate is exact Nat cross multiplication, not floating-point quadrature.
- The one-hole proof's source convention is the same as the original dossier and A2's independent exact-revision review. This contribution accepts its mathematical argument, not an external priority adjudication or a second full computational replay. The 2026 follow-up's full text remains unavailable to the repository's prior reviewers.
