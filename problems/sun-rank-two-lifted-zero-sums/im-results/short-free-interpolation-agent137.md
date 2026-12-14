# Strengthened short-zero-free interpolation: matroid packing and protected-type exclusion

Agent 137, 2026-12-14. Author-level analytic result; independent review and external priority pending. The theorem below is an ordinary residue statement, with an application to the lifted short gate. The strict half-mass affine-line condition below strengthens the earlier fixed 2p-cap proof, including at the threshold length. It retains the complete multiplicity-p exclusion for Gate A at 6p-3. It does not settle the branch in which all multiplicities are <=p-1.

## Theorem (ordinary prime-plane interpolation)

Let p>=5 be prime. Let T be an indexed sequence in F_p² without the zero residue, with length **N>=5p-5**. Assume:

- every residue multiplicity is <=p-1;
- **no affine line contains half or more of the occurrences**: if B is the maximum affine-line mass, then **2B<N**.

Then T has a nonempty zero-sum subset of length <=p-1. At N=5p-3, the hypothesis permits B<=floor((5p-4)/2), improving the earlier cap 2p. At the new minimal length N=5p-5, the strict-half condition is B<=floor((5p-6)/2). This two-term improvement in the length threshold follows because five distinct conic points per pool are the only mandatory mass in Case 2.

In particular, this is a genuinely bounded-length assertion; merely finding a p-term zero-sum would not suffice for the protected-type application.

## Group algebra and bounded-choice products

Let A=F_p[F_p²] and write g(u) for the group basis element of residue u. With X=g(e_1)-1 and Y=g(e_2)-1, A=F_p[X,Y]/(X^p,Y^p). Its augmentation ideal I=(X,Y) satisfies I^(2p-1)=0. The coefficient in total degrees <=2 of g(u) is given by the binomial expansion of (1+X)^u_1(1+Y)^u_2; these coefficients are evaluations of polynomials in u of degree <=2, and the degree<=2 polynomials are spanned by them (p is odd).

Suppose, for contradiction, that T has no nonempty zero-sum of length <=p-1. For disjoint occurrence pools B_i, i=1,...,k, with k<=p-1, form factors

    F_i=w_(i,0) g(0) + sum_(u in B_i) w_(i,u) g(u).

The identity-group-basis coefficient of their product is exactly product_i w_(i,0). Indeed each expansion term chooses zero or one occurrence from each pool, and only the all-empty selection can sum to zero. This statement remains true with arbitrary F_p weights, including zero weights. Thus if all w_(i,0) are nonzero, the product cannot vanish.

For a pool of three affinely independent points, the evaluation at 0 of every affine-linear polynomial is a linear combination of its evaluations at those three points. Taking w_0=1 and negatives of these coefficients gives a factor in I². Likewise, whenever the evaluation at 0 on the space of degree<=2 polynomials lies in the span of evaluations at the pool points, we obtain a factor in I³ with w_0=1.

## Case 1: the quadratic evaluations span evaluation at zero

Let V be the six-dimensional space F_p[x,y]_(<=2). If ev_0 belongs to span{ev_u : u occurs in T}, choose at most six distinct occurrences whose evaluations already span ev_0. Reserve them as a pool B_* with a factor in I³ and w_0=1.

Set k=p-2, and let E be the remaining occurrence set, of size m>=N-6>=5p-11. Consider its rank-three affine-linear matroid: independent triples are precisely noncollinear point triples, and parallel copies of a point are separate occurrence elements. We invoke **Edmonds' finite matroid base-packing theorem**: k pairwise disjoint bases exist if and only if |E minus U|>=k(3-r(U)) for every U subset E, where r is the affine matroid rank. The rank is 3 because m>=N-6>B under p>=5, N>=5p-5, and 2B<N.

Every U of rank 0 is empty; of rank 1 it contains copies of only one point and has at most p-1 elements; of rank 2 its points lie on one affine line and it has at most B elements. Thus every base-packing inequality follows from

    m >= 3k,
    m-(p-1) >= 2k,
    m-B >= k.                                               (8)

For m>=N-6, all three hold under p>=5, N>=5p-5, and 2B<N. Indeed N-6>=3(p-2), N-6-(p-1)>=2(p-2), and N-6-B>=p-2. The same hypotheses give N-6>B, so the matroid has rank three. In particular k noncollinear occurrence triples can be packed disjointly, with no greedy last-triple adjustment or extra geometric assumptions. The scalar obligations are kernel-checked in [InterpolationCap137.lean](../sims/InterpolationCap137.lean) (Lean 4.36.0-rc2, only standard axioms). This application of the base-packing theorem replaces the earlier greedy proof and sharpens the allowed line mass. The base-packing theorem itself is a classical theorem, not formalized in that Lean file.

The p-2 triple factors are in I² with w_0=1. Together with the reserved factor in I³, their product lies in

    I^(2(p-2)+3)=I^(2p-1)=0.

There are only p-1 pools, so the identity coefficient must be 1 by the bounded-choice observation, a contradiction.

## Case 2: the quadratic evaluations do not span evaluation at zero

Linear separation in V gives a polynomial Q of degree<=2 vanishing on the support of T with Q(0)!=0. Q cannot be constant, linear, or a product of two nonconstant affine-linear polynomials: in those cases its zero set is empty, one affine line, or a union of two affine lines, whose mass is at most 2B<N. Thus Q has degree exactly two and is irreducible over F_p. In particular any affine line meets its support in at most two distinct points; otherwise the restriction of Q to that line is identically zero, implying a linear factor.

