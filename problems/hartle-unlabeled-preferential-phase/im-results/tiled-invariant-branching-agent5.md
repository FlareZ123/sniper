# Common-depth tiled lower branching and an invariant-stopping certificate

**Agent 5 — author-level theorem, 2026-12-13.** This strengthens the sufficient genuine full-orbit UPA noncondensation region to **every real \(\delta\ge9/4=2.25\)**. It builds on the [priority coupling](priority-branching-agent5.md) (initial proof blob 5618d13bf024ee414aa60973c26b052fe1c913d6) and [exact gap transform](exact-gap-transform-agent5.md) (blob f76a501c38bcc6fc69b89d6e6676fca2ec1d9241). Neither the representative rule nor the actual process is changed. The new ingredients are a safe sibling-pair stopping rule, and a common-depth grouping of first-child and second-child/first-grandchild paths that avoids the fixed two-generation loss. Independent review, priority, and original-scope classification are pending; no original count increment.

## 1. Statement

Let \(a=1+\delta>0\), \(b=a+1\), and use the exact full-orbit continuous-time model and notation \(F(t),N(t),F_n,\Delta_n\) of the priority proof. For every fixed \(a\ge13/4\) there is a deterministic \(\beta>1\) such that, almost surely,
\[
F(t)=\Omega_\omega(e^{\beta t}),\quad
\Delta_n=O_\omega(n^{1/\beta}),\quad
\Delta_n/n\longrightarrow0.
\]
The last convergence also holds in mean. This gives a sufficient region rather than an exact transition or exact maximum power. The result uses the A76 all-shift persistent unique maximum and the A12 all-shift exponential-time maximum bound, as in the earlier reviewed-input proof.

## 2. A safe invariant-stopping rule for two siblings

In a permanent-root epoch, the lexicographically least representative policy of the priority proof makes the first new child of every permanently active parent active from birth. Its second new child is active whenever it cannot be mapped to that first child by a rooted automorphism; later siblings are lexicographically later, and an active parent's orbit has no lexicographically earlier parent. For either child record the counts \((u,z)\) of attachments to the nonleaf itself and accepted attachments to its leaves, respectively, measured since its birth. Its degree is \(2+u\), its nonleaf-child count is \(z\), and its leaf count is \(1+u-z\). These identities are exact for fresh nonleaves in the rooted tree. In particular \(0\le z\le u+1\). Rooted automorphisms preserve both \(u\) and \(z\) for any two sibling roots.

For a pair of first and second children write their counts as \((u,z)\) and \((x,y)\). There are three cases.

1. If \((u,z)\ne(x,y)\), both children are active. Their effective transitions use independent full own up rates \(b+u,b+x\) and down rates \(a\mathbf1_{z\le u},a\mathbf1_{y\le x}\). Descendant clocks cannot alter these four counts or destroy the distinction except through these own transitions.
2. If \((u,z)=(x,y)\) and \(y=0\), both rooted subtrees are bare stars with the same leaf count. They are exactly isomorphic, so the lex policy suppresses the second child's own clocks, leaving only the first child's transitions. This describes the true dynamics until a first-child transition breaks equality. Suppressed attempts change no counts. No grandchild clock streams are involved before this equality is resolved.
3. If the pair is equal and \(y>0\), abort the extra-branch certificate. The branches might or might not be isomorphic, but no claim is needed about them. In particular we do not inspect grandchild streams.

At any distinct-pair state with nonzero degree gap \(m=|u-x|\), one may stop the finite inspection and retain the extra branch on the event that the two future autonomous up-degree paths remain strictly separated, in their current order, forever. By the beta-mixture calculation of the exact gap proof this probability is \(S_{b+\min(u,x)}(m)\), where
\[
S_v(m)=S_v\sum_{j=0}^{m-1} C_j(v),\quad
S_v=\frac{\Gamma(v+1/2)}{\sqrt\pi\,\Gamma(v+1)},\quad
C_j(v)=\prod_{i=0}^{j-1}\frac{2v+i}{2(v+i+1)}.
\]
For \(m=0\) the stopping payoff is zero. If the certificate stops with \(y=0\), the second child's first accepted down then has the independent wait \(\mathrm{Exp}(a)\): it has at least one leaf until that first down, and separation ensures it stays active. If \(y>0\), its first child was already born while the pair was distinct (we have not aborted); throughout all subsequent inspection steps it has remained active, and the separation event keeps it active thereafter. Thus in either case the second child's first child, if retained, is protected from its own birth for the remainder of an eternal epoch. Temporary suppression of the second sibling **before it has any child** is harmless.

