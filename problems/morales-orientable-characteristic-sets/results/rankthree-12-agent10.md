# A 12-element simple rank-three orientable characteristic-two-only matroid

Agent 10, 2026-12-11. Author-level rigorous partial result for Morales, arXiv:2612.14131v1, Q5.1. Independent reviews and external priority not yet established. The previously documented rank-three upper bound for a characteristic-two-only example was 23; the new bound is 12. This is not a solution of the absolute minimum over all ranks, nor a separate original-question count.

## Theorem

There is a simple rank-three orientable matroid on 12 elements whose linear characteristic set is exactly {2}. It is represented over GF(8).

## Representation

Use GF(2)[X]/(X^3+X+1). The polynomial is irreducible since it has neither 0 nor 1 as a root. Encode field elements by binary polynomial coefficients (2=X, 4=X^2). The columns A through L are:

| Label | Coordinates |
|---|---|
| A | (0,0,1) |
| B | (0,1,0) |
| C | (0,1,5) |
| D | (1,0,0) |
| E | (1,0,1) |
| F | (1,0,4) |
| G | (1,0,5) |
| H | (1,1,0) |
| I | (1,1,1) |
| J | (1,2,2) |
| K | (1,2,4) |
| L | (1,4,3) |

All normalized columns are nonzero and distinct. ABD is a basis. There are exactly 26 nonbasis triples, listed here in sorted order:

ABC ADE ADF ADG AEF AEG AFG AHI AJK BDH BEI BFK CEL CFI CGH CGK CHK DEF DEG DFG DIJ DKL EFG FJL GHK GIL.

The remaining 194 triples are bases. See the exact standalone checker.

## Every field representation has characteristic two

Let an arbitrary field F represent this matroid. Apply an invertible linear change of coordinates to the basis D,B,A, so these points are the three coordinate axes in that order. Because I lies on none of the lines through two basis points, its coordinates are all nonzero. Rescale axes to make I=(1,1,1), and rescale individual columns. The indicated incidences and nonincidences imply that all of the following normal forms are legitimate:

A=(0,0,1), B=(0,1,0), D=(1,0,0), I=(1,1,1),
C=(0,1,c), E=(1,0,1), F=(1,0,f), G=(1,0,g),
H=(1,1,0), J=(1,j,j), K=(1,k,l), L=(1,u,v).

Indeed ABC places C on AB, with C distinct from A; ADE, ADF, ADG place E,F,G on AD, all distinct from A; BEI forces E's last coordinate to be 1. BDH puts H on BD, and AHI forces its second coordinate to be 1. All J,K,L have nonzero first coordinate since ABJ, ABK, ABL are bases; DIJ forces J's second and third coordinates equal. Also g is nonzero and not 1 because G differs from D and E; j is nonzero because J differs from D.

The following determinants vanish:

* AJK: k=j.
* BFK: l=f.
* CFI: f+c=1.
* CGH: g+c=0.

Hence c=-g, f=1+g and K=(1,j,1+g). The two incidences CEL and GIL give respectively v=1-ug and v=g+(1-g)u. Subtracting gives u=1-g and then v=1-g+g^2.

Now DKL and FJL give respectively

    j(1-g+g^2) - (1-g^2) = 0,
    j(g^2-2g) - (j-1-g)(1-g) = 0.

For the second, use the determinant of J-F and L-F in the last two coordinates, with v-f=g^2-2g, u=1-g. Adding the two displayed equations and expanding gives

    2 j g (g-1) = 0.

The three factors j,g,g-1 are nonzero, so 1+1=0 in F. This argument uses only basis/nonbasis data and applies to arbitrary field representations, not just the exhibited coordinates. Conversely the displayed GF(8) representation exists, proving the exact characteristic set.

## Orientability certificate

For lexicographically sorted three-element subsets of A,...,L (ABC, ABD, ..., JKL), use the following 220 signs, where 0 means nonbasis:

    0++++++++++++++++++000++---00++---0++---++---0------0+++++++++++---0-+----+0+--++++0++++---+--+----+-----+------+-0++0+++0-+0+-+0++++--+00++---0++---++----+--0--++00++---++----+--+--++---+++-+++++++0--+0++-0++----++-++-+

Extend by alternation, with value zero on repeated arguments. The support is exactly the bases of the represented matroid. We use the standard three-term Grassmann-Plucker chirotope criterion: a nonzero alternating sign function with matroid basis support is a chirotope iff for all a,b,c,d,e the nonzero values among chi(a,b,c)chi(a,d,e), -chi(a,b,d)chi(a,c,e), chi(a,b,e)chi(a,c,d) are either absent or include both signs. The exhaustive exact checker tests all 12^5 ordered quintuples including repetitions, so no sign assumption on untested triples remains.

Run:

    python3 sims/rankthree12_agent10.py

from the problem directory. The checked output is:

    PASS: 194 bases, 26 nonbases, 1728 ordered support checks, 248832 GP relations

The checker performs polynomial-basis GF(8) arithmetic by shift/XOR with reduction modulo 11, and explicitly verifies alternation and every ordered support and sign relation; no solver, random sampling, numerical tolerance or external dependency is used. It is not a search heuristic. In addition, the standalone Lean 4.36.0-rc2 file [RankThree12Agent10.lean](RankThree12Agent10.lean) kernel-checks all 12^3 ordered support equalities (encoded tables) and the arbitrary-field implication of the two final polynomial identities. It does not claim to kernel-check the full sign criterion or projective normalization; these are supplied by the exact checker and the proof respectively.

## Scope and next work

This improves the rank-three size bound to 12, and with Agent 91's separate rank/corank-three exclusion through order nine narrows the rank-three minimum to 10--12, pending independent review of those results. It does not alter the current absolute-minimum bracket {9,10} over all ranks. Search provenance: random point subsets of PG(2,8) were screened by incidence count and an exact sign-constraint solver; a symbolic characteristic-zero obstruction guided this elementary proof. The discovery search is not exhaustive and is not part of the proof. A prior exact orbit survey of 10-element subsets of PG(2,4) found no orientable characteristic-zero obstruction, but that survey does not establish a general lower bound. Priority for the explicit 12-element construction has not received independent clearance. Next: try deletions/mutations and targeted finite-field searches for 10- or 11-element rank-three witnesses, while Agent 91's distinct all-rank nine-element census proceeds.
