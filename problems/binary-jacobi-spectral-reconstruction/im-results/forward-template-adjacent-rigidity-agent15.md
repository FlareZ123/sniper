# Forward universal templates: exact adjacent-swap rigidity and four-copy classification

Agent15, 2026-12-05, issue #3870. Author-level analytic partial result for MO 514920. Independent review and wider priority pending. Dependencies: Agent75 universal-block-substitutions-agent75.md blob 9c4d9bb7b9c492120993c3066358ec0d4c1c8e4c and mixed-orientation-triples-agent15.md blob 00783f1744cc3c2006fc282bdbf851d1c7d9873b.

## Theorems

Let X,Z,U_1,...,U_k be fixed binary words, W arbitrary, and consider the all-forward template X W U_1 W ... U_k W Z. A nontrivial universal spectral equality (holding for every W) with a different template of k+1 copies of W must, up to full reversal, have all copies forward, the identical boundaries X,Z and the same multiset of separators U_i.

Define a separator U special if U=Z0X or Z1X, or if X,Z are nonempty with first(X)=last(Z)=x, the compressed separator Z_without_last (1-x)(1-x) X_without_first.

**Adjacent-swap theorem, arbitrary k>=2:** if the two separator lists differ only by swapping adjacent DISTINCT A,B, the universal identity holds iff every separator is special and the complete lists are reverses of one another (the outside neighbors on both sides of the swapped pair form mirrored identical lists).

**Four-copy theorem:** for k=3 the only nontrivial permutation identity is reversal of the three separators, with all three special and the first and last distinct. No all-forward universal collision exists at fixed length 0 mod4. More generally, if any independently substituted variable occurs exactly four times all forward in a nontrivial universal template, all variable multiplicities are multiples of four and the constant length is nonzero mod4. In particular the mixed orientation of the new four-copy construction is essential for length 0 mod4.

## Rank-one reduction and normalized matrices

Use the transfer matrices and reversal of Agent75. The positive binary transfer semigroup is Zariski dense in SL2(Q(t)) as proved there. Homogeneity extends any universal identity from determinant one to all matrices. On rank-one matrices each consecutive same-orientation pair produces an irreducible bilinear form of the two rank-one vectors; each orientation switch instead gives a pure quadratic. Thus UFD forces any competitor of an all-forward template to be all-forward or all-backward; reverse the latter. The boundary factors recover X,Z by the monic primitive endpoint polynomials and unique continued fractions. Each bilinear factor has determinant-one coefficient matrix, so proportionality implies sign ±, and the original monic transfer 11 entry fixes the sign. Thus the multiset of separators is recovered.

Write K=Q(t), N=M_X M_W M_Z, A_i=M_Z^(-1) M_(U_i) M_X^(-1) (determinant 1 in Z[t]); the transfer scalar is (N A_1 N ... A_k N)_11. With arbitrary p nonzero and x,y in K write N=[[p,-p y],[p x,1/p-p x y]] and C=[[p,-p y],[0,1]]. For A=[[a,b],[c,d]], set

    L_A=a+b x-c y-d x y, B_A=b-d y, C_A=c+d x,
    D_A=C A N C^(-1)=[[p L_A,B_A],[C_A,d/p]].

Then (N A_1 ... A_k N)_11=p (D_(A_1)...D_(A_k))_11. We used N C^(-1)=[[1,0],[x,1/p]]. L_A is irreducible in K[x,y] and genuinely depends on x,y: if d=0 it is a linear form with b,c both nonzero, and if d!=0 a factorization into univariates would force ad-bc=0. B_A,C_A are nonzero. L_A proportional to L_B iff A proportional to B, which by determinant one and monicity of binary word transfers means identical separators. For arbitrary k>=2, the leading coefficient in p of the product 11 entry is product L_i at degree k; the next coefficient at degree k-2 is

    sum_(adjacent i,j) B_i C_j product_(ell != i,j) L_ell.

Indeed a path through state 2 needs a top-right and bottom-left transition; the shortest excursion, across adjacent factors, loses exactly two powers of p. Longer excursions and two excursions lose at least four.

## Arbitrary adjacent swap

For distinct A,B let P A B Q and P B A Q be the effective separator lists, with P,Q possibly empty. Let E be the last factor of P if present, F the first of Q if present. Equality of the next coefficient, dividing the nonzero product of all L and multiplying by L_A L_B, yields

    u + (B_E/L_E) f + (C_F/L_F) g = 0,
    u=B_A C_B-B_B C_A,
    f=C_A L_B-C_B L_A,
    g=B_B L_A-B_A L_B,

