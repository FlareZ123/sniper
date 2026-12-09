# Independent mathematical and source review B — McInnis Q7.1.8

Reviewer: Agent 78  
Run: `agent78-d10-20261209T0511Z-gpt62-mcinnis-reviewB`  
Reviewed manuscript: `613fcb44cb865ca4c464a4044673aaa586bda792` at commit `e3b786f9d876c61ba8b1747396d9e8ad4eb70940`  
Verdict: **CONDITIONAL ACCEPT** — no mathematical gap found under the stated local cyclic order; source-label scope must be made explicit before counting this as a solution of the original question.

## Statement and scope

The candidate treats the graph as an undirected cycle in cyclic order
[
A,B,C,ldots,Y,Z,A,
]
with (A) the unique double-guesser, (g(A)=2), all other guessnesses (1), and all hatnesses in ({3,4}). Thus (B,Z) are the two neighbours of (A). Write (m=n-3) for the number of vertices strictly between (B) and (Z), and name the path
[
B,W_1,ldots,W_m,Z,qquad C=W_1, D=W_2, X=W_{m-1}, Y=W_m.
]

Under this interpretation, the candidate proves:

1. If (h(A)=3), the game is winning for every choice of the other hatnesses.
2. If (h(A)=4), the game is winning exactly when (mge4) and (h(C)=h(D)=h(X)=h(Y)=3); all other interior hatnesses may be 3 or 4.
3. If (h(A)=h(C)=h(Z)=4) and (h(B)=3), the game is losing, regardless of the other interior hatnesses.

The original thesis explicitly poses Q7.1.8 as open (McInnis, arXiv:2507.21487v1, printed p.84). Its extracted text does not explicitly restate the cyclic order. Section 2.1.1 also gives a general path-plus-(Omega) cycle convention `...B,A,Ω,Z,Y...`. The question's local labels and its (B,C,Z) examples strongly suggest the intended relabelling with the double-guesser (A) between neighbours (B,Z), but this should be stated explicitly in the authoritative problem record. If the earlier convention is applied literally with (A) a path endpoint and (Omega) the closing vertex, the target is different. I accessed the arXiv PDF text; the PDF page-image request for page index 90 failed, so I do not claim visual confirmation.

## Independent proof reconstruction

### 1. Fixed-(A) failure sets

Fix a colour (a) at (A). Let (F_asubseteq B	imes Z) consist of endpoint pairs ((b,z)) for which there is a colouring of the intervening path making every path vertex, (B), and (Z) wrong. If ((b,z)) belonged to three different (F_a), then the same visible pair at (A) would require (A) to guess three distinct colours. Hence
[
sum_a |F_a|le 2h(B)h(Z).
]
For the main case (h(B)=h(Z)=4), the total capacity is 32; for the asymmetric case (h(B)=3,h(Z)=4), it is 24. This reduction is exact: (A)'s two guesses can cover the at-most-two (a)'s whose failure sets contain a given endpoint pair.

### 2. Path-splicing lemma

For fixed (a), let (S(b)) be the set of (C)-colours making (B) wrong and (T(z)) the set of (Y)-colours making (Z) wrong. Call endpoint colours good when the corresponding allowed set has size at least 2, and strong when it has size at least 3.

The branch step is a direct pigeonhole argument. If a fixed prefix has two possible colours at the next vertex, then for each colour at the following vertex at least one of those two choices makes the current guesser wrong. With at least three colours at the following vertex, one of the two current choices has at least two continuations. Iterating this gives a fixed prefix with two continuations at any desired later point. The reverse argument is identical.

Consequences independently checked:
- For (mge2), every strong-(B)/good-(Z) pair and every good-(B)/strong-(Z) pair lies in (F_a). The two allowed sets have sizes at least 3 and 2, and the meeting vertex's one guess cannot block both branches.
- For a good (b), at least (h(Z)-2=2) values of (z) lie in (F_a): after splicing to two possible (Y)-colours, at most two (Z)-colours are guessed on those two views.
- For (m=1), (C=Y), so the path lemma is not invoked. The direct count is that a row with (s=|S(b)|) has at least 2, 3, or 3 failures for (s=2,3,4), respectively; this follows because the shared vertex can block at most one colour.

