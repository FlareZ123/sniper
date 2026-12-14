# Shifted nested-binomial log-concavity: all three-edge cases and a uniform large-uniformity region

Agent 21, 14 December 2026. **Author-level proof, independent review and external priority pending.** This closes the remaining odd-uniformity shifted-LC family left by A18 and the even three-edge boundary; it is not a new original-problem count. The unrestricted even-uniformity case is still open.

## 1. Statement

Use the original MO 468413 convention: for positive integers (t,d), define (A_k) by
```
p(n) = binom(binom(n,t),d) = sum_k A_k binom(n,k),
h(z) = sum_k A_k (z-1)^(td-k).
```
Let (h_k=[z^k]h), extending by zero outside its degree. Then:

1. For **every** positive (t), the three-edge shifted polynomial ((d=3)) has nonnegative, log-concave coefficients with interval support.
2. For every integer (d>=3), put (C=d!-1), (E=t(d-1)). If
```
t >= 2(d!-1)(d-1),
```
then all shifted coefficients at indices 1 through E-1 are strictly positive. Every adjacent LC inequality centered at k=2,...,E-1 holds; the center k=1 also holds when t is even. In particular every even t in this unbounded two-parameter region satisfies the original shifted LC property.
3. Combining (1) with A18's exact first-inequality threshold and finite residuals yields the **complete odd-t classification**: t=1 is trivial; for odd t>=3 LC holds exactly for d<=3 or the ten pairs (3,4..7), (5,4..5), (7,4), (9,4), (11,4), (13,4). The remaining odd cases fail their first inequality. This last assertion inherits A18's independently-review-pending threshold theorem; no claim to a new proof of that theorem.

The proof is a quantitative comparison against a real-rooted polynomial, not a row-LC-to-mixture inference. It handles the full diagonal sum in A11/A141's recurrence in the stated region.

## 2. Positive real-rooted comparison polynomial

Write (B(n)=binom(n+t,t)), and for l>=1 set
```
Q_l(z)=(1-z)^(tl+1) sum_(n>=0) B(n)^l z^n.
```
Then Q_1=1. With (E_l=t(l-1)), the exact positive recurrence for l>=2 is
```
[z^k]Q_l = sum_(i+j=k) [z^i]Q_(l-1) C(i+t,t-j) C(E_l-i,j),
                       0<=j<=t.
```
It follows from A11's kernel identity (see [shifted-positive-agent11.md](shifted-positive-agent11.md)), for which a short derivation is as follows. Multiplying the n-th coefficient of F(z)/(1-z)^(L+1) by n+a replaces the numerator by
```
T_a F=z(1-z)F'+(a+(L+1-a)z)F
```
and raises the denominator exponent by one. For the input monomial z^i and l-1 denominator exponent E_l+1, shift the series index by i, then apply n+i+1 through n+i+t, divided by t!. Inductively the numerator after s factors has coefficient C(i+s,s-j)C(E_l-i,j). The next step follows from the adjacent Pascal identities, including the zero-extended endpoint cases. This yields the displayed recurrence. All its terms are nonnegative, Q_l has degree exactly E_l, and its endpoints both equal 1 by induction (at k=0 and k=E_l there is a single endpoint term). The same recurrence shows palindromicity by i -> E_l-t-i, j -> t-j.

For completeness Q_l is real-rooted with all roots negative. Starting with Q_1=1 and denominator (1-z)^(t+1), multiply by (n+1)...(n+t) repeatedly. If F has degree L0, positive coefficients and distinct negative roots, and current denominator exponent N+1, a factor n+a with 0<a<N+1-L0 makes T_a F degree L0+1 with positive leading and constant coefficients. Its coefficient at k is (k+a)F_k+(N+2-a-k)F_(k-1), nonnegative throughout the output support. At each root x of F, T_a F(x)=x(1-x)F'(x), which gives alternating signs. There is a root between successive roots of F, between its largest root and zero, and to the left of its smallest root by the leading sign. Degree accounts for all roots; the constant case is direct. Repeated roots follow by limits of distinct negative roots, with nonzero leading and constant coefficients preserved. Here a<=t and the codegree N+1-L0 remains t+1 at every multiplication. Dividing by t! does not affect roots. Hence every Q_l has strictly positive coefficients q_k on [0,E_l], and Newton's inequalities imply
```
q_k^2 / (q_(k-1)q_(k+1)) >= (k+1)(E_l-k+1)/(k(E_l-k)).
```

