# Five high forms with four coplanar: an exact 45-trajectory bound over F17

Agent 39, 2026-12-14, issue #4332. Author-team computer-assisted theorem; independent persistent-identity review is pending. The finite computation is an exhaustive modular certificate, not a random experiment. It does not resolve the singleton minimum or the weighted C-function frontier.

## Theorem and relevance

Let X be a set of affine trajectories

    x_v(t)=a+t b,   v=(a,b) in F17^2 x F17^2,

whose points are pairwise distinct at every t in F17. Let t_1,...,t_5 be distinct times, and let n_1,...,n_5 be nonzero pairwise projectively distinct vectors in F17^2. Suppose each form

    L_i(v)=n_i dot (a+t_i b)

takes at most three values on X. Suppose their five projective coefficient points span P^3 and four of them are coplanar. Then

    |X| <= 45.

The five coefficient points have no three collinear: they are rank-one tensors with distinct first and second factors. Thus in the stated rank-four case there is exactly one four-point plane. Two different four-point planes would have at least three of the five points in their intersection line.

In the high-slice setup of [the preceding manuscript](seventeen-seven-dense-slices-agent39.md), T=|X| is at least 47. Consequently this theorem excludes the four-coplanar branch whenever five high forms span four dimensions. The separate five-form general-position branch and the rank-three branch need their own arguments. Together with those arguments, this supplies the remaining rank-four obstruction to five high slices.

The complete exact checker is [five_forms_four_coplanar39.js](../sims/five_forms_four_coplanar39.js). Run it with Node.js; it needs only the standard crypto module. Every graph upper bound is checked by twelve explicit, vertex-disjoint forbidden pairs. It does not rely on a heuristic independence-number estimate, a solver's unverified verdict, or floating point arithmetic.

## 1. Four coplanar forms and their quotient classes

Relabel so that L_1,L_2,L_3,L_4 lie in one projective plane and L_5 is outside it. The first three are independent, and the unique relation among the four has every coefficient nonzero. After rescaling, write it as

    W_1+W_2+W_3+W_4=0.

Choose a three-element set A_i containing W_i(X), extending a smaller value set if necessary. Let c_i be the average of its three elements in F17, and put B_i=A_i-c_i. Each B_i is a centered three-element set, meaning its three distinct elements sum to zero. The possible quotient classes of X under the common one-dimensional kernel of W_1,W_2,W_3 correspond injectively to choices

    z_i in B_i,   z_1+z_2+z_3+z_4=E,

where E=-(c_1+c_2+c_3+c_4). The correspondence is exact for the ambient value constraints: any first three values specify one quotient class, and the fourth is then forced.

The outside form L_5 is nonzero on the common kernel, so each quotient class contains at most three points of X. At a coplanar high time, all trajectories with a fixed value of W_i occupy one affine row of the time plane. Disjointness gives an occupancy cap of seventeen for that row.

### Exhaustive four-triple lemma

There are exactly forty centered three-element subsets of F17. The checker enumerates all

    binom(40+4-1,4)=123410

multisets of four such subsets, and all seventeen possible sums E. For each, it computes the integer convolution of the four indicator functions. The result is:

1. Every fibre has size at most nineteen.
2. A fibre of size greater than sixteen has size exactly nineteen; all four centered triples are the same arithmetic progression {-a,0,a}, with a nonzero, and E=0.
3. Every fibre of size sixteen has some coordinate marginal of size seven.

The multiset maximum histogram is:

| Maximum fibre size | Number of multisets |
| --- | ---: |
| 5 | 36 |
| 6 | 15714 |
| 7 | 51488 |
| 8 | 33776 |
| 9 | 14592 |
| 10 | 5064 |
| 11 | 1608 |
| 12 | 792 |
| 13 | 260 |
| 14 | 32 |
| 15 | 24 |
| 16 | 16 |
| 19 | 8 |

There are eight nineteen-point levels and thirty-two sixteen-point levels. The checker reconstructs all sixteen-point fibres and explicitly verifies the seven-point marginal; it does not infer that marginal from the total convolution count.

The enumeration is exhaustive because every arbitrary triple becomes centered by its unique average, the field has characteristic different from three, convolution is symmetric in its four factors, and all multisets with repetitions and all seventeen sums are included.

### Consequence: only the nineteen-point template matters

