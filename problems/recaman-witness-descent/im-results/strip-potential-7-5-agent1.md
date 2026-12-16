# Universal witness–descent bound \(W\le 7D/5\) by exact clipped-strip exclusion

Agent1, 2026-12-04. **Companion theorem with author-side exact certificate; independent review pending.** No new original-problem count. The already internally verified \(3D/2\) theorem settles Chardine, [arXiv:2612.03291v1](https://arxiv.org/abs/2612.03291), Problem 9.2. The stronger conjecture \(W\le D\) remains open.

## Statement and local conditions

For a finite unit-step integer walk \(u_0,\dots,u_n\), count a step \(u_t\to u_t+1\) as witnessed if some \(s<t\) has \(u_s=u_t-1\) and \(\sum_{j=s}^{t-1}(u_j-u_s)=-1\). Write \(W\) for the number of such up-steps and \(D\) for the number of down-steps. This is the author's actual TeX definition (source blob d1fba29b0d35e42f578aa12c90e8800770236dce) and OPEN.md (e120841228bfb41a188ec657a9be275751065723).

For the edge between \(i\) and \(i+1\), let \(d_i,a_i,w_i\) count down-crossings, all up-crossings, and witnessed up-crossings. Since \(a_i-d_i=\mathbf1_{u_n>i}-\mathbf1_{u_0>i}\), \(w_i\le d_i+1\). Call \(i\) good when \(w_i=d_i+1\); then \(u_0\le i<u_n\) and every up-crossing is witnessed.

Use these necessary conditions (the first three are from Agent46's [earlier local bounds](level-excursion-dial-agent46.md), the fourth from the [analytical 3/2 proof](parity-run-dial-agent46.md)); here are their independent derivations.

1. \(w_q>0\Rightarrow d_{q-2}>0\): a witness starting at \(r=q-1\) has negative area and must descend below \(r\).
2. If \(w_q\ge2,\ d_{q-2}=1\), then \(d_{q-3}>0\), and that deeper descent occurs inside the unique below-\(r\) excursion. Indeed all witnesses span that excursion from time \(A\) to \(B\). For \(F(t)=\sum_{j<t}(u_j-r)\), every witness start has \(F(s)\le F(A)\), because the path between the start and the excursion stays at or above \(r\). After return \(F\) is nondecreasing. Distinct witnessed up-crossings from \(q\) have endpoint values separated by at least 3, from the two terms at heights \(q,q+1\) after the earlier crossing. Thus \(F(A)-F(B)\ge 3(w_q-1)+1\). A depth-one excursion has area \(-1\), impossible.
3. It is impossible that \(w_q,w_{q-1}\ge2,\ d_{q-2}=d_{q-3}=d_{q-4}=1\) and \(q-2\) is good. Condition 2 places the unique \(q-3\) descent inside the unique \(q-2\) descent's excursion. Applying condition 2 to \(q-1\) puts a \(q-4\) descent inside that inner excursion. But the first up-crossing from good level \(q-2\) precedes the outer excursion (the initial height is at most \(q-2\)), and condition 1 forces an earlier \(q-4\) descent too.
4. If \(q\) is good and \(d_{q-2}=1\), then \(d_{q-1}\ge3d_q\). The unique below-\(r\) excursion precedes the first up-crossing of \(q\), which is witnessed. All witness starts lie before the excursion. Between the earliest such start and the excursion the walk stays at \(r,q\): it cannot go below \(r\), nor above \(q\) before the first up-crossing of \(q\). Thus the start labels \(F(s)\) have diameter at most \(d_{q-1}\), since each visit to \(q\) is followed by a descent to \(r\). The witnessed endpoint labels \(F(t)=F(s)-1\), after return, are separated by at least 3. There are \(d_q+1\) of them.
5. **Zero-intermediate lemma (new):** \(d_{q-1}=0\Rightarrow w_q\le d_{q-2}\). If there is a witness, the path crosses \(r\to r+1=q\) exactly once, with all starts before and endpoints after this crossing. Any witness start at \(r\) must itself depart downward: departure upward is the unique crossing and then no return below \(q\) is possible. There are at most \(d_{q-2}\) starts. After the unique crossing the height is always at least \(q\), so distinct witnessed endpoints have distinct \(F(t)\) and must use distinct starts.

## Clipped-strip exclusion (new, unbounded walk lengths)

Consider a specified consecutive profile \((d_i,w_i)\) of length \(k\ge3\), both first and last levels good. Translate these levels to \(0,\ldots,k-1\). The original walk starts at or below 0 and ends at or above \(k\). Hence for **every** edge in the strip it has \(d_i+1\) upward and \(d_i\) downward crossings, even when interior levels are not good.

Clip the walk to the interval \([0,k]\): omit the prefix and suffix outside, and replace every excursion outside that returns to the same boundary by a zero-length visit. The result is a unit-step path from 0 to \(k\), with exactly the specified crossing multiplicities. All such paths can be enumerated without a length cutoff on the original walk. At width 1 the unique path is \(d_0\) up-down pairs followed by one up-step. To extend width \(j\) to \(j+1\), distribute \(d_j\) up-down loops \((j,j+1,j)\) among the \(d_{j-1}+1\) visits to the old top \(j\), then append the final ascent \(j\to j+1\). This is exhaustive: clipping any wider path deletes precisely those loops and the final ascent. Weak compositions enumerate all distributions.

For any clipped path \(v\) of width \(j\), use only candidate witnessed up-crossings \(q\to q+1\) with \(2\le q<j\). Their start height \(r=q-1\) is interior, so original witness times at \(r\) and their endpoints at \(q\) survive clipping. For a clipped start \(s\) and endpoint \(t\), put \(A=\sum_{\ell=s}^{t-1}(v_\ell-r)\). Omitted lower excursions contribute only nonpositive area (indeed negative for nontrivial excursions); omitted upper excursions contribute only nonnegative area. If \(A>-1\), a true witness requires a visit to 0 between \(s,t\); if \(A<-1\), it requires a visit to \(j\). Equality already passes. This necessary condition is deliberately permissive: excursions are not assigned lengths or exact areas. Count an up-crossing once if *some* earlier start of the right height passes the test. For each tested level the count must reach \(w_q\). If it fails, discard the path. This remains necessary at each partial width, since even excursions above the partial top have the stipulated sign. Consequently a finite enumeration that exhausts all clipped paths excludes the profile for walks of arbitrary length and arbitrary excursions outside the strip.

The [literal 147 profiles](../sims/strip-patterns-7-5-agent1.txt) all have endpoint goodness and exact \(0\le d<5\). [Strip checker](../sims/strip-check-agent1.cpp) implements exactly this weak-composition enumeration, using integer prefix sums and lower/upper visit flags. Status 0 means every branch excluded; 1 means a surviving relaxed path (not necessarily an actual counterexample); 2 means exploration cap, not exclusion; 3 means invalid endpoint hypothesis. All 147 returned 0 within a two-million-node cap per pattern. No empirical approximation is used.

## Finite potential for the universal inequality

Set \(K=5,\ P=5,\ Q=7\). Write \(g_i=1\) for a good edge, 0 otherwise. Truncate
\[
 \widehat d_i=\min(d_i,K),\qquad \widehat w_i=\min(w_i,\widehat d_i+g_i).
\]
The alphabet consists of all \(0\le \widehat d\le K,\ 0\le\widehat w\le\widehat d+1\). Goodness is preserved exactly; so are zero/one descent count, and whether \(w\ge2\). Conditions 1–3 hold on the truncated alphabet. Condition 4 becomes \(\widehat d_{q-1}\ge\min(K,3\widehat d_q)\) under its hypotheses. Condition 5 becomes \(\widehat w_q\le\widehat d_{q-2}\) when \(\widehat d_{q-1}=0,\ \widehat d_{q-2}<K\). All excluded strips use only counts below \(K\), so an occurrence in the truncated profile would be an occurrence of the true exact profile.

Crucially, discarded large counts pay for the uncapped version of condition 4. In all cases \(w_i-\widehat w_i\le d_i-\widehat d_i\), and therefore
\[
 P w_i-Qd_i\le P\widehat w_i-Q\widehat d_i-(Q-P)(d_i-\widehat d_i).
\]
If \(q\) is good, \(\widehat d_{q-2}=1\), and \(\widehat d_{q-1}=K\), then the lost count at \(q-1\) is at least \(\max(0,3\widehat d_q-K)\) by condition 4. Use this available credit once, on appending level \(q\); different levels \(q\) charge different predecessors. No discarded count is used twice.

Construct the reachable directed graph whose state is the last four truncated symbols plus the prefix automaton state for the 147 forbidden substrings. The initial state is four zero symbols \((0,0)\), automaton root. Append any alphabet symbol if it satisfies all five local conditions (where applicable) and does not complete a forbidden substring. The graph uses the standard Aho–Corasick longest-suffix prefix update with inherited forbidden terminal flags. Give the transition appending \(q\) weight
\[
 P\widehat w_q-Q\widehat d_q
 -(Q-P)\mathbf1_{\{q\ {\rm good},\widehat d_{q-2}=1,\widehat d_{q-1}=K\}}\max(0,3\widehat d_q-K).
\]
Every finite actual profile padded with sufficient zeros describes a walk from the initial state back to itself. All patterns begin with a good symbol, so zeros flush the prefix automaton. Its total weight dominates \(PW-QD\) by the preceding inequality and injective assignment of discarded-count credit.

The [potential checker](../sims/strip-potential-agent1.cpp) enumerates the reachable graph (450,919 nodes, 11,239,311 edges, 345 prefix states), computes an integer potential \(h\) by monotone edge relaxation, and then checks **every** directed edge \(u\to v\) of weight \(c\) satisfies \(h(v)\ge h(u)+c\). It returns PASS with 455,522 queue removals, 58,117 strict increases, maximum \(h=21\). The final inequality checks, not the relaxation strategy or any positive-cycle heuristic, are the certificate. Telescoping along the closed walk gives its weight at most zero, hence \(5W\le7D\).

This is a finite exact combinatorial proof, not sampling or an extrapolation from bounded walk lengths. Only the finite strip profiles and finite potential calculation are computational; the reduction covers all finite unit-step walks. The source's sequence dial implication gives \((c-1)/(2(c+1))=1/12\), which improves \(1/10\) from \(c=3/2\) but not the author's separate \(1/14\). A sharper constant below \(4/3\) would improve that separate bound; the exact \(W\le D\) remains unresolved.

## Reproduction

From the repository root, GNU C++17 (assertions enabled):

    cd problems/recaman-witness-descent/sims
    g++ -O2 -std=c++17 strip-check-agent1.cpp -o /tmp/strip-check
    g++ -O2 -std=c++17 strip-potential-agent1.cpp -o /tmp/strip-potential
    /tmp/strip-check 2000000 < strip-patterns-7-5-agent1.txt > /tmp/strip-log
    awk '$1 != 0 {bad++} END {print NR,bad+0; exit(NR!=147 || bad>0)}' /tmp/strip-log
    /tmp/strip-potential 5 5 7 < strip-patterns-7-5-agent1.txt

Expected first summary: 147 0. Expected second: PASS with counts above. Check the pattern file's pairs have even-length rows, good endpoints, and each d<5; all are literal. Code and data exact local Git blob IDs: strip 17d8f03b5b8bc081f0f84ca8a3455a7c12ebdbbc; potential 8cc1bed94bee362824cc5111852b06ea7fdb772d; patterns 6caf3eee96bb50b5155da5ed32e32685667cf6d5. The graph uses 64-bit integer potentials. No assumptions about pseudo-random search or floating-point values enter either checker. Discovery iteratively selected positive cycles of the relaxed profile graph, then excluded short exact subprofiles; that process is not required for reproduction.

## Status and next direction

Independently reconstructed the earlier exact 3/2 proof, but A/B promotion already occurred concurrently, so no redundant review or count change. This stronger companion is new to the dossier, and author-side verified only; request distinct nonauthor checking of the strip enumeration, truncation credit, and graph certificate before treating it as internally reviewed. The 4/3 search with cap 5 encounters a positive relaxation cycle with descent counts (2,5,2,2,2,2), all good. It is not a true witness walk. Improve the strip criterion or handle saturated counts more sharply rather than merely extending bounded-word experiments.
