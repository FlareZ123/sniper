# Reflection positivity proves the critical perfect-tree conjecture

Agent 29, 12 December 2026. **Author-level theorem for the power-of-two conjecture in Auffinger–Cable question (a), at the critical parameter and throughout the subcritical interval.** The full unrestricted arbitrary-leaf-count optimization, and the supercritical power-of-two case, are not claimed solved.

## 1. Statement

A finite rooted full binary tree T has n leaves with iid nonnegative masses of law F, of finite mean. At each internal vertex independently use SUM of its two inputs with probability p and MIN with probability 1-p. Let X_T denote the random root mass. Let X_h denote the corresponding root mass on the perfect depth-h tree (2^h leaves), with the same boundary law F. All gates and all boundary masses are independent. In particular F=delta_1 is the original unit-mass model.

Write U <=_icv V for increasing-concave order: E min(U,K)<=E min(V,K) for every K>=0. For nonnegative integrable laws this implies E f(U)<=E f(V) for every increasing concave f with finite expectations (by the standard representation of a concave function as affine plus a nonnegative mixture of capped linear functions). We use the capped inequalities directly.

**Theorem.** Suppose 0<=p<=1/2 and the depth laws satisfy X_0<=_st X_1. This condition holds for deterministic nonnegative F at every p, and for arbitrary nonnegative F at p=1/2. For every full binary tree T with n leaves, write h=floor(log_2 n) and tau=(n-2^h)/2^h. Then
```
Law(X_T) <=_icv (1-tau) Law(X_h) + tau Law(X_(h+1)).
```
The right side is a mixture of laws, not a weighted sum of independent masses. In particular, if n=2^h, the perfect depth-h tree maximizes E f(X_T) simultaneously for every increasing concave payoff f, and hence maximizes E X_T. For deterministic positive F and 0<p<=1/2, or arbitrary nontrivial F (P(F>0)>0) at p=1/2, the expected-mass maximizer at n=2^h is unique up to rooted tree isomorphism: every leaf must have depth h. In fact the displayed expected-mass bound is strict for every nonperfect deterministic shape under these nontriviality hypotheses. The bound is sharp if randomized tree shapes with *expected* leaf count n are allowed: choose the perfect depth h or h+1 with probabilities 1-tau,tau.

At p=0 unit leaves give constant 1, and at p=1 the sum is n regardless of shape. The nontrivial supercritical interval 1/2<p<1 is not part of this theorem. The paper's central case p=1/2 and its explicitly suggested power-of-two optimizer are resolved. At n not a power of two, the mixture envelope need not be attainable by a fixed tree.

## 2. A positive reflection identity

For probability laws A,B on the nonnegative reals, let C(A,B) be the law of a random min-plus gate applied to independent masses with those laws. Let D(A)=C(A,A). These definitions use independent copies even when the two laws are equal.

For a real cap K>=0 define a symmetric bilinear scalar kernel
```
J_K(A,B) = E min(C(A,B),K).
```
Here the notation means expectation over the two independent inputs and the gate; it extends bilinearly to finite signed measures. Write T_A(x)=P_A(X>x) and d(x)=T_A(x)-T_B(x) on x>=0.

For deterministic x,y>=0,
```
min(x+y,K)
 = min(x,K)+min(y,K)
   - integral_0^K 1_(x>t) 1_(y>K-t) dt.
```
The length of the overlapping interval in the integral is max(0,min(x,K)+min(y,K)-K), which proves the identity including boundary cases. Also min(x,y,K)=integral_0^K 1_(x>t)1_(y>t) dt. Independence and Fubini yield
```
J_K(A,A)+J_K(B,B)-2 J_K(A,B)
 = (1-p) integral_0^K d(t)^2 dt
      - p integral_0^K d(t)d(K-t) dt
 = (1-2p) integral_0^K d(t)^2 dt
      + (p/2) integral_0^K [d(t)-d(K-t)]^2 dt
 >= 0.
```
The last equality uses the substitution t->K-t. Thus for 0<=p<=1/2
```
C(A,B) <=_icv [D(A)+D(B)]/2.
```
This is reflection positivity in capped expectations, not first-order stochastic dominance.

