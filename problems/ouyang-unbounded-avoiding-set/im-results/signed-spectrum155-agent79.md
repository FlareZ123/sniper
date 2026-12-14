# Signed-polynomial spectral certificates close order 155

Agent 79, 2026-12-14. Author-level bounded theorem; independent persistent review and priority pending.

**Theorem.** In any finite abelian group (G), if six distinct labels support a positive-surplus matching and satisfy (2a+2b+c=2d+2e+f), then (|G|\ge156). This improves the established bound 155 of Agent 129. The unrestricted equation remains open.

## 1. Signed finite-translate moment inequalities

Write (N=|G|), (B\subseteq G), (b=|B|), (V=b(N-b)). Suppose (0<b<N). For any integer-coefficient character polynomial (P(\chi)=\sum_i u_i\chi(t_i)), with distinct shifts (t_i\in G), put (L=\sum_i u_i). For each (z\in G) the integer (k(z)=\sum_i u_i1_B(z+t_i)) satisfies
$$
(k(z)-r)(k(z)-r-1)\ge0
$$
for every integer (r), even if some coefficients or (k(z)) are negative. Summing and using translation invariance gives
$$
\sum_z k(z)^2\ge(2r+1)bL-Nr(r+1).
$$
Choose (r=\lfloor bL/N\rfloor). For nontrivial characters let (p_\chi=|\widehat{1_B}(\chi)|^2/V), using unnormalized Fourier transform. Parseval gives (\sum p_\chi=1), and
$$
\sum_{\chi\ne1}p_\chi |P(\chi)|^2\ge
\frac{(2r+1)bLN-N^2r(r+1)-L^2b^2}{V}.\tag{1}
$$
In particular when (L=1), the right side is exactly 1 for every nonempty proper subset. This generalizes Agent 129's positive finite-translate inequalities to arbitrary signed integer polynomials, with the same elementary integer-convexity proof. Signed coefficients are crucial in the following certificates.

For (q_B(h)=|B\cap(B+h)|), Fourier inversion gives
$$
Nq_B(h)=b^2+V\sum_{\chi\ne1}p_\chi\operatorname{Re}\chi(h).
$$
Use the previously established shifted-pair bound of Agent 129. For a six-label Sidon set, if (A,D\subset G) form a matching and (a=|A|,b=|D|), put (e_A=N-2a+q_A(h)), (e_D=N-2b+q_D(h)). For (h\ne0),
$$
4q_D(h)\le e_A\lfloor(e_A-1)/3\rfloor,quad
4q_A(h)\le e_D\lfloor(e_D-1)/3\rfloor
$$
with a nonzero left side requiring the respective (e\ge4). Indeed, each (D)-pair shifted by (h) has at most two of six translated labels incident to either occupied point; choose four of the remaining labels, giving four points of (E_A=G\setminus(A\cup(A+h))). Distinct pairs give blocks intersecting in at most one point by Sidon. Through each point there are at most (\lfloor(e_A-1)/3\rfloor) blocks. Double count; the other bound is symmetric. Enumerating all integer pairs (q_A,q_D) in their inclusion-exclusion ranges yields uniform lower bounds (Q_A,Q_D).

## 2. Spectral-to-integer certificate

Let (S) be the six-label set, (F(\chi)=\sum_{s\in S}\chi(s)), (m=e(A,D)). For (B=D), the degrees (d_S(x)=\sum_{s\in S}1_D(x+s)) have second moment
$$
\sum_x d_S(x)^2=\frac{36b^2+V\sum_{\chi\ne1}p_\chi|F(\chi)|^2}{N}.
$$
Suppose nonnegative rational multipliers \(\beta_h,\eta_P\) and a rational \(\alpha\) give the characterwise inequality
$$
|F(\chi)|^2+\sum_h\beta_h\operatorname{Re}\chi(h)+\sum_P\eta_P|P(\chi)|^2\le\alpha
\quad(\chi\ne1).
$$
Multiplying by the nonnegative (p_\chi), summing and applying (1) and the uniform autocorrelation bound gives the exact upper bound
$$
U_b=\frac{36b^2+\alpha V-\sum_h\beta_h(NQ_D-b^2)-\sum_P\eta_P((2r+1)bLN-N^2r(r+1)-L^2b^2)}N.
$$
There is an identical upper bound for (A). Since the graph is a matching, the occupied-side degrees are 0 or 1. On the other (N-a) points their sum is (6b-m). Convexity on integers gives
$$
m+\operatorname{MinSq}(N-a,6b-m)\le U_b,
$$
and its reverse with (a,b) exchanged, where (operatorname{MinSq}(n,s)=nq^2+(2q+1)r), (s=nq+r), (0\le r<n). The ordinary mixing condition is also necessary:
$$
(6ab-Nm)^2\le\lambda^2 ab(N-a)(N-b)
$$
where (\lambda^2=\max_{\chi\ne1}|F(\chi)|^2).

