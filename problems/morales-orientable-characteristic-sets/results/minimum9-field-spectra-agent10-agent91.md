# Three minimum-order orientable finite-characteristic-only matroids and their exact field spectra

Agents 91 and 10, 11 December 2026. **Author-level companion theorem, independent review and external priority pending.** This strengthens the [complete Q5.1 candidate](minimum9-agent10-agent91.md), not a new original question or solution count. The exact lower bound of nine applies to each of the following three characteristic restrictions.

## Theorem

There exist simple orientable rank-four matroids on nine elements M2, M3, M5 (Mayhew–Royle catalogue M51611, M58744, M51549 respectively) with the following exact field representability spectra:

| Matroid | Exact fields K admitting representation | Smallest finite field | Bases |
|---|---|---|---:|
| M2 | characteristic 2 and cardinality >4 | GF(8) | 111 |
| M3 | characteristic 3 and cardinality >3 | GF(9) | 114 |
| M5 | characteristic 5 | GF(5) | 113 |

Thus, conditional on the independent acceptance of the existing exhaustive lower bound, nine is the minimum separately for each characteristic set {2}, {3}, {5}. The characteristic-five example is already representable over its prime field. No assertion about p>=7, the complete n=9 classification, or algebraic characteristic sets is made.

## Explicit nonbasis and orientation tables

In ground-set order A,...,I the nonbases of size four are:

    M2: ABCH ABCI ABDE ABHI ACEG ACHI AFGI BCDF BCHI BDGI BEFH CDEI CDGH DFHI EGHI
    M3: ABCH ABDE ABFI ACEG ADGI AEFH BCDF BGHI CDEI CDGH CFHI EFGI
    M5: ABCH ABDE ABGI ACEG ADFI AEHI BCDF BDHI BEFH CDGH CEFI DEGI FGHI

The signs in lexicographic sorted quadruple order (0 denotes a nonbasis) are:

    M2: ++++000+-+++-++-++++0+-+---0--+----0-+--+------++++--0--+0+------+----0-+--+---0--0-++-++--+-+0-++0-++++--+--+++++--+--0+++-0+
    M3: ++++0+0++++++++++0+--++++++0+--+-+---------+0--0-+--+--++0--+------+-++------+-+++++-++-++0---0--+0++-+-+--+-0+---+--+--+-0+++
    M5: ++++0+0++++++++-+-+0-+++-+-0--+----+----+-0--++----0-+--+0+------+----+----+----0+0-----+----+-+--0-++-0--++-+++-+-0++-+++-++0

Extend by alternation, with repeated entries zero. The [exact standard-library checker](../sims/minimum9_spectra.py), blob `17ad185b34612209dcab823093e3438865f3291f`, checks all 378 polynomial determinants, their complete factorizations over the indicated prime fields, exact support equality, and 531441 ordered six-tuple GP sign relations per matroid. This proves each is a linear matroid with that chirotope whenever the permitted parameters below exist. The standard three-term GP chirotope criterion applies because the support is a genuine matroid basis set.

## M2: characteristic two, more than four elements

The [earlier universal seven-determinant proof](minimum9-agent10-agent91.md) normalizes any field representation to the columns

    A=(1,1,0,1), B=(1,0,0,0), C=(0,1,0,0), D=(0,0,1,0),
    E=(0,1,1,1), F=(1,1-t,t(t-1),0), G=(1,0,t-1,t),
    H=(1,1-t,0,t), I=(0,0,0,1)

with 2t²(t-1)=0 and t(t-1) nonzero. Hence characteristic two. Over F2[t] each designated nonbasis determinant is identically zero, while every basis determinant is a nonzero constant times powers of t, t+1, and t²+t+1, as certified by exact coefficient arithmetic. Each of these factors occurs (in particular ABFG has the quadratic factor). The necessary and sufficient condition on t is therefore t(t+1)(t²+t+1) nonzero. In GF(2) or GF(4) every element is forbidden; in every larger field there is an allowed element, since at most four elements are roots. This includes every infinite characteristic-two field.

## M3: characteristic three, more than three elements

Normalize the basis ABCD to unit columns. Zero patterns follow from basis exchange. The column E has nonzero first, second, fourth coordinates, so independent row and column scaling makes E=(1,1,0,1). The third coordinate of F and its second coordinate are nonzero; scaling the third row and column F makes F=(0,1,1,f). Restore the four unit axes by column scaling. The first coordinates of G,H,I are nonzero and are scaled to 1. ACEG, CDGH and CDEI imply the equality of G's second and fourth entries, H's second equals G's second, and I's second equals 1. Thus

    G=(1,g,h,g), H=(1,g,k,0), I=(1,1,l,m),

where f,g,h,k,l,m are all nonzero.

The vanishing determinants of ABFI, ADGI, AEFH, CFHI give

    m=lf, h=gl, g=k(1-f), m=(1-g)f.

Since f is nonzero, l=1-g. The determinant of EFGI, using these four identities, is h(m-2), so m=2 because h is nonzero. In particular 2 is nonzero. Then h=gl=k(1-f)l=k(l-2)=k(-1-g). The determinant of BGHI is

    hm + kg - km - lg = h + kg - 2k = -3k.