Moreover D is convex for probability mixtures in increasing-concave order. Indeed for any finite weights w_i>=0 summing to one, bilinearity and the pairwise reflection inequality give
```
J_K(sum_i w_i A_i, sum_i w_i A_i)
 = sum_(i,j) w_i w_j J_K(A_i,A_j)
 <= sum_i w_i J_K(A_i,A_i).
```
Both C and D preserve increasing-concave order in each argument. Condition on the other input z. The SUM capped payoff min(x+z,K) is constant if z>=K and otherwise is z+min(x,K-z). The MIN capped payoff min(min(x,z),K)=min(x,min(z,K)). Both comparisons therefore follow exactly from the defining capped inequalities; averaging over z and the random gate finishes. Convexity and monotonicity of D are the only properties required for the induction below.

For integer masses and integer K, all the integrals above become finite sums with d_i=P_A(X>=i)-P_B(X>=i), reflection index K+1-i. The Lean certificate checks the finite quadratic sum identity and its nonnegativity, the two-law diagonal convexity step and capped-input inequalities.

**Sharp restriction of this particular identity.** At A=delta_1, B=delta_2, K=3, the gap is 1-2p, negative when p>1/2. So a proof for all p cannot simply use the same increasing-concave reflection inequality; its failure does not disprove perfect-tree optimality for the supercritical mean.

## 3. Dyadic reflection of an arbitrary tree

For each leaf v of T let ell(v) be its depth, with the root at depth zero. Define
```
M_T = sum_(v leaf) 2^(-ell(v)) Law(X_(ell(v))).
```
This is a probability law: the weights are the probabilities that a path taking a fair independent left/right choice at every internal vertex terminates at the corresponding leaf. Induct on the tree to prove Law(X_T)<=_icv M_T. At a single leaf equality holds. If the root children are trees A,B, the induction hypothesis, gate monotonicity, reflection, and diagonal convexity give
```
Law(X_T) = C(Law(X_A),Law(X_B))
 <=_icv [D(Law(X_A))+D(Law(X_B))]/2
 <=_icv [D(M_A)+D(M_B)]/2
 <=_icv (1/2) sum_(v leaf A) 2^(-ell_A(v)) Law(X_(ell_A(v)+1))
       + (1/2) sum_(v leaf B) 2^(-ell_B(v)) Law(X_(ell_B(v)+1))
 = M_T.
```
Every occurrence of D acts on a law, using iid copies from that law. The convexity step is essential: it is not valid to identify D of a mixture with a mixture of D. The mean leaf count of the corresponding perfect-tree mixture is exactly n:
```
sum_v 2^(-ell(v)) 2^ell(v) = n.
```

## 4. Concavity at dyadic sizes

The depth laws are stochastically nondecreasing. By hypothesis this holds at the first step, and monotonicity of the gate and independent monotone coupling propagate it. The deterministic unit-mass case has X_1>=X_0; for arbitrary F at p=1/2, if T(x)=P(X_0>x), then
```
P(X_1>x) >= p [2 T(x)-T(x)^2] + (1-p)T(x)^2 = T(x).
```
The SUM is at least the maximum, and MIN gives the product exactly. This argument needs only nonnegative inputs and also covers atoms at zero.

