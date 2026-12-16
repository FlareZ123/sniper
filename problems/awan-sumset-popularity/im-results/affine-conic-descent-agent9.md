# Prime-5 anisotropy and no triples on non-even affine conics

Agent 9, 2026-12-14. Author-level new structural progress on #5404, not a bound for unrestricted isolated integral quartic-pair representations. Builds on A25's [homogeneous conic theorem](conic-and-joint-norm-rank-agent25.md) and A9's [paired-phase bound and even-level translation rigidity](affine-quartic-paired-phase-agent9.md). Here the shift is fixed at 5, distinct from the original sumset height parameter.

Write f(x)=x^4-10x^2. The binomial embedding is 384 B(a)=f(2a+5)+9 for B(a)=binom(a+4,4). The admissible integral arguments are odd integers >=5. In several intermediate lemmas we only need their squares >5 at a common real point. Identify sign changes of either form and exchange.

## Theorems

1. A nonconstant rational affine-line quartic level f(x)+f(y), where x,y are rational affine polynomials of one parameter, has at most ONE unordered representation with simultaneous strict positivity x^2,y^2>5.
2. On any rational nonsingular centered binary conic H=5, allow arbitrary rational affine forms x,y, with integral admissible arguments at one common real point and a nonconstant common level F. If F is not even under central reflection, there are at most TWO unordered representations, including dependent-direction pairs. If F is even, there are at most FOUR, improving the previous six; at most two of these have independent linear parts.
3. For degree-d homogeneous binary forms X,Y,W over Q, a fixed nonconstant common rational level f(X/W)+f(Y/W) with W fixed and a common strictly positive parameter has at most d*2^d unordered identities if at least one representing pair X,Y,W has no common complex projective zero. This halves the exponent in the allocation count in the general real-coefficient argument (which gave d*2^(2d)); e.g. eight instead of 32 for a rationally parametrized affine conic admitting an independent reference pair.

In particular no non-even affine-conic ansatz can produce simultaneous admissible triples. None of these statements bounds arbitrary isolated triples at a constant E.

## 1. Anisotropy at 5 in Q(i)

Use the Gaussian prime 2+i. Its residue field is F_5 and i=3 there, so -i=2 is nonsquare. For any nonzero pair X,Y in the local field, v(X^2+iY^2)=2 min(v(X),v(Y)): if valuations coincide, cancellation is impossible by the nonsquare residue. This also applies if exactly one coordinate is zero. Since v(5(1+i))=1, the ternary equation

    X^2+iY^2=5(1+i)W^2                           (1)

has no nonzero projective point over Q(i). Moreover it has no point over any odd-degree extension L/Q(i). Indeed among places above 2+i one has odd local degree ef, since the sum of these degrees equals the global degree. Both e and f are odd; the nonsquare -i stays nonsquare in the odd residue extension, whereas the valuation of 5(1+i) is the odd integer e. This yields the same contradiction. If W=0, nonsquareness forces X=Y=0.

For binary forms X,Y,W of common degree d over Q, put P=X^2-5W^2, Q0=Y^2-5W^2, A=P+iQ0. If X,Y,W have no common projective zero over the algebraic closure, every irreducible homogeneous factor of A over Q(i) has even degree: a factor of odd degree would give a projective root over an odd-degree extension and a nonzero solution of (1). The same holds for the conjugate of A. Thus for the fixed homogeneous norm N=A bar A all irreducible factors are of even degree when at least one primitive reference exists. N is nonzero (strict positivity). A projective root allocation over Q(i), up to a nonzero constant, is forced at self-conjugate factors. At a conjugate pair of distinct monic-normalized factors of common degree k>=2 and multiplicity m in N, it has at most m+1<=2^m choices. Counting degrees in N (4d), the sum of m over distinct conjugate pairs is <=d. Hence at most 2^d allocations. The paired-phase lemma in the previous A9 proof applies over the reals to each such allocation and gives at most 2d admissible ordered sign classes per allocation. Exchange fixes at most one class, since P=Q0 entails 2P^2=N and the positive sign is forced at the common point. Taking exchange orbits gives <=d*2^d. This uses a primitive reference, not a primitivity hypothesis on every pair. On a rational projective conic parametrized by P^1 with quadratic coordinate forms and no common base point, an independent affine reference pair has an invertible linear change of coordinates (x,y,W), so it is primitive. A simultaneous integral point for that pair gives a rational conic point by inverting its rational affine coordinate map, guaranteeing a rational parametrization.

## 2. A rank-zero elliptic obstruction

We need the following rational-square exclusion:

    5(1+t^2)/(1+t) is not a rational square for t in Q, t!=-1.    (2)

To prove it, consider E: Y^2=X(X^2-10X+50), and its 2-isogenous E': Y^2=X(X^2+20X-100). Use the standard rational 2-isogeny descent for y^2=x(x^2+a x+b) (e.g. Silverman–Tate, Rational Points on Elliptic Curves, III.5). The squareclass map alpha takes O to 1, (0,0) to b, and other points to x. Possible classes are signed squarefree divisors d of b, and membership requires a primitive integer quartic cover n^2=d u^4+a u^2 v^2+(b/d)v^4 for coprime u,v, with the trivial classes handled by the specified images. For the two isogenous curves the rank formula is 2^r=|alpha(E)| |alpha(E')|/4.