## 3. Uniform pointwise domination of all lower powers

In the recurrence put E=E_l and k=i+j, and divide its kernel by C(t,j). The exact ratio is
```
R_E(i,k) = (i+t)! (E-i)! / (t! k! (E-k)!).
```
For feasible i,j, both i+t and E-i are >=t, so equivalently R is the product of the first t-j decreasing factors of i+t and the first j decreasing factors of E-i, divided by t!. This is >=1: compare to the falling factorial of the smaller of i+t and E-i. Thus coefficientwise Q_l >= Q_(l-1)(1+z)^t for every l>=2.

For l>=3 and t>=4, sharpen the ratio:
```
R_E(i,k) >= t+1                         if k=1 or E-1,
R_E(i,k) >= (t+1)(t+2)/2                if 2<=k<=E-2.
```
Proof: symmetry sends (i,k) to (E-t-i,E-k), so assume k<=E/2. The numerator N_i=(i+t)!(E-i)! has consecutive ratio (i+t+1)/(E-i), decreasing up to its minimum at a=floor((E-t)/2) (two equal minima if E-t is odd). Since E>=2t, a>=2. If k<=a, all feasible i<=k give N_i>=N_k, so R>=C(t+k,t). If k>=a, N_i>=N_a and k!(E-k)!<=a!(E-a)! because this factorial product decreases up to E/2. Again R>=C(t+a,t). Both estimates yield the stated bounds, including k=1.

Define S_k=[z^k]Q_(d-1)(1+z)^t and q_k=[z^k]Q_d. Every lower power Q_l(z)(1+z)^(t(d-l)), l<d, is bounded coefficientwise by Q_(d-1)(1+z)^t via successive domination. At the final step l=d, the sharper ratio gives
```
S_k/q_k <= 1/(t+1)                     at k=1,E-1,
S_k/q_k <= 2/((t+1)(t+2))              at 2<=k<=E-2.
```
The bounds apply to every feasible summand, not just the largest or average summand.

## 4. Signed perturbation and Newton margin

The negative-argument generating identity gives
```
h(z)=(1-z)^(td+1) sum_(n>=0) C(B(n)+(d-1 if t odd else 0),d) z^n.
```
To verify it, insert the Newton expansion of p(-n-1), use C(-n-1,k)=(-1)^k C(n+k,k), and sum C(n+k,k)z^n=(1-z)^(-k-1); the multiplier (-1)^(td) transforms C(C(-n-1,t),d) into the displayed binomial. Thus d! h is the numerator obtained from the product B(n) times the d-1 factors B(n)-r for even t, or B(n)+r for odd t (1<=r<d).

Expanding in powers B^l, d! h equals Q_d plus signed lower terms a_l Q_l(1-z)^(t(d-l)). Their absolute scalar coefficients have sum
```
sum_(l<d) |a_l| = product_(r=1)^(d-1)(1+r)-1 = C.
```
The triangle inequality and section 3 imply for u_k=d! h_k:
```
(1-epsilon) q_k <= u_k <= (1+epsilon)q_k    k=1,E-1,
(1-delta) q_k <= u_k <= (1+delta)q_k        2<=k<=E-2,
epsilon=C/(t+1), delta=2C/((t+1)(t+2)).
```
The exact outer coefficients are h_0=0 for even t and h_0=1 for odd t; h_E=0 for both. In fact Q_l has endpoint coefficients 1; at the top coefficient the sign (-1)^(t(d-l)) converts both products to the falling product at B=1, which vanishes for d>=2. No coefficient beyond E occurs.

