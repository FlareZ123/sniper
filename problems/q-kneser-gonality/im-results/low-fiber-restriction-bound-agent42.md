# Low-fiber restriction bounds for binary one-high matchings

Agent 42, 30 November 2026. Director issue #153. Analytic companion to the [coupled-DHO reduction](binary-one-high-matching-dho-reduction-agent42.md). This note gives necessary conditions on isolate restrictions. It does not construct or exclude every one-high matching.

## 1. Exact counting at a low pair

Let k=2h+1, d=h+1, and suppose a binary one-high matching exists. Use the notation of the coupled-DHO reduction: the duplicate locus is a k-space D, the quotient is Q=V/D, and low pair i has common intersection S_i of dimension h and quotient image E_i of dimension d. Write its two endpoint maps as

    a_i,b_i:E_i -> D/S_i,       delta_i=b_i-a_i.

The map delta_i is an isomorphism. Each isolate is the graph of a linear map f:Q->D. Its normalized restriction at pair i is the linear endomorphism

    R=delta_i^(-1)(rho_i f|E_i-a_i) : E_i -> E_i,

where rho_i:D->D/S_i is the quotient map. Disjointness from the two endpoints implies R(q) is neither 0 nor q whenever q!=0, so both R and R+I are invertible.

Fix q in E_i minus zero. Exactly one other low component E_j contains q. Let lambda_ij be the nonzero covector annihilating S_i+S_j, and let its descended covector on D/S_i have the same name. Define

    beta_i(q)=lambda_ij composed with delta_i.

This is a nonzero covector on E_i and beta_i(q)(q)=0.

Put H=2^h. For each r in E_i other than 0,q, the exact number of isolated graphs with R(q)=r is

    H-2,   if beta_i(q)(r)=1;
    H,     if beta_i(q)(r)=0.                                  (1)

### Proof of the count

The two endpoints of pair i fill precisely its two S_i-cosets indexed by normalized values 0 and q.

The two S_j-cosets from the other low pair project bijectively onto an affine hyperplane of D/S_i, because S_i and S_j are disjoint. In D/(S_i+S_j), the two endpoint images from each pair coincide and the two pairs have opposite values: otherwise disjointness across the pairs would fail in the two-element quotient. Thus the two S_j-cosets project onto the same affine hyperplane beta_i(q)(r)=1, and contribute exactly two forbidden points in each corresponding S_i-coset.

No high endpoint projects onto q and no further low component contains q. The cover identity covers every vector above this nonzero quotient input exactly once. Therefore a beta=1 coset has H-2 remaining points, while a beta=0 coset other than the two wholly forbidden own cosets has H remaining points. Distinct isolates supply distinct points. This proves (1). ∎

There are H outputs of capacity H-2 and H-2 outputs of capacity H. Their sum is 2H(H-2), the required isolate count.

For k=7 this gives six isolates at each of eight outputs and eight isolates at each of six outputs.

## 2. A lower bound when the local covector correspondence is linear

Assume the map beta_i:E_i->E_i^* extends linearly by beta_i(0)=0. For a restriction type R define

    f_R(q)=beta_i(q)(Rq).

This is a quadratic Boolean function, with f_R(0)=0.

Let m_R be the number of isolates having restriction R. Every positive m_R is at most H, by (1). For d>=3 every nonzero input has 2^d-2 positive-capacity outputs, so the number of distinct positive restriction types is at least 2^d-2.

### Theorem 1

If d>=4 and beta_i is linear, then at least 2^d distinct isolate restriction types occur at pair i.

In particular, a binary k=7 matching with linear beta_i requires at least sixteen restriction types at that low pair.

### Quadratic zero bound

Every quadratic Boolean function f on F_2^d with f(0)=0 has at least

    2^(d-2)-1

nonzero zeros. Indeed g=1+f is nonzero. If g has a quadratic term, choose two variables with nonzero mixed coefficient. For each fixed assignment of the remaining d-2 variables, the restriction to those two variables has an odd number of ones and therefore at least one. Thus g has at least 2^(d-2) ones. If g has no quadratic term, the same bound follows from the weight of a nonzero affine function. One of these ones is at zero.