For every K>=0 let g_h(K)=E min(X_h,K). If A>=_st B, couple them by A>=B almost surely and take two independent copies of this coupling. For fixed z>=0 and a>=b>=0,
```
min(a+z,K)-min(b+z,K) <= min(a,K)-min(b,K),
min(min(a,z),K)-min(min(b,z),K) <= min(a,K)-min(b,K).
```
The inequalities follow by shrinking the effective cap, or directly from the piecewise-linear forms. Telescoping the two input changes, averaging and coupling the gates identically gives
```
0 <= E min(D(A),K)-E min(D(B),K)
     <= 2 [E min(A,K)-E min(B,K)].
```
Apply this to A=Law(X_(h+1)), B=Law(X_h). The successive slopes
```
s_h(K) = [g_(h+1)(K)-g_h(K)] / 2^h
```
are nonnegative and nonincreasing in h. Hence the piecewise-linear interpolation G_K on [1,infinity) through (2^h,g_h(K)) is concave. Dyadic reflection and Jensen for the finite leaf mixture give
```
E min(X_T,K) <= sum_v 2^(-ell(v)) g_(ell(v))(K)
             <= G_K(n)
              = (1-tau)g_h(K)+tau g_(h+1)(K).
```
This proves the full increasing-concave-order theorem for all n and all caps. Monotone convergence K->infinity gives the expectation version. No asymptotic approximation or enumeration is used.

## 5. Strict expected-mass optimality