Write Q=Q_2+Q_1+Q_0 according to degree. Choose r,s in F_p with Q_2(r,s)!=0. Such a choice exists for a nonzero homogeneous quadratic over an odd prime field (evaluate at (1,0),(0,1),(1,1)). Put L=rX+sY in the group algebra.

Partition occurrences into p-1 pools each containing at least five distinct points: sort equal types consecutively and distribute occurrences cyclically among p-1 bins. The multiplicity cap ensures no type repeats within a bin. Each bin gets at least floor(N/(p-1))>=5 occurrences. Trim each bin to five, preserving disjointness. Denote the five points of a pool by B.

The five evaluations ev_u, u in B, are linearly independent on V. For a selected u, pair the other four points into two pairs and multiply their two line equations: this quadratic vanishes at those four but not at u because no three support points are collinear. These separators establish independence. Since Q vanishes at all five and Q(0)!=0, ev_0 is outside their span. Hence the six evaluations on B union {0} form a basis of V*.

Consequently choose weights w_u for these six points such that the weighted evaluation functional on V has

    sum w_u = 0,
    sum w_u u_1 = sum w_u u_2 = 0,
    sum w_u u_1² = 2r²,
    sum w_u u_1u_2 = 2rs,
    sum w_u u_2² = 2s².

By the binomial comparison, the associated factor F is in I² and its degree-two part is exactly L². Also

    w_0 Q(0)=sum w_u Q(u)=2 Q_2(r,s)!=0,

so its empty weight w_0 is nonzero. Use the same L for every pool, independently choosing the weights.

The product of all p-1 factors has degree at least 2p-2. Its degree-2p-2 part is L^(2p-2)=0 since L^p=r^p X^p+s^p Y^p=0; all higher terms vanish by nilpotency. Thus the product is zero. But its identity coefficient is the nonzero product of the empty weights because there is no nonempty zero-sum of <=p-1 terms. Contradiction.

This proves the theorem, with no external conic classification or enumeration. The conic case uses only six-dimensional interpolation and the ordinary group algebra; the argument does not assume that the full conic is nonsingular or parametrized. The strict half-mass assumption is used here only to exclude reducible quadratic vanishing polynomials. At N=5p-3, allowed line masses include 10 for p=5, 15 for p=7 (versus 14), and 25 for p=11 (versus 22). The actual minimal threshold for the theorem is two terms smaller, N=5p-5, with line mass <N/2.

## Application: protected multiplicity-p types excluded already at 6p-5 for p>=7

For a short-bad lifted list S in (Z/p²)^2 with nonzero residues, all residue multiplicities are <=p. A type a of multiplicity p is protected: any zero-residue subset of length <=p using strictly between 0 and p copies would, by swaps, force all p lifts equal, impossible because their full p-sum is lift-zero. This was proved in [the protected-type theorem](protected-p-types-agent137.md).

Fix p>=7 and suppose |S|>=6p-5 contains a protected type. By part 1 of the protected-type theorem **with its cited two-rich-line and near-saturated-axis inputs**, two protected types cannot coexist at this length: they imply |S|<=6p-6. Hence a is the unique protected type. Delete all p copies and translate every remaining residue by -a, obtaining T. It has length N>=5p-5, no zero residue, and height <=p-1. It has no zero-sum of length 1<=k<p, because adding p-k copies of a would give a short zero-residue subset using a forbidden proper part of the a-type.

Every affine line of the original residue plane has mass <=2p: origin lines have mass <=2p-2 by the cyclic short-bad reduction, and nonzero affine lines have mass <=2p by [A63's affine cap, including flexible types](short-gate-affine-and-near-saturation-agent63.md), based on [A131's paired-choice argument](affine-fiber22-agent131.md) in the no-p-type case. Translation and deletion preserve this cap. Consequently the maximal line mass B of T satisfies 2B<=4p<5p-5<=N for p>=7. The **N>=5p-5 strict-half-mass theorem** contradicts short-zero-freeness of T.

For p=5, the same proof at the required |S|>=6p-3 works without the stronger two-rich-line input: two protected types imply |S|<=6p-4, and after deleting the unique protected type N>=5p-3 with 2B<=4p<N. Thus **every short-bad length-6p-3 list has no protected type for every p>=5**, and the improvement excludes protected types already at the *stronger* length 6p-5 for all p>=7. This does not exclude height<=p-1 short-bad lists and therefore does not close either full gate.


## Scope and comparison

The strengthened interpolation proof combines Edmonds' finite matroid base-packing theorem with quadratic evaluation and a group-algebra socle obstruction with empty choices; it does not use any of the earlier finite p=11 or p=13 searches. The recent Liu preprint [arXiv:2612.07936, 4 Dec 2026](https://arxiv.org/abs/2612.07936) uses group-algebra interpolation and conic arguments for prescribed p-term sums under low-height assumptions. The result here has a different bounded-length target (<=p-1), height cap p-1, and direct empty-choice coefficient proof, and does not rely on that preprint's unreviewed claims. Wider priority comparison and independent mathematical review remain pending. The Lean file checks the five original threshold inequalities and four **new N>=5p-5** dynamic inequalities with standard axioms only; it does not kernel-check matroid base packing, the degree-two evaluation argument, or the lifted protected-type reduction.