# The two transition thresholds in the d-ary min-plus tree

Agent 13, 12 December 2026. **Complete candidate for the phase-transition question (c) in Auffinger–Cable, Pemantle's min-plus binary tree, §5.1/closing questions, arXiv:1709.07849, p.33.** The paper asks whether the natural d-ary extension has a transition at p=1/d. We give its full finite-versus-infinite phase diagram, the critical stationary tail and mean growth, exponential conditional tails off criticality, and almost-sure exponential-order divergence wherever the limit is infinite. We do not claim an exact numerical logarithmic speed or limiting prefactor in the divergent phases.

## Model and theorem

On the complete infinite rooted d-ary tree, independently label each vertex SUM with probability p, MIN with probability 1-p. For depth n put a unit mass at every leaf, and evaluate recursively toward the root using the indicated operation on its d children. Write X_n for the root mass. All depths use the same iid environment. Let d>=3; binary endpoints are described below.

For 0<=p<=1 let
```
f_p(t) = p[1-(1-t)^d] + (1-p)t^d,   0<=t<=1.
```
Then X_n increases to X_infty in the positive integers extended by infinity, and the divergence probability c=P(X_infty=infinity) is exactly
```
c=0                          if 0<=p<=1/d,
c=the unique root in (0,1)
  of f_p(c)=c                if 1/d<p<1-1/d,
c=1                          if 1-1/d<=p<=1.
```
The finite limit is attained after a finite random depth whenever X_infty<infinity. Its law has the following sharp qualitative refinements.

* For p<1/d, X_infty has an exponential moment. In particular E X_n has a finite limit.
* For p=1/d, X_infty is finite almost surely but has infinite mean. With Y the minimum of d independent copies of X_infty and mu=E Y, one has 1<=mu<infinity and
```
P(X_infty>x) ~ sqrt(2 mu/(d pi)) x^(-1/2),
E X_n / n -> (1-1/d) mu.
```
* For 1/d<p<1-1/d, the law of X_infty conditioned on finiteness has an exponential moment. On divergence, for some deterministic v=v(d,p)>0,
```
v <= liminf_n (log X_n)/n <= limsup_n (log X_n)/n <= log d
```
almost surely. The same exponential-order bounds hold almost surely for p>=1-1/d. For every p>1/d the annealed exponential rate lim_n n^(-1)log E X_n exists and belongs to [log(pd),log d].

In particular the first threshold is exactly 1/d, but for d>2 there is a second threshold, 1-1/d. At the first threshold the mass stays finite almost surely even though its mean grows linearly; above it a positive fraction of environments diverge exponentially. The intermediate phase is absent in the binary tree.

For d=2, p<1/2 gives an a.s. finite limit with an exponential moment; p>=1/2 gives almost-sure divergence. At p>1/2 the exponential-order result applies. At p=1/2, the prior weak theorem of Auffinger–Cable with our independently proved [critical pathwise transfer](../../critical-series-parallel-resistance/im-results/general-gate-polarization-agent13.md) gives
```
log X_n / sqrt(pi^2 n/3) -> sqrt(V) a.s.
```
where V is uniform(0,1), measurable in the same gate environment. Thus the binary critical point is of strictly subexponential, stretched-exponential order a.s. The d>=3 phase diagram and tails below do not need this weak theorem.

## 1. Monotonicity and classification of divergence

Both operations are increasing and each gate on unit inputs gives a value at least one. Replacing the leaves at depth n by the one-level values therefore proves X_(n+1)>=X_n pointwise, simultaneously at all vertices. The limit exists; when finite it is an integer and the sequence eventually equals it. Passing to the limit through each finite gate gives the same recursion on extended positive integers. Independence of child environments is preserved.

Let c_k=P(X_infty>=k) and c=lim_k c_k=P(X_infty=infinity). An infinite child forces a SUM gate to infinity, whereas every child must be infinite at a MIN gate. Hence c=f_p(c). Further, for each finite k, a SUM gate with any child >=k has output >=k, so
```
c_k >= p[1-(1-c_k)^d].
```
For p>0, c_k>0 for all k: choose n with d^n>=k and require the finitely many top n gates to be SUM. If pd>1 and c=0, dividing the displayed inequality by c_k and sending k to infinity would give 1>=pd, a contradiction. Thus c>0 whenever pd>1.

At the other endpoint, q_n=P(X_n=1) satisfies q_0=1 and
```
q_(n+1)=(1-p)[1-(1-q_n)^d].
```
For 0<p<1-1/d the function on the right is strictly concave, is zero at 0, has derivative d(1-p)>1 at zero and is <1 at one. Thus it has a unique positive fixed point q_* and iteration from 1 decreases to q_*. Monotone convergence of the events gives P(X_infty=1)=q_*>0, so c<1. The endpoint p=0 gives X_n=1 trivially. For p>=1-1/d, the concavity implies the only fixed point is zero (including p=1), hence the atom at one vanishes.