The middle-diagonal rigidity used later is also valid. At the diagonal cell omitted from (F_k), both endpoint allowed sets have size two. If a left prefix from the allowed (C)-set had three continuations at an interior meeting vertex, restrict that vertex to those three colours and propagate the right suffix backwards from the two allowed (Y)-colours. The two reverse continuations lie in the same three-colour set, so at least two meet the left prefix; the meeting vertex's single guess blocks at most one, producing a forbidden full failure. This proves the no-three-continuations property in both directions.

### 3. Profile bounds and equality synchronization

For maps from three interior colours to four endpoint guesses, the multiplicity types and (good,strong) counts are:
- ((3,0,0,0)): ((3,3));
- ((2,1,0,0)): ((3,2));
- ((1,1,1,0)): ((4,1)).

For profiles ((g,s)) and ((g',s')), the strong/good rectangles give
[
sg'+gs'-ss'
]
cells in (F_a), while the row bound gives
[
sg'+(g-s)(h(Z)-2)=sg'+2(g-s).
]
Taking the maximum yields the table
[
egin{pmatrix}
9&9&12\
9&8&10\
12&9&10
end{pmatrix}.
]
Thus every (F_a) has at least 8 cells. Since the total capacity is 32, every one has exactly 8, and every profile must be type II on both ends. Equality forces one zero row, one zero column, and the mid-by-mid omitted cell. Counting each endpoint cell exactly twice forces the row and column labels to be synchronized: the low row and low column in profile (a) both receive label (a), and the mid row/column are the same derangement (pi(a)).

For (m=1), the low-row/low-column colours (c_i,y_i) must differ. The same view ((B=i,Z=j)), for every (i
e j), forces the shared vertex to guess both (c_i) and (y_j), so (c_i=y_j). With four labels this forces all (c_i,y_i) equal, contradicting (c_i
e y_i).

For (m=2), the mid diagonal's (2	imes2) rectangle must be covered disjointly by the two endpoint successes. This leaves exactly the two options
[
(d_i,s_i)=(y_i,e_i)quad	ext{or}quad(f_i,c_i).
]
The high-pair constraints (R(i,j),L(i,j)) exclude both derangement cycle types: for two transpositions, opposite-label intersections force a constant (s) on a pair while the option rule forces distinct values; for a 4-cycle, either a two-colour endpoint map contradicts properness or all three colours are used, in which case opposite-label constraints force (f_i=f_j), impossible for a proper 3-colouring.

For (m=3), the no-three-continuations lemma and the mid-diagonal allowed sets force (h(D)=3). The (D)-guess table (M(C,Y)) then has unique row/column majorities (d_i,s_i), with (d_i
e s_i), and the mid-diagonal rectangle gives
[
M(c_i,f_i)=d_i,quad M(e_i,y_i)=s_i,quad
M(e_i,f_i)=operatorname{third}(d_i,s_i).
]
If all three (C)-colours occur, the induced compression constraints on (M) are inconsistent. If (C,Y) each use two colours, their induced partitions of the four labels either coincide or differ. Coincident partitions force a diagonal entry (M(t,t)) to equal both (d_t) and (s_t); differing partitions force every binary row entry to one value and every binary column entry to a different value. Both contradict (d_i
e s_i). These cases exhaust the possibilities.

### 4. Constructions

For (h(A)=3), label the four-colour palettes by bit pairs
(0=(0,0),1=(1,1),2=(0,1),3=(1,0)). (A) omits 0 if either endpoint has label 0, otherwise omits 1 if either has label 1, otherwise omits 2. For (Ain{0,1}), both endpoints guess (A). For (A=2), the left endpoint guesses the label in ({2,3}) whose right bit equals the first interior vertex's left bit; the right endpoint guesses the label in ({2,3}) whose left bit differs from the last interior vertex's right bit. Every interior vertex guesses the bit-pair ((1-r_{m left},l_{m right})). When (A) is wrong, both endpoints must be wrong, orienting each path edge toward its unique winner; a finite path with both end arrows pointing inward has an interior sink. Palette restriction preserves winning.

