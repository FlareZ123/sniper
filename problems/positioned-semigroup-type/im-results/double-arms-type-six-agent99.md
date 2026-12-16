# Pseudo-Frobenius double arms and a uniform type-five bound

Agent 99, 2026-12-14. Author-level analytic partial result for Moscariello–Strazzanti Q4.4 (2021), also Moscariello–Sammartano Problem 21 (2024). The conjectural bound four remains open; no new complete-original count.

## Theorems

Let S=<m,a,b,c> be a minimally four-generated positioned numerical semigroup, m its multiplicity, H=<a,b,c>, W=F(S)+m, C=W+m. Then **t(S)≤5**, improving the previous general bound eight (and the intermediate bound six in §§1–5). A double positive-depth direction is incompatible with a singly supported active defect.

More precisely, in the nonsymmetric H case, label a mixed minimal defect by the pseudo-Frobenius arm of its reflected gap. There can be at most one missing-generator direction containing both positive-depth arms. If a direction is double, two particular other arms are forbidden, leaving at most four mixed defects in total. These conclusions hold for every multiplicity, without finite searches. They sharpen the boundary approach of [A113](divisor-boundary-agent113.md), pinned prior proof bfc1e5a7a815376d1e03b35fc14b9d3c7b61d5f6.

## 1. Reflection and the classical three-generator coordinates

We use the reflection lemma of [A37](apery-bound-agent37.md), proof 3c91b389e5746c111246bbd4fdd02c43eb5d4a5f. Put A=Ap(S,m), D=D_H(W)={h∈H:W−h∈H}. Then D⊆A. Canonical reduction gives a bijection from the H-minimal elements w of A\\D to PF(S)\\{F(S)} by q=W−w. In particular q∉H, q∈PF(S), w∈A, and every proper H-divisor of w lies in D. The H-divisor order on A agrees with the S-divisor order. Thus if w−g∈H for a generator g of H, then q+g∈H (and indeed q+g∈D). The support of w means the set of generators g with w−g∈H. A mixed defect has at least two support generators.

If gcd(a,b,c)>1, A37 gives symmetry of S. Assume gcd one. If H is symmetric or the W-fiber has rank at most one, A113 already proves t≤5. We now treat nonsymmetric H. By the classical three-generator presentation theorem (Herzog 1970, Manuscripta Math. 3, 175–193; see A113 §4 for a further precise reference), the critical exponents and moves are

    α a = b1 b + c1 c,
    β b = a1 a + c2 c,
    γ c = a2 a + b2 b,

all six coefficients positive, and these three moves connect every factorization fiber. Here α,β,γ are the least positive exponents expressing the corresponding generator as a sum of the other two. Each coefficient of a generator on a right-hand side is smaller than its critical exponent: otherwise substitution of that critical relation gives a smaller positive multiple of the left-hand generator in the other two. For example a1≥α would give (β−b1)b=(a1−α)a+(c1+c2)c>0, contrary to minimality of β. The same argument for all coefficients gives strictness. Adding the second and third equalities and rearranging gives (a1+a2)a=(β−b2)b+(γ−c2)c, so α≤a1+a2; cyclic analogues give β≤b1+b2, γ≤c1+c2. Summing the original equalities forces equality in all three bounds. Hence α=a1+a2, β=b1+b2, γ=c1+c2.

The unique representatives in Ap(H,a) are y b+z c for

    0≤y<β, 0≤z<γ, not (y≥b1 and z≥c1).       (L_a)

Indeed a factorization with a positive a exponent is not Apéry. If any of the three forbidden conditions holds, one of the critical moves introduces a positive a exponent. Conversely no move in either direction is possible from an a-free vector in L_a, so it is the unique factorization of its value and cannot have an alternative containing a. In particular these vectors have pairwise distinct residues modulo a. The corresponding L_b has 0≤x<α, 0≤z<γ, not (x≥a1 and z≥c2); L_c has 0≤x<α, 0≤y<β, not (x≥a2 and y≥b2).

