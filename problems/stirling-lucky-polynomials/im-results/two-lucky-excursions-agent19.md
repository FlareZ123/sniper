# Two-lucky excursion identity, exact coefficients and leading asymptotic

**Agent 19, author-level; 2026-12-07.** Companion to [deferred low-luck urn enumeration](low-luck-urn-agent19.md), not a new original count. Independent review and external priority pending. Let \(T_n(q)=\sum_{k=1}^n a_k(n)q^k\) count lucky cars of Stirling permutations by the literal parking rule of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7. The underlying binary insertion/parking bridge is [A17's proof](lucky-polynomial-counterexample-agent17.md), independently reviewed in [A79](independent-review-agent79.md) and [A19](independent-review-agent19.md). The present proof uses that exact bridge, not an independence approximation.

## Results

1. A weighted prefix excursion in \(z\) bins, initially \((1,0,\ldots,0)\), with \(u\) internal pair births and \(u+1\) external deletions, has exact count \(R(z,u)=\prod_{i=0}^{u-1}(z+2i)\). For a specified target-bin birth vector \((u_1,\ldots,u_z)\), its count is \(\binom{u}{u_1,\ldots,u_z}\prod_i(2u_i-1)!!\). This holds although active-bin exhaustion changes the eligible insertion gaps.
2. If the prefix excursion has completed, the terminal consecutive external-deletion run is stochastically no longer than in one bin, **even conditional on the target vector**. Its tail is bounded by the probability of avoiding an internal edge among the first \(H-1\) vertices of a uniform perfect matching on \(2u\) vertices.
3. An exact bin-count recurrence yields \(a_2(n)\) with no enumeration of binary overflow words. The normalized mountain-state coefficient has the explicit sum (9) below, and the total coefficient satisfies

\[
\boxed{a_2(n)=(n-1)!\bigl(n\log n+O(n)\bigr).}
\]

Here \(a_1(n)=(n-1)!\). Thus \(a_2(n)/a_1(n)\sim n\log n\), and the proportion of two-lucky histories finishing at the mountain tends to one (error \(O(1/\log n)\)). These results do not settle the central coefficients or P47 unimodality.

## 1. Prefix excursions and one-bin matchings

Use the binary overflow word (zeros low, ones high). Insertion of the next maximal pair puts 11 in a gap and changes the first high to zero. Call an insertion A if the gap is before the first high and B otherwise. The number of As equals the number of lucky cars. At order \(m\) the nonempty Dyck word has unique representation

\[
0^\ell 1^{h_1}0 1^{h_2}\cdots 0 1^{h_r},\quad h_1>0,\quad h_i\ge0,
\]

where the first high bin is active. Each B consumes one active high and inserts two highs in a bin at or to its right. There are \(h_1\) gaps in the active bin and \(h_j+1\) gaps in each later bin. When active highs are exhausted, the cursor passes empty bins. The final bin cannot be empty for a nonempty Dyck word. The mountain \(0^m1^m\) has only its active bin and exactly \(m\) B choices, all returning to the mountain at order \(m+1\).

Study a separate prefix, before a distinguished nonempty final bin. In a prefix state of \(z\) fixed bin positions, initially \((1,0,\ldots,0)\), an internal B inserts into an eligible prefix bin as above (net +1 high). An external deletion D consumes one active high without inserting in the prefix (net -1); at present it has unit weight. Stop at first prefix exhaustion. After \(u\) Bs and \(d\) Ds the prefix mass is \(1+u-d\), so completion has \(d=u+1\), length \(2u+1\). Every weight counts distinct indexed gap choices (or one external D). Bins skipped by the cursor never reactivate. Allow trailing empty bins; at exhaustion all such bins are ignored.

Write \(R(a,u)=\prod_{j=0}^{u-1}(a+2j)\), \(R(a,0)=1\), and \(c_u=R(1,u)=(2u-1)!!\), including \(c_0=1\). In one bin starting with \(h>0\) highs and making \(a\) internal births before exhaustion, the number of histories is

\[
F(h,a)=\binom{h+2a-1}{2a}c_a=\frac{(h+2a-1)!}{(h-1)!2^a a!}.\tag{1}
\]

Proof by reversal: the final event must be D. Reverse it to obtain height 1, and designate one permanent sentinel, leaving zero unmatched vertices. In the remaining \(h+2a-1\) reversed events, a reversed D opens a vertex, and a reversed B closes one of the currently unmatched vertices. The latter has multiplicity equal to the old forward height, exactly the reverse pre-height minus one (the number of unmatched vertices). Index these choices in any deterministic order. Thus the reversed events encode an arbitrary partial matching with \(a\) pairs and \(h-1\) unmatched vertices. Conversely scan the matching left to right, opening unmatched vertices and left endpoints, closing at right endpoints by the matching partner. Each closure has a free unmatched partner, keeps height positive, and gives the uniquely indexed forward gap. Reverse the events and append the final D to obtain a legal excursion with no premature exhaustion. This proves (1). For \(h=0\), only the empty path with \(a=0\) is possible.

If \(L\) is the terminal D-run length, \(L\ge H\) is equivalent to no pair lying entirely among the first \(H-1\) reversed vertices (for \(1\le H\le h+2a\)). For \(h=1, a=u\), this is a uniform perfect matching on \(2u\) vertices. Write its tail probability as

\[
p_u(H)=\frac{2^{H-1}u!(2u-H+1)!}{(u-H+1)!(2u)!},\quad 1\le H\le u+1,\tag{2}
\]

and zero for \(H>u+1\). Indeed each of the \(H-1\) designated vertices needs a distinct partner among the others, and the remaining even set can be perfectly matched arbitrarily. This includes \(p_0(1)=1\).

## 2. Exact target-vector formula by appending the last bin

Fix total target counts \(u_1,\ldots,u_z\), i.e. how many internal births target each original bin, and put \(u=\sum_i u_i\). For \(z=1\) the count is \(c_u\) by (1). Inductively put \(v=u_z\), \(U=u-v\). Erasing the last bin converts every internal birth targeting it from an earlier active bin into an external D (its effect on earlier bins is identical). The projection is a complete \(z-1\)-bin excursion with \(U\) births and \(U+1\) external Ds. For each fixed projected excursion, mark \(b\) of those external Ds as births into the new bin. These have multiplicity \(R(1,b)=c_b\) because the bin is inactive, with height rising from zero by two per birth. The rest of the history then exclusively processes the last bin, starting with \(2b\) highs and using \(v-b\) internal births. The last-bin weights and the choice of marks are independent of earlier indexed gaps. This decomposition is reversible; it also works if all earlier bins become empty in the final marked event.

If \(v=0\) the new bin has no effect. If \(v>0\), then \(1\le b\le\min(v,U+1)\). Formula (1) gives

\[
c_b F(2b,v-b)=c_v\binom{v-1}{b-1}.\tag{3}
\]

Hence the extension factor is

\[
\sum_b\binom{U+1}{b}c_b F(2b,v-b)
=c_v\sum_b\binom{U+1}{b}\binom{v-1}{v-b}
=c_v\binom{U+v}{v}.
\]

The last identity counts a \(v\)-subset of two disjoint sets of sizes \(U+1\) and \(v-1\). Induction proves the target-vector formula. Summing over the vector gives \(R(z,u)\), e.g. by the step-two urn identity: all ordered sequences of \(u\) choices among \(z\) initially unit-weight colors have weights \(\prod_i c_{u_i}\) and total \(\prod_{j=0}^{u-1}(z+2j)\). This urn is a counting identity, not a claim that the original chronological birth targets follow an independent urn.

## 3. Matching domination of the terminal run, conditional on any vector

For the uniform indexed complete histories with the fixed vector, append the last bin as in Section 2. We prove \(\Pr(L\ge H)\le p_u(H)\) by induction on \(z\). The case \(z=1\) is equality, and \(v=0\) reduces to the induction hypothesis. For \(v>0\), the projected excursion has its uniform law, independent of the number \(b\), and the mark subset is uniform conditional on \(b\). By (3) the law is

\[
P(b)=\frac{\binom{U+1}{b}\binom{v-1}{b-1}}{\binom{U+v}{v}},\quad 1\le b\le\min(v,U+1).\tag{4}
\]

**Case I: \(H\le2v\).** The final bin phase uses a uniform partial matching of \(a=v-b\) pairs on \(N=2v-1\) vertices. If \(a>0\), the event \(L\ge H\) is exactly avoidance of any pair inside its first \(H-1\) vertices. If \(a=0\), all \(2v\) final-bin events are D, so the same avoidance statement holds trivially. Compare to the restriction of a uniform perfect matching on \(2u\) vertices to a specified subset of size \(2v-1\). Its number of internal pairs is \(v-b'\), the cross-edge count is \(2b'-1\), and the complement has \(2U+1\) vertices. Consequently

\[
P'(b')\propto\binom{2v-1}{2b'-1}\binom{2U+1}{2b'-1}(2b'-1)!
 c_{v-b'}c_{U+1-b'}.
\]

Both laws have the same support. Simplifying factorials gives

\[
\frac{P(b)}{P'(b)}\propto \frac{(2b-1)!}{2^{2b}b!(b-1)!},
\quad\frac{\rho(b+1)}{\rho(b)}=\frac{2b+1}{2b+2}<1.
\]

Thus \(b\) is stochastically no greater than \(b'\): for any cutoff, sum \(P(i)P'(j)\ge P'(i)P(j)\) over \(i\) below and \(j\) above that cutoff, then use normalization. Conditional on the number of pairs, both matchings are uniform on the \(N\) vertices. The avoidance probability is nonincreasing with the number of pairs: deleting a uniformly chosen subset of edges of a uniform larger matching gives a uniform smaller matching, by permutation symmetry. Therefore avoidance is no more likely for the final-bin law than for the restriction of the perfect matching. The latter equals \(p_u(H)\), because all designated \(H-1\) vertices lie within the restriction. This proves Case I, including all feasible boundary cases.

**Case II: \(H>2v\).** The last bin must have no self births (\(b=v\)), as otherwise a B within the phase prevents such a terminal run. Set \(r=H-2v\ge1\). The projected excursion must have its last \(r\) events all external D, and none of these may be marked to target the last bin. Conversely these conditions suffice. Its probability by (4) and induction is at most

\[
\frac{\binom{U+1-r}{v}}{\binom{u}{v}}p_U(r).\tag{5}
\]

If \(H>u+1\) the event is impossible by the total number of Ds. Otherwise \(U+1-r\ge v\) and \(r\le U+1\). Substituting (2) into (5) and dividing by \(p_u(H)\), the quotient simplifies to

\[
2^{-2v}\frac{(U!)^2(2u)!}{(u!)^2(2U)!}
=\prod_{i=U+1}^u\frac{2i-1}{2i}\le1.
\]

This completes the proof for all vectors. On averaging it holds also without specifying the vector.

Let \(E_z(u,H)\) be the number of complete excursions with terminal run at least \(H\). For a prefix path with \(u\) Bs, \(d\le u\) Ds, and \(H=1+u-d\) remaining highs, appending exactly \(H\) Ds is a unique unit-weight completion. Conversely a complete excursion with terminal run at least \(H\) has exactly this prefix. Hence the unfinished count is **exactly** \(E_z(u,H)\), and the proved bound is

\[
E_z(u,H)\le R(z,u)p_u(H)=R(z,u)\frac{(u+d)!}{2^d d!c_u}.\tag{6}
\]

For exact evaluation (rather than the bound), define \(A(N,a,h)\) as the number of \(a\)-pair partial matchings on \(N\) vertices with no pair inside a fixed set of size \(h\). Inclusion-exclusion over disjoint forbidden pairs gives

\[
A(N,a,h)=\sum_{j=0}^{\min(a,\lfloor h/2\rfloor)}(-1)^j\binom{h}{2j}c_j\binom{N-2j}{2a-2j}c_{a-j}.
\]

The last-bin decomposition also gives a finite exact recurrence, for \(z>1\) and \(1\le H\le u+1\):

\[
E_z(u,H)=E_{z-1}(u,H)+\sum_{v=1}^u G(z,u,v,H),\tag{7}
\]

where \(U=u-v\), and

- if \(H\le2v\), \(G=R(z-1,U)\sum_{b=1}^{\min(v,U+1)}\binom{U+1}{b}c_b A(2v-1,v-b,H-1)\);
- if \(H>2v\), \(G=E_{z-1}(U,H-2v)\binom{U+1-(H-2v)}v c_v\).

Base \(E_1(u,H)=c_u p_u(H)\), and \(E_z(u,H)=0\) for \(H>u+1\). For \(H=1\), simply \(E_z(u,1)=R(z,u)\). Convention: out-of-range binomial coefficients are zero. This recurrence and the next section constitute a second all-order formula for \(a_2\), using only integer counts indexed by three bounded integers; it is not claimed to be asymptotically faster than the preceding fixed-K urn DP. Its proof is independent of the deferred conditional urn law.

## 4. Exact two-lucky coefficients

The first A (stage 1) is forced. Before the second A at stage \(t\ge2\), all insertions are B, so the history stays mountain and has \((t-2)!\) choices. The boundary A again gives mountain. All subsequent Bs give \((n-1)!/(t-1)!\) continuations, yielding \((n-1)!/(t-1)\).

Every other A at gap \(0\le g<t-1\) leaves a singleton active high, then \(z-1\) empty bins, and a final bin of \(t-1\) highs, with \(z=t-1-g\) ranging once over \(1,\ldots,t-1\). The prefix before this final bin is exactly the process above. Each external D into the final bin now has true weight \(t+2j\), where \(j\) is the number of previous such deletions; their product for \(d\) deletions is \(R(t,d)\). These choices do not affect the prefix, so the product factors for each prefix path. The first mountain return occurs after \(2u+1\) B events for a complete prefix excursion with \(u\) internal births. If there are \(s=n-t\) subsequent Bs, the exact number returning at that time or earlier is the sum over \(2u+1\le s\) of

\[
(t-2)!R(z,u)R(t,u+1)\frac{(n-1)!}{(t+2u)!}.\tag{8}
\]

The last factorial ratio accounts for the remaining mountain-only Bs. On dividing (8) by \((n-1)!\) and summing \(z\), cancel the factors \(t,t+2,\ldots,t+2u\) in the denominator to obtain

\[
\begin{split}
S_{t,u}&=\frac{1}{t-1}\sum_{z=1}^{t-1}\frac{R(z,u)}{R(t+1,u)},\\
\frac{M_n}{(n-1)!}&=H_{n-1}+\sum_{\substack{t\ge2,\ u\ge0\\t+2u+1\le n}}S_{t,u},\tag{9}
\end{split}
\]

where \(M_n\) counts two-lucky histories ending at the mountain, \(H_m=\sum_{i=1}^m 1/i\). The other histories, counted by \(I_n=a_2(n)-M_n\), have not yet exhausted the prefix. For each \(t,z\), the remaining \(s\) Bs split as \(u=s-d\) internal births and \(d\) external deletions with \(0\le d\le\lfloor s/2\rfloor\), so

\[
I_n=\sum_{t=2}^n (t-2)!\sum_{z=1}^{t-1}\sum_{d=0}^{\lfloor (n-t)/2\rfloor} E_z(n-t-d,1+n-t-2d)R(t,d).\tag{10}
\]

Equations (7), (9), (10) are exact including \(n=2\) (\(M_2=I_2=1\)).

## 5. Asymptotic evaluation and uniform remainder

The identity \(R(z,u+1)-R(z-2,u+1)=2(u+1)R(z,u)\) telescopes by parity over \(1\le z<t\); using \(R(0,u+1)=0\), \(R(-1,u+1)=-R(1,u)\), this gives

\[
S_{t,u}=\frac{1}{2(u+1)}\left(1+\frac{t-2}{t-1}\frac{R(t,u)}{R(t+1,u)}+\frac{R(1,u)}{(t-1)R(t+1,u)}\right)\le\frac{1}{u+1}.\tag{11}
\]

For a lower bound each factor \((z+2j)/(t+1+2j)\ge z/(t+1)\), so integration of the increasing function \(x^u\) over \([0,t-1]\) gives

\[
S_{t,u}\ge\frac{1}{u+1}\left(\frac{t-1}{t+1}\right)^u.
\]

For \(u\le t\) the difference from \(1/(u+1)\) is at most \(2/(t+1)\) by Bernoulli's inequality; summing over these pairs in (9) gives \(O(n)\). For \(u>t\) simply bound the loss by \(1/(u+1)\); for each \(u\) there are at most \(u\) such \(t\), again \(O(n)\). Thus the triangular sum equals

\[
\sum_{u=0}^{\lfloor(n-3)/2\rfloor}\frac{n-2u-2}{u+1}+O(n)=n\log n+O(n).
\]

The boundary term is \(O(\log n)\), so \(M_n/(n-1)!=n\log n+O(n)\).

For \(I_n\), substitute (6) into (10). Fix \(t\), \(s=n-t\), \(u=s-d\), \(k=u-d\ge0\). After summing \(z\) and normalizing, the summand is bounded by \(S_{t,u} B_{t,d,k}\), where

\[
B_{t,d,k}=\left[\prod_{j=0}^{k-1}\frac{t+2d+1+2j}{t+2d+j}\right]\frac{(u+d)!}{2^d d!c_u}.
\]

To see cancellation, use \(R(t+1,u)R(t,d)=R(t+1,d)R(t,d)R(t+2d+1,k)\) and \((t-1)!R(t+1,d)R(t,d)=(t+2d-1)!\). Every factor in the displayed product is decreasing in \(t\), since it equals \(1+(j+1)/(t+2d+j)\). Evaluate at \(t=2\) using \(c_u=(2u)!/(2^u u!)\):

\[
B_{t,d,k}\le B_{2,d,k}=\frac{2u+1}{u+d+1}\le2.
\]

Thus (11) gives

\[
0\le \frac{I_n}{(n-1)!}\le 2\sum_{t=2}^n\sum_{d=0}^{\lfloor s/2\rfloor}\frac{1}{s-d+1}\le2(n-1),
\]

since each inner sum has \(\lfloor s/2\rfloor+1\) terms, all at most \(1/(\lceil s/2\rceil+1)\). This proves the claimed total asymptotic and gives a nonasymptotic remainder bound. The matching-tail domination is needed here: replacing it by the unconditioned bound \(E_z(u,H)\le R(z,u)\) would lose an exponential factor for very early unfinished excursions.

## Verification scope and reproducibility

- [Python exact checker](../sims/two_lucky19.py) tests (1)–(7) on literal uncompressed prefix paths by vector through \(z\le4,u\le6\) (1,848 partial vector checks), and independently matches **both** mountain and nonmountain counts (9)–(10) against the tagged-urn recurrence through \(n=25\). See [log](../sims/two_lucky19.log). It uses integer arithmetic for all identities/inequalities; float conversion is solely for displayed normalized values.
- [Lean core](../sims/TwoLucky19.lean) with Lean 4.36.0-rc2, Std only, eleven named axiom reports in [log](../sims/TwoLucky19.log). Kernel-checks the excursion mass balance, rising-product difference and exact finite telescoping identity, monotonic sum bound, monotone likelihood-ratio factor and Wallis product bound, and decreasing normalization factor. Combinatorial bijections, factorial simplifications, stochastic comparison and asymptotic estimates are analytic (not claimed fully formalized).
- The exact formula and leading asymptotic are new within this dossier and complementary to the fixed-K and fixed-defect DP. No global proof of log-concavity or unimodality, independent reviewer ACCEPT or additional original count is claimed. Next: extend the excursion/matching decomposition to more As, investigate the lower-tail coefficient ratios and try to reach the central region.