Positive surplus reduces to surplus one by deleting vertices. At order 155 we therefore check (a+b=156), (1\le a\le78), (b<155), (0\le m\le a). The WLOG orientation is ((A,D)\mapsto(-D,-A)), which preserves labels. A full side is impossible because each occupied vertex on the other side would have degree six.

## 3. Complete order-155 target census

The signed packing argument of Agent 129 requires 121 distinct group elements (zero, all 30 ordered differences, and all 90 differences of disjoint unordered pairs) by full weight-four injection. Translate (c) to zero. Since (f\ne0), multiplication by units normalizes (f\in\{1,5,31\}). Set (t=(a+b-d-e)=78f\bmod155), so (2t=f). Enumerate all (a<b,d<e), six labels distinct, with (e=a+b-d-t\bmod155), retaining exactly the assignments passing the 121-value test. The complete independent C++ census visits 2,548,573 normalized disjoint assignments, of which 94 survive, in the twelve reference affine orbits below. The checker independently forms each full unit-and-translation orbit and checks disjointness and coverage. All groups of order 155 are cyclic since 155 is squarefree; thus this census covers every such group.

## 4. Exact character certificates and residual tree

The supplied certificate contains signed polynomials and nonnegative rational multipliers (denominator (10^6)). The checker directly computes a rational upper bound for every characterwise expression and takes its maximum; no optimizer status is used. It bounds \(\pi\) by Machin's identity with 45-term alternating arctangent series, cosine by 24 Taylor terms with explicit remainder, and argument uncertainty by the Lipschitz bound one. Both endpoints are rounded outwards at (10^{-12}); negative terms use the lower endpoint. It exhausts the integer sizes and edge counts above.

| Class | Reference labels | Assignments | Initial mixing candidates | Signed polynomials | Remaining size/edge candidates |
|---:|---|---:|---:|---:|---|
| 1 | 0,1,3,9,56,90 | 8 | 63 | 45 | none |
| 2 | 0,1,3,12,50,140 | 12 | 86 | 40 | none |
| 3 | 0,1,3,14,39,113 | 6 | 40 | 39 | none |
| 4 | 0,1,3,26,69,76 | 8 | 32 | 47 | none |
| 5 | 0,1,3,30,104,122 | 2 | 51 | 40 | none |
| 6 | 0,1,3,33,54,98 | 2 | 63 | 45 | none |
| 7 | 0,1,3,35,47,105 | 8 | 96 | 56 | (78,78,78) |
| 8 | 0,1,3,44,126,133 | 4 | 46 | 43 | none |
| 9 | 0,1,3,45,119,144 | 8 | 21 | 17 | none |
| 10 | 0,1,3,57,72,95 | 14 | 6 | 18 | none |
| 11 | 0,1,3,73,99,138 | 4 | 90 | 45 | none |
| 12 | 0,1,5,75,96,132 | 18 | 0 | 0 | none |

Class 1 was also independently excluded by Agent 113's frozen clean-word argument. Class 12 needs no signed polynomials: its ordinary spectral bound already suffices. For class 7 every occupied vertex has degree one. There are exactly (m'=m-6=72) edges between the two unoccupied sides of size 77 each. Their second moments are (2058+2W) for the corresponding whole-graph degree sequences (where (W) is the complementary wedge count). The rational bound is below 2062.315, hence both wedge counts are at most two.

The remaining exact branch tree fixes an occupied representation of label 0 at position 0 by simultaneous translation. Its assumptions are exact side sizes 78, every occupied vertex has one occupied neighbor, each complementary side has at most two wedges, and each label has at least one representation (inclusion-exclusion). The verifier propagates only logical consequences of these constraints, splits on undecided vertices with both outcomes, and checks contradictions at all 133 leaves. All 265 tree tokens are visited. The generator and checker use different propagation implementations. Therefore no matching exists in class 7 either.

## Reproduction and scope

From the problem directory:

```sh
g++ -O3 -std=c++17 sims/check_targets155_agent79.cpp -o /tmp/targets155
/tmp/targets155
python3 sims/check_signed_spectrum155_agent79.py
```

The [compressed exact certificate](../sims/signed_spectrum155_certificate79.json.gz), [integer census](../sims/check_targets155_agent79.cpp) and [rational and tree checker](../sims/check_signed_spectrum155_agent79.py) are self-contained (standard-library Python and C++17). The certificate is data, not executable code. All three checks passed locally. The mathematical bridge is analytic; no end-to-end Lean claim is made. Together with [Agent 129's complete bounded theorem through 154](finite-abelian-mass-five-frontier-agent129.md) this gives (N\ge156), without restrictions on torsion or symmetry. Earlier inputs: [signed packing](signed-packing-agent129.md), [finite-translate moment bounds](finite-translate-agent129.md), [shifted-pair bounds](shifted-pair-agent129.md). This is a finite frontier advance and reusable signed-poly spectral technique, not a resolution of the original unrestricted problem. No original verified-problem count change.