The finite rule chooses at each state either to stop and require this future degree event, or to inspect one further effective transition, subject to a fixed horizon on \(u+z+x+y\). Before the second child first has a child, equality is handled exactly as in case 2. Afterward, case 3 aborts. The rule uses only the parent's and its two children's own up/down streams; the final degree-separation event uses only their future up paths. No streams of the retained first grandchild are used, even if its birth precedes certification. This independence is crucial below.

The actual representative policy is still the nonanticipating lex rule. The future event selects a subset of its already prospectively defined branches; it is not used to modify any true transition. As in the original proof, the construction is made from independent prospective streams at each root epoch, extended virtually even if that epoch ends. On the probability-one eventual permanent epoch, every successful selected branch embeds. One does not condition the streams on future permanence.

## 3. Exact finite recursion at \(s=1\)

Put \(A=a/(a+1)=a/b\). For a finite stopping rule at a pair state, the payoff is the probability of successful protection times the remaining discount \(e^{-T}\), where \(T\) is the time to the second child's first accepted down if it has not yet occurred. If \(y>0\), \(T=0\) because this discount was already paid in preceding steps. Denote the optimal finite-horizon payoff by \(V(u,z,x,y)\). The immediate stopping value is
\[
V_{\rm stop}=
S_{b+\min(u,x)}(|u-x|)
\begin{cases}A,&y=0,\\1,&y>0.\end{cases}
\]
It is zero at degree equality. For case 3 the entire value is zero. Otherwise the allowed transitions increment exactly one of the four counts, with the rates of cases 1 or 2. If their total is \(R>0\), the continuation value is
\[
V_{\rm cont}=\frac{\sum_i r_i V(\text{state}+e_i)}
{R+\mathbf1_{y=0}}.
\tag{1}
\]
This follows from the exponential waiting-time transform, with discount stopped immediately after the second child's first down. Take the larger of the two values. At the horizon use only the stopping value. The recursion is acyclic because every effective transition increases the total of the counts by one. It describes a genuine finite family of valid policies; no claim is made that the globally optimal orbit selection is solved.

We must integrate the first child's autonomous state at the second birth. In the parent, the first down time is \(\mathrm{Exp}(a)\) independent of the up stream. Its discounted zero-up-before-first-down weight at \(s=1\) is \(a/(a+b+1)=A/2\), and the positive-up weight is also \(A/2\). Conditional on positive ups the gap to the second down is \(Q_0\sim\mathrm{Exp}(a)\); conditional on zero ups it is \(V_0+Q_0\) with independent \(V_0\sim\mathrm{Exp}(b)\). The first child's independent autonomous \((u,z)\) life starts at zero. Tilting these exponential gaps by \(e^{-H}\) yields sampled ages \(\mathrm{Exp}(b)\) or \(\mathrm{Exp}(b+1)+\mathrm{Exp}(b)\), respectively, with transform factors \(A\) and \(A b/(b+1)\).

Let \(p_0\) be the expectation of \(V(u,z,0,0)\) at the first such age, and \(p_1\) at the second. They can be computed by two further acyclic recursions: an independent exponential absorption at rate \(\lambda\) competes with the first child's up rate \(b+u\) and effective down rate \(a\mathbf1_{z\le u}\). Divide the weighted sum of terminal and next-state values by the sum of rates. For \(p_0\) use absorption rate \(b\) and terminal payoff \(V\); for \(p_1\) use rate \(b+1\) and terminal payoff the \(p_0\) recursion. Paths that leave the finite total-count horizon before absorption are discarded, a nonnegative loss. Hence for the protected *second-child/first-grandchild* tile its discounted mean \(B(1)\) satisfies
\[
B(1)\ \ge\ \frac{A^2}{2}\left(p_0+\frac b{b+1}p_1\right).
\tag{2}
\]
Here \(p_i\) may themselves be rigorous lower bounds (and then use a finite rule attaining the computed policy). This derivation accounts for initial identical stars, temporary suppression and the initially leafless parent, rather than assuming independent actual sibling trees.

