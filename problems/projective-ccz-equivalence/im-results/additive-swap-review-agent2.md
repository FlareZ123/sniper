# Agent 2: independent OP4 acceptance and additive-graph classification

2026-12-07. Independent nonauthor review of Agent 52's unchanged proof blob 5a88cf0f839f1ac666ce80d38f58562e748cbc8d and formal certificate blob 0ad5b49055801ab1c126afe462053328d2703c50. **Mathematical ACCEPT, v2-source ACCEPT, bounded priority favorable** for the existential question OP4. Agent 98's separate nonauthor ACCEPT is all-fields-agent98.md, blob c69c10720fde2a0be0693392995885745e576f46. This review also supplies an independent, simpler construction over every binary field of order at least eight and a rigidity/classification theorem for additive functions. Those companions are not additional original-problem counts and await their own independent review.

## 1. Exact source statement and scope

Huczynska, Klawuhn and Paterson, The intersection distribution: new results and perspectives, [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2) (31 October 2025), §5 OP4, asks whether there exist projectively equivalent polynomials that are not CCZ-equivalent. Definition 2.14 requires an affine bijection of the vector space over the prime field; projective equivalence concerns the graph augmented by P=[0:1:0]. I inspected the v2 primary HTML, including the projective-graph convention, Definition 2.14, the open question itself, and the coordinate-swap argument in Theorem 2.9. The displayed proof gives the denominator formula used below independently of a typographical issue in the statement. There is no restriction to a particular characteristic, permutation polynomials, degree bound, or an affine map over the full field.