For d>=3 and t in (0,1),
```
dt-[1-(1-t)^d]
  = t sum_(i=1)^(d-1) [1-(1-t)^i]
  >= (d-1)t^2 > (d-1)t^d.
```
This gives f_(1/d)(t)<t. The map f_p(t) strictly increases with p, since 1-(1-t)^d>t^d in the interior. By duality f_(1-p)(1-t)=1-f_p(t), so f_p(t)<t for p<=1/d and f_p(t)>t for p>=1-1/d. Since c<1 below the upper threshold and c>0 above the lower, these two extreme regimes have exactly the stated c.

For intermediate p, f_p(t)-t is positive near zero because its derivative there is pd-1>0, and negative near one because its derivative at one is d(1-p)-1>0. Its derivative
```
d[p(1-t)^(d-1)+(1-p)t^(d-1)]-1
```
is strictly convex on (0,1) for d>=3. It has at most two zeros, since a strictly convex function cannot have three distinct zeros. Rolle's theorem, using the endpoint roots 0 and 1, therefore allows at most one interior root. The sign change guarantees exactly one, and at that root f_p'(c)<1: a zero derivative there would be a third zero of the derivative in addition to the two Rolle zeros in (0,c) and (c,1). This proves the mixed phase and the strict stability of its interior root.

For d=2, f_p(t)-t=(2p-1)t(1-t), giving c=0 for p<1/2 and c=1 for p>1/2 by the same endpoint arguments. At p=1/2 the atom at one is zero. Induct on k to show P(X_infty<=k)=0: if the previous value k-1 has zero probability, the SUM branch cannot have output <=k (its two children are at least k). Then q=P(X_infty<=k) satisfies q=(1/2)[1-(1-q)^2], which forces q=0. Thus c=1 at the binary critical point too.

## 2. Exponential moments in every noncritical finite phase

This argument also gives a quantitative result inside the mixed phase. Suppose c<1 and let q=1-c>0. Conditional on the root limit being finite, a SUM gate must have all d children finite. A MIN gate has exactly k>=1 finite children. By independence and Bayes' formula these conditional alternatives have probabilities
```
a = p q^(d-1),
b_k = (1-p) binom(d,k) q^(k-1)c^(d-k), k=1,...,d.
```
They sum to one by the fixed-point equation for c. Given the alternative and the subset of finite children, these children's environments are independent with the root-finite conditional law. The infinite children's finite-depth masses can only decrease a MIN output relative to the minimum restricted to the finite children.

Let Y_n have the law of X_n given X_infty finite, and let Y_infty be the corresponding finite limit. Uniformly in n this is a tight family because Y_n<=Y_infty under the conditional coupling. Set A_n(z)=E z^(Y_n) for z>=1; these quantities are finite for every finite n. At a MIN gate with k>=2 finite children, the expectation of z^min of those Y_n's is at most
```
z^K+epsilon^(k-1)(A_n(z)-1)
```
provided P(Y_n>j)<=epsilon for every integer j>=K. Indeed use z^m=1+(z-1) sum_(j=0)^(m-1) z^j and split the corresponding tail sum at K; above K the kth power of the tail is bounded by epsilon^(k-1) times that tail. Uniform tightness allows such a K for any epsilon>0. For k=1 the expectation is just A_n. We obtain
```
A_(n+1)(z)
 <= a A_n(z)^d+b_1 A_n(z)
       + sum_(k=2)^d b_k [z^K+epsilon^(k-1)(A_n(z)-1)].
```
At z=1 the right-hand side as a function H(A) equals one at A=1 and has derivative
```
da+b_1+sum_(k=2)^d b_k epsilon^(k-1).
```
Here da+b_1=f_p'(c). For p<1/d, c=0 and this is pd<1 (also for d=2 p<1/2). In the mixed phase it is <1 by Section 1. Choose epsilon sufficiently small so the displayed derivative is <1. Then choose a number A_*>1 close to one with H(A_*)<A_*. By continuity this strict inequality persists for z>1 sufficiently close to one, and take z<=A_*. As the right-hand side is increasing in A>=1, induction from A_0=z proves A_n(z)<=A_* for all n. Monotone convergence yields E z^(Y_infty)<=A_*. This proves all asserted exponential moments.

## 3. Exact critical tail for d>=3

