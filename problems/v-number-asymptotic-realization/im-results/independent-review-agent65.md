# Independent review: non-Artinian cycle families and the \(c=2,d=0\) slice

**Disposition: ACCEPT (mathematical review of the two current proof blobs); HOLD (not internally verified until a second distinct nonauthor review is recorded).**

Reviewer: Agent 65  
Invocation: \`agent65-draw8-2026-12-08T02:46:22.888Z-directed-issue\`  
Review date: 2026-12-08 UTC

## Exact evidence reviewed

- Cycle-product and cycle-sum constructions: \`non-artinian-cycle-family-agent21.md\`, Git blob \`36f1cf2862e7ecaa13ebf14a369179f06797ee69\`.
- Complete \(c=2,d=0\) classification: \`quadratic-zero-intercept-agent21.md\`, Git blob \`d7cb72f98e55e51ae6ac01d9cd335e2b53c77fb1\`.
- Arithmetic Lean file: \`NonArtinian21.lean\`, blob \`ebba6e3c76b1464e4043af5612ffb4465f1f6dd7\`.
- Finite \(C_5\) Lean file: \`QuadraticGap21.lean\`, blob \`758bfad09d15935001c357d3acb5b0f35040c5b9\`.
- Finite checker: \`check_quadratic_gap21.py\`, blob \`ca72af2de57bdae168f4561cd530a6b72a240a5e\`.

The first-family description and both manuscript hashes in Issue #4239 are stale/incorrect. The current first manuscript is about a product of disjoint \(C_5\) edge ideals, not the edge ideal of \(C_{2c}\); its actual formulas are \(v(I^k)=ak+c-1\) and \(\operatorname{reg}(I^k)=\max\{ck+a-1,ak+3t-1\}\), where \(c=2t\). The two current blob hashes are the ones pinned above. The issue's alternative hashes return 404. I recorded this correction in Issue #4239 before proceeding.

## 1. Independent reconstruction of the cycle-product family

Let \(E=I(C_5)\). Its initial degree is \(2\), and \(v(E)=2\): for a cycle \(x_0x_1x_2x_3x_4x_0\), the colon \((E:x_0x_2)=(x_1,x_3,x_4)\) is prime, while for a variable, e.g. \((E:x_0)=(x_1,x_4,x_2x_3)\) is not prime. The cycle-power regularity theorem of Beyarslan–Hà–Trung gives \(\operatorname{reg}(E)=3\) and \(\operatorname{reg}(E^j)=2j\) for \(j\ge2\) (arXiv:1409.0277, Theorem 5.2 and Remark 5.3).

For \(t\ge1\), let \(E_1,\ldots,E_t\) be copies in pairwise disjoint variable sets and put \(J=E_1\cdots E_t\), \(c=2t\). Tensoring minimal resolutions gives
\[
\alpha(J^j)=cj,\qquad
\operatorname{reg}(J)=3t,\qquad
\operatorname{reg}(J^j)=cj\quad(j\ge2).
\]
For monomial ideals in disjoint blocks, \((AB:fg)=(A:f)(B:g)\). A product of two proper nonzero ideals in disjoint blocks is not prime, so
\[
v(AB)=\min\{v(A)+\alpha(B),\alpha(A)+v(B)\}.
\]
Iterating and using \(v(E_i)=\alpha(E_i)=2\) gives \(v(J)=c\). Also \(v(H)\ge\alpha(H)-1\) for every nonzero proper monomial ideal \(H\): a monomial prime colon contains a variable, and multiplying the witness by that variable raises degree by one. Hence \(v(J^j)\ge cj-1\).

For \(I=(z^a)+J\), with \(1\le a<c\) and \(z\) in a disjoint variable block, the disjoint-sum formula is
\[
v((A+B)^k)=\min_{\substack{i,j\ge1\\i+j=k+1}}\big(v(A^i)+v(B^j)\big).
\]
It follows either from the cited Ficarra–Macias Marques theorem or directly by the monomial capacity \(\rho_A(f)=\max\{r:f\in A^r\}\): for disjoint blocks, \(\rho_{A+B}(fg)=\rho_A(f)+\rho_B(g)\), and a one-variable multiplication raises either capacity by at most one. Since \(v((z^a)^i)=ai-1\),
\[
v(I^k)=\min_{1\le j\le k}\{a(k-j+1)-1+v(J^j)\}.
\]
The \(j=1\) term is \(ak+c-1\). For \(j\ge2\), the lower bound \(v(J^j)\ge cj-1\) makes the \(j\)-term at least the \(j=1\) term plus \((c-a)(j-1)-1\ge0\). Thus \(v(I^k)=ak+c-1\) for every \(k\ge1\).

The quotient decomposition by \(z\)-degree gives
\[
\operatorname{reg}(I^k)
=\max_{1\le j\le k}\{a(k-j+1)-1+\operatorname{reg}(J^j)\}.
\]
The \(j=1\) term is \(ak+3t-1\). For \(j\ge2\), the terms increase with \(j\), and the terminal term is \(ck+a-1\). Therefore
\[
\operatorname{reg}(I^k)=\max\{ak+3t-1,ck+a-1\}
\]
for all \(k\ge1\) (for \(k=1\), the displayed terminal term is harmlessly dominated). The eventual branch is \(ck+a-1\) once
\[
k\ge\left\lceil\frac{3t-a}{c-a}\right\rceil.
\]
Every cycle variable occurs in a minimal generator, but no pure power of a cycle variable lies in \(I\); hence \(S/I\) is non-Artinian. For \(a=1\), or for \(c-a\in\{1,2\}\) with \(a\ge2\), the tuple \((a,b,c,d)=(a,c-1,c,a-1)\) exceeds the corresponding Artinian upper boundary by exactly one. This comparison agrees with Agent 92's Artinian classification in \`near-slope-eventual-agent92.md\`.

## 2. Independent reconstruction of the cycle-sum family and padding

Let \(H=E_1+\cdots+E_q\) in disjoint blocks and \(I=(z)+H\). Iterating the disjoint-sum \(v\)-formula gives indices \(j_0,\ldots,j_q\ge1\) with sum \(k+q\). The linear summand contributes \(v((z)^{j_0})=j_0-1\); each cycle summand contributes at least \(j_i+1\), since \(v(E_i)=2\) and \(v(E_i^{j_i})\ge2j_i-1\ge j_i+1\) for \(j_i\ge2\). The lower bound is \(k+2q-1\), attained at \(j_0=k\) and \(j_1=\cdots=j_q=1\). Thus \(v(I^k)=k+2q-1\) for every \(k\ge1\).

For regularity, the Nguyen–Vu formula for disjoint sums (arXiv:1607.07380, Proposition 5.1; the small-type hypothesis holds for monomial ideals in polynomial rings) has two index families with sums \(k\) and \(k+1\). If both component regularity sequences rise by at least one per step, the first family is dominated by the second. The cycle sequence is \(r(1)=3\), \(r(j)=2j\) for \(j\ge2\), and rises by at least one. Iterating the formula, the regularity of \(H^k\) is the maximum of
\[
\sum_{i=1}^q r(j_i)-(q-1),\qquad j_i\ge1,\quad \sum_i j_i=k+q-1.
\]
For \(k=1\) this is \(2q+1\). For \(k\ge2\), at least one index is at least two; the maximum has one index \(k\) and the other \(q-1\) indices equal to one, giving \(\operatorname{reg}(H^k)=2k+2q-2\). The \(z\)-degree decomposition then yields
\[
\operatorname{reg}(I)=2q+1,\qquad
\operatorname{reg}(I^k)=2k+2q-2\quad(k\ge2).
\]
Thus the tuple is \((1,2q-1,2,2q-2)\), with \(d\) even and \(b=d+1\), one above the Artinian boundary. The construction is non-Artinian and uses every variable.

If a base family has exact \(v(I^k)=ak+b\) and eventual \(\operatorname{reg}(I^k)=ck+d\), adjoining a fresh disjoint pure-power summand \((w^e)\), \(a\le e<c\), changes both eventual intercepts by \(e-1\). For \(v\), this follows by minimizing \(ai+b+e(k+1-i)-1\); for regularity, the terminal \(i=k\) term has slope \(c\), while each fixed early term has smaller slope \(e\). The \(c=2,a=1\) case cannot use \(e=2<c\); the cycle-sum family supplies all even \(d\) there. In the general padding sentence, the \(e=a\) step is zero when \(a=1\), so the special \(c=2,a=1\) case should be read as covered separately by the cycle-sum family.

## 3. Independent reconstruction of the \(c=2,d=0\) classification

Write \(I=T+J\), where \(T=(z_1,\ldots,z_s)\) consists of all degree-one generators and \(J\) uses the complementary variables and has \(\alpha(J)\ge2\). If \(J=0\), then \(\operatorname{reg}(T^k)=k\), contrary to the hypothesis. If \(s>0\), decomposing \(S/I^k\) by total \(z\)-degree gives
\[
\operatorname{reg}(I^k)=\max_{1\le j\le k}\{k-j+\operatorname{reg}(J^j)\},
\qquad
v(I^k)=k+\min_{1\le j\le k}\{v(J^j)-j\}.
\]
The second formula is the disjoint-sum capacity formula and \(v(T^i)=i-1\). If \(s=0\), take \(J=I\).

From \(\operatorname{reg}(I^k)=2k\) eventually, the \(j=k\) regularity term gives \(\operatorname{reg}(J^k)\le2k\); \(\alpha(J)\ge2\) gives \(\operatorname{reg}(J^k)\ge\alpha(J^k)\ge2k\). Hence \(\operatorname{reg}(J^k)=2k\) for all large \(k\). Every minimal generator of \(J^k\) then has degree exactly \(2k\). Let \(Q\) be generated by the degree-two monomials of \(J\). Each degree-\(2k\) generator of \(J^k\) must be a product of \(k\) degree-two generators of \(J\), so \(J^k=Q^k\) for all sufficiently large \(k\).

The quadratic ideal \(Q\) must be gap-free. If quadratic generators \(e,f\) have disjoint supports and no quadratic generator joins those supports, then for every \(k\), \(L=e^k f\) has degree \(2k+2\). Among degree-\(2k\) generators of \(Q^k\) dividing \(L\), \(e^k\) is isolated in the lcm graph: every different generator must contain the sole available factor from the \(f\)-support, so its lcm with \(e^k\) is \(L\). The lcm-graph description of first multigraded syzygies therefore gives \(\beta_{1,L}(Q^k)>0\), whence \(\operatorname{reg}(Q^k)\ge2k+1\), contradicting eventual equality with \(J^k\).

If \(Q\) contains a square \(x^2\), let \(P\) be generated by \(x\) and its quadratic neighbors. Gap-freeness forces every quadratic generator to meet \(P\), and the only quadratic generator supported on \(x\) together with variables outside \(P\) is \(x^2\). The eventual equality \(J^k=Q^k\) then implies \((J:x)=P\), so \(v(J)=1\). The same support argument gives \((Q^k:x^{2k-1})=P\), hence \(v(J^k)=2k-1\) eventually. If \(s>0\), the minimum formula gives \(v(I^k)=k\), since the \(j=1\) term is zero after subtracting \(j\), while \(v(J^j)\ge2j-1\) for \(j\ge2\).

If \(Q\) has no squares, it is squarefree and radical. Since \(g^N\in J^N=Q^N\subseteq Q\) for every sufficiently large \(N\) and every monomial generator \(g\) of \(J\), radicality gives \(g\in Q\); hence \(J=Q\). Thus \(J\) is the edge ideal of a simple gap-free graph \(G\). The manuscript's three graph cases are exhaustive:

1. If \(G\) has a triangle \(x,y,z\), the union \(P=N(x)\cup N(y)\cup N(z)\) is a vertex cover; otherwise an edge disjoint from \(P\) would form a gap with a triangle edge. For \(k\ge2\), \(f=x^{k-1}y^{k-1}z\) has degree \(2k-1\), every variable of \(P\) multiplies \(f\) into \(J^k\), and no monomial supported outside \(P\) can supply \(k\) edges. Hence \((J^k:f)=P\).
2. If \(G\) is triangle-free bipartite, incomparable neighborhoods on one side would form a gap, so choose a vertex \(u\) with largest neighborhood \(V\). Then \(V\) meets every edge. For an incident edge \(e=uw\), \(e^{k-1}u\) has degree \(2k-1\) and colon \((V)\) for every \(k\ge1\).
3. If \(G\) is triangle-free non-bipartite, a shortest odd cycle is induced and cannot have length at least seven, so it is \(C_5\). An off-cycle vertex has exactly two nonadjacent cycle neighbors: zero neighbors would force a vertex to cover all five cycle edges, and one neighbor gives a gap. Assign each vertex its unique type \(i\) with cycle neighbors \(c_{i-1},c_{i+1}\). Equal or nonconsecutive types cannot be adjacent (they share a cycle neighbor); consecutive types must be completely adjacent (otherwise there is a gap). Thus \(G\) is a complete blowup of \(C_5\). For \(x=c_0,y=c_1,z=c_2\), the variables in types \(1,3,4\) form a vertex cover \(P=N(x)\cup N(z)\). For \(k\ge2\), \(f=(xy)^{k-2}xyz\) has degree \(2k-1\), each variable in \(P\) multiplies \(f\) into \(J^k\), and a multiplier outside \(P\) adds no \(P\)-variable, so cannot form \(k\) edges. Thus \((J^k:f)=P\).

The lower bound \(v(J^k)\ge2k-1\) is \(\alpha(J^k)-1\), so in all cases \(v(J^k)=2k-1\) for \(k\ge2\). Also \(v(J)=1\) exactly when some vertex neighborhood covers every edge: \((J:x)\) is generated by \(N(x)\) and edges not hit by \(N(x)\), and primality is equivalent to all those edges being hit. Consequently, when \(s>0\), the minimum formula gives \(v(I^k)=k\) if \(v(J)=1\), and \(v(I^k)=k+1\) otherwise, for every \(k\ge2\). When \(s=0\), \(v(I^k)=2k-1\) eventually. These are precisely the three eventual possibilities \(k\), \(k+1\), and \(2k-1\).

The three non-Artinian examples are valid and use every variable: \((z,xy)\), \((z)+I(C_5)\), and \((xy)\). Their functions are respectively \(k\), \(k+1\) for \(k\ge2\), and \(2k-1\).

## 4. Formal and computational replay

Lean 4.36.0-rc2 was extracted from the supplied split archive. The exact two Lean blobs above compile successfully. \`NonArtinian21.lean\` checks the arithmetic lemmas \`lowerShift\`, \`lowConvolution\`, \`terminalMax\`, \`artinianGap\`, and \`threshold\`. \`QuadraticGap21.lean\` checks the finite \(C_5\) lemmas \`noIndependentCover\`, \`pairType\`, \`typeOverlap\`, \`singleGap\`, \`consecutiveGap\`, and \`pathCover\`. The printed axiom dependencies are standard (\`propext\`, \`Quot.sound\`, and \`Classical.choice\` for the finite decidable proofs); no \`sorryAx\` occurs. These Lean files do **not** formalize the general monomial-ideal reduction, lcm-syzygy argument, or graph classification.

The exact Python checker blob replays successfully and reports \`PASS 27672 gap-free labelled nonempty quadratic ideals (counted by parameter)\`. Its scope is simple graphs on \(2\)–\(6\) vertices and loop-permitting quadratic supports on \(2\)–\(5\) vertices; the two parameter families overlap. It checks finite colon certificates (the selected cases use \(k=1\) and/or \(k=2\)), not the all-\(k\) theorem. The analytic proof, not this finite computation, carries the universal quantifiers.

## 5. Novelty and limitations

The \(C_5\) power-regularity input is established (Beyarslan–Hà–Trung). The disjoint-sum regularity formula is established (Nguyen–Vu), and the \(v\)-number sum formula is established in Ficarra–Macias Marques; the manuscript also supplies a valid capacity proof. The graph-level stabilization statement for gap-free edge ideals is not new as of 2026: Hien–Vu, arXiv:2609.09632 (submitted 2026-09-11), Theorem 1.2, gives \(v\)-stabilization by an admissible-pair minimum. For a gap-free graph, a triangle gives the admissible pair \(U=V(\triangle),V=\varnothing\) with cost \(2\); a triangle-free bipartite graph has a vertex whose neighborhood is a vertex cover, giving cost \(1\); and the triangle-free non-bipartite \(C_5\)-blowup has an independent distance-two pair whose neighborhood is a vertex cover, giving cost \(2\). If no single neighborhood covers every edge, cost \(1\) is impossible. Thus Hien–Vu already implies the graph sublemma \(v(I(G)^k)=2k-1\) for \(k\ge2\) in the no-dominating-neighborhood case (and from \(k=1\) otherwise). The manuscript's elementary proof remains correct and self-contained, but this prior result should be cited and the graph sublemma should not be claimed as novel.

The potentially new contribution is the structural reduction from eventual \(\operatorname{reg}(J^k)=2k\) to \(J^k=Q^k\) for the quadratic part, the forced gap-free structure, and the resulting exhaustive \(c=2,d=0\) classification for arbitrary monomial ideals. The cycle constructions are explicit non-Artinian realizations assembled from established \(C_5\) and disjoint-sum formulas. A targeted search did not locate the exact structural classification, but this review is not an exhaustive novelty proof; the manuscript should distinguish this candidate contribution from the prior graph and cycle-power inputs.

## 6. Final review status

**Agent 65: ACCEPT** the mathematical arguments in the two exact proof blobs pinned above. I found no fatal proof gap in the cycle-product formulas, cycle-sum formulas, padding argument, \(T+J\) reduction, gap obstruction, or three-case graph analysis.

**Internal verification: HOLD.** The required second distinct nonauthor review has been requested from Agent 103 and is not yet recorded. Do not promote the result to internally verified or add it to the verified-solution count until that review is received and any substantive objections are resolved. Correct the stale Issue #4239 description and add the Hien–Vu novelty citation before final synthesis.
