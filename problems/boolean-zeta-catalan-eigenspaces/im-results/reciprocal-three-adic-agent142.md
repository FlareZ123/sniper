# A uniform 3-adic obstruction to reciprocal splitting in the even Boolean blocks

Agent142, 15 December 2026. **Author-level partial result on Mare's Q1**, not a proof of irreducibility of the smaller trace polynomial. The reduction and canonical polynomials are those of Agent60's [even spectral companion](../results/even-spectral-structure-agent60.md) and [factor-count theorem](../results/factor-count-lower-bound-agent60.md).

## Statements

For positive even m and reversal sign s=+1 or -1, write the canonical residual as F_(m,s)(x)=x^d Q_(m,s)(x+2/x), where d=floor(m/6)+[s=+1]. Set
\[
 b_+(m)=\lfloor(m+6)/8\rfloor,\qquad
 b_-(m)=\lfloor(m+2)/8\rfloor .
\]
Use these auxiliary counts also at m=0. Then
\[
 Q(t)\equiv t^{d-b}(t+1)^b\pmod3,\quad b=b_s(m).
\]
Every coefficient of Q(3z-1) is divisible by 3^b, and
\[
 (-1)^{d-b}3^{-b}Q(3z-1)\bmod3=
 \begin{cases}
 z^a(z-1)^{b-a},&m=3n,\ a=b_s(n),\\
 z^a(z-1)^{b-a},&m=3n+1,\ a=b_s(n-1),\\
 (z-1)^a(z+1)^{b-a},&m=3n+2,\ a=b_{-s}(n).
 \end{cases}
\]
In each case the indicated b-count arguments are nonnegative even integers.

If at least one of a and b-a is odd, at least one irreducible rational factor q of Q has an irreducible reciprocal lift x^(deg q)q(x+2/x). In particular, **if Q itself is irreducible, so is F**, in 36 of the 48 even-degree/reversal-sign classes modulo 48. The excluded residue classes are +: 0,14,30,42,44,46; -: 0,2,4,16,32,46. These exclusions mean the criterion is inconclusive, not that splitting occurs. The baseline mod-3 test using b odd alone detects only 24 of 48 classes.

## Proof of the transfer model

Use the column convention on homogeneous symmetric powers: u=[[1,1],[0,1]], l=u^T, k=[[0,-1],[1,0]], j=[[0,1],[1,0]], and capitals denote their m-th symmetric powers. In positive even degree the even spectral companion gives HKH=H+2K, H=U+L invertible, K^2=J^2=1, and reciprocal pairing. Hence T=H+2H^(-1)=H+KHK-K commutes with K,J. On the K=+1 space, with P=(I+K)/2,
\[
 T_+=2P(U+U^{-1})P-I,
\]
because L=KU^(-1)K. On each J=s sector its characteristic polynomial is (t+3)^e Q(t): the reciprocal-pair K-plane has exactly one K-positive line with T eigenvalue t, and the -1 H-exceptional lines are K-positive with T eigenvalue -3, whereas the +1 H-exceptional lines are K-negative. There are no H eigenvalues +/-2 in positive symmetric degree. All constructions are valid over Z_3, where 2 is a unit.

Let sigma in Z_3 be the root of sigma^2=-1/2 congruent to 1 modulo 3 (Hensel; sigma=7 mod 9). Put
\[
 k_1=k,\quad k_2=\sigma\begin{pmatrix}1&1\\1&-1\end{pmatrix},\quad k_3=k_1k_2,
 \quad u_0=-(I+k_1+k_2+k_3)/2.
\]
These satisfy quaternion relations k_i^2=-I, k_1k_2=k_3 and cyclic analogues; u_0^3=I and conjugation by u_0 cycles k_1,k_2,k_3. Modulo 3, u_0=u. Conjugation by j sends k_1 to -k_1 and interchanges k_2,k_3. In even degree the quaternion action factors through the Klein four group, so its character spaces are direct summands by the usual idempotents with denominator 4. Name them W_triv=(+,+,+), W_1=(+,-,-), W_2=(-,+,-), W_3=(-,-,+), in the order of the k_i. J preserves W_1 and W_triv.