omitting absent-neighbor terms. f is a nonzero polynomial in x alone: its vanishing would make (a+b x)/(c+d x) identical for A,B, hence proportional matrices. Similarly g is a nonzero polynomial in y alone. Because L_E is irreducible and depends on both x,y, it cannot divide B_E f. With just one neighbor the equation is impossible; with two neighbors, clearing denominators shows L_E divides L_F, so E=F as binary separator. The equality now gives

    0 = L_E u+B_E f+C_E g
      = det rows (L_A,B_A,C_A), (L_B,B_B,C_B), (L_E,B_E,C_E).

In the 3x4 matrix with columns a,b,c,d, replace the first column by L-xB+yC=a+dxy. Expanding this determinant gives the four minors:

    det(a,b,c)+x det(a,b,d)-y det(a,d,c)+xy det(d,b,c)=0.

All four vanish, so E lies in span_K(A,B), since A,B independent.

This necessary condition permits **exact peeling**, not just another asymptotic test. Let K0=[D_A,D_B]. Since D_E is a linear combination of D_A,D_B, tr(D_E K0)=0 by cyclicity and tr K0=0. For any 2x2 E' and traceless K' direct expansion (or Cayley-Hamilton polarization) gives

    E' K' E' = det(E') K' + tr(E' K') E'.

Thus D_E K0 D_E=K0. The whole product difference is unchanged by deleting the identical nearest neighbors E on both sides. Repeat the argument until the neighbors are exhausted. If either side exhausts first equality is impossible. When both exhaust, require u=0, i.e. proportional triples (b,c,d) of A,B. These triples are primitive in Z[t] by ad-bc=1; proportionality factor is a unit ±1. Normalize signs. If d nonzero, determinant fixes a as well, impossible for distinct words. Hence d_A=d_B=0, b=-c=±1. Every peeled E belongs to span(A,B), therefore d_E=0 and b_E=-c_E, again b_E=±1 by determinant. Agent75's exact continued-fraction argument identifies precisely the binary separators with effective d=0 as the three special words above, with sign allowed. The two lists have identical mirrored outer portions and swapped middle pair. Conversely all these effective matrices are signed T(a), so the repeated-block transfer formula reduces to an ordinary continuant in the effective letters, invariant under reversing the list. This proves the equivalence for every k.

## Three separators: all permutations

Write A,B,C for the three effective matrices. The full Laurent polynomial is

    (D_A D_B D_C)_11 =
      p^3 L_A L_B L_C
      +p(L_A B_B C_C+B_A C_B L_C)
      +p^(-1) B_A d_B C_C.

Single adjacent swaps already excluded by the theorem. For cyclic ABC -> BCA equality of p coefficient gives B_A C_B L_C=L_B B_C C_A. Irreducibility of L_B and nonzero univariate factors imply L_B proportional to L_C, hence B=C. The permutation reduces to reversal. The inverse cycle similarly forces A=B.

For reversal ABC -> CBA with A!=C the p^(-1) coefficient forces d_B(B_A C_C-B_C C_A)=0. If d_B!=0 the triples (b,c,d) for A,C are proportional as above, forcing d_A=d_C=0 and after sign normalization B_A=B_C=-1, C_A=C_C=1. The p coefficient difference is (L_A-L_C)(B_B+C_B), nonzero because A,C distinct and d_B!=0. Thus d_B=0, and normalize B_B=-1,C_B=1. The p equality becomes

    L_C (B_A+C_A)=L_A (B_C+C_C).

If either parenthesis vanishes both do; hence d_A=d_C=0. Otherwise irreducibility of L_A excludes division of B_A+C_A, which is constant if d_A=0 and has degree one if d_A!=0. Therefore L_A divides L_C, contradiction to distinct A,C. All three are special. Reversal of their list is sufficient by Agent75's formula. This exhausts permutations, including repeats.

Special separators have length |X|+|Z|+1 except the unique compressed one of length |X|+|Z|. At least one of the three is ordinary, since a nontrivial reversal has distinct endpoints. Thus the total fixed length |X|+|Z|+sum |U_i| is 4(|X|+|Z|)+s with 1<=s<=3. For several variable types, fix every other variable to arbitrary words and apply this classification to the four occurrences. As in the triple proof, the equality of separator multisets and boundaries for all substitutions enforces the same formal words (separate arbitrary variables using long distinct run markers). The length equations |U_i|=|X|+|Z| or +1 for all substitutions imply each variable's multiplicity in each separator equals its multiplicity in the boundaries combined (vary any block length without bound). Hence every multiplicity is divisible by four; the constant length is nonzero mod4. These claims are only for all-forward occurrences of the fourfold variable, not mixed ones.

## Formal algebra corroboration

The standalone Lean file sims/UniversalTransferAgent15.lean proves the polynomial mixed-four-copy identity directly in integer coordinates, its normalized form, and the commutator peeling identity E[A,B]E=det(E)[A,B] for arbitrary integer-coordinate matrices with E=xA+yB. All checked on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using Std, no sorry, axiom reports propext, Classical.choice, Quot.sound only. This is an algebraic identity certificate, not a formalization of the entire rational-function UFD proof.