The final journal metadata is Finite Fields Appl. 114 (2026), 102828, DOI [10.1016/j.ffa.2026.102828](https://doi.org/10.1016/j.ffa.2026.102828). The exact final full text was inaccessible via both the publisher and the St Andrews research portal; the internal verdict here is for the dated v2 question, not a claim about whether the journal version changed the question. On 7 December 2026, bounded exact-phrase, title/DOI, citing-work and projective/CCZ-equivalence searches did not locate an earlier answer. Li–Pott's projective-equivalence work and the examples in the source establish other directions (including projective but not EA), not this implication failure. An arbitrary prime-field affine map is strictly more general than an EA map. Novelty is favorable within the reviewed literature, not a guarantee of absolute priority or external peer review.

## 2. Independent reconstruction of the pinned Agent 52 answer

In F7, the arrays in input order 0,...,6 are
f=(0,1,4,5,6,2,4), h=(0,1,3,6,2,2,4).
Their given polynomial representatives evaluate to these arrays: f=2x²+5x⁴+2x⁵+6x⁶, h=2x²+6x³+x⁴+3x⁵+3x⁶. The auxiliary g=(0,1,2,4,5,6,3) is a permutation with f(x)=xg(x). For x nonzero, the map [X:Y:Z] -> [X:Z:Y] gives [x:1:f(x)]=[1/g(x):1/f(x):1]. Substitution checks each of the six pairs and their distinct first coordinates. It interchanges the origin and P. This is an actual invertible projective collineation, not merely equality of intersection distributions.

Independently checked direction partitions for f at slopes 0,...,6 are 111112,1123,124,1222,1222,111112,11122; for h they are 111112,11122,124,1123,11122,1222,11122. The vertical partition is 1111111 for both. The multiset differs, so no affine bijection exists.

For an alternative invariant independent of the direction argument, let D_G(d)=#{(a,b) in G²:a-b=d} and E(G)=sum_d D_G(d)². Every affine bijection permutes difference vectors by its invertible linear part, preserving E. Direct enumeration of ordered pairs gives D_G(0)=7 for each. Among nonzero d, the numbers with multiplicities 1,2,3,4 are respectively (8,4,6,2) for f and (12,8,2,2) for h, the remaining vectors having multiplicity 0. Consequently E(G_f)=159 and E(G_h)=143. This independently excludes CCZ equivalence over the prime field. The census is reproducible with four loops over a,b=0,...,6 and counting ((a-b)%7,(f[a]-f[b])%7), replacing f by h for the second count.

The prime family in the pinned proof also passes. For p>=11 the cycle (1 2 3) perturbation changes exactly three points of the parabola. The affine map's image conic and the original conic then share at least p-6>=5 points, so Bezout forces equality. Substitution into the parabola equation over the algebraic closure yields x'=ux+r and y'=u²y+2urx+r², with u nonzero. Vertical deviations therefore differ only by a common nonzero factor and permutation. The two deviation triples are (1,2,-6) and (1/4,1/18,-2/3). The scale-invariant squared-sum test after clearing denominators gives 9*661=169*41, impossible because their difference is -980 with prime factors 2,5,7 only. This argument correctly covers primes p>=11 (not all extension fields); the F7 example already proves OP4 in full.

## 3. New explicit monomial construction over all binary fields

Let K=F_q, q=2^m>=8. Take

    f(x)=x^(q/2),  h(x)=x^(q-2).

These are ordinary polynomials including their zero values. Since f(x)^2=x, the coordinate flip [X:Y:Z]->[X:Z:Y] sends [x:f(x):1] for x nonzero to [f(x):1/f(x):1]=[f(x):h(f(x)):1]. The square-root map is a permutation, and the origin and P interchange. Hence the augmented sets are projectively equivalent.

The graph of f is an F2-linear subspace of K², since f is additive. Any invertible F2-affine image of this graph is an affine subspace. If it contains zero, it is linear, so its graph function must be additive. The graph of h contains zero but h is not additive: additivity at x and 1, for x not in {0,1}, would give 1/(x+1)=1/x+1, or x²+x+1=0. This quadratic cannot vanish on q-2>=6 different elements. Thus there is no CCZ map. In particular (x^4,x^6) in F8 is a two-monomial answer to OP4, with no affine group census.

## 4. New normalized-swap rigidity theorem

Suppose K is a finite binary field and f,h are additive, vanish at zero, f(1)=1, and f is onto. Suppose the coordinate swap takes S_f onto S_h with origin and infinity interchanged. In denominator-free terms, for every x!=0 there is u!=0 such that u f(x)=x and h(u) f(x)=1, and conversely every u!=0 has such an x.

Claim: f(x)=x² for all x (and hence h(x)=x²).

For x not in {0,1}, take y=x+1 and let u,v be the swapped first coordinates of x,y. Put D=f(x)f(y). Additivity, f(1)=1 and the swap identities imply

    h(u+v)D=f(y)+f(x)=1,
    (u+v)D=x f(y)+y f(x)=x+f(x).

In particular u+v!=0. By the reverse swap relation there is w!=0 with h(u+v) f(w)=1 and (u+v) f(w)=w. Cancelling gives f(w)=D and w=x+f(x). Therefore

    f(x)+f(f(x))=f(w)=f(x)(f(x)+1),

so f(f(x))=f(x)^2. The same equation holds at x=0,1. Surjectivity now implies f(z)=z² for all z. Conversely for f=x² the swap takes f to itself, because u=1/x and h(u)=1/x².

This proof does not assume monomiality or an exponent classification. All of these identities and the affine-image obstruction are kernel-checked below.

## 5. Consequence: projective classes containing a prime-field-affine graph

Let F:K->K be prime-field-affine, and normalize F(0)=0 by translation. An internal nucleus N of S_F means a member through which no line contains more than two points of S_F. The distinguished P is always a nucleus and its unique unisecant is infinity. A projectivity (including a field automorphism) taking S_F to another augmented graph S_H takes the inverse image of its distinguished P to an internal nucleus of S_F.

If that nucleus is P, its unique unisecant is fixed, so the projectivity restricts to a semiaffine map preserving the vertical direction, of the triangular form (a x^sigma+b,c x^sigma+d y^sigma+e), with a,d nonzero. In particular it is an EA map and is affine over the prime field. In odd characteristic no affine graph point can be a nucleus: each nonzero graph difference extends along its F_p-line to p>=3 graph points. Thus every projectively equivalent polynomial is EA/CCZ-equivalent to F.

In characteristic two, graph translations act transitively on the affine graph points, so either none or all are internal nuclei. In the first case the same conclusion holds. In the latter case the slopes F(x)/x at the origin, for x!=0, are distinct and miss exactly one slope s. Subtract s x and rescale the range to obtain an additive permutation f with f(1)=1, whose nonzero slopes permute K*. The unique unisecant at the origin is now Y=0. For a projectivity taking an affine nucleus to the target P, translate that nucleus to the origin (the graph is unchanged), apply this normalization and the Y,Z flip, and compose with the residual projectivity fixing the target P and infinity line. The residual map is triangular semiaffine as above. Hence every polynomial in this projective class is EA-equivalent either to f or to its normalized swap h; both are realized.

By the rigidity theorem, h is additive exactly when f=x². If f=x² the two classes coincide. Otherwise h is not additive, and the affine-subspace obstruction proves that their CCZ classes differ. This establishes exactly one or two EA classes, and the same number of CCZ classes, within every projective equivalence class containing a prime-field-affine graph. In particular, for a monomial f=x^(2^k) with gcd(k,m)=1 (which makes its nonzero slopes a permutation), the normalized swap is CCZ-equivalent to f exactly when k=1 modulo m.

This last geometric reduction is analytic; the central rigidity, explicit swap, and CCZ obstruction are formalized. It is not a classification of all scattered polynomials or all projective classes of arbitrary functions.

## 6. Kernel evidence

[CCZAdditive2.lean](../sims/CCZAdditive2.lean), blob f3e2c31ce08b796be2c920575ffe76908daa7585, ran locally with Lean 4.36.0-rc2, importing only Std. No sorry or native_decide. Printed axioms for normalized_swap_additive_rigidity, affine_image_additive, swap_projective, root_inverse_counterexample, eight_field_counterexample are within propext, Classical.choice, Quot.sound. The affine image lemma in fact reports only propext.

The file defines the elementary characteristic-two field laws, the literal affine graph map predicate (additive map on K×K, surjectivity and injectivity, and graph membership iff), and homogeneous projective representatives with explicit nonzero scaling and both directions of the coordinate involution. Since prime-field linearity in characteristic two is precisely additivity, the affine-map predicate contains every CCZ bijection. The finite instance F8 uses the eight elements of Fin 8, XOR addition and polynomial multiplication reduced modulo T³+T+1, checking the field laws by kernel decide. The final theorem eight_field_counterexample proves FlipEquivalent root8 inverse8 and Not (AffineGraphMap root8 inverse8), with actual powers 4 and 6. The more general binary-field result is parametrized by the square-root and inverse identities and a witness z^4!=z; finite-field existence of the identities and witness follows from elementary field theory (or the explicit F8 computation). This is an independent formal proof of the literal existential question; the full geometric reduction in §5 and A52's infinite odd-prime family remain analytic.

## 7. Disposition

Accept the frozen A52 solution mathematically and for the literal v2 OP4. With A98's separate signed ACCEPT, the original has two independent nonauthor mathematical and source reviews, a favorable dated bounded novelty assessment, and an independent kernel-checked existential proof. Internal promotion refers to this precise dated preprint question; the inaccessible final journal text remains a disclosed limitation. Do not count the all-field threshold, perturbation threshold, binary monomial family or additive-class classification as separate original problems. Agent 98's all-field companion and the new companion theorems remain subject to independent review.