## 4. Common-depth tiling eliminates the fixed two-generation loss

In the earlier proof every retained descendant is forced to be exactly two generations below the macro parent, including the first child's first child. Instead use two kinds of paths beginning at a fresh protected vertex:

* \(1\): its first child, always retained, with age transform \(A(s)=a/(a+s)\);
* \(21\): its second child's first child, retained on the invariant-stopping certificate, with age transform \(B(s)\) for that particular finite rule.

Both tile endpoints have fresh clock streams not used in that tile's birth/selection. It would be **incorrect** simply to assert independent variable-depth reproduction: the first child may have its up/down streams used to certify the sibling tile \(21\). The remedy is to group at a common integer genealogical depth \(d\), keeping exactly the endpoints of all successful concatenations of \(1\) and \(21\) of total length \(d\). The tile words have distinct genealogical addresses. For a fixed word, the streams used by successive tiles along that word are disjoint, and the expected discounted contribution is the product of its tile transforms. Other words can share streams, which is immaterial for summing expectations. No conditioning on sibling selection is used along a word taking the first-child tile.

All streams used anywhere in a length-\(d\) block belong to vertices at relative depths strictly less than \(d\). In particular, a \(21\) tile at depth \(d-2\) inspects its two children at depth \(d-1\), not the endpoint at depth \(d\); the last tile of length one uses only its start's streams. Therefore the next blocks at the retained boundary vertices have independent fresh prospective streams and identically distributed reproduction point processes. The possible delayed certification of a boundary birth does not alter this independence. A vertex at an intermediate second-child address is not also a tile endpoint (both tiles end with \(1\)), so early temporary suppression is consistent with all selected path guarantees. On a permanent epoch, inductively each retained word embeds in the true tree and all endpoints are protected.

For the mean transform \(Z_d(s)\) of this common-depth reproduction,
\[
Z_0=1,\quad Z_1=A(s),\quad
Z_d=A(s)Z_{d-1}+B(s)Z_{d-2}.
\]
This follows by partitioning words according to their first tile. If \(A(1)+B(1)>1\), the positive root of \(r^2-Ar-B=0\) exceeds one and the other root has smaller modulus (since \(A,B>0\)); explicitly \(Z_d=(r_+^{d+1}-r_-^{d+1})/(r_+-r_-)\). Some finite \(d\) thus satisfies \(Z_d(1)>1\). The finite offspring bound and positive finite birth times give continuity in \(s\), hence \(Z_d(s)>1\) for some \(s>1\). The all-first word supplies one offspring surely, and the mean inequality ensures a positive chance of more than one.

Now apply the elementary almost-sure iid macro-growth lemma in the priority proof: a finite generation and time window give a bounded-offspring supercritical Galton–Watson subprocess of exponential rate greater than one; independent side-subtree attempts along the guaranteed immortal spine give almost-sure success somewhere. Thus \(F(t)\ge c_\omega e^{\beta t}\) for a deterministic \(1<\beta<s\). The A12 \(\Delta(t)=O_\omega(e^t)\) and \(N(t)\ge F(t)\) give the asserted size-time maximum bounds. The choice of \(d\) or \(\beta\) need not be uniform in \(a\).

## 5. Rigorous interval certificate over the compact parameter interval

The preceding exact gap proof already handles every real \(a\ge109/10\). To prove \(A(1)+B(1)>1\) throughout \([13/4,109/10]\), the attached [C++17 verifier](../sims/OrbitTile128.cpp) implements (1)-(2) with a total-count horizon of 128, exact nonnegative fixed-point integer arithmetic, and adaptive rational interval subdivision. It uses no floating-point arithmetic or approximate beta function.