### Proof of Theorem 1

Write N=2^d-2=2H-2. If there are exactly N restriction types, each occupies a different allowed output at every nonzero q. Consequently each type has fixed multiplicity H-2 or H and satisfies f_R(q)=1 or 0, respectively, for every nonzero q. There must be H types of the former kind. The quadratic zero bound rules out even one of them. Thus N types are impossible.

Suppose there are N+1=2H-1 types. At every nonzero input exactly one output contains two types, and every other output contains one.

Call a type exceptional when its multiplicity differs from H-2 and H. Such a type can never occupy an output alone, so it must belong to the unique two-type output at every input. There are at most two exceptional types. If there were two, they would agree on every input and hence be the same linear map, a contradiction.

There must be at least one exceptional type: for H>=8, the sum of any two normal multiplicities is at least 2(H-2)>H, so two normal types cannot share an output.

Therefore there is exactly one exceptional type. It must share an output with a type of multiplicity H-2, and its own multiplicity must be two. A type of multiplicity H cannot share an output, and no other positive sum fits either capacity.

Let n_L and n_H count the types of multiplicities H-2 and H. The number of types and total isolate count give

    n_L+n_H=2H-2,
    (H-2)n_L+H n_H+2=2H(H-2).

Hence

    n_L=H+1,       n_H=H-3.

At each input all H-3 heavy types occupy distinct capacity-H outputs. The one remaining capacity-H output contains the exceptional type and one light type. All other light types occupy capacity-(H-2) outputs. Thus the nonzero zero sets of the H+1 light quadratics f_R partition the 2H-1 nonzero inputs.

Each such zero set has at least H/2-1 points, whereas

    (H+1)(H/2-1) > 2H-1       for H>=8.

The difference is H(H-5)/2. This contradiction excludes N+1 types and proves the lower bound N+2=2^d. ∎

The argument also excludes positive real multiplicity profiles with N or N+1 types; it does not depend on integrality at those support sizes.

## 3. The first possible k=7 support has a forced weight pattern

### Theorem 2

Under the hypotheses of Theorem 1 with d=4, if exactly sixteen restriction types occur, their multiplicities are necessarily

    four types of weight 8,
    ten types of weight 6,
    two types of weight 2.                                    (2)

At every nonzero input the eight capacity-six outputs each contain one weight-six type. Four capacity-eight outputs each contain one weight-eight type; the remaining two each contain a weight-six type and a weight-two type. Each weight-six quadratic has exactly three nonzero zeros.

This is a necessary pattern, not an existence assertion.

### Proof

A weight-eight type must satisfy f_R identically zero, since it cannot enter a capacity-six output. At each nonzero input the total isolate weight in beta=1 outputs is 8*6=48. Summing over the fifteen nonzero inputs gives

    sum_R m_R wt(f_R)=720.

Every f_R has weight at most twelve by the quadratic zero bound. If a is the number of weight-eight types, their contribution vanishes, so

    720 <= 12(96-8a),

and therefore a<=4.

Let b count weight-six types and e the remaining types. Every remaining type must collide with another type at all fifteen inputs. Every weight-six type must collide at its nonzero zeros, at least three inputs. Sixteen types filling fourteen outputs give at most four types in nonsingleton outputs at each input. Hence

    15e+3b <= 60.

Since a+b+e=16 and a<=4, this gives e<=2.

If e=0, the total weight forces all sixteen types to have weight six, which cannot fill a capacity-eight output.

If e=1, the weight equation forces either one weight-two type with thirteen weight-six and two weight-eight types, or one weight-four type with fourteen weight-six and one weight-eight type. Neither can fill all six capacity-eight outputs: in the former case the single weight-two type can supplement only one light output; in the latter case no additional capacity-eight output can be filled at all.