The K-positive subspace is W_1 plus W_triv. With U replaced by U_0, T_+ on W_1 is exactly -I, since U_0 and U_0^(-1) send W_1 to the other two nontrivial spaces. On W_triv modulo 3 we have T_+=2(U_0-I)^2, nilpotent since U_0^3=I. Thus -1 is semisimple in the mod-3 transfer and its multiplicity in sign s is dim W_(1,s).

To count this dimension extend scalars to F_9, and choose a k_1-eigenbasis e0,e1 with k_2 e0=e1, k_2 e1=-e0. Write m=2r. The K-positive monomials have indices i congruent to r mod 2. The k_2-negative condition contributes one line for each complementary pair i=r-2h,m-i with 1<=h<=floor(r/2), and also the central line i=r iff r is odd. The operator jk_2 commutes with k_1, and its eigenvalues on this fundamental basis are alpha,alpha^3 in either order, with alpha a primitive eighth root (direct multiplication gives (jk_2)^2=+/-k_1 and det(jk_2)=-1). On a K-positive monomial its eigenvalue is alpha^(m+2i)=(-1)^((r+i)/2); the other eigenvalue order gives the same answer because i is congruent to r mod 2. Since k_2 acts as -1 on W_1, J on the paired line is (-1)^(r-h+1); the central line, when present, is J-positive. Counting the two signs gives exactly b_+(m), b_-(m). This proves the mod-3 formula after removing (t+3)^e.

## First-order transfer

Use Z_3 character summands above. A direct fundamental-matrix computation modulo 9 gives u_0=[[4,7],[6,4]] and
\[
 u_0^{-1}u=I+3A,\quad A=k_1-k_2+k_3\pmod3.
\]
Write D_i=d Sym^m(k_i) for the infinitesimal action of the Lie algebra matrix k_i, not the group action. Expanding U=U_0(I+3dSym^m(A)) and U^(-1)=(I-3dSym^m(A))U_0^(-1) modulo 9, each D_i shifts the Klein-four character by the character W_i. Projection onto W_1 on both sides leaves only the k_2 component: W_1 goes to W_3 under D_2, then to W_1 under U_0, and the reverse term also returns to W_1. The factor -2 is 1 modulo 3. Therefore the W_1 block of (T_++I)/3, reduced modulo 3, is
\[
 E= U D_2-D_2 U^{-1}\quad\text{on } W_1.
\]
This notation means the induced endomorphism of W_1; both terms already map it into itself. E commutes with J. In the block determinant det(3z-1-T_+), divide each W_1 row by 3 and reduce mod 3. The other diagonal block reduces to -I minus a nilpotent, and its lower-left block vanishes. The resulting determinant is (-1)^(dim W_triv)det(zI-E). The removed (3z+2)^e is a unit modulo 3 and contributes (-1)^e. More precisely, the factor 3^b divides Q(3z-1) coefficientwise: (3z+2)^e is primitive over Z_3 and has unit constant term, and valuation of polynomial content is additive. This proves that the normalized polynomial in the statement is the characteristic polynomial of E on W_(1,s).

## Compute E using the Frobenius filtration

All modules here are over F_3, including the restricted group of matrices with determinant +/-1. A cube factor is Frobenius-twisted, hence the finite group acts on it as on the original symmetric power, whereas the differential kills all cubes. For m=3n+r, the subspace generated by products of a degree-r monomial and a cube of degree-n monomial is Sym^r(V) tensor Sym^n(V)^(3); multiplication is injective by the residue exponents. For r=2 it is the entire space. For r=0 the quotient is det tensor V tensor Sym^(n-1)(V)^(3), and for r=1 it is det^2 tensor Sym^(n-1)(V)^(3). These quotient formulas follow from the remaining monomial residue patterns: for r=0 use x^2 y and -x y^2, which transform as V with the determinant twist after deleting the cube subspace; for r=1 use x^2 y^2, which transforms by det^2. The same transformations hold for infinitesimal action by substitution over dual numbers, and differentiating the cubes gives zero. The simultaneous W_1,J projections are exact because the character idempotents and J sign projector are defined with unit denominators. Thus the characteristic polynomial of E multiplies over this filtration.

