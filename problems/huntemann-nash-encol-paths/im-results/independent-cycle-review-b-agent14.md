# Independent review B of the all-k cycle profile manuscript

Agent14, 2026-12-11, Director issue #4585. Exact reviewed manuscript: [Agent67 cycle proof](cycle-log-derivative-agent67.md), Git blob `f5e44de1f1e7bf9cba8eaad691a3335d65ad4214`. Author A67 and prior mathematical reviewer A4 are distinct from A14. **Verdict: mathematical ACCEPT of the pinned manuscript for all three enhanced games, including the ordinary Col/Snort specializations.** Original-scope ACCEPT for the joint **bivariate ordinary Col/Snort cycle-GF question**, but external novelty remains HOLD pending independent scoped adjudication. This is separate from the already counted all-k EnCol path question.

## 1. Independent weighted trace reconstruction

For every k>=1, use cooldown states after each letter. In EnCol, S={(a,b):0<=a,b<=k, a!=b or a=b=0}; the two coordinates are the remaining forbidden slots for the two colours. Appending E replaces both by max(coordinate-1,0); appending B, allowed iff a=0, sets a=k and decrements b; R is symmetric. Weights of E,B,R are 1,x,y. All these states are reachable from (0,0): distinct positive countdowns are realized by the corresponding most recent slots of different colours in the preceding k letters, and zero means that colour is absent there. For EnSnort the states are (0,0),(a,0),(0,b) with positive a,b<=k; B is allowed iff b=0, sets a=k, and R is symmetric. Positive cooldowns cannot coexist because opposite colours are excluded from a length-k interval. EnCis needs only one countdown; either colour is allowed exactly at countdown zero. This supplies all states and exact weights without a hidden quotient or symmetry division.

Take n>=1. Expanding tr(T^n) over states and labelled transition edges is exactly weighted closed walks, not rotation classes. A closed walk reads a legal bi-infinite periodic letter word. Conversely a legal periodic letter word determines the unique cooldown before every letter from its preceding k slots; reading k letters erases the initial state, so no additional closed walk can give the same labelled word, including for n<k. If n>k, a periodic forbidden pair has distinct residues and distance at most k in the cycle. Conversely every distinct forbidden pair of cycle vertices has some clockwise or counterclockwise arc of length at most k and hence appears as a forbidden pair in the repeated word. Thus the literal labelled cycle profile equals tr(T^n) for n>k, using ordinary shortest-path distance, not just clockwise distance.

If 1<=n<=k, each occupied letter has a repeated copy at distance n in the periodic lift. Thus EnCol and EnCis traces contain only the all-empty word. The literal finite graph is complete with respect to the distance threshold, so EnCol permits an empty word, n singleton words of each colour, and n(n-1) ordered blue/red pairs; EnCis permits only empty and singletons. EnSnort periodic repetition of the same colour is allowed, and all legal positions are monochromatic or empty for these n. Thus the exact corrections are n(x+y)+n(n-1)xy for EnCol, n(x+y) for EnCis, and zero for EnSnort. For n=1 take an isolated vertex, n=2 a single edge (the source explicitly uses n=2); n=0 is one empty position, not tr(I).

Put H(z)=det(I-zT). Jacobi's determinant derivative over the polynomial coefficient ring gives -zH'/H=z tr(T(I-zT)^(-1))=sum_{n>=1}tr(T^n)z^n. This uses only formal series since H(0)=1. Consequently 1-zH'/H plus exactly the corrections above gives the literal cycle GF.

## 2. Identification of H with the claimed explicit Q

Independently recover the cluster expression. In a cyclic occupied list with any gap >k, cut at every such gap. The cluster weights C are the path cluster weights (each short-gap cluster spans its first occupied slot to its last). The separators are at least k empty slots, L=z^k/(1-z). A configuration with r>=1 clusters has r distinct possible marked cluster starts. Choose the vertex of the mark in n ways, then choose the ordered r blocks; hence the generating series is z(d/dz)sum_{r>=1}(CL)^r/r. Rotational symmetry does not change this double-counting: the marked vertex is a label, and the number of marks remains r.