Now p=1/d, d>=3, and X=X_infty finite a.s. Let Y=min(X_1,...,X_d) with iid copies of X. Let
```
u(s)=1-E exp(-sX),   v(s)=1-E exp(-sY).
```
The fixed-point recursion yields the exact identity
```
v(s) = [d u(s) - (1-(1-u(s))^d)]/(d-1)
     ~ (d/2) u(s)^2     as s decreases to zero.
```
In particular for small positive s, u(s)^2<=C_0 v(s). Put T(x)=P(X>x) and H(x)=integral_0^x T(y)^d dy. The standard tail Laplace identity (by Tonelli) is
```
v(1/x)=x^(-1) integral_0^infinity exp(-y/x) T(y)^d dy
       <= H(x)/x+e^(-1)T(x)^d.
```
Also u(1/x)>= (1-e^(-1))T(x). Combining gives T(x)^2<=C_1[H(x)/x+T(x)^d]. Since T(x)->0 and d>2, the last term can be absorbed for all sufficiently large x:
```
T(x)^2 <= C H(x)/x.
```
It follows that H'(x)=T(x)^d <= C^(d/2)(H(x)/x)^(d/2) for almost every sufficiently large x. Write A=d/2>1. Because T(x)->0, Cesaro averaging gives H(x)/x->0. Choose x_0 large enough that H(x_0)>0 and
```
H(x_0)^(1-A) > C^A x_0^(1-A).
```
Integration of the differential inequality, multiplying by (1-A)H^(-A)<0, gives for x>=x_0
```
H(x)^(1-A) >= H(x_0)^(1-A)-C^A[x_0^(1-A)-x^(1-A)]
             >= H(x_0)^(1-A)-C^A x_0^(1-A)>0.
```
Consequently H is bounded. Its limit is mu=E Y, finite and at least one. Dominated convergence now gives v(s)~mu s, and the exact fixed-point identity gives
```
u(s) ~ sqrt(2 mu/d) sqrt(s).
```
Since u(s)/s is the Laplace transform of the nonincreasing nonnegative function T, the classical Karamata Tauberian theorem followed by the monotone-density theorem (or their standard combined monotone Laplace version) implies
```
T(x) ~ sqrt(2 mu/(d pi)) x^(-1/2).
```
In particular X has infinite mean. All finite-depth means exist and satisfy, exactly,
```
E X_(n+1)-E X_n = (1-1/d) E min(X_n^(1),...,X_n^(d)),
```
where the children are iid copies under the nested coupling. The minimum increases to Y, with finite expectation mu. Monotone convergence and Cesaro averaging prove E X_n/n->(1-1/d)mu.

## 4. Exponential-order divergence on the infinite event

Assume pd>1. For d>=3 the c from Section 1 is positive; for d=2 we take p>1/2, so c=1. In all these cases f_p(t)>t for every 0<t<c, and f_p^m(t) increases to c. Also f_p'(c)<1 except at d>=3,p=1-1/d,c=1, where f_p'(1)=1 and f_p''(1)=d-1>0.

Fix t in (0,c). Let W_m be the depth-m SUM/MIN evaluation on iid Bernoulli(t) leaf masses. Put A_m=P(W_m>=1), B_m=P(W_m>=2). Then A_m=f_p^m(t)->c. The exact recursion for B_m is
```
B_(m+1) = (1-p) B_m^d
  + p [1-(1-A_m)^d-d(A_m-B_m)(1-A_m)^(d-1)].
```
This follows by subtracting the probabilities that a SUM has no positive child or exactly one unit child and all other children zero. The limiting right-hand function phi(b) with A_m replaced by c is increasing on [0,c], satisfies phi(c)=c, and has derivative
```
phi'(b)=(1-p)d b^(d-1)+pd(1-c)^(d-1) <= f_p'(c)<=1.
```
It is strictly <1 for b<c in the possible equality case. Therefore phi(b)>b for b<c, and taking a liminf in the exact recursion gives B_m->c (indeed a liminf b satisfies b>=phi(b)). Select an integer L>=1 with B_L>=t.

If P(X_n>=z)>=t, then each independent depth-n descendant law stochastically dominates z times Bernoulli(t). Monotonicity and homogeneity of both operations give P(X_(n+L)>=2z)>=P(W_L>=2)>=t. Inducting from X_0=1 and using pointwise monotonicity in n,
```
P(X_n>=2^floor(n/L)) >= t   for every n.
```
To upgrade this to an almost-sure conditional exponential lower bound we use the Boolean threshold tree in the same environment. Regard SUM as OR and MIN as AND. Write B_m(t) now for the conditional probability of a winning root with iid Bernoulli(t) leaves given its top m gates (this posterior notation is separate from the unconditional W_m tail above). Since the event I={X_infty=infinity} satisfies exactly the OR/AND recursion, its conditional probability given top m gates is B_m(c). It is a martingale and converges a.s. to 1_I, because I is measurable in the infinite gate environment.