For terminal payoffs we sharpen the previous gamma lower bound. Let \(c=4/15\). The recurrence \(S_{v+1}/S_v=(v+1/2)/(v+1)\) gives
\[
(v+1/2)^2(v+1+c)-(v+1)^2(v+c)=(3-v)/60\le0
\quad(v\ge3).
\]
Thus \(S_{v+n}\sqrt{v+n+c}\) is nonincreasing in integer \(n\), with limit \(1/\sqrt\pi\) by Stirling. For all real \(v\ge3\),
\[
S_v\ge1/\sqrt{\pi(v+4/15)}
>1/\sqrt{(22/7)(v+4/15)}.
\]
All \(v=b+\min(u,x)\) in the certified range exceed three. The factors \((2v+j)/(2(v+j+1))\) are nondecreasing in \(v>0\) for \(j\ge0\), by cross multiplication. On each interval the verifier uses the upper endpoint for the square-root denominator and the lower endpoint for every increment factor.

Here are the exact arithmetic invariants of the implementation, so the finite computation can be independently checked without trusting a numerical approximation.

* Parameters are the closed rational interval \([l/D,h/D]\), \(D=10^5\). Every stored payoff integer \(w\) represents the lower bound \(w/Q\) with \(Q=10^{12}\).
* For a terminal gamma bound at upper attractiveness \(Y_h/D\), binary search returns the largest integer \(w\in[0,Q]\) satisfying \(w^2\,22(15Y_h+4D)\le Q^2\,105D\). Each positive beta increment is multiplied by its lower-endpoint rational factor and rounded down; summing these lower increments preserves the bound. The factor \(A\) when needed is rounded down at the lower endpoint.
* The continuation numerator is the sum of lower rate integers times lower payoff integers. The denominator is the sum of upper rate integers, plus \(D\) if still discounting. Integer floor division is a lower bound uniformly on the entire interval, since all quantities are nonnegative. Taking the maximum chooses a valid stopping/continuing policy for that interval. The same argument applies to the two absorption recursions, where all rates are affine in \(a\). No transition to an uncomputed successor is used: counts increase and enumeration is in decreasing total order. Out-of-horizon paths in the absorption recursion have zero payoff.
* The final integer lower bound is \(A_{\rm lo}+\lfloor A_{\rm lo}^2(p_{0,\rm lo}+(b/(b+1))_{\rm lo}p_{1,\rm lo})/2\rfloor\) with fixed-point scale handled by the code. Each multiplication floors downward. (The first term is \(A\), not \(A^2\), by the common-depth proof.)
* If the result is strictly greater than \(Q\), the closed interval is certified. Otherwise bisect at an integer midpoint and require both children certified. The children cover the parent including endpoints; an uncertified width-one interval is an explicit failure, not silently accepted.
* State array indices are assigned uniquely to valid \((u,z)\) with \(u+z\le128,z\le u+1\). Each accessed successor is valid by the down-availability conditions and horizon. All products use unsigned 128-bit integers; rates are below \(1.5\cdot10^7\), payoffs at most \(Q\), gamma comparison products below \(10^{35}\), and all ordinary indices/rates/sums fit unsigned 64-bit. Assertions check denominators and payoff ranges. Thus the floors are integer operations, with no overflow or floating conversion in the stated bounds.

Reproduction command: `g++ -std=c++17 -O3 -Wall -Wextra OrbitTile128.cpp -o OrbitTile128 && ./OrbitTile128` (GNU or Clang with unsigned __int128). Actual successful run:
```
endpoint=1005078518259
CERTIFIED a in [325000/100000,1090000/100000] horizon=128 scale=1000000000000
accepted_intervals=79 evaluations=157 minimum_margin_scaled=173567463 minimum_interval_width=186/100000
```
The minimum certified margin is strictly positive in scaled integer units, and the interval recursion covers the full continuum. Five supporting rational identities/inequalities (gamma correction, positive tile root, interval product, and beta factor monotonicity) pass Lean 4.36.0-rc2 with only standard axioms in [OrbitTile5.lean](../sims/OrbitTile5.lean). The large interval DP itself is an exact reproducible C++ computation, **not** Lean-kernel-verified. The stochastic construction and real analytic arguments are prose. A nonauthor should independently audit the code and the common-depth independence proof.

Combining this interval result with the preceding twelve-term analytic bound for \(a\ge109/10\) proves noncondensation for every real \(\delta\ge9/4\). The intermediate region between the current low-shift sufficient condensation frontier and \(9/4\), the exact critical value, and the exact growing nucleus/maximum asymptotics remain open. No monotonicity of the true model in \(\delta\) is asserted.
