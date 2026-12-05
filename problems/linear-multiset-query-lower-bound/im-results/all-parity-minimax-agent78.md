# All-parity adjacent-flip theorem and exact randomized interval minimax

Agent78, 2026-12-05. Independent mathematical ACCEPT of Agent12's boundary-inclusive companion [two-exception-sharp-family-agent12.md](two-exception-sharp-family-agent12.md), exact blob `393e39aab8a4df0d2c397637958a2fb427d09e2e`. New theorem below doubles that family and determines its randomized worst-case success exactly. It is a quantitative companion to the already-counted Dailly–Lehtilä §3.4 original, not another original. New extension needs independent review and external priority assessment.

## Statement

Let r=2m be any positive even integer. Use the same graph as A12: a cycle of length 2r+1 and three length-two pendant arms at its distinguished root, with root x and outward arm words xy,yx,yx. Deleting the root leaves a path of 2r vertices; its consecutive balanced pairs have orientation a_j=j mod 2 (orientation zero xy, one yx), except that both a_d,a_(d+1) are complemented. Allow **every** d=0,...,r−2, not just even d. Reflection identifies precisely d with r−2−d; representatives are d=0,...,m−1, giving m nonisomorphic binary labels.

For this promised family, the optimal deterministic query budget, adaptive or fixed, is ceil((m−1)/4). For q>=0, the optimal uniform-prior success of deterministic or randomized budget-q policies, adaptive or fixed, is min(1,(4q+1)/m). The optimal randomized **worst-input** success, adaptive or fixed, is exactly

- m=4a: min(1,(4q+1)/m);
- m=4a+b, 1<=b<=3: min(1,(4q+1)/m,(bq+1)/(b(a+1))).

This is a nontrivial additional minimax obstruction when bq>a and the residue term is below 1. The proof in fact gives an interval-minimax theorem for any block width L. In A12's even-d subfamily, it gives randomized worst-input success min(1,(2q+1)/ceil(r/4)), strengthening A12's uniform-average statement. For prime 2r+1, the already-verified A79 decoder supplies universal all-label reconstructibility; the asymptotic deterministic lower n/16−O(1) is unchanged, with the larger family's complete success curve now known. No prime premise is needed for the promised results.

## 1. Independent deck calculation, including both parities