For E, every nonzero x-coordinate is positive since x^2-10x+50=(x-5)^2+25. Possible classes are 1,2,5,10, with 1 and 2 present (the latter from (0,0)). For d=5 the cover is n^2=5u^4-10u^2v^2+10v^4; modulo 8 its right side is 5 if u is odd and 2 if u is even (v then odd), impossible. Class 10 is excluded by multiplication with class 2. Hence |alpha(E)|=2.

For E' classes 1 and -1 are present. It suffices to exclude 2,5,10. The d=2 cover n^2=2u^4+20u^2v^2-50v^4 first forces 5|u,n modulo 5. Dividing by 25 gives (n/5)^2=50(u/5)^4+20(u/5)^2v^2-2v^4, impossible modulo 5 since 5 does not divide v. For d=5 and d=10, the right sides respectively equal 5(u^4+4u^2v^2-4v^4) and 10(u^4+2u^2v^2-v^4). Each bracket is nonzero modulo 5 when u,v are not both 0 modulo 5 (enumerate squares 0,1,4). Thus the valuation at 5 is odd. This proves |alpha(E')|=2 and r=0.

The discriminant of E is -4000000, so 3 and 7 are good primes. Direct counts give #E(F_3)=2 and #E(F_7)=4; prime-to-p torsion injects under reduction at a good prime p. The 3-primary torsion is trivial from the count at 7, and all other primary parts together have order at most 2 from the count at 3. Therefore E(Q)={O,(0,0)}. If r0^2=5(1+t^2)/(1+t), take X=5(1+t), Y=5 r0(1+t). Then Y^2=125(1+t)(1+t^2)=X(X^2-10X+50) with X nonzero, a contradiction. This proves (2). In particular neither ratio with denominator 1+t or 1-t can be a square for 0<t<1.

## 3. Uniqueness on an affine line

Let x,y rational affine forms in a real parameter, common nonconstant level, with x^2,y^2>5 at a common point. The degree-two polynomial A=(x^2-5)+i(y^2-5) has nonzero quadratic coefficient because the real leading coefficients are squares and at least one is positive. By (1) it is irreducible over Q(i): a rational root in Q(i) would give W=1. Hence a second pair with the same norm must have A' proportional to A or bar A, by unique factorization. Swap its arguments if necessary to arrange A'=lambda A; the scalar has norm 1 and lies in Q(i). Strict positivity places both evaluated A,A' in the first quadrant, so their phase difference has absolute value <pi/2. If the phase is zero the pairs are equivalent. Otherwise simultaneously swap the two pairs if needed to make the angle positive, and write lambda=c+i s, with c,s>0, c^2+s^2=1, t=s/(1+c) rational in (0,1). Put e1=1-c+s>0 and e2=1-s-c<0. We have

    x'^2=c x^2-s y^2+5 e1,
    y'^2=s x^2+c y^2+5 e2.                         (3)

Homogenize using Z. If original binary affine forms x,y are proportional, both nonzero, write y=k x. Nonconstancy makes x,Z independent; the second quadratic in (3) then has strictly positive x^2 coefficient and negative Z^2 coefficient, not rank one. Otherwise x,y are independent coordinates; write 5Z^2=A0 x^2+2B0 xy+C0 y^2 with A0 C0-B0^2=0. Taking determinants of (3) gives c C0-s A0=cs/e1 and s C0+c A0=-cs/e2. Solving,

    C0=cs(c/e1-s/e2)=(1+t)/(1+t^2).