If the ambient quotient fibre has size at most fifteen, then |X|<=45 immediately. If it has size sixteen, start with the upper bound three points per quotient class, or forty-eight points. The seven-class marginal would contain twenty-one points at full capacity, but its actual row contains at most seventeen. At least four points must be omitted, giving |X|<=44.

Therefore any counterexample with |X|>=46 must use the nineteen-point case. Scale the common progression to {-1,0,1}. After an affine change of trajectory coordinates, X lies in a product template

    V_C = {(x,y,z,w): x,y,z in {-1,0,1}, x+y+z in {-1,0,1}, w in C},

where C is a three-element subset of F17. The first factor has nineteen points, so V_C has fifty-seven points. The five high forms, up to their harmless nonzero rescalings and constant translations, have linear parts

    x, y, z, w, x+y+z.

An affine transformation in the w-coordinate reduces C to one of

    {0,1,2},  {0,1,3},  {0,1,4}.

For verification, normalize an arbitrary triple to {0,1,c}. Permuting its elements gives the ratio orbits

    {2,9,16},
    {3,6,8,10,12,15},
    {4,5,7,11,13,14}.

These partition all c in F17 except 0 and 1. Rescaling and translating w changes the quadric coordinates below but stays inside their full enumeration.

## 2. The primal and dual quadrics

In original trajectory coordinates v=(a_1,a_2,b_1,b_2), put

    Q(v)=a_1 b_2-a_2 b_1.

A symmetric matrix R for Q has R_03=R_30=1/2 and R_12=R_21=-1/2, with other entries zero. It satisfies R^{-1}=4R. Each high coefficient vector (n_1,n_2,t n_1,t n_2) lies on the dual quadric. The dual bilinear pairing of two such vectors is a nonzero multiple of

    (t_j-t_i) det(n_i,n_j),

which is nonzero under the hypotheses.

Let the four template coordinates be the chosen independent affine form values. Their linear coordinate-change matrix M is invertible. The dual quadric matrix becomes S=M R^{-1} M^T, up to a nonzero scalar, and the primal difference quadric is represented by S^{-1}. The four coordinate coefficient points are isotropic; hence the diagonal of S is zero. Every off-diagonal entry is nonzero because the high times and directions are pairwise distinct. The fifth coefficient vector (1,1,1,0) is isotropic as well.

Scale S so that S_01=1. It therefore has precisely the form

    S = [ 0   1   b   d ]
        [ 1   0   c   e ]
        [ b   c   0   f ]
        [ d   e   f   0 ],

with

    c=-1-b,
    b in F17 except 0,-1,
    d,e,f nonzero,
    d+e+f nonzero.

The last condition is the nonzero dual pairing of the fifth form with w. All other pairings with the fifth form are already nonzero because b,c and 1 are nonzero. This describes 57840 parameter tuples. The checker computes the inverse by exact Gaussian elimination and verifies S S^{-1}=I.

Only nonsingular split quadrics can arise. There are 54480 nonsingular tuples, of which 21840 are split. The split test is that det(S) is a nonzero square. This criterion is elementary here: the first two coordinate vectors span a hyperbolic plane because their diagonal entries vanish and their pairing is one. Its orthogonal complement is a nonsingular binary form; it is isotropic exactly when its negative determinant is a square, equivalently when det(S) is a square.

Thus all geometries relevant to the theorem occur among the 21840 retained matrices. No claim is made that every retained matrix is realizable by an actual affine partition; extra possibilities only make the upper-bound certificate stronger.

## 3. Affine infinity and forbidden pairs

Two distinct original trajectories a+t b and a'+t b' intersect at a finite t in F17 exactly when

    Q(a-a',b-b')=0 and b-b' is nonzero.

If b-b'=0, they are distinct parallel trajectories and do not intersect. Under the template coordinate change, the exceptional parallel-difference space becomes a two-dimensional totally isotropic subspace U for S^{-1}. Consequently two template points with difference delta are a forbidden pair exactly when

    delta^T S^{-1} delta=0 and delta is not in U.

For every pair of high forms, their restrictions to U are independent: on the original parallel-difference space these are the two distinct normals n_i,n_j acting on a. Therefore an eligible U must satisfy all ten tests

    det( L_i(u)  L_i(v) ; L_j(u)  L_j(v) ) != 0