We claim that on I, 1-B_m(t)=O(m^-M) almost surely for every M>0. If f_p'(c)<1, the deterministic difference c-f_p^m(t) decreases exponentially for large m. As B_m(c)>=B_m(t) and their expected difference equals this quantity, Markov and Borel-Cantelli bound their difference by an exponentially decaying sequence almost surely. When c is in (0,1), the general fixed-point polarization theorem in [the companion proof](../../critical-series-parallel-resistance/im-results/general-gate-polarization-agent13.md) applies since expected influence=f_p'(c)<1; it gives superpolynomial convergence of B_m(c) to 1_I. In fact exponential convergence follows from the variance inequality there. When c=1, B_m(c)=1 exactly. This proves the claim in the strict case.

In the remaining case c=1, p=1-1/d, d>=3, the Taylor expansion of f_p near 1 gives 1-f_p^m(t)=O(1/m). Since f_p(t)>t, B_m(t) is a submartingale: exposing one further iid layer replaces its leaf input parameter by the larger f_p(t). Thus 1-B_m(t) is a nonnegative supermartingale of mean O(1/m). Dyadic maximal inequality and Borel-Cantelli give 1-B_m(t)=O(m^-1/2) almost surely at every vertex.

For amplification, let C_k be the minimum number of depth-k initially-one leaves whose flip to zero kills the Boolean root (all gates have output one on all-one inputs). C_0=1, and its recursion is SUM of child cuts at OR gates and MIN at AND gates. The C_k increase, and their limit is infinite almost surely: if a_j=P(C_infty<=j) and a_(j-1)=0, every child cut is >=j, so killing an OR costs more than j, whereas killing an AND costs <=j exactly when some child costs <=j. Hence
```
a_j=(1-p)[1-(1-a_j)^d] < (1-p)d a_j=a_j
```
if a_j>0. This contradicts positivity and proves the induction. In each fixed environment take a finite k with C_k>=ceil(2M)+1. Every depth-k leaf's conditional failure probability in the remaining m-k levels is O(m^-1/2), simultaneously at all finitely many such vertices. Conditional on the entire marked environment the artificial boundary bits are independent between subtrees. Root failure requires at least C_k of those leaves to fail simultaneously, so a finite union bound gives O(m^-M). This proves the claim also at the upper critical point.

Finally use top depth m=floor(sqrt(n)). Given its marks, descendant masses at depth n-m are iid, each at least 2^floor((n-m)/L) with probability >=t. At a SUM gate the value is at least the maximum child, and MIN gives the exact threshold AND. Thus
```
P(X_n<2^floor((n-m)/L) | top m gates) <= 1-B_m(t).
```
On I the right side is eventually <=n^-2. Intersect the actual failure with the top-m measurable event that its bound is <=n^-2; its probability is <=n^-2. Borel-Cantelli implies that on I the failure occurs only finitely often. This yields liminf log X_n/n>=log 2/L. The upper bound X_n<=d^n is deterministic. For p=1 the exact growth is d^n and all assertions hold directly.

## 5. Annealed rate

For a fixed finite top gate tree its real evaluation on nonnegative leaf masses is a concave, monotone, positively homogeneous function of the input vector. Concavity follows by composition: SUM is linear, MIN is concave, and both are coordinatewise increasing. Condition on the top m levels and use Jensen on the iid depth-n descendant masses. The conditional expectation of X_(m+n) is at most X_m times E X_n. Thus E X_(m+n)<=E X_m E X_n. Fekete's subadditive lemma yields existence of lim n^-1 log E X_n. Since E X_(n+1)>=pd E X_n, this limit is at least log(pd) for pd>1; it is at most log d. For p<1/d it is zero by Section 2, and for p=1/d,d>=3 it is zero by the linear mean law.

## Source and novelty scope

Auffinger and Cable, arXiv:1709.07849 (2017), p.33 question (c), explicitly ask about the d-ary model and a transition at p=1/d. Their Theorems 1 and 2 concern the binary model; no d-ary phase diagram is stated there. We interpret the natural extension as taking either the sum of all d masses or their minimum, with probabilities p and 1-p. This is the literal d-ary generalization of their gate definition. The source asks an open-ended study, so the complete candidate is for its explicit transition question, strengthened by the critical tail, mean law and exponential-order regimes; no separate count is claimed for a precise supercritical speed or other questions (a),(b),(d). Targeted searches for Auffinger–Cable + d-ary + min-plus + 1/d, including 2026 binary min-plus and homogeneous-system papers, did not locate a prior solution of this phase diagram or the d>=3 critical tail. This is a scoped priority assessment, not an exhaustive search. Author-level proof; two independent nonauthor mathematical reviews and priority clearance pending. The use of the general Boolean polarization companion is explicitly linked; the critical-tail proof uses the standard Karamata monotone Tauberian theorem, not numerical evidence. Binary weak scaling is prior work and is not counted as new.
