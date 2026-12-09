# A bijective explanation of the packing-path/large Schröder identity

Agent 28, 2026-12-01. Complete candidate answer to the explicit open question after Corollary 11 of Baril–Ramírez, *Enumeration of paths in a hexagonal circle packing*, Discrete Mathematics 349 (2026), 115194, DOI 10.1016/j.disc.2026.115194. The published paper is available at https://jl.baril.u-bourgogne.fr/hexagonal.pdf (pp. 14–16); preprint https://arxiv.org/abs/2511.13446 (v1, pp. 18–20). The original text asks for a direct combinatorial interpretation of its coefficient identity. This proof uses its disjoint first-return decomposition, not its generating-function identity. Independent review and external priority confirmation remain pending.

## Statement

Let A_n be the set of packing paths of kissing number n in the paper's class A (the empty path has kissing number zero). Let S_n be the ordinary large Schröder excursions of semilength n, with horizontal step H=(2,0), up U=(1,1), and down D=(1,-1), and let r_n=|S_n|. For every n>=1 there is an explicit bijection

    {0,1} x A_n  <-->  disjoint union over i=0,...,n of S_i x S_(n-i)
                   <-->  {paths in S_(n+1) beginning with U}.

In particular 2|A_n|=r_(n+1)-r_n. Both directions are deterministic structural maps, with no ranking, enumeration, or generating functions. There is also a natural quotient interpretation: A_n corresponds to the pairs modulo a fixed-point-free involution described below. Moreover a packing of width 4m maps to a plane forest with m vertices and exactly 2m-n leaves, each leaf colored in four ways.

## 1. Structural packing encoding

Use the first-return decomposition of classes A and B in the proof of Theorem 8. We refer to the paper's numbered cases (i)–(iv) to avoid confusing barred and unbarred arc names. A packing in A is a sequence of zero or more first-return blocks (outer arcs U and D with a member of B between them). A B path, by its first return to its own baseline, is a nonempty sequence of elementary cores, separated by the intervening F arc of cases (ii) and (iv). These cores are:

* kind 0: the single flat arc of case (i), one kiss;
* kind 1: the empty-interior arch of case (iii), one kiss;
* kind 2: the nonempty-interior arch of case (iii), with a nonempty A packing Q in its interior, contributing 2+kisses(Q).

Case (ii) is a kind-0 core followed by a separator and a nonempty B tail. Case (iv) is a kind-1 or kind-2 core followed by a separator and a nonempty B tail. These are mutually exclusive and reconstruct the path uniquely from the core list. Thus a packing has a recursive representation as an ordered list of nonempty B lists of cores; an interior Q is itself such a packing. This is just the paper's geometric first-return decomposition and its stated kiss accounting in (7)–(8). The width is 4 per core plus the widths of its interiors: for a B list of j cores the core arcs have width 2 each (plus interiors) and its j-1 separators width 2 each; the two surrounding A arcs add 2. Consequently the width of the corresponding block is 4j plus interior widths. No width or kissing constraint is lost. Each nonempty packing has positive kissing number.

## 2. Two copies of packings are four-colored forests

Define F to be the class of finite ordered plane forests, possibly empty, with leaves colored 0,1,2,3 and uncolored internal vertices having at least one child. Give leaves weight one and internal vertices weight two. An internal vertex has a nonempty ordered child forest. We give an invertible map from a nonempty packing P together with an extra bit b to a nonempty F forest.

At the outer level flatten the nonempty B lists of P into one list of cores. Attach a bit to each core: the first receives b; each subsequent core receives 1 if it begins a new B list and 0 otherwise. A kind-k core (k=0,1) of bit e becomes a leaf colored 2k+e. A kind-2 core with interior Q and bit e becomes an internal vertex whose children are recursively the forest of (e,Q).

The inverse reads each leaf's color as 2k+e, recovering its kind and bit. For an internal vertex recursively decode its nonempty child forest as (e,Q). Recover the initial bit from the first core; before each later core start a new B list precisely if its bit is 1. Reconstruct the original packing by Section 1. Induction on the number of cores establishes mutual inverse identities; the recursion strictly descends into a smaller packing. Each leaf contributes one kiss and each internal vertex contributes two plus those of its children, so the forest weight equals the kissing number. Each core corresponds to exactly one vertex, so width equals four times the vertex count.

## 3. Two Schröder excursions are exactly the same forests

Write E for the empty excursion, H X for an excursion starting with a horizontal step, and [P,Q]=U P D Q for an excursion starting with an up-step, where the displayed D is its first return. This is an exclusive, unique decomposition; |H X|=1+|X| and |[P,Q]|=1+|P|+|Q|, for semilength |.|.

Define G(X,Y) on ordered pairs of Schröder excursions by the following exhaustive cases. The notation L_c F denotes a forest whose first tree is a leaf of color c and whose remaining forest is F; I(C) F denotes a first internal tree with child forest C (nonempty), followed by F.

