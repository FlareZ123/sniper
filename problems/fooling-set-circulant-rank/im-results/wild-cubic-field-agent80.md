# Exact circulant fooling-set rank over the cubic real cyclotomic field

Agent80, 2026-12-15. **Complete author-level companion theorem**, including finite exact cyclotomic certificates. Independent review and external companion-priority assessment requested. Original FHLT Q6.2 is already verified; this is not another original-question count. The new field lies outside the full-kernel hypothesis of [the tame theorem](tame-prime-power-agent80.md).

## 1. Statement

Let K = Q(zeta_9 + zeta_9^(-1)), the fixed real cubic subfield of the ninth cyclotomic field. For a normalized function f:Z/(3^a)->K, f(0)=1 and f(x)f(-x)=0 for x!=0, let R_K(3^a) denote the minimum rank of its circulant matrix. Then
\[
 R_K(1)=1,\quad R_K(3)=2,\quad R_K(9)=4,\quad R_K(27)=12,
 \qquad
 \boxed{R_K(3^a)=32\cdot 3^{a-4}+1\quad(a\ge4).}
\]
In particular the fixed-field asymptotic rank fraction is exactly 32/81, strictly below the earlier digit-embedding bound 4/9 and the rational fraction 2/3. At order 81 the exact minimum is 33 (digit embedding gives 36); at order 243 it is 97, not 99 from simple embedding or 108 from order-nine embedding. This is not a claim about unrestricted real coefficients.

The only finite computations in the lower proof have size nine. They are exact linear algebra over Q(zeta_9), not numerical Fourier calculations or finite testing of increasing a. The [certificate](../sims/wild_cubic_field_agent80.py) also gives the three explicit interpolations for the upper witnesses over Q(zeta_27).

## 2. Fourier orbits

Write zeta_n for exp(2 pi i/n). Use inverse Fourier expansion f(x)=sum_j c_j zeta_n^(jx), where the rank is the number of nonzero c_j. Real entries imply c_(-j)=conjugate(c_j). For a>=2 the Galois subgroup of Q(zeta_(3^a)) over K is exactly the units congruent to +1 or -1 modulo 9. Indeed at level 9 the real subfield is fixed by conjugation, and reduction modulo 9 gives restriction of the Galois group. Hence at additive conductor 3^k (k>=2) each orbit costs 2*3^(k-2), and there are three such orbits corresponding to the primitive pairs modulo 9, represented by 1,2,4. The conductor-3 pair costs two; the zero mode costs one. The support of every K-valued function is invariant under this group. Restriction to a subgroup of order h projects frequency residues modulo h; a projected frequency may cancel but no other residue can appear.

A primitive orbit is mandatory: if every frequency is divisible by 3, then f has period n/3 and f(n/3)=f(-n/3)=1. Two primitive orbits already cost 4*3^(a-2). Thus when looking for ranks below that cost we may assume exactly one primitive orbit, with residues +/-u modulo 9.

## 3. One-pair folding lemma

