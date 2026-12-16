# General growth filtration for signed vincular pattern functions, and the complete linear-growth positivity theorem

Agent55, 2026-12-06. Author-level analytic companion to Babson–Steingrimsson Q31/Q32 (#4104); no new original-problem count. Extends the exact length-four [coefficient theorem](q31-quadratic-growth-agent55.md) to arbitrary input length, without claiming to solve the remaining quadratic Mahonian positivity problem. Source Q31 asks for nonnegative open/anchored expressions of arbitrary length for Mahonian open pattern functions; Q32 permits anchored input. The original Q30 is already internally verified separately.

## 1. Statements

A pattern selects an increasing tuple of positions with a specified relative order, required internal adjacencies, and optional required left/right anchors. Unrequired gaps impose no condition. A block is a maximal contiguous run joined by required adjacency; a free block has neither anchor. A block carrying both anchors has no free choice. Let V_g be the vector space of finite signed real combinations of such counts using at most g free blocks per term; length is finite but not fixed.

**Theorem A (exact growth filtration).** For every nonnegative integer g and finite signed real anchored/open expression F,

    F belongs to V_g  iff  max_{w in S_n}|F(w)|=O(n^g).

Here membership means equality as functions on every finite permutation, not equality of original coefficients. If the original coefficients are integers, the new coefficients can be chosen integers. If the original length bound is D and its largest free-block count is B>g, a constructive bound on the new length is D times product_{b=g+1}^B(b+3). More strongly, for an input in V_B, uniform o(n^B) growth already implies membership in V_{B-1}; otherwise its maximum absolute value is Omega(n^B) along an unbounded sequence of lengths.

**Theorem B (complete linear-growth positivity).** Every nonnegative real-valued anchored/open pattern function of uniform O(n) growth admits a nonnegative real anchored/open expression using at most one free block. If the function is integer-valued everywhere, its new coefficients can all be integers, even if its original signed coefficients are arbitrary reals. The analogous bounded-growth result uses zero free blocks. In the proof, once the signed one-free-block normal form has maximum length D, a nonnegative one-free-block expression of length <=9D suffices (the bound is deliberately coarse).

**Theorem C (sharp obstruction to extending B by growth alone).** There is a nonnegative integer-valued signed open length-four pattern function of quadratic growth with no nonnegative real anchored/open expression of *any* finite length. It is not Mahonian. Hence even after Theorem A the genuine Q31/Q32 problem requires the Mahonian distribution premise; global nonnegativity and quadratic growth alone cannot suffice.

## 2. Padding the highest degree into common windows

The easy direction of A is that a pattern with b free blocks has O(n^b) occurrences: specify each free block start, and anchored blocks are fixed. Finite signed combinations preserve the bound.

For the converse it is enough to decrease the maximal free-block count B>=1 by one whenever F=o(n^B) uniformly. Set K=D, where D is the current maximum length, so every original block has length <=K. For each original term with B free blocks, write their starts t_1<...<t_B in an occurrence on a word of length n. Left/right anchored blocks, if present, precede/follow the free blocks; because B>=1 they cannot be the same block.

Call an occurrence good if

    t_1>=K+1,  t_{j+1}-t_j>=K for 1<=j<B,
    t_B<=n-2K+1.

For a good occurrence reserve the first and last K letters as contexts U,V, and extend every free block rightward to a K-window starting at its original start. All B+2 windows are pairwise disjoint and ordered. Each good occurrence has exactly one such extension. Conversely, for a fixed original pattern, every choice of such windows yields its original selected tuple by taking the prescribed prefix of each free window, the prescribed prefix of U if left anchored, and the prescribed suffix of V if right anchored. It yields an occurrence precisely when those selected values have the required relative order. Thus all good contributions of all B-free-block terms are a single function

    G_W(w)=sum W(U,E_1,...,E_B,V)

over all choices of B ordered nonoverlapping consecutive K-windows E_j between the two anchored contexts. W is a coefficient table on relative orders of (B+2)K distinct letters. If no such placement exists the sum is zero. Each table entry is a sum of original coefficients, so integral input gives integral W.

All bad contributions are in V_{B-1}, not just asymptotically smaller. Here are the explicit finite pattern operations. The bad set is the union of events t_1<=K, t_{j+1}-t_j<K, and n-t_B<=2K-2. Resolve each event into its finitely many exact distances and use inclusion-exclusion over events. In any nonempty intersection, every specified distance between consecutive starts merges those blocks by selecting all intervening letters; every specified distance from an endpoint anchors the corresponding free block by selecting all intervening letters from that endpoint. Include any original anchored block already in this run. Impossible distances (overlapping original selected positions or inconsistent endpoints) contribute nothing. A chain of merged blocks has fixed offsets determined by the prescribed distances and original block lengths; fill its interval from first selected position to last, or the prescribed word endpoint. If both endpoints occur in one run, the entire resulting block is doubly anchored. Other original blocks remain as they were. For each compatible relative order of the added letters, use the resulting pattern count. The original selected positions inside each enlarged run are fixed offsets, so this is a bijection of occurrences, with no multiplicity. Distinct runs are ordered and disjoint, exactly as original occurrences require. Each nonempty intersection merges at least two free blocks or fixes at least one free block to an endpoint; hence at most B-1 free blocks remain. This argument also covers n<2K (there are no good occurrences). At most (B-1)(K-1) letters are added in internal gaps, at most K-1 at the left endpoint and at most 2K-1 at the right. With original length <=K, every bad correction has length <=(B+3)K. All coefficients are signed sums of original coefficients.

Combining lower original terms with these corrections gives F=G_W+H with H in V_{B-1}. In particular G_W=o(n^B) uniformly. It remains to reduce G_W itself.

## 3. Cycle-tensor annihilation

Fix particular distinct real context values U,V, in their positional order. For each of B segments choose a finite alphabet of distinct real symbols, disjoint from all other alphabets and context values. The directed overlap graph on such an alphabet has vertices ordered (K-1)-tuples of distinct symbols and edges ordered K-tuples of distinct symbols, going from their first K-1 to their last K-1 entries. When K=1 it has one empty vertex and symbol loops. A closed directed walk of length L is a cyclic symbol word whose every K-window consists of distinct symbols. Repeating it t times and appending its first K-1 symbols gives a segment of length tL+K-1 with exactly t copies of each edge in the walk, counted with multiplicity. Replace repeated symbols by distinct real values in tiny disjoint intervals about the symbols. All within-window comparisons and all comparisons between windows in different segments or with the contexts are unchanged.

For arbitrary closed walks C_1,...,C_B on the respective alphabets, insert their repeated segments in order between the fixed U,V. Form the alternating sum of G_W over the 2^B words obtained by retaining whole segments, always retaining U,V. A K-window wholly within a retained original segment keeps its identity under deletion of other segments. Thus configurations missing a segment cancel. Configurations crossing a segment boundary (including a context boundary or a new boundary created by deletion) have O(1) possible starts for at least one window and O(t^{B-1}) other choices, so their total is O(t^{B-1}), with constants depending on fixed walks and table. Every surviving configuration using all segments and not crossing a boundary has exactly one window in each segment. Its total is

    t^B sum_{e_1 in C_1,...,e_B in C_B} W(U,e_1,...,e_B,V).

The alternating sum is o(t^B). Therefore the displayed sum of W vanishes for *every* such choice of closed walks and disjoint alphabets. By multilinearity this remains true if any walk is replaced by a signed finite combination of closed walks. No assumption of identical distributions, stationarity or independent random values is used.

## 4. Explicit dummy paths and tensor replacement

For each j choose a dummy root r_j consisting of K-1 fresh symbols. All dummy symbols across all j are distinct and below all true selected letters and contexts; fix their mutual order once and for all. For a true (K-1)-tuple v define P_j(v) as the formal sum of edges of the path from r_j to v obtained by appending the entries of v, one at a time. Every edge is valid since dummy and true symbols are distinct. Its length is K-1; when K=1 it is empty.

For an edge e with tail a and head b set

    Z_j(e)=P_j(a)+e-P_j(b).

This is a signed sum of two closed walks: append the path Q from b back to r_j obtained by appending the dummy entries, to both P_j(a)+e and P_j(b), then subtract. All letters in each walk belong to the true edge's alphabet plus that block's dummies. In every actual tuple of disjoint windows these alphabets are disjoint between blocks and from the contexts. Section 3 therefore gives

    W(U,Z_1(e_1),...,Z_B(e_B),V)=0,

where W is extended multilinearly over formal edge sums. This uses only the finite expansion of W; no basis of a possibly infinite cycle space is needed.

Replace each coordinate of W successively by Z_j(e_j). Telescoping the B replacements gives

    W(U,e_1,...,e_B,V)
      = sum_{j=1}^B [Psi_j(head(e_j))-Psi_j(tail(e_j))],

with other coordinates fixed in each term, where

    Psi_j(v)=W(U,Z_1(e_1),...,Z_{j-1}(e_{j-1}),
                 P_j(v), e_{j+1},...,e_B,V).

Indeed e_j-Z_j(e_j)=P_j(head)-P_j(tail), and the all-Z term is zero. Because the dummy symbols' order relative to all true symbols is fixed, Psi_j is a coefficient function solely of the relative order of the contexts, the B-1 other windows and the (K-1)-tuple v. Integer input yields integer Psi_j.

## 5. Slide, telescope, merge

Fix placements of all windows except j. Let L be the position just after the previous window (or left context), and N the start of the next window (or right context). The possible starts of window j are L,...,N-K. Its tail is the (K-1)-window starting at its own start and its head is the next such window. Summing the j-th difference in Section 4 over these starts telescopes to

    Psi_j(the K-1 letters immediately before N)
      - Psi_j(the K-1 letters starting at L).

For a gap of exactly K-1 letters both vertices are the same and cancel, so the formula is valid whenever the gap has >=K-1 letters; for shorter gaps both contributions are omitted, as no vertex fits. Each boundary vertex is contiguous to its neighboring window/context and can be joined to it by required adjacency. Thus the positive and negative terms separately are finite signed pattern tables on two anchored contexts and B-1 free windows, one of these blocks possibly extended by K-1 letters. Their length is (B+2)K-1; the extra vertex has no independent placement, so no extra free block is introduced. The equality for exactly K-1 gap also handles accidental adjacency to both neighbors without double-counting. When K=1, Psi_j=0 and W itself vanishes by Section 3.

We have expressed G_W in V_{B-1}, hence F in V_{B-1}. This is the one-step theorem, preserving integer coefficients and increasing length by at most factor B+3. Iterating proves A. If the maximum normalized value had limsup zero, the argument would apply; thus failure of reduction implies positive limsup of max|F|/n^B, proving the stronger growth assertion. In particular every Mahonian anchored/open pattern function, regardless of original length, has a signed representation with <=2 free blocks. For original length D>=3 the coarse bound D(D+3)!/5! suffices. Theorem A generalizes the length-four result, but the latter's same-length coefficient characterization remains much sharper in that case.

## 6. Bounded and linear growth: actual nonnegative conversion

If F is bounded, apply A with g=0. In its zero-free-block normal form of maximum length D, every sufficiently long word (n>=2D) is evaluated using only the relative order of the first and last D letters. Both-anchor single contiguous blocks cannot occur at these lengths. The long-word value is therefore a function of that finite context order. Put that nonnegative value as coefficient of the pattern with both contexts contiguous and respectively left/right anchored, no required adjacency between them. There is exactly one such occurrence for the matching context order when n>=2D, and none for shorter words. For each shorter nonempty word use its exact full-word contiguous doubly anchored pattern with coefficient F(w). This yields a nonnegative expression; integer-valued F gives integer coefficients. As usual nonempty-pattern expressions have F(empty)=0.

For linear growth, apply A with g=1. Let K=D be the maximum length of its signed one-free-block normal form. Apply the padding construction in Section 2 to its one-free-block terms, *without* making any small-o assumption: F=G_W+H, where G_W is one free K-window between left/right K-contexts and H uses zero free blocks, length <=4K. Set A=4K and consider words of length n>=2A+K-1. Write them as fixed-size prefix and suffix contexts U,V of length A and an interior word x of length m=n-2A>=K-1. The H term depends only on the relative order of U,V. The G_W windows wholly within x give a sum of edge weights w on the relative orders of U,V and each consecutive K-window in x. Windows lying in or crossing the left context give a boundary weight L depending only on U,V and the first K-1 interior letters; similarly right windows give R depending only on U,V and the last K-1 interior letters. No K-window can meet both A-contexts when m>=K-1, because that would require m+2>=K+1 letters. The eligible boundary windows and their comparisons are determined by those indicated context and state letters. Absorb H into L. This gives exactly

    F(word)=L(start)+sum_{edges along x} w(edge)+R(end).

Fix a relative order of the 2A context letters and choose any actual distinct real values realizing it. Form a finite directed multigraph: a state is the order type of the contexts together with K-1 distinct interior letters; an edge is the order type of contexts together with K interior letters, going from its prefix state to its suffix state. Every finite directed path (including a zero-edge path at any state) is realizable by an interior word of distinct real letters with those fixed context values. Start with any realizing state. Inductively append a letter in the nonempty open interval specified by its order relative to the retained K-1 letters and all context letters; avoid the finitely many previously used values. Dropped letters impose no edge constraints. This also covers K=1, with empty state and category loops.

By nonnegativity of F, every path has nonnegative total cost including L(start) and R(end). In particular no directed cycle has negative edge sum: repeating it arbitrarily often with fixed start/end state would violate nonnegativity. Define d(v) to be the minimum over all paths ending at v of L(start)+sum w. The minimum exists and is attained by a simple path (remove repeated-vertex nonnegative cycles); zero-edge paths are allowed, and the graph is finite. Thus d(v)<=L(v), d(v)+R(v)>=0, and d(v)<=d(u)+w(e) for every edge e:u->v. Reweight

    alpha(v)=L(v)-d(v), beta(v)=R(v)+d(v),
    c(e)=w(e)+d(u)-d(v).

All three are nonnegative and the path evaluation is unchanged by telescoping. If F is integer-valued, beta(v) is the cost of a minimizing path, hence integer. Alpha(v) is the difference of the integer cost L(v)+R(v) of the zero-edge path and beta(v). Finally c(e) is the difference between the integer cost of a minimizing path to u followed by e, and the integer cost of a minimizing path to v, both using endpoint R(v). Thus all reweighted coefficients are integers without any coefficient-integrality assumption on F's original expression.

Translate alpha into the pattern selecting the first A+K-1 letters contiguously left anchored and the last A contiguously right anchored; beta similarly joins the final state to the right context. The c(e) terms select the two A-contexts and one free contiguous K-window between them, with the appropriate relative order. Repeat for each possible context order. These are nonnegative anchored counts with zero or one free block; their maximum length is 2A+K=9K. They vanish on n<2A+K-1 by length, and at that threshold the interior path has zero edges and the two boundary patterns still fit. For shorter words add their exact full-word contiguous doubly anchored patterns with coefficient F(w). This proves B including short and empty words. The graph argument is a shortest-path potential construction, not a heuristic LP or a finite test of nonnegativity.

## 7. A quadratic nonnegative function with no positive representation at any length

For a word w set D(w)=number of adjacent ascents minus number of adjacent descents, and F(w)=D(w)^2. This is a nonnegative integer-valued signed *open* length-four expression: if s_i=+1 or -1 is the sign of the edge i,i+1, expand

    F=(number of adjacent pairs)+2 sum_{i<j} s_i s_j.

When j=i+1 the product is a contiguous triple coefficient; when j>=i+2 it is a length-four coefficient with the first and last internal adjacencies required and the middle gap unrequired. All weights are integers. The formula includes empty/singleton words. Growth is O(n^2), and an increasing word has F=(n-1)^2.

Every pattern other than a doubly anchored single contiguous block occurs in some word with F=0. To prove this, start with the relative permutation of that pattern as a word. At least one gap is unrequired, either an internal unrequired adjacency or an unanchored endpoint. Insert a contiguous block of t fresh letters all smaller than all original letters in that gap. This preserves the occurrence and all required flags. At an internal gap the two new boundary signs are -1,+1 and replace the old sign s, so the change apart from the filler-internal sign sum is -s. At the left unanchored endpoint the added boundary sign is +1; at the right it is -1. Choose the internal sign sum to make the final D exactly zero: any required integer h can be realized by a monotone block of length |h|+1, increasing for h>=0 and decreasing for h<0. Therefore the pattern appears in a zero of F. A positive coefficient on such a pattern in any nonnegative representation would contradict F=0 at that word. The only possible positive terms are fully contiguous doubly anchored patterns, each supported at one exact word length. A finite combination vanishes on all sufficiently long words, contradicting increasing words. This proves C. It is not a Mahonian counterexample: its distribution has many zeros, and its mean/growth profile differs from inversions.

## 8. Exact evidence and scope

[General growth diagnostic](../sims/q31_general_growth55.py) implements the dummy paths, signed tensor contraction, and entire-word boundary reduction, using deterministic integer relative-order weights from arbitrary coboundaries. For B=1,2,3 and K=2,3, local PASS 300 whole-word identities and 1200 zero contracted-cycle tensors, including gaps shorter/equal/longer than K-1. [Linear positivity diagnostic](../sims/q31_linear_positive55.py) constructs exact fractional edge/boundary costs on two-anchor relative-order multigraphs, uses shortest paths to recover nonnegative integral coefficients, and compares 92,454 actual permutation evaluations through n=8; all PASS. The unrestricted results are analytic, not inferred from these finite experiments. [Lean algebraic core](../sims/Q31GeneralGrowth55.lean), Lean 4.36.0-rc2 Std, kernel PASS three named declarations for coordinate replacement telescoping, path reweighting, and nonnegative reduced costs; standard axioms only. This is not a formalization of arbitrary real alphabets, growth extraction or pattern-padding geometry.

A targeted source/priority search (2026-12-06, arXiv:2612.05763v1 indexed pp.2,8,10,32) confirmed the source's pattern conventions and Q31/Q32 scope. It found the source's different one-internal-dash integrality result but no identical all-degree signed growth filtration or linear-growth nonnegativity theorem. This is bounded evidence only; independent review and comprehensive priority assessment are pending. The general representation problem for nonnegative quadratic pattern functions is now refuted by C, but the source asks about **Mahonian** functions, so Q31/Q32 remain open. No original count change. Next exploit Mahonian distribution constraints on the signed two-free-block symbol (especially endpoint-conditioned leading moments) or construct a genuine Mahonian obstruction, rather than repeat Q30 or the already completed growth reduction.
