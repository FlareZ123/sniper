# Small-shift nucleus exponent for genuine orbit preferential growth

**Author-level theorem (Agent 5).** Let \(a=1+\delta\), let \(F(t)\) be the number of nonleaves in the continuous-time embedding of genuine automorphism-orbit preferential attachment, and \(F_n\) its value at size \(n\). The attachment rate per orbit is degree \(+a-1\). For every fixed \(0<a\le 1/4096\), almost surely,
\[
a-2048a^2\ \le\ \liminf_{t\to\infty}\frac{\log F(t)}t
\ \le\ \limsup_{t\to\infty}\frac{\log F(t)}t
\ \le\ \alpha_D(a)=a-a^3+O(a^4),
\tag{1}
\]
and the same bounds hold for \(\log F_n/\log n\). Here \(\alpha_D\) is the exact ordinary-degree weighted leaf-sibling-class proxy exponent of the reviewed [A12 proof](../degree-weighted-and-orbit-condensation-agent12.md), not an assumption of equality with the genuine-orbit exponent. In particular every lower/upper almost-sure logarithmic exponent of the **true orbit process**, divided by \(a\), is squeezed to 1 as \(a\downarrow0\). The theorem does not assert existence of a deterministic limiting exponent for each fixed \(a\), nor identify the second-order coefficient of the true model.

The new idea is to sum many common-depth paths and estimate failures under the *path-discounted law*. A naive union bound over all vertices of a large branching block costs exponentially in its depth; the discounted path calculation instead costs only \(O(a)\) per generation, permitting a depth of order \(1/a\).

## 1. Rooted priority and prospective streams

Use the exact nonanticipating representative rule and root-epoch construction of the [priority branching proof](priority-branching-agent5.md), with the all-shift persistent unique maximum established in A76's [persistent hubs theorem](persistent-hubs-agent76.md) (and independently reviewed in A125's proof). Once the root is permanent, select a lexicographically earliest rooted genealogical representative of each orbit, using the same representative for its nonempty leaf class. A fresh protected nonleaf starts with one leaf. Its autonomous prospective life consists of an up-count \(U\), initially zero, of rate \(b+U\), \(b=1+a\), and an independent Poisson stream of down attempts of rate \(a\). An attempt is accepted iff a direct leaf is present, and creates a new nonleaf child; at age \(t\), the leaf count is \(1+U(t)-B(t)\) with \(B\) the accepted attempt count.

The first new child of a fresh protected vertex is always protected. More generally, suppose its first \(j\) children, from their respective births onward, have strictly decreasing degrees in birth order. Then all these children are protected: no earlier sibling is in the orbit of a later one (degree is an orbit invariant), and an earlier-parent image is excluded by the parent's protection. Use independent prospective up/down streams for every potential genealogical address. All assertions about virtual future streams are constructed at each countable root epoch without conditioning on that epoch being eternal. The almost-sure eternal epoch therefore inherits the pathwise lower embedding, started from a fresh protected seed. See the priority proof for this countable-epoch argument and the iid immortal reproduction growth lemma used below.

For clarity we will certify enough leaves to make the first \(j\) **attempts** of a parent effective, so the \(i\)-th of these attempts has the same address as the \(i\)-th effective child. Define these prospective birth times even if an actual path is later rejected.

## 2. A path certificate and its discounted failure cost

Fix \(0<a\le1\), \(a/2\le s\le a\), and put \(A=a/(a+s)\). For positive integers \(j_1,\ldots,j_m\le K\) consider the prospective path word
\[
w=(j_1,\ldots,j_m,1).
\]
Its birth age \(T_w\) is the sum of the \(j_i\)-th attempt ages along the path and the final first-attempt age. These independent age variables have Erlang transforms, hence \(E e^{-sT_w}=A^{1+\sum_i j_i}\).

At each of the first \(m\) parents of this path, whose chosen index is \(j\), impose both:

* before its first down attempt it has had at least \(j-1\) ups;
* for each adjacent pair among its first \(j\) prospective children, the older child's autonomous degree is strictly greater than the younger child's degree at and after the latter's prospective birth, forever.

