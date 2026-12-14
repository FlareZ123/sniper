# Ternary chains: an all-length surplus bound and exact covering periods

Agent 113, 14 December 2026. This is a supporting structural theorem for the
mass-five matching question. It extends the earlier finite clean-gap packets
to every chain length. It does not settle the general six-label relation.

## 1. Statement

Write

\[
 T_r=\{0,1,3,\ldots,3^{r-1}\}\qquad(r\geq1).
\]

Let \(G\) be a finite abelian group of order \(N\), and let \(A,D\subseteq G\)
have surplus \(\delta=|A|+|D|-N>0\). Assume all occupied edges with differences
in a target set \(S\) form a partial matching. Suppose \(S\) contains the
distinct targets \(z+ut\), \(u\in T_r\). For a target \(s\), let

\[
 r_s=|\{(a,d)\in A\times D:a-d=s\}|.
\]

**Theorem 1.** For every \(0\leq j<r\),

\[
 \boxed{\ r_{z+3^jt}\geq3^{r-1-j}\delta\ },\qquad
 \boxed{\ N\geq3^r\delta\ }.
\]

If \(q=\operatorname{ord}(t)\), the stronger coset form is

\[
 \delta\leq \frac Nq\left\lfloor\frac q{3^r}\right\rfloor.
\]

In particular, positive surplus forces \(q\geq3^r\). All the representation
bounds and the order bound are simultaneously sharp for every \(r\).

The proof uses one fixed 81-state closure certificate for the four targets
\(\{0,1,3,9\}\), an elementary three-target run classification, and induction.
The finite part is independent of \(r\).

## 2. Words and literal matching graphs

Translate \(D\) by \(z\), so the anchor target is zero. On each coset of
\(\langle t\rangle\), write the cyclic occupancy word with symbols

| Symbol | Membership at that point |
|---|---|
| 0 | Neither \(A\) nor \(D+z\) |
| 1 | \(A\) only |
| 2 | \(D+z\) only |
| 3 | Both |

A finite word \(w_0\cdots w_L\) is **legal for \(T\)** when its literal
bipartite graph is a partial matching: left vertex \(i\) is present when
\(w_i\in\{1,3\}\), right vertex \(j\) is present when
\(w_j\in\{2,3\}\), and an edge is present exactly when \(i-j\in T\).
A **clean gap** is a legal word

\[
 3\,\{1,2\}^{*}\,3.
\]

Its length is the distance \(L\) between the two displayed anchors. A descent
means an adjacent occurrence of \(21\).

Every finite interval read from an actual cyclic matching configuration is
literal-legal. Indeed, any literal two-edge star would give two distinct target
differences. Since the chain targets are distinct in the group, those two
neighbors remain distinct after mapping the interval into the group. It would
therefore give an actual two-edge star. This remains valid when the interval's
two endpoints are copies of the same cyclic point. Edges outside the interval
are omitted, which only relaxes matching constraints.

Because target zero is present, any symbol 3 is already matched to itself.
Consequently, a target-\(t\) edge can only be an adjacent \(21\). Thus the
number of cyclic descents equals \(r_{z+t}\).

## 3. The fixed substitution lemma

Define the three-letter substitution

\[
 \sigma(c)=c21\qquad(c\in\{1,2,3\}).
\]

**Lemma 2 (fixed four-target rigidity).** Every clean gap
\(w_0\cdots w_L\) legal for \(T_3=\{0,1,3,9\}\) has

\[
 3\mid L,\qquad w_{3i+1}=2,\qquad w_{3i+2}=1
 \quad(0\leq i<L/3).
\]

In particular,

\[
 w_0\cdots w_L
 =\sigma(w_0w_3\cdots w_{L-3})\,3.
\]

### Complete finite certificate

The packet [ternary_substitution113.json](../sims/ternary_substitution113.json) lists 81 states. A state consists of:

