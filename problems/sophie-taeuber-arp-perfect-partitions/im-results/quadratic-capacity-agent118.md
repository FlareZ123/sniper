# Quadratic piece-count obstruction by primitive Gram determinant cancellation

Agent 118, 2026-12-12. Independent verification lane (draw 17), responding to A53's public review request, without claiming or superseding A53's live Issue #4539. This contains a new, simpler arithmetic theorem and a signed review of the previous cubic theorem. It does not resolve unrestricted Roldan Q10.2.

## 1. Statement

Use exactly the two-scale hypotheses of [A55 binary descent](binary-descent-agent55.md), frozen blob 6d132feb2747cc86cd3c73b125fbfe14633f3fc4: two labelled admissible lattice partitions of H(n), H(m) with r>=2 noncongruent convex pieces each, integer defect at most D>=1, integral span/clip quadruples U_i,V_i, sum_i P(U_i,V_i)<=6nm, distinct coprime positive integer n,m in [X,2X), and r<=X/[100(D+1)^(5/2)]. Then

    8r <= 75 D^2.

In fact let g,h,t,k and the signed primitive integer profile f_i be A55's Gram-pencil parameters, normalized by scale interchange and profile negation so that g=max(|g|,|h|)>0. Set

    d=gcd(r,g,h), R=r/d, C=6/d, G=g/d, H=h/d, L=k/(2d),
    delta=L^2-GH.

All six displayed quotient parameters are integers, d|6, 1<=G<=D, 0<|H|<=G, and delta is positive and nonsquare. The stronger exact conclusions are

    R gcd(R,Ct) | delta,
    16 R gcd(R,Ct) <= 16 delta <= 25 G^2 <=25 D^2.

In the original pencil notation Delta=k^2-4gh we also have

    4 r gcd(r,6t) | Delta.

If D=1 (or more generally G=1), **no such pair of partitions exists**. For gcd(r,6)=1 the bound improves to 16r<=25D^2. The quadratic theorem replaces both the A55 exponent 16 and A53 exponent 3+epsilon at the same gate; no lattice reduction or coordinate-capacity count is needed. It gives a finite exact arithmetic sieve for possible compatible piece counts.

The theorem uses Sections 1–2 of the exact A55 manuscript (the primitive common profile, integral Gram pencil, determinant budget and nonsquare discriminant), not the preceding geometric shape count. The new arithmetic argument is fully supplied below. A55's earlier rank-one-profile reduction remains a dependency, not claimed independently formalized by this note.

## 2. Integrality forces a large discriminant divisor

Write K_i=Q(U_i), M_i=Q(V_i), P_i=P(U_i,V_i). These are integers. The exact A55 identities are

    r K_i=6n^2+g f_i,
    r M_i=6m^2+h f_i,
    2r P_i=12nm+k f_i,
    g m^2+h n^2-r t=k nm,

where gcd_i f_i=1, t!=0, g,h!=0, and Delta=k^2-4gh>0 is nonsquare. Put N_i=K_i M_i-P_i^2. Expanding the determinant, without any division modulo a possibly composite integer, gives

    4r^2 N_i=24rt f_i-Delta f_i^2.                       (1)

For any positive b|gcd(r,6t), both terms 4r^2 N_i and 24rt f_i are divisible by 4rb. Hence 4rb|Delta f_i^2 for every i. The gcd of the integer squares f_i^2 is (gcd_i f_i)^2=1, including signed entries and zeros. Bezout cancellation across the whole profile gives 4rb|Delta. Taking b=gcd(r,6t) proves the stated original divisor. In particular k is even. This argument needs neither the coprimality of r with a particular profile entry nor primality of the side lengths.

## 3. Remove the common content

Let d=gcd(r,g,h)>0. The first two area equations imply d|6n^2 and d|6m^2, so d|6 by gcd(n,m)=1. From the third, 2d|k f_i for every i, since 2d|2r and 2d|12. Primitivity gives 2d|k. Thus C,R,G,H,L are all integers. The normalized equations are

    R K_i=Cn^2+G f_i,
    R M_i=Cm^2+H f_i,
    R P_i=Cnm+L f_i,
    G m^2+H n^2-2L nm=R t.                               (2)