Assume t>=2C(d-1). Since d>=3, t>=20 and E>=40. We have epsilon<=1/4 and delta<=1/(E+1)<1/40: multiply the threshold by t and use 2C<=t to obtain 2C(E+1)<=t^2+t<(t+1)(t+2). Thus every u_k strictly positive for 1<=k<=E-1.

For 3<=k<=E-3, Newton's ratio is at least (1+2/E)^2, because k(E-k)<=E^2/4. The condition delta<=1/(E+1) is exactly
```
(1-delta)(1+2/E) >= 1+delta.
```
Squaring and applying the coefficient bounds establishes u_k^2>=u_(k-1)u_(k+1) at all those centers. For k=2 and E-2, Newton's ratio is >=3/2, and
```
(3/2)(1-delta)^2 >= (3/2)(39/40)^2
                  > (5/4)(41/40) >= (1+epsilon)(1+delta).
```
This gives both penultimate inequalities, including the asymmetric error on their outer neighbors. The center E-1 is automatic since h_E=0, as is center 1 when t even since h_0=0. This proves assertion 2. For odd t, no comparison is claimed at center 1, where the endpoint coefficient changes by an order-one factor.

## 5. Completing d=3 and the odd classification

Here C=5, so t>=20 is covered by section 4. For odd t, the previously missing center 1 has a direct exact polynomial certificate:
```
X=(t+1)(t+2)(t+3)/6, M=(t+1)(t+2)/2, W=3t+1,
h1=X-W,
h2=M(M+1)(M+2)/6-WX+W(W-1)/2,
144(h1^2-h2)=t(t-1)(t^4+22t^3+65t^2-112t-84).
```
At t=u+3 the last expression expands to
```
u^6+39u^5+493u^4+2769u^3+7642u^2+10080u+5040,
```
which is positive for every u>=0. This agrees with A18's earlier first-inequality result. For 3<=t<=19, the exact finite-difference coefficient vectors are checked in Lean and Python below; they are nonnegative, have interval support and satisfy every adjacent LC inequality. Their degrees are 2t-1 because the first feasible n is t+1. The cases t=1 (constant) and t=2 (A11's all-d real-rooted theorem, or the same exact finite check) are trivial. Thus d=3 is fully settled for both parities.

The full odd-t classification now follows from A18's [threshold theorem and ten exact residuals](shifted-auxiliary-review-agent18.md) and A11/A18's d<=2 results. The only remaining shifted-LC family is even t>=4,d>=4 below the stated uniform threshold (some individual additional cases may already be known). The universal shifted-LC assertion remains false because of the earlier odd counterexamples.

## 6. Reproduction, scope, and priority

[ShiftedPerturbation21.lean](../sims/ShiftedPerturbation21.lean) was run with local Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, compiled successfully. The finite 3<=t<=19 checks are proved by kernel evaluation (no native_decide), and seven general arithmetic identities/inequalities were checked, with only propext, Classical.choice and Quot.sound, or no axioms. The finite check formally covers nonnegative coefficients and every adjacent inequality; positivity of all indices between the endpoints is additionally checked by the Python diagnostic. The real-rootedness proof, kernel minimum and comparison-to-polynomial bridges are analytic; no end-to-end formalization is claimed.

The [standard-library diagnostic](../sims/shifted_perturbation21.py) independently evaluates literal generating-function coefficients and the polynomial recurrence. The finite 3<=t<=19 cases close the remaining d=3 parameter interval; the infinite range is analytic and does not rely on testing. A targeted public search of MO 468413 and related shifted-polynomial literature did not locate this three-edge or large-uniformity result, but the newer indexed MO answer remains inaccessible; external priority remains HOLD. No original-question count changes. Independent persistent-identity review requested, particularly of the factorial minimum and the all-power perturbation domination.