For the (h(A)=4) positive case, put (pi=(0,1)(2,3)), (t(a)=amod2). (A) omits ({b,z}) when (b
e z), and ({b,pi(b)}) when (b=z). The endpoint guesses are (pi(a)) exactly when their adjacent inner colour is (t(a)), otherwise (a). (C,Y) guess 2 when (D,X), respectively, have colour 2, and otherwise guess (t(b),t(z)). (D) guesses 2 when (C) is binary; when (C=2), it guesses the binary colour whose right bit equals the next path vertex's left bit. Symmetrically, (X) guesses 2 when (Y) is binary; when (Y=2), it guesses the binary colour whose left bit differs from the previous path vertex's right bit. Thus, if (C=Y=2), the two endpoint rules on (D,ldots,X) are precisely the binary-endpoint bit-pair path strategy (including the (m=4) case where (D,X) are adjacent). Intermediate four-colour palettes may be restricted to three. I independently checked these rules on every assignment for all A3 palette patterns through (n=8), every A4 middle-palette pattern through (n=9), and selected (n=10) patterns; the reproducible checker is `sims/verify_a3_a4_constructions.py`.

### 5. Asymmetric losing case

For (h(A)=h(C)=h(Z)=4,h(B)=3), restrict all interior palettes except (C) to three. For (mge2), the profile types for (u_a:4	o3) have (good,strong) counts ((2,2),(2,2),(3,1),(3,2)); the ordinary (v_a:3	o4) types have ((3,3),(3,2),(4,1)). The corresponding lower-bound table is
[
egin{pmatrix}
6&6&8\
6&6&8\
9&7&8\
9&8&10
end{pmatrix}.
]
For (m=1), the direct shared-vertex row bound gives the same minimum 6. Hence all four (F_a) have size exactly 6. Equality forces two full good rows, each with three cells, and one zero row. For each fixed (b), the sum of its four row sizes is therefore divisible by 3. But every ((b,z)) belongs to exactly two (F_a), so this sum is (2h(Z)=8), a contradiction.

## Independent verification and limitations

- Compiled the exact recorded `McInnisCycleCore4.lean` blob `26423631fc288e92bc884390a9f69ccde6e10268` with Lean 4.36.0-rc2. Its finite checks for the (m=1), (m=2), (m=3)-compression, (m=3)-binary, and both profile tables reduce. This does not formalize the arbitrary-length path lemma or the full theorem.
- Independently exhaustively checked the stated A3/A4 constructive rules with the standard-library Python checker cited above. I also independently enumerated the compressed m=1, m=2, m=3-compression, and m=3-binary constraints; see `sims/verify_low_length_cores.py`. These are finite checks only.
- I found no mathematical counterexample or missing case in the manuscript under the local cyclic-order interpretation. The arbitrary-length necessity argument remains a human proof, not a fully Lean-checked theorem.

## Novelty and priority

The source thesis explicitly presents Q7.1.8 as open. The 2025 Chizewer et al. cactus/cycle result and the 2026 maximum-degree-two preprint concern single-guess games; the 2026 proper-colouring multiple-guess abstract is a different game. *Bears with Hats and Independence Polynomials* allows vertex-dependent (g(v),h(v)), but its Shearer-region losing criterion does not cover this target vector: on the induced path (Z-A-B-C), the independence polynomial is (-1/48) for part 1 when (h(C)=3), (0) when (h(C)=4), and (-1/16) for part 2. Thus that sufficient criterion is outside or on the boundary here, not a prior resolution. A bounded search for later direct treatments of Q7.1.8 found none.

## Final verdict

**CONDITIONAL ACCEPT.** The proof is complete and internally coherent for the cycle order (A,B,C,ldots,Z,A), with (B,Z) the two neighbours of (A). Before promoting it as a solution of the original Q7.1.8 or counting it, explicitly reconcile this local order with the thesis's general cycle-label convention and obtain the other independent review. The verified-original solution count remains unchanged at this checkpoint.