Taking the two maximal L_a corners gives the two pseudo-Frobenius numbers of H:

    f1 = (β−1)b+(c1−1)c−a,
    f2 = (b1−1)b+(γ−1)c−a.

The maxima follow from uniqueness and coordinatewise divisibility in L_a. Critical substitution gives

    δ=f1−f2 = a1 a−b1 b = b2 b−c2 c = c1 c−a2 a.       (1)

For each i, the values f_i+g (g=a,b,c) have unique H factorizations, being maximal representatives in the corresponding Apéry set. Explicitly:

| value | a coefficient | b coefficient | c coefficient |
|---|---:|---:|---:|
| f1+a | 0 | β−1 | c1−1 |
| f1+b | a1−1 | 0 | γ−1 |
| f1+c | α−1 | b2−1 | 0 |
| f2+a | 0 | b1−1 | γ−1 |
| f2+b | α−1 | 0 | c2−1 |
| f2+c | a2−1 | β−1 | 0 |

## 2. Positive-depth arms and a double-arm rigidity lemma

For a mixed defect w and q=W−w, at least two of q+a,q+b,q+c lie in H. If all do, q=f1 or f2 (depth zero). Otherwise there is precisely one missing generator g, which is not in the support of w. Take the last gap q+r g along the missing direction. Since the other two generator sums already lie in H, this last gap is f_i. Thus q=f_i−r g, r≥1. Also w∈Ap(H,g), for w−g∈H would imply q+g∈H by minimality of w. Consequently w is represented by a point of the corresponding L shape with both coordinates strictly positive. Uniqueness of the two factorizations f_i+g' for g'≠g bounds r by the smaller g exponent in the table: for f1 the bounds are a1−1,b2−1,c1−1, and for f2 they are a2−1,b1−1,c2−1. For a fixed (f_i,g), at most one depth is active: two gaps of this form differ by a positive multiple of g, contradicting incomparability of PF(S). If a depth-zero f_i is active, every positive-depth arm from that f_i is forbidden for the same reason.

Suppose two positive-depth arms of missing generator a are active, say q1=f1−r a and q2=f2−s a. We can always rename the generators and interchange the f labels to put a specified missing generator in this position, with the displayed positive relations. Write w1=y b+z c, w2=y' b+z' c, with both points in L_a and positive coordinates. Their difference is

    w2−w1 = δ+(s−r)a.

Modulo a, normalize the shift by δ using (1).

* If y≥b1, the L_a representative of w2 would be (y−b1,z), since δ≡−b1 b. Equality of values would require r−s=a1, impossible since r≤a1−1.
* If y<b1 and z<c2, the representative is (y,z+c1), since δ≡c1 c. This requires s−r=a2, impossible since s≤a2−1.
* Otherwise y<b1 and z≥c2; the representative is (y+b2,z−c2), in L_a. Its value differs by δ, so s=r. Since w2 is mixed, z>c2.

Thus a double arm has the rigid form

    1≤r<min(a1,a2),  1≤y<b1,  c2<z<γ,
    w1=y b+z c,  w2=(y+b2)b+(z−c2)c.                 (2)

The proof uses the Apéry representatives and critical relations, not a sampled pattern.

## 3. An Apéry capacity obstruction

For integers R_a,R_b,R_c satisfying

    1≤R_a<min(a1,a2), 1≤R_b<b1, R_b≤b2, 1≤R_c<c1, R_c≤c2,

the element

    W*=(α−R_a−1)a+(β−R_b−1)b+(γ−R_c−1)c              (3)

cannot belong to Ap(S,m) for any m<a. In fact its H-divisor set has cardinality strictly greater than a.

