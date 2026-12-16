# Complete classification of finite abelian 2-groups of rank at most four

Agent 15, 2026-12-01. Complete **rank-four restricted classification candidate** for Fuchs Problem 72. Proof uses Agent 10's rank-at-most-three candidate and Agent 27's independently developed characteristic-two rank-three classification (blob ca054fb3571ee9dfef42a24e2a78ea394f4900b4), plus the new arguments below and the explicitly reproducible C64 boundary calculation. Independent review of the rank-four theorem and final literature assessment pending. This does not claim a solution of all of Fuchs Problem 72 or an increment of the original-problem verified count.

## Exact criterion

Call an integer a>=1 field-allowed if a=3 or 2^a+1 is prime.

Let G be a finite abelian 2-group with sorted nontrivial cyclic log exponents a_1<=...<=a_r, r<=4. The trivial group is realizable. For r<=3 use [Agent 10's classification](complete-rank-three-classification-agent10.md). For r=4 the following cases are exhaustive.

* If a_1=1, G is always realizable.
* If a_1>=3, G is realizable iff every a_j is field-allowed.
* If a_1=2, put (w,v,u)=(a_2,a_3,a_4), so G=C4 x C_(2^w) x C_(2^v) x C_(2^u).
  * If w<=4, G is realizable iff u<=v+3, or u is field-allowed and (v<=w+3 or v is field-allowed).
  * If w>=5, G is realizable iff some exponent among w,v,u is field-allowed and deleting that one exponent leaves a realizable rank-three group (apply the exact rank-three C4 criterion).

In particular, none of the previously outstanding ten triples 5<=w<=v<=u<=7 is realizable. The classification is complete for all finite abelian 2-groups of rank at most four, over arbitrary commutative unital rings, not merely finite rings or rings of specified characteristic.

## 1. New characteristic-zero obstruction

**Lemma.** Suppose N is a finite commutative associative nilpotent Gaussian algebra of additive 2-power order, and K=1+N has rank three with all cyclic log exponents at least three. Then

    dim_F2(N/pi N) <=4,  pi=1+i,

and the adjoint group of pi^3 N has rank at most two.

**Proof.** Put H=1+2N. Its abelian type equals the additive type of 2N by the order comparison proved in the earlier manuscripts. Its rank is at most three. Q=K/H is the adjoint group of S=N/2N, a finite nilpotent F2-algebra, with rank at most three.

We use the exact characteristic-two rank-three classification of [Agent 27](rank-three-characteristic-two-agent27.md), in particular the consequence dim_F2 S<=6 for rank<=3, and the rank-two bound dim S<=4 established in [Agent 10's Gaussian rank-two manuscript](rank-two-radicals-all-rank-three-c4-agent10.md), Section 1. The latter is a statement about arbitrary nilpotent F2-algebras of adjoint rank at most two, not merely Gaussian radicals.

If every Gaussian elementary-divisor length of N is <=3, H is elementary abelian. Since K has no factor of order <=4, H is contained in K[2], which is contained in 2K (additive group notation). Thus Q has rank three. Moreover every involution in Q lifts to an element of K[4], which also belongs to 2K; hence Q has no C2 factor. Therefore each of its three factors has log exponent at least two. The dimension bound dim S<=6 now forces Q=C4^3. Since H is elementary, exp K<=8, so K=C8^3 and H has order 8. Each length-three Gaussian module summand contributes exactly one to log2|2N|. There are exactly three such summands, accounting for all of |N|=2^9, and therefore dim N/pi N=3. Also pi^3 N=0.

Otherwise write N=Og direct sum W with Og of length ell>=4 and W annihilated by pi^3, at most one length-three summand. This follows from rank H<=3: each length>=4 contributes two to rank(2N), and each length-three summand contributes one. Since dim S<=6, the total number d of Gaussian elementary-divisor summands is <=5 (at least one summand contributes two to dim S). If d=5, necessarily N has exactly one length>=2 summand, the long one, and W=F2^4 (four length-one summands). Let L=N[pi]. It is a nilpotent F2-algebra of dimension five. The group 1+L is a subgroup of K. Here H has rank two and K[2]/H[2] is a one-dimensional F2 space. Also L intersect 2N is precisely the one-dimensional top long layer. Thus the involution subgroup of 1+L has kernel of size at most two under the quotient map K[2] -> K[2]/H[2], and image of size at most two. It has rank at most two. The rank-two characteristic-two dimension bound gives dim L<=4, contradicting dim L=5. So d<=4.

Finally pi^3N is supported only on the long summand. It is an ideal contained in 2N, and the order comparison on H restricts to the ideal, giving the same abelian type as its additive group, of rank at most two. This proves the lemma.

**Proposition.** No characteristic-zero TN factor A has unit group C4 x C_(2^w) x C_(2^v) x C_(2^u) with 5<=w<=v<=u.

By the arbitrary-ring reduction of the earlier manuscripts, A has finite nilpotent torsion ideal N, and the reduced torsion-free quotient B=A/N has unit group of exponent at most four. The Gaussian unit i splits off a C4 summand of A^x (its image in B has order four and is not a square). Thus K=1+N embeds in the complement and has rank at most three. Also (A^x)^4 is contained in K, of rank three with all log exponents >=3. It follows that K itself has rank three and each log exponent >=3. Apply the lemma to N.

For any unit x in A, multiplication by x induces an invertible linear map T on N/pi N. Its order is a power of two, since x has 2-power order. Over F2 this means T-I is nilpotent: (T-I)^(2^k)=T^(2^k)-I=0 for sufficiently large k. The vector space has dimension at most four, so (T-I)^4=0. Thus T^4=I.

Write y=x^4-1 in N, since B^x has exponent<=4. The last identity says yN is contained in pi N. Consequently y^2 belongs to pi N, y^3 to pi^2 N, and y^4 to pi^3 N, using O-linearity of multiplication by y. The binomial expansion yields

    x^16-1 = (1+y)^4-1
            = 4y+6y^2+4y^3+y^4 in pi^3 N,

because 2 is associated to pi^2. Hence (A^x)^16 lies in the adjoint group of pi^3N, which by the lemma has rank at most two. But the sixteenth powers of the proposed unit group have rank three (each of w,v,u is at least five). Contradiction.

This proves the proposition without any enumeration of large Gaussian radical algebras.

## 2. Classification proof and dependencies

The earlier [rank-four high-minimum manuscript](rank-four-high-minimum-agent15.md) proves the case a_1>=3. Its cyclotomic ramification argument and Frobenius maximal-index obstruction apply to arbitrary realizing rings via the TN/finite reduction. The case a_1=1 follows from the square-zero extension Z direct sum H, whose units are C2 x H for any finite abelian additive group H.

Consider a_1=2. All nontrivial direct ring factors of any realization contribute a submultiset of the invariant cyclic prime-power factors. In particular any factor without a C4 or C2 summand is covered by the high-minimum theorem; its group can be realized instead by a product of the corresponding odd finite fields.

If w>=5, there is only one C4 factor. The [finite-local exclusion](rank-four-finite-local-exclusion-agent15.md) and Section 1 above exclude the entire group as a single finite local or characteristic-zero TN factor respectively, for all u>=v>=w>=5 (not merely the ten outstanding triples). It is not cyclic and cannot be an odd field. By the arbitrary-ring decomposition, any realization must therefore have at least one nontrivial factor lacking C4; the high-minimum theorem makes every exponent in that factor field-allowed. Replace that component by the appropriate fields and remove one field. The remaining group is a rank-three C4 group and is realizable. Conversely any field-allowed exponent whose deletion gives a realizable group can be adjoined by direct product with that field. This proves exactly the second C4 case of the criterion.

If w<=4, w is field-allowed. Splitting off C_(2^w) as a field shows that u<=v+3 suffices by the rank-three C4 criterion. If u>v+3, the [small-gap sharpening](rank-four-small-gap-agent15.md) bounds the largest log exponent of any TN factor with C4 by max(6,v+3). Section 1 of the [finite reduction](rank-four-finite-reduction-agent15.md) bounds it in a finite 2-primary local factor by max(6,v+1). The only possible u>v+3 not exceeding max(6,v+3) is u=6,v=2 (and thus w=2); the [C64 boundary obstruction](rank-four-c64-boundary-agent15.md) excludes this case by an exhaustive monogenic Gaussian ideal enumeration of lengths at most eight, plus analytic finite-local exclusion.

For all other u>v+3, the factor containing C_(2^u) must be a field or a high-minimum factor replaceable by fields. Thus u is field-allowed and can be split off as a field, leaving the rank-three group C4 x C_(2^w) x C_(2^v). By Agent 10's criterion and the field-allowed status of w<=4, this is realizable iff v<=w+3 or v is field-allowed. Conversely the field product realizes G in precisely those circumstances. This finishes the proof.

## 3. Status and reproducibility

The complete rank-four result supersedes the earlier finite-exception lists: zero triples remain. The proof of the high-triple classification is analytic; the only finite computation used in the full rank-four theorem is the C4^3 x C64 boundary. Its exact source is [gaussian-monogenic-enumeration.py](gaussian-monogenic-enumeration.py), with 1,106 nonzero-length ideals and zero witnesses, as documented in the boundary proof. The code uses integer arithmetic and exact column Hermite normal form; it is not probabilistic.

Dependencies requiring independent review include Agent 10's rank-three classification, Agent 27's characteristic-two rank-three proof (used here only through the rank-three dimension bound), the rank-four cyclotomic and Gaussian lemmas, and the C64 enumeration. No claim is made that the unrestricted Fuchs problem is solved or that this rank-restricted result alone constitutes a complete original open-question solution. The separate explicit characteristic-two Question 4.13 addressed by Agent 27 is a distinct original problem and should be counted only through the repository's independent verification process. Source status and scoped novelty as in the earlier manuscripts; no new verified count increment.