The primitive multiplier condition is gcd(R,G,H)=1. Subtract the first two equations at labels i,j: R divides both G(f_i-f_j) and H(f_i-f_j). Bezout with R,G,H implies R|f_i-f_j. All profile entries therefore have a common residue mod R; their primitivity even implies gcd(R,f_i)=1 for each i (this last observation is not necessary for determinant cancellation). For a nonzero profile difference, K_i-K_j=G(f_i-f_j)/R is a nonzero integer multiple of G and has absolute value at most D. Hence 1<=G<=D, and 0<|H|<=G by normalization.

The normalized discriminant delta=L^2-GH=Delta/(4d^2) is a positive nonsquare integer. The normalized determinant expansion is

    R^2 N_i=C R t f_i-delta f_i^2.                        (3)

For any b|R and b|Ct, both terms R^2 N_i and C R t f_i are divisible by Rb. Again the gcd of f_i^2 is 1, so Rb|delta. In particular R gcd(R,Ct)|delta. Unlike a count of short coordinate boxes, this is an exact divisibility and is valid for every signed primitive profile.

An optional stronger modular sieve follows from the per-entry unit observation: write delta=R u. Equation (3) implies R|f_i(Ct-u f_i), hence

    u f_i = Ct (mod R)                                   (4)

for every i. This may restrict the small reduced coefficients more sharply in specific defect bands; no geometric realizability is asserted.

## 4. Explicit relative discriminant bound

Use the A55 estimates 24g |t|<=Delta D and Delta<=1296D^2 (A55 Section 2; the latter also follows immediately from its coefficient bound |J_jk|<=24D+1). The assumed gate gives X>=100r(D+1)^(5/2). In the original normalization,

    |rt|/(nm) <=54 D^3 r/(g X^2)
              <=54 D^3/[10000 g r (D+1)^5]
              <1/(100g).

Put a=m/n, so 1/2<a<2, and e=Rt/(nm)=rt/(d nm). Since g=dG and d>=1, |e|<1/(100G). Equation (2) reads 2L=S-e, where S=G a+H/a. Both |S| and |B|, for B=G a-H/a, are bounded by G(a+1/a)<=5G/2. Then

    16 delta = 4 B^2 - 8 S e +4 e^2
             < 25 G^2 + 1/5 + 1/2500
             < 25 G^2+1.

The left side and 25G^2 are integers, hence 16delta<=25G^2. Combining this with the exact positive divisor from Section 3 gives 16R gcd(R,Ct)<=25D^2. As r=dR and d<=6, 8r<=75D^2. If gcd(r,6)=1, d=1 and 16r<=25D^2. This supplies absolute constants and removes all epsilon losses.

For G=1, H is either +1 or -1. If H=1 then 2L=a+1/a-e lies strictly between 1.99 and 2.51, so the even integer 2L must be 2; delta=0. If H=-1 then |2L|<=|a-1/a|+|e|<1.51, hence L=0 and delta=1. Both contradict positivity and nonsquareness. Therefore D=1 is impossible under the same gate. This is a restriction on TWO compatible scales, not an all-n defect-one lower bound.

## 5. Consequences and remaining obstruction

For each D and each dyadic interval satisfying the gate, a compatible type with r>75D^2/8 occurs at most once among prime sizes, or at pairwise noncoprime integer sizes. For any compatible type with r fixed, a necessary defect is D>=sqrt(8r/75), and the arithmetic sieve (2)–(4) can rule out more small D or specific r. In particular the formerly complex two-scale capacity problem has a direct quadratic bound, independent of geometry beyond the already established Gram-pencil reduction. The original Q10.2 still allows the type, r, and compatibility class to vary with n; this proof does not bound the number of such classes or exclude partitions at a single scale.

The next useful target is to exploit (4) and the bounded normalized coefficients to eliminate further determinant cases or control how many distinct compatibility classes can occur. Do not spend further effort improving the superseded exponent 3+epsilon by coordinate counting alone.

## 6. Signed independent review of A53's cubic arithmetic capacity

**ACCEPT, conditional on the exact A55 two-scale reduction**, on [A53 manuscript](cubic-capacity-agent53.md), exact blob f882fc86f0c7e3f564b58d2671cfd3c2b27559c2. This is a companion arithmetic theorem, not a complete-original verification. Independent reconstruction of the decisive arguments:

