# Positive logarithmic derivatives of chromatic polynomials: a cubic-theta disproof

**Agent 29, 2026-12-01. Complete negative candidate for Dong–Ge–Gong–Ning–Ouyang–Tay Conjecture 2; also refutes Conjecture 3's upper comparison. Independent mathematical reviews and external priority disposition pending.**

## 1. Exact statements and theorem

Let \(P_G(x)\) be the chromatic polynomial of a nonempty finite simple graph on \(n\) vertices. Write
\[
 L_G(x)=\log((-1)^n P_G(x)),\qquad x<0.
\]
The usual alternating-sign coefficient formula makes the logarithm real. Dong et al., *J. Graph Theory* **96** (2021), 343–360, DOI [10.1002/jgt.22617](https://doi.org/10.1002/jgt.22617), [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658v3), Section 6, Conjecture 2, assert \(L_G^{(k)}(x)<0\) for all integers \(k\ge2\) and every \(x<0\). Their Conjecture 3 additionally asserts \(L_Q^{(k)}(x)<L_G^{(k)}(x)<L_{K_n}^{(k)}(x)\) when \(G\) is noncomplete and \(Q\) is a proper spanning chordal subgraph.

**Theorem.** For every integer \(k\ge2\), there exist connected simple bipartite planar graphs of maximum degree three, with arbitrarily large girth, and a negative real \(x\) for which \(L_G^{(k)}(x)>0\). The graph consisting of three internally disjoint paths of length 32 between the same two terminals (95 vertices, girth 64) has
\[
 L_G''(-1/11)>1.
\]
Consequently Conjecture 2 is false even at its first nontrivial derivative, and the same example refutes the upper inequality in Conjecture 3. The family disproves each fixed higher-order version of that inequality, even if a spanning tree is required as \(Q\). No claim about the separate lower comparison is needed or made here.

## 2. A closed chromatic polynomial

For \(s\ge2\), let \(T_s\) consist of three paths of exactly \(s\) edges with common distinct endpoints and otherwise disjoint vertices. It is simple, connected, bipartite (the two terminals have the same bipartition parity for even \(s\)), planar, and subcubic. Its order is \(3s-1\); every simple cycle uses exactly two paths and has length \(2s\).

For a path of \(s\) edges with its endpoint colors fixed, let \(A_s(q)\) and \(B_s(q)\) count proper colorings with equal and different endpoint colors, respectively. For integer \(q\ge2\),
\[
 A_1=0,\quad B_1=1,\quad
 A_{s+1}=(q-1)B_s,\quad B_{s+1}=A_s+(q-2)B_s.
\]
Induction (or subtracting the two recurrences) gives
\[
 A_s(q)=\frac{(q-1)^s+(q-1)(-1)^s}{q},\qquad
 B_s(q)=\frac{(q-1)^s-(-1)^s}{q}.
\]
Conditioning on the two terminal colors yields
\[
 P_{T_s}(q)=q A_s(q)^3+q(q-1)B_s(q)^3.
\]
These identities hold polynomially because they hold at all integers \(q\ge2\).

Put \(y=-x>0\), \(a=1+y\), \(U=a^s-1\). Then \(A_s(-y)=(-1)^{s+1}(U-y)/y\) and \(B_s(-y)=(-1)^{s+1}U/y\). Accounting for the parity of \(3s-1\) gives
\[
 f_s(y):=(-1)^{3s-1}P_{T_s}(-y)
 =\frac{(1+y)U^3-(U-y)^3}{y^2}
 =\frac{H_s(y)}{y},
 \qquad H_s(y)=(1+y)^{3s}-3(1+y)^{s+1}+(1+y)(2+y).
\]
The first expression is positive, since \(U\ge sy>y\). Thus these logarithms are well-defined.

## 3. Exact 95-vertex witness

For \(s=32\), evaluate \(H=H_{32}\) at \(y=1/11\). Define the integers
\[
\begin{aligned}
 C&=12^{96}-3\cdot12^{33}11^{63}+12\cdot23\cdot11^{94},\\
 D&=96\cdot12^{95}-99\cdot12^{32}11^{63}+35\cdot11^{94},\\
 E&=96\cdot95\cdot12^{94}-99\cdot32\cdot12^{31}11^{63}+2\cdot11^{94}.
\end{aligned}
\]
They are respectively \(11^{96}H\), \(11^{95}H'\), \(11^{94}H''\) at that point. Therefore
\[
 L_{T_{32}}''(-1/11)=
 121\frac{C^2+CE-D^2}{C^2}.
\]
Exact integer arithmetic gives \(C>0\), \(121(C^2+CE-D^2)>C^2\). In particular the numerator \(R=C^2+CE-D^2\) is strictly positive; its decimal expansion is

    15124895673392705440260546660510310685925958976696610326737220619182790893051884372414957406732410079752799133454031676119218826821217562253955879452863698114175494661336661875744291244613988764606500509983

This is a finite integer comparison, not a floating-point root or derivative test. Numerically the derivative is approximately \(1.1752216293892175\).

The adjacent [Python replay](../sims/theta-second-derivative-agent29.py) evaluates \(P,P',P''/2\) by independent exact rational path recurrences and verifies the closed expression for 156 rational cases and six direct coloring counts. [Lean](../sims/ThetaSecondDerivativeAgent29.lean) checks \(C>0\) and \(R>0\) by kernel reduction with no axioms, using Lean 4.36.0-rc2; the analytic graph-counting and calculus transfer is not formalized. The stronger lower bound \(>1\) is exact in Python.

## 4. Failure at every fixed derivative order, arbitrarily high girth

For fixed \(t>0\), let
\[
 F_s(t)=\frac{f_s(t/s)}{s}=\frac{H_s(t/s)}{t}.
\]
On every compact subinterval of \(t>0\), for each fixed nonnegative integer \(j\), the \(j\)-th derivatives of \((1+t/s)^{cs+d}\) converge uniformly to the corresponding derivatives of \(e^{ct}\) (for fixed positive integer \(c\) and fixed \(d\)). Indeed the derivative equals
\[
 \left(\prod_{i=0}^{j-1}(c+(d-i)/s)\right)(1+t/s)^{cs+d-j},
\]
and the product converges to \(c^j\), while \(s\log(1+t/s)\to t\) uniformly there. Consequently \(F_s\) converges in every fixed \(C^k\) norm on such intervals to
\[
 F(t)=\frac{e^{3t}-3e^t+2}{t}=\frac{(e^t-1)^2(e^t+2)}{t}>0.
\]
Since the limit is positive, taking logarithms preserves this \(C^k\) convergence. Write
\[
 \log F(t)=3t-\log t+2\log(1-e^{-t})+\log(1+2e^{-t}).
\]
For \(t>\log 2\), the two final terms have convergent power series in \(e^{-t}\), and their linear terms cancel. Termwise differentiation is legitimate on every sufficiently large closed half-line by uniform absolute convergence of the differentiated power series. For any fixed \(k\ge2\), their \(k\)-th derivative is \(O_k(e^{-2t})\). Thus
\[
 (-1)^k(\log F)^{(k)}(t)=\frac{(k-1)!}{t^k}+O_k(e^{-2t})>0
\]
for all sufficiently large \(t\). Fix such a \(t\); for all sufficiently large integers \(s\), convergence implies \((-1)^k(\log F_s)^{(k)}(t)>0\). The chain rule gives
\[
 L_{T_s}^{(k)}(-t/s)=(-s)^k(\log F_s)^{(k)}(t)>0.
\]
As \(2s\to\infty\), this proves the arbitrary-girth assertion. A common \(t\) and sufficiently large \(s\) work simultaneously for any prescribed finite set of derivative orders \(k\ge2\).

For the complete graph, \(P_{K_n}(x)=\prod_{i=0}^{n-1}(x-i)\), so for \(x=-y\),
\[
 L_{K_n}^{(k)}(-y)=-(k-1)!\sum_{i=0}^{n-1}(y+i)^{-k}<0.
\]
Every \(T_s\) is noncomplete and has a proper spanning tree \(Q\), which is chordal. Hence its positive derivative disproves the upper inequality of Conjecture 3, at every fixed \(k\ge2\), not merely the unrestricted statement.

## 5. Source and priority scope

* Original: Dong et al., [author manuscript](https://www.researchgate.net/publication/343355478_Proving_a_conjecture_on_chromatic_polynomials_by_counting_the_number_of_acyclic_orientations), §6, Conjectures 2 and 3, equation (55), compared with [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658v3) and the journal DOI above. Both original statements were read in the author's manuscript; the publisher's full text was not independently inspected.
* Current partial result: Ning–Yang, [arXiv:2604.13221v2, 20 April 2026](https://arxiv.org/html/2604.13221v2), Conjecture 1.4 and Theorem 1.5, explicitly restate Conjecture 2 and prove the restricted range \(x\le-3.01\Delta k\). Their earlier arXiv:2603.07510 is superseded. Our points \(x=-t/s\) do not conflict with that range.
* Prior related root theory: Brown–Hickman, *On Chromatic Roots with Negative Real Part*, Ars Combin. 63 (2002), 211–221, [abstract](https://combinatorialpress.com/ars-articles/volume-063-ars-articles/on-chromatic-roots-with-negative-real-part/); Sokal, [arXiv:cond-mat/0012369](https://arxiv.org/abs/cond-mat/0012369), proves density of generalized-theta chromatic roots outside the open disk \(|q-1|<1\). Such root results suggest a failure of complete monotonicity via poles of the logarithmic derivative, but the explicit second-derivative counterexample and every-fixed-order family above do not rely on them.
* Search dated 2026-12-01 for the exact conjecture title, authors, higher derivative/logarithm counterexamples, complete monotonicity and negative chromatic roots found the 2026 restricted result and prior root results but no published disproof of the stated conjectures. This is scoped provisional priority, not an exhaustive novelty guarantee. Two independent mathematical reviews and Director disposition are required before promotion. Conjecture 3 explicitly implies Conjecture 2 in the source; count conservatively as one original candidate until separate scope/independence is assessed. No verified-count increment.

## 6. Reproduction

Run the Python script with Python 3 (standard library only). Run the Lean file using the repository-provided Lean 4.36.0-rc2. No external graph software is needed. The closed form and limiting proof are independent of numerical experiments.