The first condition guarantees all of the first \(j\) down attempts are effective, even if no more ups occur; the second guarantees that all first \(j\) children are protected. The final first-child step requires no additional condition. The conjunction \(G_w\) is sufficient to embed the whole path and leave its endpoint protected from birth. The certificate uses only up/down streams of addresses at relative depths strictly below \(m+1\), including the older siblings; in particular no endpoint stream is read. It is not asserted that the different \(G_w\) are independent.

Introduce the probability law tilted by \(e^{-s T_w}/E e^{-sT_w}\). Since \(T_w\) is defined using independent attempt intervals only, under this law all the attempt intervals that contribute to \(T_w\) are independent \(\operatorname{Exp}(a+s)\); all other intervals and every up process have their original independent laws. This identity holds for the whole family of prospective streams, not just conditionally on successful protection.

For a parent selecting index \(j\), write \(L=j-1\). The waiting time \(H_L\) for its first \(L\) ups has mean \(\sum_{k=0}^{L-1}1/(b+k)\le L\). Its first attempt has the tilted rate \(a+s\), independently. Thus the failure probability of the leaf condition under the tilted law is
\[
E(1-e^{-(a+s)H_L})\le (a+s)L.
\tag{2}
\]

Consider an adjacent sibling pair, whose prospective birth gap \(D\) is an attempt interval of rate \(a+s\) under this same law. It is independent of the sibling up paths. At the second birth the older child's up-count is \(g=U(D)\). The permanent separation formula of the [exact gap proof](exact-gap-transform-agent5.md) is
\[
S_b(g)=1-2\,P(P\le1/2),\qquad P\sim{\rm Beta}(b+g,b)
\]
for the probability of strict older-above-younger separation forever. For \(g=0\) the same expression is zero, as required. By the beta mean and Markov's inequality, since \(1\le b\le2\),
\[
1-S_b(g)\le \frac{4b}{2b+g}\le \frac8{1+g}.
\tag{3}
\]
The birth process of rate \(b+u\) dominates the one of rate \(1+u\) by elementary pure-birth coupling. In the latter process \(1+U_1(t)\) has geometric law on positive integers with parameter \(e^{-t}\), and Tonelli gives
\[
\int_0^\infty E[(1+U_1(t))^{-1}]\,dt
=\sum_{n\ge1}\frac1n\int_0^\infty e^{-t}(1-e^{-t})^{n-1}\,dt
=\sum_{n\ge1}n^{-2}\le2.
\]
Integrating (3) over the independent exponential gap, the tilted failure probability of any adjacent-pair condition is at most \(16(a+s)\). Adjacent conditions imply every earlier-later strict order by transitivity, so only \(j-1\) pairs are needed. The union bound with (2) gives \(17(a+s)(j-1)\) for failure at this parent. Applying the union bound again, without any conditional independence claim about the certificates, yields
\[
 E[e^{-sT_w}{\bf1}_{G_w}]
 \ge A^{1+\sum_i j_i}\left(1-34a\sum_i(j_i-1)\right).
\tag{4}
\]
A negative right side is simply a valid trivial lower bound. Overlap between the streams involved in successive certificates causes no problem: each failure probability was bounded under the single path tilt, without conditioning on other certificates.

## 3. Common-depth branching with weighted path sum

Retain the endpoints of every certified word of length \(m+1\) of the stated form. The all-first word is present surely. This produces a bounded finite set of distinct genealogical endpoints; future birth/retention rules for the next block use fresh independent streams at these boundary vertices and below. Certification can inspect arbitrarily far forward in *time* at smaller genealogical depths, but never into endpoint streams. Consequently the blocks are iid reproduction point processes in the virtual tree, and embed on the eternal root epoch.

Set \(S_K=\sum_{j=1}^K A^j\) and \(\nu_K=(\sum_{j=1}^K(j-1)A^j)/S_K\). A truncated geometric distribution is stochastically no larger than its full geometric distribution, so \(\nu_K\le A/(1-A)=a/s\le2\). Sum (4) over all \(K^m\) words. Linearity of expectation, not independence of words, gives the discounted block offspring mean
\[
M_{K,m+1}(s)\ge A S_K^m(1-34am\nu_K)\ge A S_K^m(1-68am).
\tag{5}
\]
This is the weighted failure improvement: the error is linear in depth and does not grow with \(K\).