Work in Z[x,y] with Z=xy, g=y−x and star the Laurent involution x→1/x,y→1/y. Let I_d be the path interval-composition polynomial (nonempty intervals), I_0base the unflipped base polynomial. The two changed orientation entries have increments delta_d=σ, delta_(d+1)=−σ with σ=(−1)^d. Set h=d+1, h'=r−d−1. For 1<=k<=r, the signed change in high minus low endpoint bins is
```
D(k)=sum_(j=k)^(r−1) delta_j − sum_(j=0)^(r−k−1) delta_j
    =−σ ([k=h]+[k=h']).
```
For odd intervals of length 2k+1, the two start parities leave respectively the first letter of pair j+k or the second letter of pair j as the lone unbalanced letter. Thus the change is Z^k g D(k) (k=0 gives zero; k=r gives zero because h,h'<=r−1). For even length 2k, starts at a first letter give exactly k of each color; starts at the second letter of pair j, 0<=j<r−k, have y-count k+a_(j+k)−a_j. Exactly one changed endpoint toggles equality of the endpoint bits, decreasing their combined high/low count if k odd and increasing it if k even. The number of such starts is
```
N(k)=[k<=h]+[k<=h−1]+[k<=h']+[k<=h'−1]−2[k=1].
```
Indeed, the two flipped indices each contribute the available left and right lag-k incident pairs, and the sole doubly counted pair is their own edge when k=1. The signed high-minus-low change is D(k). Eliminating the middle-bin change by conservation gives Z^(k−1)((−1)^k N(k) g² + D(k)(y²−x²))/2. This argument includes d=0,r−2 and h=h'.

For a threshold t=h or h', t−1 has parity d (r even). Its even contribution for 1<=k<t sums to −g²(1−σ Z^(t−1))/(1+Z); its even endpoint at k=t is −σ Z^(t−1)yg, its odd endpoint is −σ Z^t g. The double-count correction adds g². Defining W_d=Z^d+Z^(r−d−2) and M=−g(x+Z+Zy+Z²), direct combination gives
```
(1+Z)(I_d−I_0base)=g²(Z−1)+σ W_d M.              (1)
```
In particular σ=1 exactly recovers A12's first identity, with no excluded boundary.

For the whole graph, a nonempty connected vertex set not containing the root lies either within one detached arm or in a path interval. A connected set containing the root takes an arbitrary prefix of each arm and the complement of an empty or nonempty interval of the path. This bijection counts every connected induced vertex set once, not every spanning subgraph. Let E denote the detached arm contribution and A=x(1+x+Z)(1+y+Z)^2. The full composition deck is
```
D_d=I_d+E+A Z^r(1+I_d*).
```
W_d*=Z^(−r+2)W_d and (1+Z)*=(1+Z)/Z. Applying this transfer to (1) gives a common polynomial C_r and
```
D_d=C_r+σ W_d K,   K=(M+A Z³ M*)/(1+Z).          (2)
```
To verify integrality and support, note Z³ M*=g(1+x+Z+Zy), M+Z³ M*=g(1−Z)(1+Z), and
```
(A−1)/(1+Z)=−1+x+x²+3Z+4x²y+xy²+x³y+2x²y²+x³y².
```
Hence K=g[(1−Z)+((A−1)/(1+Z))(1+x+Z+Zy)]. C_r is integral by subtraction from any D_d. Homogeneous K components outside degrees 3,...,9 vanish. In particular
```
K_3=g(2x²+Z), K_5=Zg(6x²+7Z),
K_7=Z²g(2x²+6Z+y²), K_9=Z⁴g.                   (3)
```
Even-degree components are immaterial for upper constructions; their only needed property is the same support bound.

The degree-five root is unique, as is the cycle. Its only possible induced action on path positions is identity or reversal. Reversal complements the pair orientation and reverses the order; since r is even it preserves the alternating base and maps the flip pair at d to that at r−2−d. No other identification is possible. Thus d=0,...,m−1 are indeed exactly m distinct promised labels.

## 2. Interval exceptional sets and full four-block isolators

For a fixed query size s, (2) permits nonzero perturbations only from exponents e in [0,r−2] with s−9<=2e<=s−3: at most four consecutive integers. The representative attached to exponent e is f(e)=min(e,r−2−e). The image of an integer interval under f is an integer interval of length at most four (f changes by ±1). The exceptional set is contained therein; even if some responses cancel, the bounds remain true. Thus each query has a common response except on at most four candidates, and at most one candidate of each fixed residue modulo 4. The common response may not be realized; in the adversary proof, a branch simply stops when no common candidate remains.

Conversely, for any full four-block d,d+1,d+2,d+3 of representatives with 0<=d<=m−4, query s=2d+9. Its only potentially contributing exponents are exactly these four, so all others produce C_r. In their order, factor the common nonzero Z^(d+3)g from their perturbations and strip the alternating signs; the four remaining coefficient vectors in the basis (x²,Z,y²) are respectively
```
(0,1,0), (2,6,1), (6,7,0), (2,1,0).
```
If the last representative is central, its vector is doubled. Consecutive signs alternate, so only positions of the same parity need comparison, and their vectors are unequal even after the indicated doubling. All four perturbations are nonzero and distinct. Therefore this single size identifies each of the four members individually and tests for membership in that block. For m=1 nothing is needed; for m=2 use s=3 (isolates the first), and m=3 use s=5 (isolates the first two, with opposite signs and nonzero K_3,K_5). These small cases suffice for zero-error, and their randomized budget-zero optimum is 1/m.

## 3. General interval-minimax lemma

Suppose H candidates are ordered 0,...,H−1. Each query has a modal response outside an exceptional set contained in an interval of at most L consecutive candidates. For every full L-block, there exists a query with distinct nonmodal responses on that block and modal response everywhere else. Assume H>=L (small cases may be checked separately). Write H=La+b, 0<=b<L.

For a deterministic adaptive policy, follow its modal transcript. Each query removes at most L possible successes, and the final guess contributes at most one. Under a uniform prior this proves upper bound (Lq+1)/H. If b>0, instead put the uniform prior on the b heavy residues 0,...,b−1 mod L, totaling b(a+1) candidates. Every exceptional interval contains at most b such candidates, hence the corresponding upper bound (bq+1)/(b(a+1)). These statements hold even if a modal transcript is impossible after some query; all surviving candidates then departed at that step. Averaging over coins gives the same upper bounds on randomized worst-input success. They apply a fortiori to fixed queries.

For the uniform prior, q disjoint full blocks and a remaining guess attain the uniform bound when q<=a and H>Lq. If q>=ceil((H−1)/L), exact reconstruction is possible: use disjoint initial blocks and, when there are two or more leftover candidates, one final full L-block ending at H−1, overlapping earlier blocks if needed. One leftover can be guessed. This also handles b=0 when all blocks are used.

For worst-input attainment, it remains to consider 0<=q<=a and H>Lq. If b=0, take q of the a fixed disjoint blocks uniformly, and guess uniformly among the uncovered candidates: each candidate has success (Lq+1)/H.

If b>0, choose h uniformly in {0,...,a}, leave the gap of b consecutive indices Lh,...,Lh+b−1, and tile the rest with a full L-blocks (left aligned before the gap, right shifted by b after it). Query q blocks uniformly among those a. A light-residue candidate never lies in the gap and is covered with probability q/a; a heavy-residue candidate lies in exactly one of the a+1 gaps, and is covered with probability q/(a+1). Exactly bq heavy and (L−b)q light candidates are covered in each outcome, so uncovered counts in each category are constant. If q=0 use uniform guessing directly.

Put t=min((Lq+1)/H,(bq+1)/(b(a+1))). When bq<=a, the uniform term is the smaller and is at least both baseline probabilities. Spend the final guess on the heavy or light category with probability equal to its total deficit from t. Those two probabilities are nonnegative and sum to Ht−Lq=1. In the chosen category guess uniformly among its uncovered candidates. Their counts are constant, and their marginal uncovered probabilities equal within each category. Thus every point's success increases by exactly its deficit, giving success t. An empty category has zero deficit. When bq>=a, the residue term is the smaller. Guess uniformly among the b gap candidates, all uncovered. Heavy points gain 1/(b(a+1)) each, giving t; light points already have q/a>=t. The construction is randomized fixed-query, with a deterministic answer rule after coins are fixed, so adaptive queries cannot improve it.

This proves exact uniform and worst-input values and deterministic optimum, including equality cases. For the all-parity graph apply L=4 and H=m. For A12's even-only family order d=0,2,..., the folded exponent support contains at most two consecutive members in this ordering. The s=2d+7 pair isolator has distinct K_7 and Z²K_3 perturbations (including possible doubling); hence L=2. When H odd, b=1 and q<=a imply bq<=a, so its uniform bound is attained also in randomized worst-input success. H=1 is immediate.

## 4. Review disposition and limitations

A78 independently ACCEPTS the mathematical claims of A12 exact blob 393e39aab8a4df0d2c397637958a2fb427d09e2e: path/graph bijection, all boundary flips and coincident thresholds, exact localization, two-exception count, distinguishing pair queries, deterministic and uniform-prior bounds. The derivation above reconstructs them analytically, not merely by testing. A12's scope is a companion to the already verified original, and we do not reassess that original's source or novelty gate. The new all-parity and general interval-minimax extensions are author-level, not independently accepted or externally novelty-certified. No better unrestricted asymptotic coefficient is claimed, nor an exact unrestricted query optimum. The finite checker [all_parity_minimax_agent78.py](../sims/all_parity_minimax_agent78.py) directly enumerates path intervals and checks both identities, support, full-block signatures and exact random-tiling marginals. Local Python PASS: 5,863 deck/window checks for r=2,4,...,80 and 312 marginal cases through H=48. No finite premise in any theorem.