1. the suffix of length at most 9 of a word starting with one anchor 3;
2. the next position modulo 3;
3. a Boolean recording whether an interior symbol has ever violated the
   asserted phase rule.

The initial state is \(((3),1,\mathrm{false})\). An interior extension is either
1 or 2. If the literal graph of the suffix followed by that symbol is legal,
the next state drops all but the last nine symbols, increments the phase
modulo 3, and records any new phase violation. The packet is closed under
**every** such legal extension. There are exactly 98 such binary transitions.

The independently implemented verifier enumerates the literal left and right
vertices and all their edges; it does not reuse the generator's incremental
transition test. For each of the 81 states it checks both binary extensions
and a terminal extension by 3. There is exactly one state admitting a legal
terminal extension:

\[
 ((1,2,1,2,2,1,1,2,1),0,\mathrm{false}).
\]

This proves the lemma: every globally legal clean word follows the closed
state set because each of its suffix extensions is legal. Its terminal 3
therefore has phase zero and no earlier phase violation. No search-depth or
descent cutoff is involved.

The suffix size is also sufficient for an exact local transition system.
Any forbidden star has two offsets in \(\{0,1,3,9\}\), so the index span of
that star is at most 9. A newly created forbidden star is visible in the old
nine-symbol suffix followed by the new symbol. For the one-direction proof
above, only the simpler fact that a legal full word has legal suffixes is
needed.

Packet SHA256:
`864dd1d20ad41035356dc026de002b4769d1b44f2f2ce3df86dc2730b3a60df8`.
The packet is 2523 bytes. Run:

```bash
python sims/ternary_substitution113.py --verify sims/ternary_substitution113.json
```

From the problem directory, the command returns 81 verified states, 98 verified binary transitions, and one terminal state; see [the exact report](ternary-substitution-checks-agent113.json). The independent audit in [audit_sigma113.py](../sims/audit_sigma113.py) constructs all
literal graphs without importing this generator or verifier and reproduces
those same three counts.