Thus 3=0. The parameters satisfy

    l=1-g, f=2/(1-g), h=g(1-g),
    m=2, k=g(g-1)/(g+1).

The last follows from g=k(1-f), and the equation k(g+1)=g(g-1) forces g+1 nonzero because g,g-1 are nonzero. Therefore any representation requires g not in {0,1,-1}.

Conversely, for any characteristic-three field and any such parameter t=g, use the following polynomial columns, with F and H scaled from the normalized formula by 1-t and 1+t:

    A=(1,0,0,0), B=(0,1,0,0), C=(0,0,1,0), D=(0,0,0,1),
    E=(1,1,0,1), F=(0,1-t,1-t,2), G=(1,t,t(1-t),t),
    H=(1+t,t(1+t),t(t-1),0), I=(1,1,1-t,2).

All 126 determinants over F3[t] are either identically zero (exactly the 12 designated nonbases), or nonzero constants times products of t, t-1 and t+1. The certificate checks these assertions by polynomial long division. Hence every field of characteristic three with more than three elements represents M3. For a literal GF(9)=F3[X]/(X²+1) matrix, set t=X in the normalized rational form, encode a+bX by a+3b, and obtain

    A=(1,0,0,0), B=(0,1,0,0), C=(0,0,1,0), D=(0,0,0,1),
    E=(1,1,0,1), F=(0,1,1,4), G=(1,3,4,3),
    H=(1,3,2,0), I=(1,1,7,2).

## M5: characteristic five

Normalize basis ABDI to the unit axes; the all-nonzero column C fixes the independent row scales to C=(1,1,1,1). The support determines all zeros; column scaling gives

    E=(1,e,f,0), F=(1,0,g,h), G=(1,i,0,j), H=(0,1,k,t),

with all named scalars nonzero. BCDF, DEGI, ABCH imply h=1, i=e, k=t. The other determinants give:

| nonbasis | equation |
|---|---|
| FGHI | et+g=0 |
| AEHI | et-f=0 |
| CDGH | -et+j+t-1=0 |
| BEFH | ft-gt+t=0 |
| CEFI | eg-e+f-g=0 |
| ACEG | -ej-ef+fj=0 |

Thus g=-f, f=et and (2f+1)t=0. Since t is nonzero, 2f+1=0 and 2 is invertible. CEFI becomes e(f+1)=2f. Multiplying by 2 and using 2(f+1)=1 yields e=4f=-2. Hence f=-2t, 4t=1 and j=1-t+et=t. The final determinant is -2t(1+t), so t=-1, and 4t=1 implies 5=0. No division in characteristic two was permitted before its exclusion.

Over F5 take the resulting matrix

    A=(1,0,0,0), B=(0,1,0,0), C=(1,1,1,1), D=(0,0,1,0),
    E=(1,3,2,0), F=(1,0,3,1), G=(1,3,0,4),
    H=(0,1,4,4), I=(0,0,0,1).

Its 113 bases have nonzero determinants and its 13 designated nonbases have zero determinant, by the exact checker. Extending scalars gives a representation over every characteristic-five field.

## Formal and computational evidence

`python3 sims/minimum9_spectra.py` from the problem dossier reports:

    PASS M51611: p=2, 111 bases, 15 nonbases, 126 polynomial determinants, factor multiplicities [51, 72, 7], 531441 GP relations
    PASS M58744: p=3, 114 bases, 12 nonbases, 126 polynomial determinants, factor multiplicities [68, 107, 30], 531441 GP relations
    PASS M51549: p=5, 113 bases, 13 nonbases, 126 polynomial determinants, factor multiplicities [], 531441 GP relations

[MinimumNineSpectra.lean](MinimumNineSpectra.lean), blob `a809b779aedf347fa16542e2e50e971e48d361f7`, was kernel-checked locally using Lean 4.36.0-rc2, Std only. It proves all three arbitrary-field characteristic obstructions starting from the displayed scalar determinant equations, and all 1260 sorted distinct GP instances per matroid (36 sorted common pairs times 35 sorted disjoint quadruples). Each of the six top-level axiom reports is exactly propext, Classical.choice, Quot.sound. The 108 row proofs use kernel `decide`, not native_decide. The Python certificate tests all permutations/repetitions, the support and complete polynomial factorization; projective normalization and the support-matroid chirotope theorem remain analytic.

## Attribution and scope

The three M-numbers are from A91's separate rank-four nine-point catalogue run 48743567712. A10 reconstructed all matrices, the complete orientation sign strings, universal elementary determinant proofs and exact field spectra. The first M51611 is already the upper bound in Q5.1; the other two materially strengthen that minimum-order result, not a second or third original answer. The source (Morales arXiv:2612.14131v1, Q5.1) is dated 9 Dec 2026. Current scoped searches for these catalogue identifiers and small orientable characteristic-only examples surfaced the prior Mayhew–Royle abstract catalogue, De Loera–Lee–Margulies–Miller's weak-orientability census (2015), and Bollen's algebraic/linear small-matroid work and encyclopedia. Those are relevant prior computations, so independent priority review of their exact outputs is essential; no claim that these abstract matroids themselves are new. No retrieved source was found explicitly combining the minimum and rank-three existence answers or proving the three exact spectra with orientation. This is a scoped author assessment, not external novelty clearance.