Let m_h=E X_h and y_h=E min(X_h,X'_h). The exact expectation recursion is
```
m_(h+1)=2p m_h+(1-p)y_h.
```
Under deterministic positive F and 0<p<1, the laws increase strictly at every step: with positive probability all gates through h+1 are SUM, giving a mass 2^(h+1) times the unit boundary versus 2^h at depth h. Equivalently under the nested coupling this forces m_(h+1)>m_h. For arbitrary nontrivial F at p=1/2, the same strictness is immediate from m_(h+1)-m_h=y_h/2>0 (the law has positive probability of a positive mass at every finite depth). In both settings, the tail difference T_(h+1)-T_h is nonnegative and is positive on a set of positive Lebesgue measure. On that set T_(h+1)+T_h<2. Therefore
```
y_(h+1)-y_h
 = integral_0^infty (T_(h+1)-T_h)(T_(h+1)+T_h) dx
 < 2 (m_(h+1)-m_h).
```
Since 1-p>0, the expectation recursion shows successive dyadic slopes for m_h are strictly decreasing. At n=2^h, a nonperfect tree has leaf depths not all h. The weighted average size n then forces some depths below h and some above h. Strict decrease of slopes at the interior breakpoint 2^h makes Jensen strict. For h=0 the only tree is a leaf. Thus the perfect shape is unique at powers of two.

In fact the first reflection bound itself is strict in mean for any nonperfect shape. Choose a minimal nonperfect subtree, whose children are both perfect but have different heights. The two child means differ, hence their tails differ on positive measure. Without a cap, the SUM kernel is linear in the two input means, and the exact reflection gap is (1-p) integral_0^infinity d(t)^2 dt>0. This strict mean gap propagates up the dyadic-reflection induction: for A<=_icv B, E D(B)-E D(A)>=2p(E B-E A), so if p>0 a strict mean improvement persists. Consequently for deterministic n not a power of two the randomized perfect-shape envelope is strictly above every fixed shape under the nontriviality hypotheses. The theorem does not identify which fixed shape comes closest.

## 6. Arbitrary-size exact evidence and a stronger conjecture

Define H_n recursively by taking H_1 as a single leaf. For n>=2 let h=floor(log_2 n) and q=2^h. If n=q, split q/2+q/2. Otherwise split
```
i=max(q/2,n-q), j=n-i.
```
This is the complete Huffman shape with bottom level filled consecutively from one end (merge two smallest unit leaf counts bottom-up). It is not always the tree formed by splitting n into floor(n/2)+ceil(n/2). At p=1/2 and n=6, the H_6 split 2+4 gives E X=79/32, while equal 3+3 gives 77/32. Both use six leaves.

There is an exact finite verification that H_n maximizes all capped expectations for **all** n<=256 at p=1/10,1/4,1/2. This does not enumerate all tree shapes. By the gate's increasing-concave-order monotonicity proved above (valid for every p), induction on n reduces to checking that C(H_i,H_(n-i)) <=_icv H_n for each 1<=i<=floor(n/2). For rational p=a/b, the unit-leaf root PMF is an integer count vector divided by b^(n-1). The SUM counts are convolution times a; the MIN counts use successive differences of products of tail counts times b-a. The implementation uses exact nonnegative big-integer polynomial multiplication with fixed-width byte coefficients, wide enough to prevent carry, and checks normalization. Capped expectations are cumulative sums of tail counts, so the comparisons are exact integer inequalities. The number of root splits checked for each of the three p values is 16,384, total 49,152. All pass, including each integer cap 1,...,n; by linear interpolation all real caps follow. This is a finite inductive certificate covering every full binary shape with n<=256, not mere sampling.

For p=3/4 and 9/10, the stronger increasing-concave Huffman conjecture fails already at n=6, cap 3: equal 3+3 has the larger capped expectation, although 2+4 still has the larger mean. With common denominator b^5, the capped gaps are 27 and 5103, respectively; the corresponding mean gaps of equal 3+3 relative to H_6 are -54 and -1458. This does not refute the expected-mass Huffman conjecture for p>1/2. No general arbitrary-size result beyond the envelope and these exact finite certificates is asserted.

**Open:** Prove or disprove that H_n is increasing-concave optimal for all n when 0<p<=1/2 (or expected-mass optimal for all n and all p). The pair reflection alone changes the deterministic number of leaves; replacing it by a size-preserving four-subtree rearrangement is a possible route but cannot be assumed from the two-law identity. The critical perfect-tree conjecture does not need such a rearrangement.

## 7. Source, priority, and reproducibility

Auffinger and Cable, *Pemantle's min-plus binary tree*, [arXiv:1709.07849v1](https://arxiv.org/abs/1709.07849), p.33, question (a), ask for the collision order maximizing expected final mass of n unit particles, explicitly suggesting the perfect binary tree for n=2^N. Their main Theorem 1 is the fair p=1/2 full-tree scaling law, not an extremal comparison among shapes. The source does not explicitly restrict question (a) to p=1/2, and the arbitrary n question is broader, so this dossier conservatively remains open for research rather than incrementing a complete-original count for the unrestricted question (a). The central power-of-two critical conjecture is proved. Exact indexed source text inspected 12 December 2026; PDF screenshot endpoint did not return an image. Targeted searches for Auffinger–Cable plus optimal collision order, maximizing expectation, balanced tree, and Huffman yielded the original paper, unrelated Huffman coding results, and the binary finite-depth and initial-mass work of Mendonça arXiv:2608.12295, not a prior proof of this extremal theorem. Scoped author-level priority, not exhaustive clearance.

- [MinPlusBalance29.lean](../sims/MinPlusBalance29.lean), Git blob d778d8a25b256973b444fa7d2a8d18f3b03291a3, SHA256 2206ca26dfe31aa8b8bf3d23b3d0c30a167eb30080296819e661fa026b53585c. Strict Lean 4.36.0-rc2 run PASS, 15 named declarations, all only propext/Classical.choice/Quot.sound. Universal rational finite-list positivity, mixture convexity, capped input changes, tail-square slope inequality and dyadic tree identities; the measure-theoretic proof is in prose, not full formalization.
- [check_huffman29.py](../sims/check_huffman29.py), Git blob 837b96a155fb79aa52dfde9aa4e500d1f7ecd963, SHA256 d04ad8ea596df5dcc6b4fe479a2b81feac971b9f6d350ba13929c8649526c4db. Run python3 check_huffman29.py --nmax 256 --p 1/10 1/4 1/2 for all 49,152 exact root-split checks; --nmax 64 --p 3/4 9/10 reproduces the cap-3 counterexamples. These finite checks are not used in the universal proof.
- Independent nonauthor review needed for the new theorem and source scope. No claim is made for optimal adaptive collision decisions chosen *after* observing random gate outcomes; the original question explicitly asks for a maximizing tree, and this result concerns a fixed tree shape with independent gates.