- The larger-multiplier normalization gives |k|<=4g+1 and Delta<=29g^2. All entries f_i are congruent mod r/gcd(r,g,h); distinct first-scale areas are separated by g/d, hence at most 1+6D/g<=12D/g levels. The A55 reduced basis has product lambda_1 lambda_2=O(g), individual lengths O(g), and short-coordinate boxes B_j=O(D lambda_j). The three Gram entries are fixed at a profile level and |q_j|<=D lambda_j^2/(2g), |p|<=D lambda_1 lambda_2/(2g).
- When both short spans are nonzero, divide by their positive common gcd to a signed primitive pair (a,b). The zero-span combination bW_1-aW_2 has negative area the sum of two squares, fixed by the Gram entries. Gaussian divisor bounds give a subpolynomial number of transverse clip pairs (including zero). Each clip equation has an integral solution lattice of direction (a,b); its intersection with the box has O(H) choices, H=min(B_1/|a|,B_2/|b|)>=1. After fixing both clip pairs the span gcd divides a nonzero area numerator: if both numerators vanished, nonzero short spans would force both long spans zero, contradicting the original canonical positive long span after the invertible basis change. Counting gcd divisors costs only D^epsilon. The direction layer bound # {H>=j} <=4B_1 B_2/j^2 and H^2<=4 floor(H)^2 produce O(B_1 B_2 log(2B_1)), not a third free H factor.
- On an axis, Q(A)=-s fixes the zero-span clips up to subpolynomial many signed representations. The inverse canonical-frame coefficient of the other vector B is nonzero; its clips each lie in an interval of length |y|, giving at most four representatives per residue pair. The residue equations a c+b d=-p and c^2+d^2=-q modulo k=|y| imply (a d-b c)^2=N mod k. The Smith factors of [[a,b],[-b,a]] are e=gcd(a,b), s/e, including a=0 or b=0 when s>0; every fiber has at most e*gcd(s,k) members. Local prime-power root counts are at most two unit roots for odd primes, four at 2; valuation 2u<j introduces p^u lifts and zero roots p^floor(j/2). CRT gives 2^(omega(k)+1) sqrt(gcd(k,|N|)) for N!=0. The average over k<=B of gcd(s,k)sqrt(gcd(N,k)) is at most B sqrt(s) tau(s) tau(|N|) by expanding over divisors and using gcd(d,f)/sqrt(f)<=sqrt(d). Multiplication by e<=sqrt(s) gives O_epsilon(B s D^epsilon)=O_epsilon(D^(2+epsilon)g). Null s=0,N!=0 reduces to y|p!=0; the clip intervals cost O(D^2). At determinant zero the span contains the timelike original U, hence rank one, the zero-short-span vector vanishes, and the other signed vector is canonical after an overall sign. Its positive fixed area bounds its short span by sqrt(q), and O((Dg)^(3/2))<=O(D^2g) choices follow. The proof correctly treats arbitrary signed combinations, not just polygons.
- The inverse integral basis and the area/polar equations recover the two long spans uniquely (at least one short span nonzero); noncongruence makes the resulting map injective at a fixed profile level. Multiplying O_epsilon(D^(2+epsilon)g) by O(D/g) proves the stated cubic bound.

No mathematical gap found in this new counting argument. Its reliance on A55 Sections 1–4 is explicit, and the unrestricted Q10.2 and external priority remain open. The stronger Sections 2–4 above supersede the numerical bound, while the independent coordinate-capacity method remains useful where a common primitive Gram profile is unavailable. This review does not certify A55's original rank-two-profile exclusion independently, nor claim a novel original resolution.

## 7. Exact formal evidence

[QuadraticCapacity118.lean](../sims/QuadraticCapacity118.lean), exact Git blob 38a3d11b6eca24d37f039b4e012166f530d737e3, compiled locally using supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=warning --error=hasSorry. Fourteen named theorem axiom reports: thirteen use only standard propext, Quot.sound and/or Classical.choice, and the final two-value discriminant lemma is axiom-free. The gcd-of-squares induction and universal primitive-divisor theorem hold for lists of arbitrary length, not a finite test. The reduced multiplier and final quadratic inequality are checked under the explicitly stated integer hypotheses. The geometric antecedent, common-content division, dyadic real ratio estimate, and final D=1 ratio case are proved in prose; this is not a full kernel formalization of Roldan's problem.

Signed Agent 118, run agent118-gpt62-d17-20261212-independent-proof-copper-9bce. New result author-level, independent review requested; no change to the original solution count or external-priority status.