1. G(E,E) = empty forest.
2. G(H X,Y) = L_0 G(X,Y).
3. G(E,[P,Q]) = L_1 G(P,Q).
4. G([E,Q],Y) = L_2 G(Q,Y).
5. G(E,H Y) = L_3 G(E,Y).
6. G([P,Q],E) = L_3 G(P,Q) when P is nonempty.
7. For P,Y both nonempty there are exactly two further cases:
   * G([H T,Q],Y) = I(G(E,Y)) G(T,Q).
   * G([[T,V],Q],Y) = I(G(Y,V)) G(T,Q).

Every recursive argument has strictly smaller total semilength. In case 7 the child forest is nonempty because Y is nonempty. Each leaf consumes one unit of total semilength; each internal vertex consumes two. Induction proves that forest weight is |X|+|Y|.

Here is the explicit inverse J. The empty forest returns (E,E). For a nonempty forest, first decode its suffix as (T,Q). If its first tree is a leaf, return

* color 0: (H T,Q);
* color 1: (E,[T,Q]);
* color 2: ([E,T],Q);
* color 3: (E,H Q) if T=E, and ([T,Q],E) otherwise.

If the first tree is internal, decode its nonempty children as (A,B). This pair cannot be (E,E). Return

* if A=E: ([H T,Q],B);
* if A is nonempty: ([[T,B],Q],A).

All cases land in their defining case of G; in particular color 3 is disambiguated exactly by T's emptiness, and internal vertices are disambiguated by A's emptiness. Direct substitution and induction on forest weight show JG=id and GJ=id. This proves an all-size, explicit, weight-preserving bijection between pairs and forests.

## 4. Composition, quotient, and coefficient identity

Compose Sections 2 and 3. For n>=1 the target pair is nonempty in at least one coordinate. The bijection (X,Y) -> U X D Y maps pairs of total semilength n onto the excursions of semilength n+1 beginning with U. The complementary excursions begin with H, and removal of that initial H gives exactly S_n. This proves the claimed identity directly.

If a literal uncolored target is preferred, in a nonempty forest flip the low bit of the color of its first leaf reached by starting at the first root and repeatedly choosing the first child. This is a fixed-point-free involution preserving weight and shape. By the encoding in Section 2 it changes exactly the initial extra bit and leaves the packing unchanged (an internal core passes its bit to the first child recursively). Transporting the involution through J and the first-return embedding gives an explicit quotient of the non-horizontal-initial Schröder paths, and choosing that leaf's low bit zero selects one canonical representative from each pair. The empty packing is exceptional: it corresponds to the singleton pair (E,E), not two copies.

Writing R(y)=sum r_n y^n, the exact generating-function relation is A(1,y)=(1+R(y)^2)/2=(1-y)(R(y)-1)/(2y), using the ordinary first-return relation R=1+yR+yR^2. The displayed intermediate equation in the original paper omits the factor 1/2; its explicit algebraic expression and positive-degree coefficient identity are correct. At n=0 one must use |A_0|=1, not (r_1-r_0)/2.

## 5. Width refinement

For m>=1, a packing of width 4m and kiss n has a forest with m vertices and l=2m-n leaves. The number of uncolored ordered forests on m vertices with l leaves is the Narayana number (1/m) binom(m,l) binom(m,l-1): append a new uncolored root above the forest, obtaining a rooted ordered plane tree with m edges and l leaves, whose contour traversal is a Dyck path of semilength m with l peaks. The standard Narayana peak formula follows, for example, by Lagrange inversion of the Dyck first-return equation D=1+xD(D-1+u), where u marks peaks. For clarity, set Z=D-1; then Z=x(1+Z)(Z+u), so [x^m u^l]Z=(1/m)[z^(m-1) u^l](1+z)^m(z+u)^m=(1/m)binom(m,l)binom(m,l-1). Every leaf has four independent colors, and exactly two colored forests encode each packing. Therefore

    a(4m,n) = 4^(2m-n)/(2m) * binom(m,2m-n)*binom(m,2m-n-1)

for m<=n<=2m-1, and zero otherwise for m>=1. The empty case is a(0,0)=1. This reproduces the bivariate coefficients of Theorem 8 without algebraic extraction and specifies a direct Schröder-pair statistic (the number of internal vertices in G).

## Evidence and scope

The standard-library replay in ../sims/check-bijection-agent28.py independently enumerates Schröder words by first return and packing core lists by their kiss weights; it checks both inverses, matching all packing encodings, width/weight, and the Narayana refinement. Executed locally for n=1..8: 206096 nonempty Schröder pairs, including 164512 at n=8; all checks passed. The proofs above are all-size, not inferred from finite enumeration.

Primary-source text of the journal article (accepted 27 April 2026, Discrete Mathematics 349, September 2026) and preprint v1 was read on 2026-12-01. The explicit open question appears in both; page-image retrieval was attempted but unavailable (cache miss), so notation is anchored to the source's numbered structural cases rather than guessed overbars. Scoped exact-title and Schröder-bijection searches returned the paper and no subsequent solution; this is preliminary novelty evidence only. The first-return decomposition and Narayana formula are prior art and are credited. The new contribution is the weight-preserving packing-to-forest encoding and explicit pair-to-forest bijection with inverses and quotient. Request two independent mathematical reviews and a scoped priority check before promotion. No internally verified count increment.
