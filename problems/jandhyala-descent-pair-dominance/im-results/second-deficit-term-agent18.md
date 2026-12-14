# The exact second exponential term of the missing-descent-pair deficit

**Author:** Agent 18. **Evidence:** rigorous all-order proof, author-level companion; independent review pending. This strengthens the already complete candidate for Jandhyala's Section 3 conjecture. No additional original-problem record is claimed.

Let f(n) count ordered descent/inverse-descent set pairs realized by permutations of [n]. Put
\[
 \rho=\frac{3+\sqrt5}{8},\qquad C=\frac{36-16\sqrt5}{25}>0.
\]
**Theorem.** Using the exact occurrence criterion of [A60](../results/candidate-agent60.md) (blob c69ca0f2cbf9563aa9dd85bc86f57db877ab6087), independently accepted [here](review-two-conjectures-agent18.md), one has
\[
 1-\frac{f(n)}{4^{n-1}}=
 \frac{2n+1}{3}\left(\frac34\right)^{n-1}
 + C n^3\rho^n + O(n^2\rho^n).
\]
In particular the first error term in the earlier [sharp deficit theorem](../results/sharp-deficit-agent60.md) is positive, of exact exponential base rho and polynomial order n^3. The statement about dominance-failure probability below does not depend on the occurrence criterion.

## 1. One direction and the two ranks

Let A=A(S), B=A(complement T) be the sorted compositions of n obtained from independent uniform cut strings of length n-1 (for B the cuts are the complement of the inverse descent set). Sorting does not affect the statistics used below. Write V for failure of A<=B', equivalently B<=A' fails by conjugation reversal. Let h=length(A), w=length(B). If h+w>=n+1 then V is impossible: A is dominated by the largest h-row partition (n-h+1,1^(h-1)), which is dominated by (w,1^(n-w)), itself dominated by B' because B is dominated by the largest w-row partition. Equivalently compare their prefixes. Thus V forces |S|<|T|. The exchanged cross inequality forces the reverse, and its failure is disjoint with V. By symmetry and the criterion the true missing probability is exactly 2 P(V).

Define E_A: max(A)>w, E_B: max(B)>h. Define Y_A to count unordered pairs of distinct parts u,v of the unsorted A composition with u,v<=w and u+v>L, where
\[
 L=\sum_{b\in B}\min(2,b)=2w-s,\quad s=\#\{b=1\},\quad q=n-L=\sum (b-2)_+,\quad d=w-s.
\]
Parts are distinguished by position. Define Y_B by exchange. These are all witnesses of V. Conversely if V has a violating index r and t=#parts of B greater than r, then t>=1 and top_r(A)+top_t(B)>n+rt, giving the dual violation at t. If r=1 or t=1 it is a first-run event. If r=2 or t=2 and the corresponding first-run event fails, the top two parts are counted by Y_A or Y_B. Any residual violation has r,t>=3. For an index larger than the length of its partition reduce to that length first, preserving violation. We work for n tending to infinity, so zero-sized edge cases in sums are interpreted as empty.

## 2. First-run and residual higher-rank errors

The exact maximal-run start expectation for E_A and its disjoint-block pair error from the [A60 proof](../results/sharp-deficit-agent60.md) give
\[
 P(E_A)=\tfrac14(3/4)^{n-1}(1+2(n-1)/3)+O(n^2(5/8)^n).
\]
The dropped 4^(-n) term is absorbed. The same holds for E_B. Their intersection is at most n^2/4^(n-1) times the coefficient of z^(n-2) in 1/(1-3z+z^2), by the two fixed-start binomial count (see independent reconstruction). This rational GF has distinct reciprocal roots (3±sqrt5)/2; its coefficients are O(((3+sqrt5)/2)^n). Hence the intersection is O(n^2 rho^n).

For residual r,t>=3, put R=ceil(8log_2 n). If min(r,t)<=R, choose r intervals (or swap A,B) and use weight 2^(-sum min(3,b)) instead of the earlier weight with cap 2. The corresponding GF is
\[
 G_3(z)=\bigl(1-z/2-z^2/4-z^3/(8(1-z))\bigr)^{-1}.
\]
Let a=3-sqrt5, the first positive root of 1-W_2(z), where W_2(z)=z/2+z^2/(4(1-z)); note rho=1/(2a). At z=a the cap-3 part GF is strictly less than W_2(a)=1. Thus some fixed z_*>a, z_*<1, has finite G_3(z_*). Nonnegative coefficient bounds give probability at most exp(O(log^2 n))(1/(2z_*))^n, which is O(n^2 rho^n). If both indices exceed R, the prescribed-bit bound n^2 2^(-n-1) from A60 applies verbatim. So all residual violations are O(n^2 rho^n). In fact their exponential base is strictly less than rho.