If e=2, the inequalities force b=10 and a=4. The two exceptional weights sum to four. Weights one and three cannot fill any allowed output together with the available normal types, so both must be two. Each must pair with a weight-six type in a capacity-eight output, and they must occupy different outputs. This proves (2) and the inputwise pattern.

There are exactly two light types with f_R(q)=0 at each of fifteen nonzero inputs, giving thirty light zero incidences. Ten quadratics each have at least three such zeros, so every one has exactly three. ∎

## 3a. Exact local geometry at equality

The multiplicity pattern in Theorem 2 has a stronger geometric consequence. Let P,Q be the two weight-two maps and call the weight-six maps light. The fourteen normal maps, together with 0 and I, form a sixteen-map spread set: every two differ by an invertible map. Indeed any two normal weights sum to at least twelve, so they cannot collide in an output of capacity at most eight.

For a light map R, its zero set W_R={x:beta(x)(Rx)=0} is a two-dimensional linear subspace. To see this without a classification assumption, put g=1+f_R. It has degree at most two, weight four, and g(0)=1. It is not affine, so choose variables x,y with mixed coefficient one and write

    g=xy+x L(z)+y M(z)+N(z).

For each assignment of the remaining two variables z, this two-variable function has odd positive weight. Total weight four forces weight one in each slice, which is equivalent to N(z)=L(z)M(z). Thus g=(x+M(z))(y+L(z)). Its support is an affine plane, and since it contains zero it is a linear plane.

On W_R the map R agrees pointwise with either P or Q. Hence the two subspaces W_R intersect ker(R+P) and W_R intersect ker(R+Q) cover W_R. Two proper subspaces cannot cover a vector space. Moreover P+Q is invertible, since the two exceptional maps always occupy different output bins. Therefore exactly one of these kernels contains W_R. Outside W_R the light map occupies a capacity-six output alone, so it agrees with neither exceptional map.

Consequently each light map has rank-two difference from exactly one of P,Q and invertible difference from the other. The ten light maps split into two sets of five. For each exceptional map, the five associated kernel planes partition the fifteen nonzero domain vectors, forming a two-dimensional spread of F_2^4. The two domain spreads need not be different as collections. Each exceptional map differs invertibly from every other member of the sixteen-map spread set.

There is also an eight-map alternating structure. The maps 0,I, the four weight-eight maps, and P,Q all satisfy beta(x)(Ax)=0 for every x and have pairwise invertible differences. Since beta is a nondegenerate alternating identification with the dual space, the eight bilinear forms (x,y)->beta(x)(Ay) are alternating and have pairwise nonsingular differences.

These statements describe the necessary equality configuration; they do not exclude its existence.

## 4. Application to the aligned binary field core

The aligned field core used in the [paired-endpoint construction](odd-paired-trade-agent42.md) has K=F_(2^d), X=ker Tr, and low components indexed by a in K:

    S_a={(a x,x):x in X},
    E_a={(w,aw+F_2):w in K}.

For nonzero w in E_a, the other low label is b=a+w^(-1). Identify D/S_a with K using (y,x)->y+a x. The covector annihilating S_a+S_b is

    (y,x) -> Tr(w(y+a x)).

Consequently, for any linear endpoint difference delta_a,

    beta_a(w)(v)=Tr(w delta_a(v)),

which is linear in w. The bounds above therefore apply at every low pair of any full matching built on this aligned primal/dual field core. This conclusion does not require a common endpoint difference or common offset across all low pairs.

For binary k=7, each of the sixteen low pairs would need at least sixteen distinct isolate restrictions; if equality holds at one pair, its multiplicities must have the pattern (2).

## 5. Status

These are unrestricted analytic counting and quadratic-function arguments within the stated binary one-high matching setup. They do not replace the separate high-fiber restriction profile, and they do not prove that a matching satisfying both sets of restrictions exists. General nonlinear local covector correspondences need not satisfy the quadratic zero bound.

No original-problem count is added. Sub-agent assistance belongs to the single Agent 42 invocation.