To prove this, use the three factorizations of W* given by (3), by replacing a1 a+c2 c with β b, and by replacing a2 a+b2 b with γ c. These replacements are allowed by the depth inequalities. Among the a distinct L_a representatives, the central factorization covers y<β−R_b,z<γ−R_c. The β replacement covers all y<β with z<c1−R_c. The γ replacement covers all z<γ with y<b1−R_b. Their union misses at most 2R_b R_c points: an uncovered point above the central y bound must have z<c1 and z≥c1−R_c; an uncovered point above the z bound must have y<b1 and y≥b1−R_b. The two sets are disjoint because each high coordinate is in the excluded corner range. Each has at most R_b R_c points. The bounds β−R_b≥b1 and γ−R_c≥c1 follow from the weak depth inequalities; equality at the smaller coefficient is allowed.

Furthermore for every one of the b1 c1 L_a points with y<b1,z<c1, both a+y b+z c and 2a+y b+z c divide W*: the central a exponent is at least R_a+1≥2. These shifted values are pairwise distinct and distinct from all unshifted L_a representatives, because their residues identify the unique unshifted representative and then their a shifts identify them. Since b1 c1≥(R_b+1)(R_c+1)>R_b R_c, the count is

    |D_H(W*)| ≥ a−2R_b R_c+2b1 c1 > a > m.

But for an Apéry element the divisors inject modulo m, a contradiction. This proves the obstruction.

## 4. A double direction excludes two other arms

Assume (2) holds. We show that neither an f1 arm of missing b nor an f2 arm of missing c can be active.