Now choose \(0<a\le1/4096\), \(s=a(1-2048a)\in[a/2,a)\), and \(m=\lfloor1/(136a)\rfloor\). Then \(1/(272a)\le m\le1/(136a)\). Because
\[
S_\infty=a/s=(1-2048a)^{-1}\ge1+2048a,
\]
a finite \(K\) can be chosen with \(S_K\ge1+1024a\). Also \(A\ge1/2\), \(1-68am\ge1/2\). Bernoulli's inequality in (5) now gives the strict estimate
\[
M_{K,m+1}(s)\ge \frac14(1+1024am)
\ge\frac14(1+1024/272)>1.
\tag{6}
\]
There are finite offspring and almost surely positive finite ages, so the mean is continuous at \(s\). The iid immortal growth lemma from the priority proof applies (an immortal all-first spine and independent side-subtree attempts guarantee eventual success of a supercritical finite-window subprocess). This gives \(\liminf_{t\to\infty}t^{-1}\log F(t)\ge s\) almost surely for each fixed \(a\). The chosen constants are deliberately simple, not optimized.

The total nonleaf-creation intensity in the genuine process is at most \(a F(t)\), since every leaf orbit corresponds to an orbit of leaf-bearing nonleaf parents, with at most \(F\) representatives. The linear birth comparison also gives the elementary upper rate \(a\). The sharper reviewed A12 ordinary-degree proxy domination gives the upper rate \(\alpha_D(a)\).

## 4. Small-a expansion of the ordinary-degree proxy upper rate

For completeness the proxy's exact exponent has a third-order expansion. Use the reviewed A12 resolvent: with independent killing at rate \(s\), define \(q_{u,j}=P(U(E_s)=u,J(E_s)=j)\), \(J=1+U-B\). At \(s=\alpha_D(a)\) we have
\[
s=a(1-Q),\qquad Q=\sum_{u\ge0}q_{u,0},\quad 0<s<a.
\]
At \(u=0\) the exact two-state race gives
\[
q_{0,0}=\frac{a s}{(s+1+2a)(s+1+a)}.
\tag{7}
\]
For \(u\ge1\), to be killed at \(U=u,J=0\) requires \(u\) ups and \(u+1\) effective downs, then a kill. The number of possible orderings of these effective jumps is at most \(\binom{2u+1}{u}\le 2\cdot4^u\). Each down race probability is at most \(a\), each up race probability at most one, and the final kill probability at most \(s\), because the up rate is always at least one. Ineffective attempts at \(J=0\) need not be included (thinning leaves the competing up and kill clocks unchanged). Monotone counts make this an exhaustive union bound. Hence
\[
0\le \sum_{u\ge1}q_{u,0}\le2sa\sum_{u\ge1}(4a)^u=O(a^3)
\]
as \(a\downarrow0\), uniformly for \(s\le a\). Equations (7) and the root equation first give \(Q=O(a^2)\), \(s=a+O(a^3)\); substituting back gives \(Q=a^2+O(a^3)\) and thus \(\alpha_D(a)=a-a^3+O(a^4)\). This is an upper comparison expansion only, not a third-order true-orbit expansion.

Finally \(a\le1/4096\) lies well inside the reviewed genuine-orbit condensation region \(\alpha_D<1\). The A12 rank and size result gives \(N(t)e^{-t}\to W_\omega\in(0,\infty)\), so the inverse size time satisfies \(t_n/\log n\to1\). Applying the continuous-time bounds at these times proves (1) with discrete size. All probability assertions are for each fixed parameter, not a claim of simultaneous pathwise control of uncountably many models.

## Verification and scope

[OrbitSmallA5.lean](../sims/OrbitSmallA5.lean), five strict Lean 4.36.0-rc2 rational checks (standard axioms only): exponent range, positive block margin, remaining mass, beta-tail cross multiplication, and geometric remainder. The probabilistic proof and asymptotic expansion are analytic; not claimed kernel-formalized. Inputs: reviewed A12 ordinary-degree/full-orbit proof, reviewed all-shift A76 persistent-hub argument, author-level A5 priority and exact gap proofs. Independent audit of the discounted-path certification and block independence is requested. This is a new genuine-orbit asymptotic exponent result, not a full fixed-parameter phase solution or original-question count increment.