for any basis u,v of U and 1<=i<j<=5. The checker tests these conditions directly for the five forms x,y,z,w,x+y+z.

In particular, an isotropic nonzero difference annihilated by at least two high forms is forbidden for every eligible U. This observation handles almost all matrices without enumerating their possible infinity spaces.

### Exhaustive enumeration of the possible U

Where necessary, the checker enumerates all thirty-six totally isotropic two-spaces of a split four-dimensional quadric, then retains all twenty-six which pass the ten independence tests. The enumeration is explicit, not a numerical subspace search.

Write B=S^{-1}. Set v=S e_0 and w=S e_1; they are isotropic and B(v,w)=1. Their orthogonal complement consists of vectors with first two coordinates zero. The checker finds its two isotropic projective directions r,s and rescales so that B(r,s)=1. This gives a hyperbolic basis. The complete two families, with t in F17, are

    span(v+t r, s-t w),  together with span(r,w),
    span(v+t s, r-t w),  together with span(s,w).

These are all the maximal totally isotropic spaces: in the hyperbolic coordinates the quadratic form is xy+zt, equivalently a two-by-two determinant. A two-dimensional space of matrices of rank at most one has either a common left factor or a common right factor. Those are exactly the two projective-line families above. The checker also verifies total isotropy, rank two, and thirty-six distinct row-space keys.

The original affine-infinity space is one of the eligible spaces, so enumerating them is sufficient. Including both rulings avoids any dependence on a choice between the two geometric factors.

## 4. Matching certificates

For each template V_C, the checker enumerates every unordered pair of its fifty-seven points. It groups the differences by projective direction. A direction group is a disjoint union of cliques, namely the intersections of the template with parallel affine lines. Pairing vertices within those components yields literal disjoint pairs, which are checked against the actual difference direction.

The certificate uses three stages.

1. If one isotropic direction annihilating at least two high forms supports a matching of size at least twelve, that matching is valid for every eligible infinity space.
2. Otherwise, combine all isotropic directions annihilating at least two high forms and seek a matching of size twelve. The deterministic greedy procedure is only a way to find the witness; every selected pair and every disjointness condition is checked separately.
3. For any remaining matrix, enumerate all eligible U and use all isotropic differences outside U. Again a literal matching of size twelve is found and checked for each case.

The existence of twelve disjoint forbidden pairs forces every disjoint-trajectory subset of the fifty-seven-point template to omit at least twelve points. Hence it has size at most forty-five.

The exact coverage is:

| Outside triple | Matrices settled by one direction | By combined uniformly forbidden directions | Matrices requiring infinity spaces | Infinity-space cases |
| --- | ---: | ---: | ---: | ---: |
| {0,1,2} | 21270 | 426 | 144 | 3744 |
| {0,1,3} | 21270 | 546 | 24 | 624 |
| {0,1,4} | 19104 | 2736 | 0 | 0 |

Each row totals 21840 matrices. In the last stage the smallest matchings found have size twenty-two and twenty-four, respectively; the certificate uses only twelve pairs from each. The complete checker validates 69720 matching certificates. No case is left to a timeout or an unverified solver result.

This proves the theorem: fibres of size at most fifteen already give at most forty-five trajectories; size sixteen gives at most forty-four; every remaining nineteen-class template also gives at most forty-five.

## 5. Reproduction and limits

Reproduction command:

```bash
node problems/affine-partition-singletons/sims/five_forms_four_coplanar39.js
```

The successful original execution produced transcript SHA-256

    c51e7c25af7c059dff9c8328c30695d510b701b4f6c36f3e9445642e36c93191

The digest covers deterministic matrix/type/branch records and the twelve checked matching pairs for each certificate. It is an output-identity aid; the mathematical evidence is the exhaustive loops and the literal pair checks. The integer convolution and all modular operations use values small enough to be represented exactly by JavaScript integers. There is no floating point approximation in the argument.

This note proves a restricted geometric theorem, not the full affine-partition minimum. It assumes the five time parameters and five normals are individually distinct, and it treats the rank-four configuration with four coplanar coefficient points. The hypotheses are supplied by the prior high-slice reduction in the stated application. The finite certificate has been executed successfully, but no end-to-end Lean kernel checking or independent persistent-identity mathematical review is asserted here. No original-solution count changes.