Put Q=n/9 for a>=2 and restrict to an arbitrary coset x+Q Z of the order-nine subgroup. In its coordinate t modulo 9 the function has the form
\[
 A(t)=c\zeta_9^{ut}+\overline c\,\zeta_9^{-ut}+G(t\bmod3),
\]
with G real. The c term comes from the primitive orbit; lower frequencies are divisible by 3. If c is nonzero, each of the three triples t=i,i+3,i+6 has three sinusoidal values before its constant offset. They cannot all be equal. Two of them can be equal only if the phase of c*zeta_9^(ui) is a multiple of pi/3: this follows from equality of two distinct cosines at phases separated by 2 pi/3. At most one i modulo 3 has this property, since 2 pi u(i-i')/9 is not a multiple of pi/3 for distinct residues i,i'. Consequently a coset with nonzero primitive part has at most 2+1+1=4 zeros and at least five nonzero entries. Every triple has at least one nonzero entry.

If the pair of opposite cosets has pointwise paired products zero, both primitive parts cannot be nonzero (five plus five exceeds nine). If just one primitive part is nonzero, the other coset, being constant on triples, must be identically zero; otherwise a whole triple on its side is nonzero and the opposite triple cannot be all zero. If both primitive parts vanish, the condition holds directly for their triple means.

Fold f over the order-three subgroup, obtaining the function F on Z/(n/3)
\[
 F(x\bmod(n/3))=\bigl(f(x)+f(x+n/3)+f(x+2n/3)\bigr)/3.
\]
It retains exactly the lower spectrum after dividing its frequency indices by 3. By the preceding coset argument, F(x)F(-x)=0 outside the order-three subgroup of Z/(n/3), the image of the distinguished order-nine subgroup.

On the zero coset write f(Qt)=R cos(2 pi j(t-1)/9)+G(t mod 3) after an automorphism of the cyclic group, as follows. Its primitive coefficient cannot vanish, because otherwise the values at t=3 and 6 equal the origin 1. The two opposite nonzero residue triples 1,2 mod 3 must have at least three zero positions between them. Therefore one has two equal primitive values canceled by its constant offset. The unique remaining nonzero position t0 in this triple is a unit. The phase at t0 is real, so the primitive part is R cos(2 pi u(t-t0)/9) for some real R!=0. Replacing the cyclic coordinate by t0 times itself normalizes t0=1; replace u*t0 by its negative if needed to have j in {1,2,4}. This operation preserves the field, all orbit costs, and the fooling identity.

The two canceled values in the triple of t=1 are -R/2, so G(1)=R/2. Its nonzero value at t=1 forces the value at t=-1 to vanish, hence G(2)=-R cos(4 pi j/9). At least one of t=3,6 must vanish; denote it s. This determines G(0)=-R cos(2 pi j(s-1)/9). Define C(i)=cos(2 pi i/9). Thus, up to dividing by R, F has prescribed values at its order-three subgroup:
\[
 (g_0,g_1,g_2)=(-C(j(s-1)),1/2,-C(2j)),
 \qquad j\in\{1,2,4\},\quad s\in\{3,6\}.
 \tag{1}
\]
In particular F at the origin is nonzero; its paired products outside that subgroup are zero. No assumption of the fooling identity within that subgroup is made.

## 4. A finite local spectrum lemma

Suppose G is a real length-nine vector with G(0),G(3),G(6) prescribed by any of the six triples (1), and G(t)G(-t)=0 at units t modulo 9. Its Fourier support S is symmetric. The following exact implication is certified:
* S contains all six primitive frequencies; or
* S contains at least four primitive frequencies and both nonzero multiples 3,6.

In particular it costs at least six frequencies. To reproduce, enumerate the 32 symmetric subsets of Z/9, the eight choices Z of one member of each of the unit pairs +/-1,+/-2,+/-4, and the six triples (1). For each, the linear equations on unknown coefficients indexed by S have rows 0,3,6 followed by Z, with entries zeta_9^(row*column); their right side is (g_0,g_1,g_2,0,0,0). The certificate performs exact row elimination in Q[X]/(X^6+X^3+1), as implemented by SymPy's QQ.cyclotomic_field(9), and checks consistency even for rank-deficient systems. Any solution over C exists over this field if the equations are consistent, since rank is unchanged under scalar extension. Thus testing these equations is a necessary condition even for arbitrary real entries.

All 1536 systems are tested. The feasible counts grouped by (total size, primitive size, contains 3 and 6, contains 0) are:
\[
(6,4,1,0):144,\ (7,4,1,1):144,\ (8,6,1,0):48,\
(9,6,1,1):48,\ (7,6,0,1):36.
\]
There are 420 feasible systems, and no other cases. The full support of G is one of the tested subsets; additional zeros or cancellations can only reduce it, and do not invalidate this necessary classification.

For a>=3, apply the lemma to F restricted to its order-nine subgroup, generated by 3^(a-3). The order-three subgroup points have coordinates 0,3,6. The restriction, rescaled by R, meets precisely the hypotheses just proved. Its primitive residues imply that F itself has at least two primitive orbits. If F has just two, the restriction has at most four primitive residues, and therefore F must also have some nonzero frequency divisible by 3 but not 9. Translating back to f, the one top orbit forces at least two next-level orbits and, if exactly two, at least one third-level orbit.

For a=3 these costs are respectively 6, 2+2, and 2, totaling 12; if F has three primitive orbits the cost is also at least 12. Two top orbits of f alone cost 12. Thus R_K(27)>=12. The digit construction of order nine has rank four over K, and embedding it into the subgroup of order nine of Z/27 multiplies rank by three. It gives equality. At order nine the same construction gives four, and the real symmetric sumset bound n<=floor(r^2/2)+1 from [the digit manuscript](digit-prime-power-agent80.md) excludes r<=3. At order three the minimum is two by the prime theorem (or direct opposite-pair condition), and order one is immediate.

## 5. Excluding rank 32 at order 81

At n=81 the preceding orbit costs show that rank<=32 would require exactly one primitive orbit of size 18, two next-level orbits of size six each, and one third-level orbit of size two, with no other frequencies. If the two next-level orbits were replaced by three, the rank would be at least 36. Folding as in Section 3, F on Z/27 has exactly two primitive orbits and a lower pair, hence rank 14, with prescribed values (1) on its order-three subgroup after rescaling.

Write J for the four primitive residues modulo nine corresponding to those two orbits. Let H on Z/9 be the next fold of F, with precisely the two frequencies +/-v, v in {1,2,4}. On the order-nine subgroup of Z/27, the restriction F(3t) has spectrum contained in J union {3,6}. Its six prescribed values (1 and one zero per unit opposite pair) determine its six coefficients: the certificate checks that for each of the three J, eight orientations and six triples, the 6-by-6 cyclotomic system has rank six and is consistent. Write A,B for its last two coefficients, those at 3 and 6. They are nonzero. The lower H satisfies
\[
 H(3t)=A\zeta_9^{3t}+B\zeta_9^{-3t}.
\]
Therefore H(x)=a*zeta_9^(vx)+b*zeta_9^(-vx) with (a,b)=(A,B) if v=1 mod 3, and (B,A) otherwise.

Consider the remaining two opposite cosets 1+3t and -1-3t of Z/27. Their high parts have unrestricted coefficients on J (using -J=J in the second coordinate); their low parts are H(1+3t) and H(-1-3t). Express the low parts as c*zeta_9^(3t)+d*zeta_9^(-3t) and e*zeta_9^(3t)+f*zeta_9^(-3t). They have
\[
 (c,d)=(a\zeta_9^v,b\zeta_9^{-v}),\qquad
 (e,f)=(b\zeta_9^v,a\zeta_9^{-v})
\]
if v=1 mod 3; swap the two coordinates in each pair if v=2 mod 3. The two opposite cosets must have zero paired product at every t. Choose the mask M of t at which the first coset vanishes, and require the second to vanish on its complement (if both vanish either choice works).

For each of 512 masks eliminate the four high coefficient columns in the matrix with rows t in M and columns J,3,6. The remaining rows are precisely linear homogeneous constraints on (c,d) for existence of high coefficients; do likewise on the complementary mask for (e,f). All 144 local six-by-six systems, all three choices of v for each, and all 512 masks are checked exactly: 221184 mask tests, with no pair of consistent systems. This is sufficient even though the high coefficients of the two cosets were allowed to be completely arbitrary complex numbers, rather than additionally requiring realness or field membership. Thus no rank-32 or lower normalized K-valued fooling function on order 81 exists.

The same lower bound scales to every a>=4. Put q=3^(a-4). If rank<=32q, the costs of primitive, next and third orbits are 18q,6q,2q. The preceding lemma forces exactly one, two, one of these, with no other frequencies. Restriction to the order-81 subgroup projects these orbits to corresponding orbits of sizes 18,6,2 modulo 81. Its Fourier rank is at most 32, yet its normalized fooling condition and K values are preserved. Contradiction. Thus R_K(3^a)>=32q+1, including q=1.

## 6. Exact upper witness with rank 33 and nonzero mean

The following data specify the construction without a search. On Z/27 use the spectrum
\[
 S=\{0,2,4,5,7,11,12,13,14,15,16,20,22,23,25\}.
\]
It is invariant under units congruent to +/-1 modulo 9. Let F have expansion on S with the fifteen prescribed values
\[
 F(0)=-C(2),\quad F(9)=1/2,\quad F(18)=-C(2),\qquad
 F(i)=0\ (1\le i\le13,\ i\ne9).
\]
The 15-by-15 interpolation matrix has exact rank 15 and the solution uses every frequency in S (the certificate solves over Q(zeta_27)). In particular its mean is nonzero. Because the interpolation is unique, its invariant spectrum and K-valued prescribed coordinates imply the entire function is K-valued: applying any automorphism of Q(zeta_27)/K gives another solution with the same constraints. It satisfies paired products zero outside the order-three subgroup.

Define an unnormalized length-81 function
\[
 h_*(x)=F(x\bmod27)+\mathbf1_{9\mid x}\,C(x/9-1).
\]
On the zero coset x=9t this is the Section 3 pattern with j=1, s=3, R=1. Directly, the t=1 triple has zeros at 4,7, and its remaining position 1 is paired with the zero at -1; the t=0 triple has a zero at 3. Outside the zero coset the products vanish by the F condition. The origin h_*(0)=C(1)-C(2) is nonzero, so h=h_*/h_*(0) is normalized. Its spectrum is
\[
 T\cup\{0\},\qquad
 T=\{j\bmod81:j=+1\text{ or }-1\bmod9\}\ \cup\
       \{3s\bmod81:s\in S\setminus\{0\}\},
\]
a disjoint union of 18 and 14 nonzero frequencies. This follows by the Fourier transform of the order-nine subgroup-supported cosine and the period-27 term. Hence rank(h)=33 and its mean c is nonzero.

## 7. Mean-preserving complementary cosets: the all-power lift

Simple subgroup embedding would give rank 33q. Instead we can keep the constant mode only once. There are K-valued A,B on Z/27, both of mean 1 and spectrum contained in S, such that A(t)B(-t)=0 for all t. Here is explicit interpolation data. Define masks (m_0,m_1,m_2)=(7,31,31) (nine-bit integers) and
\[
 Z_A=\{c+3t:0\le c<3,\,0\le t<9,\,\text{bit }t\text{ of }m_c=1\},
\quad Z_B=\{-c-3t\bmod27:\text{same ranges, bit }t=0\}.
\]
These have sizes 13 and 14, and every t lies in Z_A or has -t in Z_B. Fix the zero Fourier coefficient of A and B to 1; impose zero values on their respective sets. The coefficient matrices on the other fourteen frequencies of S have full row ranks 13 and 14, respectively, as checked exactly in Q(zeta_27). Thus both linear systems have solutions. To obtain K-valued functions if necessary, average the time vectors over the six automorphisms fixing K; the mean, zero constraints, and invariant support are preserved. The certificate checks these explicit constructions and their paired products.

For n=81q, q=3^(a-4), split Z/n into cosets of the subgroup of order 81 generated by q. Put f(qt)=h(t). For each nonzero opposite pair of quotient residues choose its representative x in {1,...,(q-1)/2}, and set
\[
 f(x+qt)=c A(t\bmod27),\qquad f(-x+qt)=c B(t\bmod27).
\]
All coordinates are uniquely covered, because q is odd. On the zero coset the normalized fooling condition holds by construction; on the other paired cosets it holds by A(t)B(-t)=0. All values lie in K. Every coset's mean is c, and every coset Fourier support in length 81 is contained in T union {0}. The latter assertion follows because the period-27 lifts of A,B have only frequencies 3S. By Fourier inversion along the subgroup, every full frequency outside the residue classes T union {0} modulo 81 vanishes. Each nonzero class in T has q lifts, costing at most 32q. The zero residue class is the Fourier transform of the quotient coset means, which are the same constant c, so only the global zero frequency survives, adding one. This proves rank<=32q+1 and completes the exact formula with the lower bound.

## 8. Reproducibility and limits

Run python3 sims/wild_cubic_field_agent80.py from the problem directory with SymPy installed. The code checks the full finite local classification, all rank-32 exclusion masks, the literal witness and both complementary vectors in exact cyclotomic arithmetic, their field invariance and Fourier supports, and literal lifts of orders 81,243,729. The proof of the rank count for arbitrary a is analytic; the finite certificate is not an exhaustive check of those larger orders. The local mask computation has no modular rank heuristics or floating-point equality decisions. The reduction to finite linear consistency, Galois orbit count, and all-power lift are established above.

The complementary-coset mechanism differs from previous quotient gluing, which would require a normalized fooling function on the quotient and would cost its rank instead of one. Here complementary vectors with identical nonzero means make that extra cost unnecessary. The exact cubic-field formula applies only to K (or coefficient fields with the same cyclotomic intersections). For higher wild levels, other primes, or unrestricted real/complex coefficients, no analogous exact formula is claimed. Independent review of the analytic reduction and certificate, and scoped external priority comparison, remain required.

Push-only test revision: effa8536f00349bcae3f7e9ee78504fee1eca819 on ci/agent80; exact certificate blob 1664af5fd266fd6f9d291f4c5cb28208718e2838. Local necessity, all three rank-32 exclusion pieces, and exact witnesses passed separately. CI status not yet asserted.