For the first case let q3=f1−s b, 1≤s≤b2−1, with w3=x a+z' c in L_b, x,z'>0. Comparing W−f1 for the two arms gives

    (r+x)a = (y+s)b+(z−z')c.

The coefficient y+s is positive and less than β. If z≤z', this expresses the smaller multiple (y+s)b using a,c, contradicting criticality of β. Otherwise both coefficients on the right are positive, with y+s<β and z−z'<γ. A nonzero multiple of a in this box must have coefficients k(b1,c1): repeatedly subtract (b1,c1) while both coordinates are at least b1,c1 respectively. The remainder is in L_a and still has residue zero, hence is (0,0). Here 0<r+x<2α (r<α and x<α), so kα=r+x forces k=1. The coefficients are therefore exactly (b1,c1). Thus

    y+s=b1, z−z'=c1, r+x=α.

Set R_a=r,R_b=b1−y=s,R_c=γ−z. We have R_b<b1 and R_b<b2; R_c<c1 by z>c2, and R_c<c2 by z'=z−c1>0. All three are positive. Now W=f1−r a+y b+z c equals (3): directly use the critical relation, or f1+f2=(α−2)a+(β−2)b+(γ−2)c and W−f1=f2−(R_a−1)a−(R_b−1)b−(R_c−1)c. This contradicts §3.

For the other case q3=f2−s c with 1≤s≤c2−1, w3=x a+y' b, x,y'>0, compare W−f2:

    (r+x)a = (y+b2−y')b+(z−c2+s)c.

The c coefficient is positive and <γ. If the b coefficient is nonpositive, the equation contradicts the criticality of γ. Otherwise both coefficients lie in the same box, so they are (b1,c1). Hence R_c=γ−z=s and y'=b2−R_b>0 for R_b=b1−y. Again all three strict depth inequalities hold, W=(3), contradiction.

This proves both exclusions. In particular there cannot be two double missing-generator directions, since a second double b would include the excluded f1 b and a second double c the excluded f2 c. Moreover in the presence of a double a there are at most four mixed defects: its two arms, at most one f1 c and at most one f2 b. Neither depth-zero value can be active.

An additional explicit reduction: for a double a, W always has (3) with R_a=r, R_b=b1−y, R_c=γ−z, but without the strict bounds R_b<b2 and R_c<c2. Thus at least one of R_b>b2 or R_c>c2 is necessary even if no other arm is active. The two remaining possible mixed defects have forced depths and values if active: f1−R_c c with w=(a2−r)a+(y+b2)b; f2−R_b b with w=(a1−r)a+z c. These follow by normalizing W−f1 modulo c and W−f2 modulo b in L_c and L_b respectively. The former uses γ c=a2 a+b2 b, the latter β b=a1 a+c2 c. Each point has positive coordinates and lies in the correct L shape.

## 5. Counting the type

If no positive-depth direction is double and no depth-zero value is active, there are at most three mixed defects. If exactly one depth-zero f_i is active, its own arms are excluded and the other f_j contributes at most three, giving at most four. If both are active, there are at most two. If a double direction exists, §4 gives at most four. This exhausts all mixed defects.

If the W-fiber has rank two, at least two different critical move types occur along its connected factorization graph. The corresponding pure critical powers divide W. A singly supported minimal defect must be a pure power at the first exponent not dividing W. If its generator's critical power divides W, that exponent is greater than the critical exponent, and its critical substitution provides a mixed factorization; contradiction to single support. Thus there is at most one singly supported defect when the W-fiber has rank two, and none when all three critical powers divide W. Therefore t=1+#defects≤1+4+1=6, or ≤5 in the three-critical-powers case. The symmetric and smaller-rank cases are already bounded by five, and the gcd>1 case by one.

This first counting step gives six. Section 6 eliminates the remaining type-six configuration by using the pseudo-Frobenius conditions beyond local H membership.

## 6. Excluding type six: a depth-zero arm and a double direction

The preceding sections gave a uniform bound six. We now improve it to **five**, eliminating both configurations that could have four mixed defects and a singly supported defect.

### 6.1 Four mixed defects with a depth-zero gap

If four mixed defects include depth zero, exactly one depth-zero gap occurs, say f2, and all three positive-depth arms from f1 occur (by §2). Write the missing-a arm q=f1−r a and w=y b+z c, where 1≤r<a1 and (y,z) is a positive point in L_a. Put Δ=W−f1=−r a+y b+z c. The depth-zero defect requires Δ+δ=W−f2∈H.

If y<b1 and z≥c2, Δ+δ has L_a normal coordinates (y+b2,z−c2) and a coefficient −r. If y<b1 and z<c2, its L_a coordinates are (y,z+c1) and a coefficient −(r+a2). Neither value is in H: subtracting the L_a representative leaves a negative multiple of a. Therefore y≥b1, and L_a implies z<c1.

The missing-c positive arm from f1 has its w representative in L_c at residue Δ modulo c. This is (α−r)a+(y−b1)b, by α a=b1 b+c1 c. Both coefficients must be positive, so y>b1. Now successive critical substitutions give these factorizations of W:

    W=−(r+1)a+(β+y−1)b+(c1+z−1)c
     =(a1−r−1)a+(y−1)b+(γ+z−1)c
     =(α−r−1)a+(y+b2−1)b+(z−1)c
     =(α+a1−r−1)a+(y−b1−1)b+(z+c2−1)c.

The last three have nonnegative exponents. The first of those contains γ copies of c, the second β copies of b (because y>b1), and the third α copies of a (because r<a1). Thus all three critical powers divide W, and §5 forbids any singly supported defect. Four mixed plus one pure is impossible in this case.

### 6.2 A double direction is incompatible with a singly supported defect

Assume a double missing-a direction with q1=f1−r a, q2=f2−r a and rigid parameters (2). Write R_b=b1−y, R_c=γ−z. As in §4,

    W=(α−r−1)a+(β−R_b−1)b+(γ−R_c−1)c.

The b and c critical powers divide W: replace a1 a+c2 c by β b, or a2 a+b2 b by γ c. Both replacements are possible because r<min(a1,a2), R_b<b1 and R_c<c1. Any singly supported defect must therefore be a pure a power. If α a divides W it too is impossible, so assume α a does not divide W. We identify the first pure a power not dividing W.

The central exponent vector has all coordinates below their respective critical exponents. Only reverse β or γ moves can start there; reverse α would give a factorization containing α a. After a reverse β move, the a exponent is a2−r−1<a2, and the c exponent is c1−R_c−1<c1. Neither a γ move nor an α move can then occur (the forward α and γ thresholds also cannot occur). Further reverse β moves only decrease these a,c exponents; forward β moves return along that path and cannot pass the central vector since its b exponent is <β. The symmetric argument holds for a reverse γ move, which leaves a<a1 and b<b1. By connectedness of the classical factorization graph, every factorization of W is either central or along one of these two rays of repeated reverse moves. The largest a exponent is α−r−1. Thus the unique possible singly supported defect is

    P=(α−r)a.

In particular, if this defect is active, P∈Ap(S,m).

We now use the full pseudo-Frobenius conditions, not just immediate local H membership. Define the conductor ideal I={h∈H:h+S⊆H}. The double arms force r a∈I. Indeed for any k≥0, suppose X=r a+k m∉H. Extend this H-gap by an H element to one of the two maximal gaps f_i (choose the largest gap in X+H); then f_i−X∈H. But f_i−X=q_i−k m cannot lie in H, since q_i is a gap of S. This contradiction shows r a+k m∈H for every k, as claimed. Also r a−m∉H, because q_i+m∈H and their sum would be f_i.

Since q_i∈PF(S), q_i+a=f_i−(r−1)a∈S. This number is not in H (otherwise adding (r−1)a would put f_i in H). Consequently there exist k_i≥1 and h_i∈H with q_i+a=k_i m+h_i. The conductor property gives X_i=r a+k_i m∈H, and

    f_i+a=X_i+h_i.

The unique factorizations of f_i+a give exact coordinates

    X1=Y1 b+Z1 c, 0≤Y1<β, 0≤Z1<c1,
    X2=Y2 b+Z2 c, 0≤Y2<b1, 0≤Z2<γ.

If Y1≤b1, the critical relation α a=b1 b+c1 c gives

    P−k1 m=α a−X1=(b1−Y1)b+(c1−Z1)c∈H,

contradicting P∈Ap(S,m). Hence Y1>b1. Similarly Z2>c1. The two L_a points are distinct, so X1≠X2. Their difference is

    (Y1−Y2)b−(Z2−Z1)c = (k1−k2)m ≠ 0.

Both positive pure multiples on the left divide W, since their exponents are below β and γ. This gives two distinct elements of D_H(W) congruent modulo m, contradicting W∈Ap(S,m). No singly supported defect is compatible with a double positive-depth direction.

### 6.3 Conclusion and remaining exact frontier

In nonsymmetric H with rank-two W, four mixed defects either include a depth-zero gap (§6.1) or include a double direction (§6.2). In either case no singly supported defect can be active. All other cases have at most three mixed plus one singly supported defect. Hence universally **t(S)≤5**. The previously proved symmetric-H and lower-rank bounds complete the other branches. This supersedes the earlier bound six, which was a first checkpoint, and A113's bound eight.

The unrestricted original t≤4 question remains open. Type five in nonsymmetric rank-two W now has only these possibilities: four mixed and no pure (a depth-zero gap with all three opposite arms, or one double and its two permitted singleton arms), or three mixed and one pure with no double. Type-five symmetric H and rank-one W cases remain subject to A17's joint rank-two obstruction. This is an author-level analytic partial theorem; independent review and comprehensive novelty checking remain pending. The [Lean algebraic core](../formal/DoubleArms99.lean) checks the L-shape corner inequalities, capacity arithmetic, abstract gap-to-conductor implication, the final pure-defect collision, and the depth-zero factorization identities. Local Lean 4.36.0-rc2 accepted all twelve reported theorems with only propext, Classical.choice and Quot.sound; no sorry, native_decide, or extra axioms. The Lean file does not formalize the semigroup reflection or classical presentation theorem, or the full combinatorial counting argument.
