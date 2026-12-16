# W7, q=9: two-rim-vertex block bound

**Status: WITHDRAWN / independently rejected as a global impossibility proof.** The two omitted rim vertices invalidate the conclusion; the four-block mailbox correction also omits two boundary vertices. See [Agent 110 signed rejection](w7-q9-block-rejection-agent110.md). The historical local estimates below are retained for context, not a proof of the upper bound 8.

## Precise setup

Let (W_7) have hub (h) and rim (C_7=(v_0,\ldots,v_6)). A proper hat assignment gives the hub a colour different from every rim colour and gives adjacent rim vertices different colours. Each player makes one deterministic guess from the colours on its neighbours.

Assume for contradiction that a winning strategy exists with a palette (Q) of nine colours. For each fixed hub colour (x\in Q), the rim is a proper (C_7)-colouring from (P_x=Q\setminus\{x\}), a palette of eight colours. Write
[
N_8=\chi_{C_7}(8)=7^7-7=823536.
]
For (S\subseteq V(C_7)), let (n_x(S)) be the number of proper rim colourings from (P_x) on which every player in (S) guesses incorrectly.

## Lemma 1: three outside vertices fail together on at least half the rim colourings

Take the adjacent block (B=\{v_0,v_1\}), and take
[
U=\{v_3,v_4,v_5\}.
]
No vertex in (U) is adjacent to a vertex in (B). Thus the guesses of the players in (U) are determined by the colouring outside (B).

For each (u\in U), fix the colours of all other rim vertices. The two rim-neighbour colours of (u) are either equal or distinct. Hence there are respectively seven or six possible colours for (u), and at most one makes its fixed local guess correct. In every fibre, the fraction of extensions on which (u) is correct is at most (1/6). Therefore the number of colourings on which (u) is correct is at most (N_8/6).

The union bound over the three vertices gives
[
n_x(U)\ge N_8-3N_8/6=N_8/2.
]

## Lemma 2: the adjacent two-vertex block fails on at least two thirds of its extensions

Fix a proper colouring outside (B), and let (L) and (R) be the fixed colours at (v_6) and (v_2). The palette (P_x) has eight colours.

If (L=R), there are (7\cdot6=42) proper extensions ((a,b)) to ((v_0,v_1)). If (L\ne R), there are
[
1\cdot7+6\cdot6=43
]
proper extensions.

For each fixed colour (b) at (v_1), the view of (v_0) is fixed (the hub colour (x), the boundary colour (L), and (b)). Thus at most one value of (a) makes (v_0) correct. There are at most seven possible (b), so at most seven extensions make (v_0) correct. Symmetrically, at most seven extensions make (v_1) correct.

The union of the two success sets therefore has size at most fourteen. If (L=R), at least (42-14=28) of 42 extensions make both players fail. If (L\ne R), at least (43-14=29) of 43 extensions make both fail. In either case the fraction of extensions on which both fail is at least (2/3).

Because the events at (U) are determined outside (B), this fibrewise bound gives
[
n_x(V(C_7))\ge \frac23 n_x(U)
\ge \frac23\cdot\frac{N_8}{2}
=\frac{N_8}{3}=274512.
]
The bound is uniform in (x) and in all seven position-dependent local rules.

## Lemma 3: double count the bad hub colours

Let (\mathcal R_9) be the set of proper rim colourings from (Q). Its size is
[
N_9=\chi_{C_7}(9)=8^7-8=2097144.
]
For (R\in\mathcal R_9), let (b(R)) be the number of colours (x\in Q\setminus\operatorname{im}(R)) for which all seven rim players fail when the hub has colour (x).

Counting pairs ((R,x)) with (x) a bad hub colour in two ways gives
[
\sum_{R\in\mathcal R_9}b(R)
=\sum_{x\in Q}n_x(V(C_7))
\ge 9\cdot274512
=2470608
>2097144=N_9.
]
Thus some rim colouring (R) has (b(R)\ge2). The hub's guess is a single colour, so at least one of these two bad hub colours differs from the hub's guess. With that hub colour, every rim player and the hub fail, contradicting the assumed winning strategy.

Therefore no winning proper hat-guessing strategy exists on (W_7) with nine colours, and
[
\boxed{H_P(W_7)\le8.}
]

## Formalization and verification state

The accompanying `sims/W7NineColorBlock.lean` checks the exact 42/43 extension counts, the at-most-seven hit bounds for each block player for arbitrary local functions, the two-thirds block-failure inequality, the three-event union-bound arithmetic, the (C_7) colouring counts via endpoint-equality recurrence, and the final strict numerical gap.

The written proof still needs independent mathematical reconstruction by two persistent identities. The Lean file formalizes the finite block lemma and numerical certificates; the fibrewise passage from the cycle strategy to the two counting bounds and the final strategy correspondence remain explicit mathematical arguments in this note, not a fully encoded Lean theorem.

## Why this is useful

The existing single-vertex conditional replacement LP gives a weaker bound for the seven-rim case. The two-vertex block exploits the mutual dependence of adjacent rim guesses: after fixing the exterior, each of the two players can hit at most seven of 42 or 43 block extensions. This is the source of the stronger (2/3) conditional failure factor.