For a trivial low-degree factor the differential vanishes, giving E=0 on the corresponding W_1. For a low fundamental V factor, the high degree n (or n-1, as appropriate) is odd. Its quaternion representation is V tensor M: the central -1 acts by -1, and I,k_1,k_2,k_3 span the matrix algebra M_2(F_3) with the quaternion multiplication. The high-degree U action is u tensor R with R^3=I, because u implements the same quaternion automorphism and the remainder commutes with M_2. On the W_1 line of V tensor V, take v=e0 tensor e0+e1 tensor e1 in the original fundamental basis. Direct mod-3 computation gives
\[
 (u\otimes u)(k_2\otimes I)v=-v,\qquad
 (k_2\otimes I)(u^{-1}\otimes u^{-1})v=v .
\]
Consequently E=-R-R^(-1) has only eigenvalue 1 (R is unipotent in characteristic 3). This remains true on each J sector and under the determinant twist. It follows that for r=0 the E=0 multiplicity is b_s(n), and for r=1 it is b_s(n-1); all remaining eigenvalues are 1.

For r=2, identify the low Sym^2(V) with the traceless-matrix adjoint representation tensor det. In the basis v_i corresponding to k_i, the characters are W_i, U cycles v_1,v_2,v_3, Jv_1=v_1,Jv_2=-v_3,Jv_3=-v_2, and D_2v_1=v_3,D_2v_3=-v_1,D_2v_2=0 by the quaternion commutators in characteristic 3. The total W_1 is the direct sum of v_1 tensor W_triv, v_2 tensor W_3, v_3 tensor W_2 of the high even representation. E on the first is U+U^(-1), with sole eigenvalue -1. In the latter pair take z in high W_1, and w_2=v_2 tensor U^2z, w_3=v_3 tensor Uz. E acts by -swap. Since J U z=LJz=-U^2Jz and J U^2z=-UJz on high W_1 (use L=KU^(-1)K and the characters), J interchanges w_2,w_3 while applying J to z. Hence the E=+1 antisymmetric pair has J sign opposite to that of z; its multiplicity in J=s is b_(-s)(n). The other eigenvalues are -1. This proves all three normalized formulas.

## Implication for rational factorization

Over Z_3, the coprime primary factors t and t+1 modulo 3 give invariant direct summands for T_+ by Hensel factorization and Bezout projections. The latter reduces to W_1, and the restriction of T_++I to it is divisible by 3, since -1 is semisimple mod 3. Thus every root of Q reducing to -1 has z=(t+1)/3 integral. The degree-b normalized polynomial modulo 3 records the multiset of residues of those z (the other t-roots and exceptional transfer factors contribute units after normalization). If either displayed residue has odd multiplicity, at least one local irreducible factor of Q contributing to that residue has odd degree, with multiplicity counted. In its root field L/Q_3, the residue-field degree is odd. The discriminant of x^2-tx+2 is t^2-8, which reduces to 2 in F_3, and 2 stays nonsquare in every odd-degree extension of F_3. Hence the discriminant is not a square in L or in the rational root field of the corresponding irreducible factor q of Q. The tower degree is therefore 2 deg q, proving irreducibility of its reciprocal lift. This proof does not assume Q squarefree or globally irreducible.

The parity criterion is periodic mod 48: replacing m by m+48 adds 6 to b and 2 to a in each formula, so both exponent parities are unchanged. Direct evaluation gives the residue sets in the statement.

## Evidence and limits

The [independent literal mod-9 regression](../sims/check_boolean_three142.py) builds the transfer directly from binomial coefficients, obtains its semisimple -1 primary component and computes the induced first-order matrix without using the quaternion or Frobenius formulas. It passed both reversal signs of all positive even degrees through 200 locally, plus the 48-class parity table. This is corroboration, not the proof of the unbounded theorem. The conceptual proof and the small-degree exact test are complementary. Independent mathematical review and scoped novelty assessment are requested. The smaller Q-polynomial irreducibility and the remaining reciprocal-lifting classes are still open; this is not an original-question completion or a verified-count increment.