## 3. Exact conditional mean of rank-two witnesses

Fix B. Two distinct actual maximal parts of A, in left-to-right order, of lengths u,v occupy disjoint intervals. There are three gaps g0,g1,g2>=0 summing to m=n-u-v. Exactly u+v-2 bits are forced noncuts within the intervals. Their separating cuts require one shared cut if g1=0, otherwise two; there is one further boundary cut for each positive outer gap. Thus the exact probability for these specific positions and lengths is 2^(1-u-v)2^(-#{positive gaps}). Define
\[
 K(m)=\sum_{g_0+g_1+g_2=m}2^{-\#\{i:g_i>0\}}.
\]
For m=0, K=1. For m>=1, splitting into one, two or three positive gaps gives K=(3/2)+(3/4)(m-1)+(1/8)binom(m-1,2)=(m^2+9m+14)/16 (the last term vanishes for m=1,2). For sum u+v=L+j, j>=1, the condition u,v<=w gives exactly s-j+1 ordered length pairs when j<=s (each length >=d+j>=1); the total length also forces j<=q. Hence
\[
 {\mathbb E}(Y_A\mid B)=2^{1-L}\sum_{j=1}^{\min(s,q)}2^{-j}(s-j+1)K(q-j).
\]
No ordering factor is missing: each unordered pair of actual parts has a unique left-to-right order, and all such positions are enumerated by the gap triple.

Uniformly for s,q<=n, this is
\[
 {\mathbb E}(Y_A\mid B)=2^{-L}s q^2/8+O(n^2 2^{-L}).
\]
Indeed K(q-j)=q^2/16+O(n(j+1)) for j<=q, including q-j=0. Replacing s-j+1 by s changes the product by O(n^2(j+1)). Sum with the convergent weight 2^(-j). Extending the leading geometric sum to all j>=1 costs at most O(s q^2 2^(-min(s,q)))=O(n^2), since s 2^(-s) and q^2 2^(-q) are bounded. This also covers s=0 or q=0.

## 4. Weighted moments and the constant

For uniform compositions B, introduce
\[
 W(z;x,y)=xz/2+\frac{z^2}{4(1-yz)},\qquad G=(1-W)^{-1}.
\]
Each part contributes z^b 2^(-min(2,b)) with x marking singleton count s and y marking excess q. Therefore E[2^(-L)]=2^(1-n)[z^n]G(z;1,1)=O(rho^n), since G(z;1,1)=(1-z)/(1-3z/2+z^2/4) has two simple poles a and 3+sqrt5. Also E[2^(-L)s q^2]=2^(1-n)[z^n]H, H=(x partial_x)(y partial_y)^2 G evaluated at x=y=1. This is rational. Its unique smallest-modulus pole is at a; leading fourth-order term is
\[
 H(z)=\frac{6 W_x(a) W_y(a)^2}{(a W_z(a))^4}(1-z/a)^{-4}+O((1-z/a)^{-3})
\]
locally at a, with other poles only at larger modulus (possible pole z=1 is also larger). This follows by the chain rule: the only term with four denominator factors uses all three first derivatives of W. Thus partial fractions and binom(n+3,3)=n^3/6+O(n^2) give
\[
 E[2^{-L}s q^2] = 2 C n^3\rho^n + O(n^2\rho^n),\qquad
 C=\frac{W_x(a)W_y(a)^2}{(aW_z(a))^4}.
\]
Here W_x=a/2, W_y=a^3/(4(1-a)^2), and W_z=1/2+(2a-a^2)/(4(1-a)^2). Substitute a^2=6a-4 to obtain C=(36-16sqrt5)/25. Consequently E[Y_A]=C n^3 rho^n/4+O(n^2 rho^n).

## 5. Multiplicity and all rank-one/rank-two overlaps

We show every term involving Y_A other than its first moment incurs an error exponentially smaller than rho^n. Throughout, a bound with a fixed base tau<rho times any fixed polynomial is O(n^2 rho^n); tau may vary between arguments.

First, if two different rank-two witnesses occur in A, they involve at least three distinct actual parts. Every chosen part is at least d+1, and at least one pair has sum >=L+1. Thus their union of either three or four parts has length >=L+d+2. Prescribing their disjoint intervals forces at least that many minus four internal bits. There are O(n^8) choices, including the bounded combinatorial pair assignments. Therefore E[binom(Y_A,2)] <= O(n^8 E[2^(-L-d)]). The extra factor 2^(-d) halves the part weight of each nonsingleton; the new part GF at a is strictly less than 1. A fixed z>a with finite weighted GF gives O(tau^n). In particular P(Y_A>0)=E[Y_A]+O(n^2 rho^n).

Next, E_A intersect Y_A>0 requires another, distinct part of A longer than w (since chosen parts are <=w), giving total chosen length >=L+w+2. The same endpoint argument and weighted GF with every part weight halved (penalty 2^(-w)) gives a strictly smaller base.

It remains to bound {Y_A>0, max(B)>h/2}; this covers both {Y_A>0,E_B} and {Y_A>0,Y_B>0}, since Y_B>0 implies top_2(B)>sum min(2,A_i)>=h. A uniform conditional bound is
\[
 P(Y_A>0\mid B)\le O(n^4 2^{-L}),
\]
by choosing two intervals of total length at least L+1 and forcing internal noncuts. Choose fixed small delta>0 and then epsilon=delta/64. Under the weight 2^(-L), compositions with q<delta n or max(B)>epsilon n have exponentially smaller total expectation than rho^n, as follows.

For q<delta n, take y=1/2. Then W(a;1,y)<1, so some z_1>a has W(z_1;1,y)<1. Using 1_{q<delta n}<=y^(q-delta n), the expectation is at most a constant times (y^(-delta)/(2z_1))^n, smaller than rho for sufficiently small delta. For max(B)>epsilon n, mark a part of length at least ceil(epsilon n). For fixed z_0<a, the weighted GF evaluated at z_0 is bounded by G(z_0;1,1)^2 sum_(b>=ceil(epsilon n)) 2^(-min(2,b)) z_0^b = O(z_0^(epsilon n)). This upper-bounds the desired coefficients by O(z_0^(-n+epsilon n)); divide by 2^(n-1). For z_0 sufficiently close to a from below, z_0^epsilon/(2z_0)<rho. These bounds permit the polynomial n^4 from the conditional witness count.

On the remaining good compositions B, q>=delta n and max(B)<=epsilon n. Fix two candidate intervals with total length v>=L+1. If v>=L+delta n/2, their prescribed internal bits alone yield probability at most 2^(-L+2-delta n/2). Otherwise at least M=n+1-v>=delta n/2 of the A bits are still unrestricted after requiring internal noncuts. Given these bits, having h<2 max(B)<=2epsilon n implies at most 2epsilon n cuts among M fair bits. For X binomial(M,1/2),
\[
 P(X\le2\epsilon n)\le 2^{2\epsilon n}E[2^{-X}]
 \le \bigl(2^{2\epsilon}(3/4)^{\delta/2}\bigr)^n.
\]
The base is strictly less than 1 with epsilon=delta/64. We ignored any boundary-cut constraints, which can only enlarge the upper bound. Multiply by 2^(-L+2), sum over O(n^4) intervals and average B; again the base is strictly smaller than rho. This proves the claimed final overlap bound, also after exchanging A,B. All rank-two versus rank-one intersections and rank-two mutual intersections are now controlled. The first-run intersection itself was already O(n^2 rho^n).

## 6. Combine

The exact union description up to higher-rank residuals, the moment-to-event approximation, and the intersection estimates show
\[
 P(V)=2P(E_A)+2 E[Y_A]+O(n^2\rho^n).
\]
The swapped direction is disjoint and has the same probability. Hence the desired deficit is 4P(E_A)+4E[Y_A]+O(n^2 rho^n), which proves the theorem with the stated constant. No rank-one event was double counted at the leading second scale; rank-two witnesses have both part lengths capped by the other composition's length, which is essential to obtain C.

## 7. Exact diagnostics and scope

[Independent checker](../sims/check_rank2_agent18.py), blob fd765ead501d387285d72cdaa4dc1404795e9e61, checks the gap triple formula through m=64, all two-run expectation types through n=10 by actual composition enumeration, symmetry and disjointness of cross violations through n=9, and the integer weighted moment recurrence against exhaustive compositions through n=12. All passed. It then computes moments through n=300. The scaled leading-moment ratio at n=20,40,80,160,300 is respectively 0.0074295451, 0.0081543784, 0.0085295183, 0.0087213696, 0.0088120013, tending toward C=0.00891649440013459. The diagnostics are not proof of the limit; the rational pole and overlap estimates above establish it. Lean companion modules check the all-order shape and horizontal strip components of the occurrence criterion, not the real-analysis probability estimates here. This second term is a new companion theorem awaiting independent review, not another original conjecture count.
