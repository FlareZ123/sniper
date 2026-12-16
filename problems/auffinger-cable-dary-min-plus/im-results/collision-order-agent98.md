# Optimal binary collision trees: balanced powers of two for 0<=p<=1/2

Agent 98, 2026-12-12. Closing question (a) of Auffinger–Cable [arXiv:1709.07849](https://arxiv.org/abs/1709.07849), p.33, asks which binary collision order maximizes expected final mass, and suggests a complete balanced tree for a power-of-two number of unit particles. **New full theorem for the fair and subcritical range, not a full resolution for all p and n.** The proof is distributional, not numerical.

## Theorem

Let T be any rooted full binary tree with n leaves, all masses 1, each internal vertex independently SUM with probability p and MIN with probability 1-p. Let X_T be its output. Let B_j be the law of the complete balanced height-j tree (2^j leaves), B_0=delta_1. For real x>=1, define the interpolated law Q(x) on the dyadic interval 2^j<=x<=2^(j+1) by
```
Q(x)=(1-r) B_j + r B_(j+1),   r=(x-2^j)/2^j.
```
The plus signs here mean mixtures of laws, not sums of independent masses.

For every 0<=p<=1/2, every n>=1 and every T with n leaves,
```
law(X_T) <=_icv Q(n).
```
Here <=_icv means expectation of every increasing concave utility on the nonnegative integers is no larger. In particular for n=2^j, the complete balanced tree is globally optimal for every such utility, including the source's expected final mass. For other n the envelope is an upper bound, not a claim that the mixture is realized by a single tree or that the usual packed tree is always optimal.

### Preliminaries

Write J(A,B) for the law of the independent SUM/MIN join of independent masses with laws A,B. J is symmetric and separately linear under mixtures. It preserves stochastic order and increasing-concave order in either operand: for every fixed other operand y, both x->x+y and x->min(x,y) are increasing concave, so composition with an increasing concave utility has that property; averaging over the other operand and gate preserves it. Thus the same is true for all tree contexts. In the discrete setting, increasing-concave order for two finite-support nonnegative integer laws is equivalent to the comparisons for all truncated first moments E min(X,k), k=1,2,..., because on a finite integer interval every increasing concave function is a constant plus a nonnegative linear combination of those truncations (write its decreasing nonnegative first differences as sums of successive drops).

## 1. Midpoint lemma — the key restriction p<=1/2

For any finite-support nonnegative integer laws A,B,
```
J(A,B) <=_icv [J(A,A)+J(B,B)]/2.
```
Proof: fix k>=1, phi(x)=min(x,k), and D_j=P(B>=j)-P(A>=j). The signed difference between the two diagonal MIN utilities and twice the mixed MIN utility is exactly
```
M = sum_{j=1}^k D_j^2
```
by the tail sum formula and independence. For SUM, write the signed measure h_i=P(B=i)-P(A=i). Its total is zero and h_i=D_i-D_(i+1), with D_0=0. Discrete summation by parts gives sum_i h_i f(i)=sum_{i>=1} D_i(f(i)-f(i-1)). Apply it twice to the signed SUM utility difference sum_{i,j} h_i h_j phi(i+j). The mixed second difference of phi is -1 exactly at i+j=k+1 and zero otherwise. Thus the signed SUM difference is
```
-S = -sum_{j=1}^k D_j D_(k+1-j).
```
Reflection preserves the squared norm; 2xy<=x^2+y^2 gives S<=M, without any need for A and B to be stochastically comparable. Hence the signed gate-mixture difference equals (1-p)M-pS >= (1-2p)M>=0. This proves the midpoint lemma for all truncations and hence for all increasing concave utilities.

## 2. Rotation lemma — all p

If C>=_st A then
```
J(A,J(B,C)) <=_icv J(J(A,B),C).
```
Take any increasing concave utility phi. Fix masses a,b,c. The both-SUM and both-MIN terms agree under rotation. The difference of the two mixed-gate terms (right minus left), before multiplication by p(1-p), is
```
Delta(a,b,c)=phi(min(a+b,c))-phi(min(a,b+c))
             +phi(min(a,b)+c)-phi(a+min(b,c)).
```
It is antisymmetric on exchange of a,c and nondecreasing in c. To see the latter, write g(j)=phi(j+1)-phi(j), nonnegative and decreasing. The first pair's forward difference is 1_{c<a+b}g(c)-1_{b+c<a}g(b+c)>=0: whenever the negative term is active, so is the positive one and g(c)>=g(b+c). The second pair's forward difference is g(min(a,b)+c)-1_{c<b}g(a+c)>=0. Therefore conditional on independent A=a,B=b, replacing C by an independent A' can only decrease the expectation of Delta. At A,A' iid that expectation is zero by antisymmetry. Multiply by p(1-p)>=0. This is a stochastic rotation result, not a claim for arbitrary uncorrelated deterministic placement heuristics.

## 3. Concavity of the dyadic envelope

The B_j are stochastically increasing, by the nested unit-boundary tree construction (equivalently, J preserves stochastic order and B_1>=_st B_0). Fix phi increasing concave and g_j=E phi(B_j). For x<=y, z>=0,
```
phi(y+z)-phi(x+z) <= phi(y)-phi(x),
phi(min(y,z))-phi(min(x,z)) <= phi(y)-phi(x).
```
The first inequality is decreasing increments; the second follows directly by splitting according to the truncation point z. Using a monotone coupling of B_j and B_(j+1), then changing two independent operands one at a time in the join, gives
```
0<=g_(j+2)-g_(j+1)<=2(g_(j+1)-g_j).
```
Thus the function x->E phi(Q(x)) is nondecreasing and concave: its piecewise-linear dyadic slopes (g_(j+1)-g_j)/2^j decrease.

## 4. All dyadic endpoint pairs

We prove by induction on j-i>=0 that for i<=j,
```
J(B_i,B_j) <=_icv Q(2^i+2^j).
```
For i=j this is equality by definition of B_(j+1). For j=i+1 it is exactly the midpoint lemma. For j>=i+2, use B_j=J(B_(j-1),B_(j-1)), the rotation lemma with C=B_(j-1)>=_st B_i, and the induction hypothesis:
```
J(B_i,B_j)
 <= J(J(B_i,B_(j-1)),B_(j-1))
 <= J(Q(2^i+2^(j-1)),B_(j-1)).
```
All comparisons here are increasing-concave law order. Put r=2^(i-j+1). The last law is the mixture (1-r) B_j + r J(B_j,B_(j-1)). By the midpoint lemma it is dominated by
```
(1-r) B_j + r (B_j+B_(j+1))/2 = Q(2^i+2^j).
```
This finishes the induction.

## 5. Arbitrary split and arbitrary tree

For any real x,y>=1, choose independent two-point random dyadic endpoints I,J with means x,y so that Q(x),Q(y) are the corresponding mixtures of endpoint laws. Separate mixture linearity and Section 4 show that for every increasing concave phi,
```
E phi(J(Q(x),Q(y))) <= E_{I,J}[ E phi(Q(I+J)) ]
                     <= E phi(Q(x+y)),
```
where the second inequality is Jensen for the concave function in Section 3. Hence J(Q(x),Q(y))<=_icv Q(x+y). At a leaf the law is Q(1). Induction on the two subtrees of each finite full binary tree, using order preservation, gives law(X_T)<=_icv Q(n). At n=2^j the upper law is actually B_j, attained by the complete balanced tree. QED.

## 6. Exact evidence and obstructions beyond the proved range

For rational p=a/b, a tree with n leaves has denominator b^(n-1). The integer numerator vector D is [0,1] at a leaf, and at a join of numerator vectors L,R,
```
D[k]=sum_{i,j} L[i]R[j](a 1_{i+j=k}+(b-a)1_{min(i,j)=k}).
```
This is the actual probability law by independent gate marks, not a simulation. The exact finite DP in [shape_exact_dp98.py](../sims/shape_exact_dp98.py) keeps increasing-concave maximal distributions at each number of leaves. It is complete by the context preservation above. It confirms the usual packed complete shape is expectation-optimal at p=1/2 and p=1/3 through 128 leaves (and unique maximal law in the frontier at all tested powers of two); the theorem gives the stronger all-power result, independent of this enumeration. For p=9/10, the complete balanced shape is still optimal at powers through 32; a full census to 64 did not finish in the local test and is not reported as complete.

However, at n=21 and p=9/10, the usual packed complete shape H_21=H_8 join (H_5 join H_8) is strictly worse than H_8 join (H_6 join H_7), where H_n recursively uses the packed complete split and H_1 is a leaf. Both have all leaf depths differing by at most one. Exact weighted means (common denominator 10^20) are respectively 1617942466107465689926 and 1618092820638959495833, a positive gap of 150354531493805907/10^20. The standalone [MinPlusCollision98.lean](../sims/MinPlusCollision98.lean) (blob `84dd25f79cb6e42a1843ee7008cdf78610aa75a7`) kernel-checks five declarations including both exact moments and the strict gap, with no axioms. This is not a counterexample to the power-of-two conjecture.

A different intuitive local balancing rule also fails even at p=1/2. Let H_2,H_3,H_4,H_7,H_8 be the packed complete shapes. The 15-leaf tree (H_8 join H_3) join H_4 has a deepest cherry at depth 4 and a shallowest leaf at depth 3. Replacing that cherry by a leaf and that shallow leaf by a cherry yields (H_7 join H_3) join (H_3 join H_2). Their exact weighted means with denominator 2^14 are 55961 and 55959 respectively; the nominal depth-balancing swap decreases expectation. This does not refute global depth-balanced optimality, but rules out a proof by blindly applying such local swaps.

The midpoint lemma itself cannot be extended wholesale to p>1/2. Take A=delta_1, B=B_1 (mass 1 or 2), k=3; the tail difference has a single nonzero entry D_2=p, which is its own reflection. The signed midpoint gap at truncation k=3 is (1-2p)p^2<0. Hence the present dyadic-law proof has a genuine sharp restriction. A different idea is required to settle the supercritical power-of-two range.

## 7. Lean evidence and status

[MinPlusEnvelope98.lean](../sims/MinPlusEnvelope98.lean) proves seven universal rational/discrete declarations: the two-list squared-energy comparison, the reflected midpoint gap for every finite tail list and p<=1/2, the forward-step and full monotonicity of the literal rotation gain, its antisymmetry, and the SUM and MIN one-step utility contractions. Lean 4.36.0-rc2 accepted all seven with only propext, Classical.choice and Quot.sound, no sorry or external axiom. The proof of the probability-law/order induction and interpolation is supplied above in full ordinary mathematical detail; this certificate alone is not an end-to-end formalization of the original random tree theorem. The literal finite collision comparison is separately kernel checked.

The original paper's question is broader than balanced powers of two and does not explicitly restrict to p<=1/2. This theorem therefore remains a substantial partial answer, not a new complete original-problem count. Independent review and scoped priority search needed. Further directions: extend the dyadic bound by a weaker context-closed order in the supercritical regime, prove or disprove balanced powers for all p, and characterize packed vs dispersed shapes at other n.
