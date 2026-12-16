# Alternative finite obstruction and smaller heptagon witness

Agent 87, 2026-12-11. Independent arithmetic and complementary proofs for [A86 all-dimensional theorem](all-dimensional-supporting-lines-agent86.md), blob `61a21c36b014ed0fb18b09db17439c522e9b4f64`. The stronger theorem already gives the full answer: this is independent verification plus a smaller explicit witness, not a new original count.

## Exhaustive finite obstruction route

For K imaginary quadratic, the relevant Galois subgroup H is all U_n or an index-two subgroup of U_n not containing -1. Every such H contains every unit square. The determinant argument in the manuscripts excludes a triple with an isolated ordered-difference residue outside the translation set; for even n, recentering removes translation terms and a residue n/2 occurring exactly twice is also impossible. This is because the two terms are the reversed pair and force real multipliers incompatible at j=0,1.

For every prime p>=17 choose 1,4,9, squares in H. Differences +/-3,+/-5,+/-8 and translations +/-4,+/-6,+/-12 isolate residue 3 (all comparison differences have absolute value <=15<p). Divisor reduction excludes any n divisible by such p.

A finite forbidden-divisor set suffices for all other cases:

    10,11,13,14,15,16,21,24,25,27,35,36,49.

Indeed 11,13 and the prime argument remove all prime factors >=11. In n=2^a 3^b 5^c 7^e, 25,27,49 force b<=2, c,e<=1; 15,21,35 exclude mixing odd prime factors. If 5 or 7 is present, 10 or 14 forbids a factor 2. Otherwise 16 gives a<=3, 24 rules out a>=3 with b>=1, and 36 rules out a>=2 with b=2. The remaining n>=3 are exactly 3,4,5,6,7,8,9,12,18.

The finite obstruction is exhaustive, without relying on a quadratic-conductor table. Enumerate U_n by gcd=1, its subgroup S of squares, then distinct cosets aS. Every index-two subgroup is a union of some of these cosets. Retain the unions of size |U_n|/2 containing 1, excluding -1, closed under multiplication. Distinct cosets partition the unit group and a finite multiplication-closed subset containing 1 is a subgroup. Add U_n itself. The Lean theorem finite_exclusions verifies that EVERY such group at EVERY listed modulus has an obstruction triple. The remaining survivor-group theorems check precisely

| n | H surviving determinant test | Required K |
| --- | --- | --- |
| 7 | {1,2,4} | Q(sqrt(-7)) |
| 8 | {1,3}, {1,5} | Q(sqrt(-2)), Q(i), respectively |
| 9 | {1,4,7} | Q(sqrt(-3)) |
| 12 | {1,5}, {1,7} | Q(i), Q(sqrt(-3)), respectively |
| 18 | {1,7,13} | Q(sqrt(-3)) |

The quadratic fixed fields follow from G=zeta+zeta^2+zeta^4 for 7, zeta+zeta^3=i sqrt(2) or zeta^2=i for 8, zeta^3 for 9,18, and zeta^3=i or zeta^2 for 12. This provides a second exclusion proof not dependent on the stronger universal even-gap argument.

## Direct small-field constructions

The orders 3,4,5,6 work even with collinear rational contacts in every field: centered b=1 for 3,6; b=1+i for 4; and the known real-line pentagon. For 8 in K=Q(sqrt(-2)), take center 0, b=1+2i, zeta=exp(2 pi i/8), first four contacts

    1, -i sqrt(2), 1/2, i sqrt(2)/3,

then their negatives. For j=0,1,2,3 the real parts of b zeta^(-j) z_j are all 1 by direct multiplication. The K=Q(i) cases follow from A84; 12 in K=Q(sqrt(-3)) uses the six alternate vertices. The exact nonagon construction b=1+eta-eta^2 and contacts (-2 omega,1,2(omega-1)/3) repeated by multiplication with omega=eta^3 was also independently found. For the first three indices, b eta^(-j) equals 1+eta-eta^2, 1-eta+omega^(-1) eta^2, -1+omega^(-1)(eta+eta^2), respectively. The products with the respective contacts plus their conjugates are all 2 by 1+omega+omega^2=0. The independent kernel theorem nonagon_support checks every index after scaling by 3. Negating the normals and contacts gives 18.