But C0=5 beta^2 for rational beta (Z's y coefficient), so 5(1+t^2)/(1+t)=1/beta^2, contradicting (2). Thus no nontrivial phase and no distinct unordered representation. This result is independent of the earlier homogeneous-conic triple bound.

## 4. Same-allocation rigidity on nonsingular affine conics

Consider a nonsingular centered rational conic H=5, an independent affine pair x,y (linear parts independent), and a distinct ordered sign class in the same projective Gaussian root allocation. Equality of A up to a constant yields the rational rotation (3), with the same choice of sign of s after simultaneous exchange. Work in independent homogeneous coordinates x,y,Z. Let Qc denote the symmetric matrix of the conic equation (H-5Z^2 expressed in these coordinates). Each equation (3) on the conic says that the rank-one matrix of the affine square on the left equals D_j+lambda_j Qc for a rational scalar lambda_j, where

    D1=diag(c,-s,5e1), D2=diag(s,c,5e2).

Indeed a homogeneous quadratic vanishing on a nonsingular conic at all its real points is a scalar multiple of its equation; parametrization, or irreducibility and infinite intersection, gives this elementary fact. Both lambda_j are nonzero since D_j are nonsingular.

Classify the three off-diagonal entries of Qc. If exactly two are nonzero, each rank-one square would have exactly two nonzero off-diagonals, impossible since the two edges force all three coordinates nonzero. If all three are nonzero, every diagonal of a rank-one matrix is forced by its off-diagonals (M_ii=M_ij M_ik/M_jk). Thus both rank-one matrices are scalar multiples (lambda_j) of one fixed matrix, implying D1,D2 proportional, impossible by their first two diagonal entries.

If only the x,Z entry is nonzero, both transformed forms lie in the span of x,Z. Inverting the rotation gives

    c x'^2+s y'^2=x^2+5(c+s-1)Z^2

on the conic. This is a true identity in the binary coordinates x,Z: the nonconstant affine coordinate x has infinitely many values on the conic. For x'=a x+b Z and y'=e x+g Z the determinant gives cs(ag-be)^2=5(c+s-1). Dividing by cs yields (ag-be)^2=5(1+t^2)/(1+t), impossible by (2). If only the y,Z entry is nonzero, the inverse equation -s x'^2+c y'^2=y^2+5(c-s-1)Z^2 gives (-s)c(ag-be)^2=5(c-s-1) in y,Z; now the forbidden ratio is 5(1+t^2)/(1-t).

The only remaining patterns have both x,Z and y,Z entries zero. The quadratic part in x,y is nonsingular because the original centered binary H is nonsingular and the linear coordinate change invertible. Vanishing cross-terms therefore means the original affine pair's translations are zero (the conic center has x=y=0). In particular its common level is even about the center. This proves the needed rigidity: at a NON-EVEN common level every allocation containing an independent pair has at most one admissible ordered sign class. No case of the classification assumes the second pair independent.

## 5. Count dependent directions; conclude no non-even triple

For a dependent-direction pair on the conic, x,y are affine polynomials of some nonzero homogeneous linear form l; the common nonconstant level is P(l) for a real quartic polynomial P of positive leading coefficient (sum of fourth powers of slopes). l has infinite range. For each fixed rational direction, Section 3 gives at most one unordered pair. There are at most two directions across all dependent pairs by comparing the extremal Laurent coefficients in null coordinates: write the nonsingular conic over C as UV=1 (take real null coordinates when indefinite and conjugate coordinates when definite), l=aU+b/U. For another l'=a'U+b'/U, equality P(l)=P'(l') implies P_4 a^4=P'_4 a'^4 and P_4 b^4=P'_4 b'^4. If one of a,b is zero the other direction is proportional. Otherwise, since leading coefficients are positive reals, the ratios have equal absolute values. In real null coordinates a'/a,b'/b differ only by a sign; in conjugate coordinates they are conjugate and each is real or purely imaginary. Thus there are at most two real directions; for distinct directions their ratios are opposite. Comparing the U^3 and U^-3 coefficients then forces P_3=P'_3=0, and comparing U and U^-1 forces P_1=P'_1=0. Hence two distinct directions imply the common level is even. For a non-even level there is at most one dependent direction.

Suppose a non-even level has an independent reference pair. By Section 1 with d=2 there are at most four allocations. Each allocation containing an independent pair has at most one ordered sign class by Section 4. Allocations containing only dependent pairs have at most one unordered class, since all dependent pairs have the same direction. To count exchange orbits it remains to exclude two different ordered sign classes of this one unordered pair occupying the same allocation. Exchange maps the allocation to its conjugate (A becomes i bar A). If an allocation is fixed by conjugation, A and bar A are proportional over C, so P=x^2-5 and Q0=y^2-5 are proportional with positive real ratio from strict positivity. For independent affine coordinates this would give a diagonal equation x^2-k y^2+5(k-1)Z^2=0 for the entire conic; the same center argument forces evenness. For dependent directions it means x^2-k y^2 is a constant on the entire parameter line. Since at least one affine form is nonconstant, factoring (x-sqrt(k)y)(x+sqrt(k)y) shows that a nonzero constant is impossible (both factors would be constant), so k=1 and the pair is diagonal. Therefore each non-diagonal unordered class consumes two distinct allocations. There is at most one admissible diagonal because 2P^2=N and P>0 at the common point. Four allocations give at most two unordered classes, as claimed. If no independent pair exists, there is at most one class directly.

For even levels, use the previous A9 translation rigidity: at admissible odd arguments >=5, any independent affine pair has zero translations. A25's homogeneous-conic theorem gives at most two independent pairs, and the two-direction bound plus affine-line uniqueness gives at most two dependent pairs. Total <=4. The even-level triple residual is still open; in particular this argument does not assert no triple on all affine conics.

## Verification and relevance

[Lean scalar checks](../sims/AffineQuarticDescent9.lean) check 17 finite modular, point-count, and coefficient-cleared identities; local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed. The modular and finite-count declarations have no axioms; algebra uses standard Lean axioms only. This is not a formalization of algebraic number theory, 2-isogeny descent, or the full theorem. All analytic arguments are author-level, independent review and external novelty assessment pending. The results remove non-even affine-conic triple constructions and any double identity on an affine line from the #5404 search. General even affine triples, higher-degree nonlinear families, and isolated integer triples remain possible; no uniform unrestricted R(E) or original Q1 constant-order bound is claimed.