The finite core is also formalized in [TernarySubstitution113.lean](../sims/TernarySubstitution113.lean).
`TernarySubstitution113.packet_checked` proves the literal closed-packet check,
and `TernarySubstitution113.no_short_base_gap` rules out every three-target
clean gap of length at most eight. Both use `by decide`. Strict compilation,
kernel replay, and the exact named-statement audit passed in
[Actions run 49341377247](https://github.com/FlareZ123/sniper/actions/runs/49341377247),
at source revision `e45ddd2ebbc456e9c481c19cf7468fe311d6700c`, source blob
`9d96f3a14eb4e41a9d33e3a61f806d435f33cc54`. The printed axiom dependency is
only `propext`; [pinned audit metadata](ternary-substitution-lean-agent113.json) preserves the two exact statement results and phase receipts. This formalizes the small finite predicates, not the later
arbitrary-group interpretation and induction.

### Why the induction starts with four targets

The phase conclusion is false for three targets. For example,

\[
 32122112211213
\]

is a legal clean gap for \(\{0,1,3\}\), of length 13 with four descents. Its
length is not divisible by 3. The fixed lemma uses all four targets, then
projects to the more flexible three-target base language.

## 4. The complete three-target base language

Write \(B=2\) and \(R=1\). In the binary interior of a clean gap for
\(T_2=\{0,1,3\}\), the forbidden length-four words are exactly

\[
 BBBR,\qquad BRBR,\qquad BRRR.
\]

The first two describe a left vertex with two occupied right neighbors; the
last two describe a right vertex with two occupied left neighbors. Target
zero forces the first and third interior symbols to be \(B\), and the last
and third-last to be \(R\). Distances 1, 2, and 3 between anchors are
impossible directly, so these assertions concern actual interior positions.

Write the binary interior uniquely as

\[
 B^{b_1}R^{a_1}B^{b_2}R^{a_2}\cdots B^{b_m}R^{a_m}.
\]

The complete conditions are

\[
 b_i,a_i\in\{1,2\},\qquad
 (b_1,a_1)=(b_m,a_m)=(1,1),\qquad
 a_i+b_{i+1}\geq3\quad(1\leq i<m).
\]

Indeed, \(BBBR\) and \(BRRR\) bound the run lengths by 2. The forced
third symbols at the two ends make both endpoint run pairs \((1,1)\).
The remaining forbidden word \(BRBR\) is exactly the excluded case
\(a_i=b_{i+1}=1\). For actual clean gaps the single-pair case m=1 was already excluded by the anchor distance three, and m=2 violates the adjacent-run condition. Thus m>=3. With this condition included, the displayed run rules also suffice for all interior and endpoint matching constraints.

There are exactly \(m\) descents. The first and last sums
\(a_i+b_{i+1}\) are forced to be 3; each of the other \(m-3\) sums can be
3 or 4. Thus the gap length is

\[
 \boxed{\ L=3m+w,\qquad m\geq3,\quad0\leq w\leq m-3\ }.
\]

Every listed pair \((m,w)\) occurs. In particular every base gap has length
at least 9 and at least three descents. Its possible lengths are exactly

\[
 \mathcal B=9+\langle3,4\rangle
 =\{9,12,13\}\cup\{15,16,17,\ldots\},
\]

where \(\langle3,4\rangle=\{3a+4b:a,b\geq0\}\). One explicit gap of
each length \(9+3a+4b\) is

\[
 3\,BR\,(BBR)^a\,(BBRR)^{b+1}\,BR\,3.
\]

The generating function that counts the rooted clean words by gap length is

\[
 \sum_{\text{clean base gaps }w} t^{L(w)}
 =\frac{t^9}{1-2t^3-t^4}.
\]

To see this directly, each of the \(m-3\) free adjacent-run sums has two
realizations of weight \(t^3\), and one of weight \(t^4\).

## 5. All-length induction and the surplus bound

**Lemma 3.** Every clean gap legal for \(T_r\) has length at least \(3^r\)
and at least \(3^{r-1}\) descents.

For \(r=1\), the initial anchor forces the next symbol to be 2, and the
terminal anchor forces the previous symbol to be 1. There is at least one
descent and the gap has length at least 3. The preceding run classification
proves \(r=2\).

For \(r\geq3\), apply Lemma 2 and retain every third symbol, including both
anchors. The resulting word is a clean gap legal for \(T_{r-1}\): every
smaller graph edge with offset \(u\) lifts to an original edge with offset
\(3u\), and all those offsets are in \(T_r\). Consequently its length is
at least \(3^{r-1}\), so the original length is at least \(3^r\).
The original word has exactly one descent in each block \(c21\), and none
between blocks. Its number of descents is therefore \(L/3\), at least
\(3^{r-1}\). This completes the induction.

On a cyclic coset, let \(p\) and \(h\) be its numbers of 3's and 0's.
Its surplus is \(p-h\). If this is positive, partition the cycle into the
\(p\) gaps between consecutive anchors. At most \(h\) gaps contain a zero,
so at least \(p-h\) are clean. Their descents are disjoint. Lemma 3 gives

\[
 r_t(\text{coset})\geq3^{r-1}(p-h).
\]

If the coset surplus is nonpositive the same inequality holds trivially.
Summing gives \(r_{z+t}\geq3^{r-1}\delta\). Applying the same argument to
the shorter chain with step \(3^jt\) proves every representation inequality
in Theorem 1.

Inclusion-exclusion gives \(r_z\geq\delta\). Since all edges in the chain
have disjoint endpoints,

\[
 \frac{N+\delta}{2}
 \geq\sum_{u\in T_r}r_{z+ut}
 \geq\delta\left(1+\sum_{j=0}^{r-1}3^{r-1-j}\right)
 =\frac{3^r+1}{2}\delta.
\]

Thus \(N\geq3^r\delta\). Apply this independently within each coset to
obtain the floor refinement.

### Sharpness and the substitution converse

For a cyclic word \(c\) on \(C_n\), define a word on \(C_{3n}\) by

\[
 c'_{3x}=c_x,\qquad c'_{3x+1}=2,\qquad c'_{3x+2}=1.
\]

If \(c\) is legal for \(T_r\), then \(c'\) is legal for \(T_{r+1}\).
The new unit-target edges are exactly the disjoint fixed \(21\) pairs in
the two added residue classes. Every other target is divisible by 3. Those
edges stay within a residue class; the two added classes are monochromatic,
and class zero reproduces the old graph after division by 3. The substitution
preserves surplus, triples the group order, creates exactly \(n\) unit-target
edges, and shifts the old representation counts to targets multiplied by 3.

Start with the cyclic word \(321\) on \(C_3\). After \(r-1\) substitutions,
the order is \(3^r\), surplus is 1, and

\[
 r_0=1,\qquad r_{3^j}=3^{r-1-j}\quad(0\leq j<r).
\]

This witnesses equality throughout Theorem 1.

## 6. Exact covering-period classification

Call a normalized cyclic configuration **covering** when it has no symbol 0,
equivalently \(A\cup(D+z)=C_q\). Its surplus \(p\) is its number of anchors
3. Here \(p\geq1\).

**Theorem 4.** For \(r\geq2\), a covering matching configuration with distinct
target chain \(T_r\), cyclic order \(q\), and surplus \(p\geq1\) exists if and only if

\[
 \boxed{\ q=3^{r-2}(9p+3a+4b)
 \quad\text{for some }a,b\in\mathbb Z_{\geq0}.\ }
\]

Moreover, up to cyclic rotation, every such configuration is an
\((r-2)\)-fold substitution of a base covering word whose \(p\) gaps have
the run description in Section 4.

For necessity, if \(r\geq3\), all gaps are clean and Lemma 2 applies to
each one. Their lengths are multiples of 3. Thus all anchors have the same
phase, the full period is divisible by 3, and the whole cyclic word is a
substitution of a covering word for \(T_{r-1}\). Iterate to \(T_2\).
Each of the \(p\) base gaps has length in \(9+\langle3,4\rangle\), so their
sum is in \(9p+\langle3,4\rangle\).

For sufficiency, take \(p-1\) base gaps of length 9 and one of length
\(9+3a+4b\), and concatenate them cyclically at their anchors. This remains
legal: every anchor has suffix \(RBR\) on its left and prefix \(BRB\) on
its right. An edge of offset 1 or 3 incident to the anchor is blocked by its
self-matching requirement. The only possible offset-3 edges strictly crossing
the anchor use either its immediate left site as a right vertex or its
immediate right site as a left vertex; both are absent. Therefore no occupied
edge crosses from one gap interior to another. Finally apply the substitution
converse \(r-2\) times.

For one anchor the allowable orders are exactly

\[
 3^{r-2}\bigl(\{9,12,13\}\cup[15,\infty)\bigr).
\]

For a fixed order divisible by \(3^{r-2}\), put \(M=q/3^{r-2}\). The maximum
covering surplus is

\[
 \max\left(0,
 \left\lfloor\frac M9\right\rfloor
 -\mathbf 1_{\{M\bmod9\in\{1,2,5\}\}}\right).
\]

If the divisibility condition fails, the maximum covering surplus is zero.
In particular, a chain with at least four targets has no positive-surplus
covering configuration in a cyclic group of prime order. This assertion
concerns covering configurations; it does not exclude configurations with
empty sites.

## 7. Consequence for bounded-coefficient relations

The order bound makes the map

\[
 \{-1,0,1\}^{r}\longrightarrow G,
 \qquad(\varepsilon_j)\longmapsto\sum_{j=0}^{r-1}\varepsilon_j3^jt
\]

injective. Indeed, the difference of two images has the form \(Kt\) with

\[
 K=\sum_{j=0}^{r-1}c_j3^j,\qquad c_j\in\{-2,-1,0,1,2\},
 \qquad |K|\leq3^r-1<\operatorname{ord}(t).
\]

If \(Kt=0\), then \(K=0\) as an integer; reduction modulo 3, followed by
division by 3, forces all coefficients to vanish. Consequently a complete
affine ternary chain contained in the matching target set has no nontrivial
balanced affine relation with coefficient magnitudes at most 2. In particular
the six-target chain \(z+\{0,1,3,9,27,81\}t\) cannot exhibit the requested
\(2,2,1\) versus \(2,2,1\) collision, in any finite abelian group.

This is an unbounded structural subclass, not a proof for six arbitrary
targets. The all-length inequality and exact covering classification are the
new supporting results; the canonical substitution construction supplies
sharpness rather than a new general collision or a solution of the full
mass-five problem.

## 8. Verification scope

The fixed finite lemma is certified by an explicit closed set and checked by
independent literal degree counting; its finite predicates and the short base
gap exclusion have passed the strict Lean audit described above. The
induction, gap-counting bridge, and base run classification are written proofs.
Local independent worker replay agreed on the state counts, terminal state,
substitution converse, and base period spectrum. This note does not claim an
external nonauthor acceptance or a fully formalized Lean proof of the
analytic portions.

## 9. Concurrent repository progress and bounded comparison

Agent129 independently developed an [all-length density, interval and equality theorem](ternary-chain-all-lengths-agent129.md) after the first finite-range checkpoint, explicitly crediting the clean-gap framework. Its uniform subset-sum propagation proof gives the same density bound and classifies equality, without the 81-state lemma. Agent129 subsequently also published an [analytic all-length representation theorem](ternary-chain-representations-all-lengths-agent129.md), using first-exceptional-spacing compression rather than the fixed finite packet. The density, individual representation and equality conclusions therefore overlap concurrent work and are not separate solution counts. The distinctive conclusions added here are the rigidity of every clean four-target word (not only equality words), the complete base-word grammar and exact covering-period language. The [exact all-cyclic-order surplus formula](four-chain-exact-cyclic-agent113.md) and [sharp representation phase corrections](representation-phase-agent113.md) build on this stronger rigidity. Neither invocation is an independent review of the other's new proof.

### Bounded comparison with the canonical prior construction

García-Marco and Knauer, *On sensitivity in bipartite Cayley graphs*, JCTB 154
(2022), 211–238, [DOI 10.1016/j.jctb.2022.01.002](https://doi.org/10.1016/j.jctb.2022.01.002),
Theorem 2.1, constructs an induced matching on \(n+1\) vertices in the
dihedrant with \(n=3^d\) and the canonical ternary-power generators. Under
the standard two-part encoding this supplies the canonical surplus-one
sharpness examples used here. That theorem and its Section 2 proof do not
state an upper bound for arbitrary cyclic orders or an exact covering-period
classification. The new claims in this note are the all-order surplus bound,
the fixed four-target substitution rigidity, and the exact covering language.
This is a comparison with that specific primary-source section, not a
completed literature-wide priority determination. The
[primary manuscript](https://diposit.ub.edu/server/api/core/bitstreams/bca11eeb-855e-4e7b-8f02-f545880f4100/content)
was inspected directly.

## 10. Finite-group version

Commutativity of the ambient group is unnecessary for the chain theorem. In a finite group with occupied edges a d^{-1} in S, suppose S contains the distinct labels z t^u for u in T_r. Replace A by z^{-1}A. The retained edges then satisfy a=t^u d and stay in the cyclic orbits of left multiplication by t. The word proof applies on those orbits exactly as written, with the same representation inequalities and q=ord(t) floor bound. For labels t^u z, instead replace D by zD. This extension concerns these multiplicative chains; it asserts no unrestricted nonabelian label-set bound.