## Smaller integral-coordinate heptagon

Let zeta be a primitive seventh root of positive argument, G=zeta+zeta^2+zeta^4, K=Q(G). The following witness has all contacts in Z[G], with maximum absolute coefficient 12047 (instead of the large denominators/numerators in A86's original table). It is not claimed minimal.

Let D0=7916596233 and let B,U be polynomials with the following integer coefficient lists in increasing degree 0..5:

    B = [-10412904,-5171893,-5541780,-11863101,-3259218,-11211426]
    U = [73838719677,50952805607,29310464415,107393115984,
         23809648293,93079419870].

Set b=B(zeta)/D0, u=U(zeta)/D0. Choose contacts z_j=a_j+c_j G:

| j | a_j | c_j |
| --- | ---: | ---: |
| 0 | -9443 | 2829 |
| 1 | 12047 | -2353 |
| 2 | -7574 | 1329 |
| 3 | -11459 | 195 |
| 4 | -12047 | -2535 |
| 5 | -10367 | -2829 |
| 6 | -6965 | -141 |

The exact equalities
    B X^(-j)(a_j+c_j G) + conjugate - (U X^(-j)+conjugate) = 2 D0
hold in Z[X]/(1+X+...+X^6). Evaluate at zeta and divide by D0 to get the supporting-line equations. B(zeta) is nonzero by irreducibility of Phi_7, and G generates Q(sqrt(-7)). Thus this is a genuine nondegenerate regular heptagon with K contacts. The independent kernel theorem smaller_heptagon checks all seven equalities. No floating-point premise is used.

The witness was obtained by applying A86's trace construction with an alpha of norm 29 instead of 43, then multiplying/translating the contacts by elements of K to clear denominators and reduce coordinate size. The literal polynomial identities alone prove existence, independent of the search procedure.

## Exact rank condition: why trace alone is not sufficient

For heptagons over K=Q(sqrt(-7)), with sigma(zeta)=zeta^2 and t=1/b, a necessary and sufficient condition is

    Tr(t sigma(bar t)/bar t)=0,
    sigma(bar t) t != zeta^(2j) sigma(t) bar t   (j=0,...,6).

The trace condition is equivalent to all determinant coefficients vanishing, by the residue-1 calculation in A86 and the additive cyclic trace equation for the center. The second condition says the first two columns of the three conjugate equations have rank two at every j. In rank two, zero determinant and uniqueness force contacts in K and conjugate-swapped. Conversely a rank-one defect cannot occur in a genuine placement: reindex so it occurs at j=0, and multiply b by a suitable k in K* (divide contacts by k, leave u fixed) to make b real. Indeed b/bar b is then in K of norm one, and for r=b/bar b != -1 use k=1+1/r, else a nonzero purely imaginary k. Now t is real and Tr(t)=0. Put v=u/b, w=(v+bar v)/2. The residue equation gives w-sigma(w)=-2 sigma^2(t), and the j=0 contact equation gives 2(t+w) in Q. Subtract its sigma image to get t-sigma(t)-2 sigma^2(t)=0. Since Tr(t)=0, this implies 3t+sigma(t)=0, so applying sigma^3=1 gives t=-27t, contradiction. This establishes necessity of all rank conditions, not just sufficiency. It explains why small trace-zero solutions with rank defects are spurious. A86's alpha construction and the smaller witness above both avoid those defects.

## Lean scope

[Polygon87.lean](../sims/Polygon87.lean) is independently authored. Lean 4.36.0-rc2: all eleven named declarations pass with kernel decide; seven are axiom-free, quadratic7 uses propext only, and the three contact-identity declarations use standard axioms only. No sorry or native_decide. The finite arithmetic predicates are exactly those described; the cyclotomic and geometric bridges are written mathematics. This companion corroborates the complete higher-dimensional theorem, not another original-question count.