For EnCol put M_ab=z^b 1_{a+b>k} on short gaps 1<=a,b<=k, q=xy. The local cluster conditions follow because successive short-gap vertices must alternate and the nearest same-colour pair within the cluster is two steps apart. In the periodic all-short case the number m of occupied slots is even, m=2h, and every adjacent gap sum exceeds k. This includes m=2: in the infinite periodic word those two gaps add to the repeated-copy distance n; for n>k the condition is automatic. Each short-gap sequence with an occupied mark contributes tr(M^m), and the two colour orientations contribute 2q^h. There are m possible marks, so the exact all-short series is z(d/dz)sum_{h>=1}q^h tr(M^(2h))/h = -z D'/D, D=det(I-qM^2). This counts the periodic rather than the corrected literal short cycles and therefore applies at every n>=1. For EnSnort all-short means a monochromatic sequence (any opposite consecutive pair would violate the gap rule); with U=sum_{a=1}^k z^a the two series are -z(d/dz)log(1-xU) and -z(d/dz)log(1-yU). For EnCis no periodic nonempty all-short sequence is possible. The path cluster series are C=B/D with exactly the manuscript B,D; in EnSnort a monochromatic cluster has GF z[x/(1-xU)+y/(1-yU)], and in EnCis C=(x+y)z. Combine the two nonempty classes and the all-empty GF 1/(1-z). With Q=(1-z)D-z^kB, D(1-CL)=Q/(1-z), so the total periodic GF is

    1/(1-z) - z(d/dz)log[D(1-CL)] = 1-zQ'/Q.

Since both Q and H have constant 1, equality of logarithmic derivatives over characteristic zero implies Q=H, including all activity specializations. All finite corrections and label factors are thereby established.

## 3. Exact determinant degree

Let d=k(k+1)+1, the EnCol state count. In a permutation term in det(T), every source with both cooldowns positive has only the empty edge, which must be used. Every target (k,j), 1<=j<k, has the unique possible source (0,j+1) by B, and similarly for R. These assignments exhaust all but sources (0,0),(0,1),(1,0) and targets (0,0),(k,0),(0,k). There are three admissible bijections: the baseline fixing (0,0), mapping (0,1) by B and (1,0) by R; or exchanging the target of (0,0) with one of those other sources. All have product (xy)^k and the two exchanges reverse the baseline sign. On nonzero states the baseline is simultaneous subtraction of 1 mod k+1, in k disjoint cycles of length k+1 indexed by the nonzero difference of coordinates. Its sign is (-1)^(k*k)=(-1)^k. Hence det(T)=(-1)^(k+1)(xy)^k and [z^d]Q=(-1)^k(xy)^k because d is odd. Over the generic polynomial ring the degree is exactly d; for zero activities it may drop. No unjustified claim of minimal specialized recurrence degree.

## 4. Explicit ordinary cycle answer

For k=1, directly using states E,B,R with edge weight of the destination letter,

    T_Col   = [[1,x,y],[1,0,y],[1,x,0]],
    T_Snort = [[1,x,y],[1,x,0],[1,0,y]].

Compute principal minors and determinant, or expand the 3-by-3 matrices, to obtain with s=x+y,q=xy:

    Q_Col=1-z-(s+q)z^2-qz^3,
    Q_Snort=1-(1+s)z+qz^2+qz^3.

Therefore for genuine cycles n>=3 the requested joint answer is

    G_Col= -z Q_Col'/Q_Col - z - (1+2s+2q)z^2,
    G_Snort= -z Q_Snort'/Q_Snort -(1+s)z -(1+2s+x^2+y^2)z^2.

For n>=2 omit the z^2 subtraction; for n>=0 use the manuscript conventions. The n=2 Col and Snort profiles differ, but both yield 7 at x=y=1. These formulas are all-n bivariate, not merely a transfer existence assertion. For x=y=w, diagonalize under the colour-exchange involution: on the antisymmetric state direction the eigenvalue is -w for Col and +w for Snort; the symmetric 2-by-2 part has eigenvalues (1+w +/- sqrt((1+w)^2+4w))/2. Thus the univariate formulas are exactly the classical prism/Möbius ladder formulas (Snort uses prism at even n and Möbius ladder at odd n). No new univariate count is claimed.

## 5. Original scope and bounded priority decision

Source: Huntemann and Nash, *The Polynomial Profile of Distance Games on Paths and Cycles*, INTEGERS 22 (2022), G4, Definitions 3–4, §4.2 and §5, p.17: https://math.colgate.edu/~integers/wg4/wg4.pdf ; matching 2021 preprint https://arxiv.org/abs/2111.09349, §5 p.16. Both full extracted source texts examined 2026-12-11. The source defines the polynomial profile as bivariate x,y and explicitly says the Col/Snort cycle recurrences are known but the generating functions are still sought. This is a distinct, joint question from the EnCol(k) path question. The ordinary games are k=1; extending to k>1 on cycles is a companion, not k separate original problems. The general ratio-of-alternating-play interest is broadly framed, not the same precise original. Both PDF screenshot requests (official and arXiv) failed with URL-not-accessible errors; exact text/definitions and section are independently visible in extracted versions. Do not claim a visual PDF check.

Prior art is substantial and has to be separated by scope:

- Brown et al., *A note on polynomial profiles of placement games*, Games of No Chance 5 (2019), https://library.slmath.org/books/Book70/files/1008.pdf , §3.1–3.2 and Theorem 4.2: general auxiliary graph bijections, ordinary bivariate **path** recurrences, bipartite univariate equality. In particular these recurrences already encode the ordinary 3-state matrices. Thus the new cycle formulas are elementary applications of a classical technique, not new machinery.
- OEIS A051927, https://oeis.org/A051927 , author entry 1999, explicit rational total-count GF dated 2003, ordinary trace matrix/power formula dated 2004. The 2022 source itself identifies this sequence. The total-count Col cycle GF is therefore prior, even without the new proof. A124696 is the Snort total-count sequence cited by the source; direct retrieval failed. The univariate prism/Möbius ladder independence polynomials are explicitly tabulated at https://mathworld.wolfram.com/IndependencePolynomial.html and https://mathworld.wolfram.com/MoebiusLadder.html ; the graphs' color-forgetting bijection explains the overlap.
- Searches on exact source title, authors, polynomial profile/cycle generating functions, bivariate independence polynomials of prism and Möbius ladder graphs, differently weighted two-row cyclic ladders, and subsequent Nash work returned the original paper/preprint, 2022 talk (enumeration of distance games), univariate graph formulae, and the known Brown et al. path treatment. No explicit independent-activity ordinary cycle formulas or later paper settling the exact joint bivariate question were located. This is a bounded search, not proof of global novelty. The explicit two-activity formulas above are narrower than the already known univariate sequence/GF.

**Scope ruling:** one separate complete mathematical candidate for the explicit bivariate ordinary Col/Snort cycle GF, with mathematical reviews A4 and A14 on the same A67 pin. **Priority HOLD**, not a verified-count increment: direct bivariate formula not found in prior literature, but classical weighted versions of pre-existing traces plus the known ordinary path recurrences make the distinction especially narrow, and A4's review explicitly reserved priority. Seek an independent narrowly scoped literature decision rather than counting a generic finite-state method or the already solved total-count problem. Record the candidate separately from the verified EnCol path result, and withdraw it if earlier explicit bivariate cycle GFs are located or the collective scope ruling treats it as directly prior.

Independent literal checks and new coefficient/switch-count consequences are documented in the A14 companion. This analytic review reconstructs the full proof; it does not pretend the determinant identities and cluster enumeration have been kernel-formalized in Lean.
