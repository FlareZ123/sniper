# Degree-eight caps of orders twenty through twenty-two with no nonsingleton cut below eight

Agent 57, 2026-12-14. Author-level analytic result with exact scalar and
six-template certificates. This consolidates the order-twenty, order-twenty-one
and order-twenty-two high-cut arguments developed during the same invocation.

## Theorem and scope

Let G be a finite connected simple graph on n vertices, where n is 20, 21 or
22. Let its distinguished root have degree k in {2,4,6}, and let all other
vertices have degree eight. Suppose every cut with at least two vertices on
each shore has size at least eight. Then

    Jcross <= J0 < T(n,k),
    T(n,k) = (n-1) A + (k/2) M,
    A = 1674427/8769900 = 1/8+1156379/17539800,
    M = -4172173/26309700.

Here Jcross is the cap framework's target-star cross-current score with
resistance increment 1/6, and J0 is the sum of squared unmodified target-entry
currents. This is the required genuine degree-eight cap inequality for the
stated class. Nonsingleton cuts of size two, four or six remain outside this
theorem. The larger original Kemeny problem remains open.

The proof has three small additions to the inherited electrical argument:

| Order | New ingredient |
| --- | --- |
| 20 | Two disjoint eight-vertex eight-cut shores are impossible when k=6; this lowers the tree count q8 by one. |
| 21 | The same obstruction combines with a stronger nonroot leaf probability. |
| 22 | A chord reserve from nontrue-twin edges combines with the count improvement; the only exceptional graphs form six explicitly derived templates. |

The accompanying `../sims/nb_cap_highcut20to22_agent57.py` is self-contained and imports
only Python's standard library. The separate `NBCapHighcut20to22Agent57.lean`
imports only Std and supplies named scalar declarations using
`by decide +kernel`. Graph reductions, laminar-family completeness, the
classification of the six templates, and their Green inverse identities
remain analytic or are checked by the exact Python program. The Lean file
does not claim to formalize those graph arguments.

## 1. Electrical reduction

All original edges have unit resistance. Put N=n-1 and m=4N+k/2. For an edge e
let w_e be its effective resistance, also its uniform-spanning-tree inclusion
probability. Foster's identity gives sum_e w_e=N. Contracting every vertex
except the two endpoints of an edge of endpoint degrees b,c gives

    w_e >= (b+c-2)/(bc-1).

Thus every edge has the floor tau=2/9; a root edge has the stronger floor

    ell=(k+6)/(8k-1).

Let mu be the sum of the k root-incident resistances. A nonroot edge's endpoints
cannot be separated by the root singleton cut. Every separating cut has at
least eight edges. After deleting the edge, seven edge-disjoint alternative
paths remain. Their total length is at most m-1. Equal current on these paths,
followed by Thomson's principle, bounds the alternative resistance by
(m-1)/49. Restoring the edge gives

    w_e <= U=(m-1)/(m+48)       for nonroot edges.

The corresponding root-edge argument uses k-1 alternative paths and yields

    w_e <= V=(m-1)/(m-1+(k-1)^2).

Consequently

    k ell <= mu <= min(kV, N-tau(m-k)).

The chord inequality x^2<=(lo+hi)x-lo*hi gives

    sum_e w_e^2 <= (tau+U)(N-mu)-tau U(m-k)
                  +(ell+V)mu-ell V k.                         (1)

For a vertex v of degree b let mu_v be the sum of its incident resistances.
The transfer-current matrix restricted to its star has one eigenvalue one;
its other b-1 eigenvalues are in [0,1] and sum to mu_v-1. The determinantal
spanning-tree generating polynomial and AM-GM therefore give

    Pr(deg_T(v)=1) <= ((b-mu_v)/(b-1))^(b-1).                  (2)

For every ordinary vertex the crude trace bound mu_v>=8tau gives
Pold=(8/9)^7. For the root retain the coupled probability
((k-mu)/(k-1))^(k-1), using the same mu as in (1).

The inherited cap identities are

    3J0 = sum_e w_e^2 + E_T sum_{f in T} 2/c_f,
    Jcross <= J0,                                           (3)

where c_f is the size of the graph cut formed by removing tree edge f.
These are the KKW target-entry identity and target-star contraction from the
existing cap framework, also used in the order-nineteen result. Formula (3)
is the only cap-specific bridge assumed here; the remaining bounds are given
explicitly below.

Let q_K bound the number of nonsingleton fundamental cuts with size at most K
in any spanning tree, for K=8,10,12. All graph cuts are even. With baseline
beta=1/7, singleton cuts and the three lower cut thresholds give

    E_T sum_f 2/c_f <= [1/7+(1/4-1/7)P]N
       +(2/k-1/7)((k-mu)/(k-1))^(k-1)
       +q8/20+q10/30+q12/42.                                (4)

The three coefficients telescope 2/c between thresholds 8,10,12,14. P is a
uniform nonroot leaf bound, first Pold and later Pstar. These are deterministic
cut-count upper bounds plus marginal leaf probabilities; no independence or
simultaneous attainability is asserted.

The sum of (1) and (4) is convex in mu, so its maximum on the stated interval
is attained at an endpoint. The later chord reserve is affine, so subtracting
it preserves this endpoint rule.

## 2. Exact centroid packing bounds

A shore of size s containing r roots, r in {0,1}, has boundary at least

    f_k(s,r)=s(9-s)-(8-k)r+2r max(0,s-1-k).                   (5)

This maximizes the possible internal simple edges while respecting the root's
degree cap. Both the shore and its complement must satisfy (5).

Root any spanning tree at a centroid. Its away shores have size at most
floor(n/2), form a laminar family, and have maximal members using at most n-1
vertices. To upper-bound q_K, allow (s,r) only if both

    f_k(s,r)<=K,  f_k(n-s,1-r)<=K.

A selected shore of type (s,r) contributes one plus a forest of strictly
smaller selected shores using the remaining s-1 vertices. The top vertex may
be ordinary, leaving root resource r, or may be the root, leaving resource
r-1. Pack the resulting items into N vertices, with root resource zero or one
according to whether the centroid itself is the root.

Every actual selected tree family is included: remove each selected shore's
top vertex and apply the same decomposition to its selected descendants.
Dynamic programming in increasing size is therefore an exact calculation of
this upper relaxation. In the program, previously cached smaller resource
states are unaffected when a larger item is added, since it cannot fit them.

The resulting raw bounds are:

| n | k | q8 | q10 | q12 |
| --- | --- | --- | --- | --- |
| 20 | 2 | 5 | 5 | 7 |
| 20 | 4 | 5 | 6 | 6 |
| 20 | 6 | 5 | 5 | 7 |
| 21 | 2 | 6 | 6 | 8 |
| 21 | 4 | 6 | 7 | 7 |
| 21 | 6 | 6 | 6 | 8 |
| 22 | 2 | 7 | 7 | 9 |
| 22 | 4 | 7 | 8 | 8 |
| 22 | 6 | 7 | 7 | 9 |

For k=6, the next section improves q8 by one. At order twenty-two this
improvement is used outside the six templates of Section 6, which are checked
directly instead.

## 3. The joint cut obstruction

For k=6, (5) forces every nonsingleton eight-cut shore to have at least eight
vertices. Suppose A,B are disjoint eight-vertex shores of boundary eight, and
let R be their complement. Then

    d(R)=d(A union B)=16-2e(A,B)<=16.                         (6)

At n=20, R has four vertices. Its degree/simplicity lower bound is twenty if
root-free and eighteen if it contains the degree-six root. At n=21, R has
five vertices, and the same two lower bounds apply. Both orders contradict
(6). Thus such disjoint shores do not exist at these two orders.

Consider the selected centroid-away shores of boundary eight. At n=20 or 21
they have sizes eight through ten, while at n=22 they have sizes eight through
eleven. There are at most two maximal selected shores. Within each, the
selected shores form a chain: two disjoint descendants would require sixteen
vertices, more than the maximum shore size eleven. A chain of length h has
maximum size at least h+7.

At n=20, five selected shores require two chains with maximum sizes ten and
nine. Equality in the resource bound forces both chains to begin at size
eight, giving disjoint eight-vertex eight-cuts. Thus q8<=4. At n=21, six
selected shores similarly require two full 8,9,10 chains, so q8<=5.

At n=22, seven selected shores require two chains whose maximum sizes sum to
at least twenty-one. The available resource is exactly twenty-one, so both
chains begin with size eight. Thus outside graphs possessing disjoint
eight-vertex eight-cuts, q8<=6. Section 6 classifies and solves all those
exceptional graphs.

## 4. A stronger ordinary leaf bound

Adjacent vertices are true twins when their closed neighborhoods coincide.
Let u,v be degree-eight adjacent vertices which are not true twins. Equal
degrees supply z adjacent to u but not v, and z' adjacent to v but not u.
Contract all other vertices to W. The conductances from u and v to W are
both six. Let e in {0,1} record adjacency zz'. The conductances from z and z'
to W are at most 7-e; augment them to this value. Contraction and added
conductance can only decrease effective resistance.

Assign potentials +a,-a at u,v, +b,-b at z,z', and zero at W. Kirchhoff's
equation at z gives b=a/(8+e). The current entering u is 9a-b. The resistance
of this five-vertex network is therefore

    2/(9-1/(8+e)) = 16/71 if e=0, or 9/40 if e=1.

Thus every nontrue ordinary edge has resistance at least tau'=9/40. A root
edge has resistance at least ell>=12/47>9/40, so it also satisfies this bound.

True twins form equivalence classes. An ordinary class of size t has a common
closed neighborhood S of size nine. Every class member has all its neighbors
in S. Each of the remaining 9-t vertices of S has at least t neighbors in S,
so d(S)<=(9-t)(8-t). If t>=6, this boundary is at most six, contradicting the
cut hypothesis because S and its complement both have at least two vertices.
Therefore every such class has size at most five.

Every ordinary vertex consequently has at most four incident true-twin edges
and at least four incident edges with floor 9/40. Its star trace is at least

    4*(2/9)+4*(9/40)=161/90.

Applying (2) gives the improved uniform leaf bound

    Pstar=((8-161/90)/7)^7=(559/630)^7 < Pold.

This is used at orders twenty-one and twenty-two. The order-twenty argument
already passes with Pold.

## 5. Chord reserve used at order twenty-two

Let t be the number of true-twin ordinary edges. Classes of size at most five
give

    t <= tmax = 10 floor(N/5)+binomial(N mod 5,2).

The maximum follows by repeatedly transferring a vertex from a smaller
nonfull class to a larger nonfull class; this increases the sum of
binomial(class size,2). At n=22, N=21 and tmax=40.

For a nontrue ordinary edge, replacing the lower endpoint tau in the chord
inequality by tau' improves the upper bound on w^2 by

    (tau'-tau)(U-w)=(U-w)/360.

All ordinary resistances sum to N-mu, and the t true-edge resistances sum to
at least t tau. The total improvement is therefore at least

    R(mu)=[(m-k)U-N+mu-tmax(U-tau)]/360.                     (7)

Subtract (7) from the sum of (1) and (4). It is affine in mu; convexity and
the same two endpoint comparisons still apply. For the tight k=6 profile,
the two root-trace endpoints are 72/47 and 3, and the reserves are respectively
98597/2284200 and 287/6075, both positive. The weaker class-size-only bound
tmax=40 already suffices here; no stronger class-packing assertion is needed.

## 6. The six exceptional order-twenty-two graphs

Suppose n=22,k=6 and A,B are disjoint eight-vertex eight-cuts. Their complement
R has six vertices. If the root were outside R, its degree sum would be
forty-eight and simplicity would force d(R)>=48-30=18, contradicting (6).
Thus R contains the root. Its degree sum is forty-six, giving d(R)>=16.
Equality is forced: R induces K6, d(R)=16 and e(A,B)=0.

Both A and B are root-free. Their degree sum is sixty-four and their boundary
is eight, forcing twenty-eight internal edges. They each induce K8, and each
vertex has exactly one external neighbor, in R. The root has one external
neighbor and each of the five ordinary vertices of R has three.

Swap A,B so the root's external neighbor lies in B. Let a_i, for the five
ordinary vertices in R, be their numbers of neighbors in A. Then
0<=a_i<=3 and sum_i a_i=8. Permuting these five vertices sorts the tuple.
Permuting vertices inside A and B shows that this tuple determines the graph
up to root-preserving isomorphism. Exactly six sorted tuples satisfy the
conditions:

| Tuple | Exact J0 | Exact positive T(22,6)-J0 |
| --- | --- | --- |
| (0,0,2,3,3) | 570058421/193635468 | 83463462796141/141513640901100 |
| (0,1,1,3,3) | 8746170013/2981464200 | 52316354811887/87157142958600 |
| (0,1,2,2,3) | 19725817223/6745993956 | 3005855379304447/4930141032893700 |
| (0,2,2,2,2) | 14847221/5092308 | 74209743991/120051161100 |
| (1,1,1,2,3) | 306851681/105241032 | 1533453187789/2481057329400 |
| (1,1,2,2,2) | 24593537027/8457009444 | 3867214763497603/6180593926911300 |

For each template the program constructs all edges, checks simplicity and all
degrees, and computes the inverse of the grounded Laplacian over Fraction.
It verifies the inverse by exact matrix multiplication. Padding the inverse
P with a zero root row and column, it evaluates the inherited Green identity

    J0=sum_{uv in E}[(P_uu-P_vu)^2+(P_vv-P_uv)^2].

The completeness argument is the structural derivation above. It is not
inferred from a search log or an isomorphism-library census.

## 7. Exact closure and reproducibility

The count correction is q8/20+q10/30+q12/42. Use Pold with no reserve at n=20,
Pstar with no reserve at n=21, and Pstar together with (7) at n=22. At k=6
reduce q8 by one as proved in Section 3, treating the order-twenty-two
exceptions through Section 6. The exact endpoint comparisons give:

| n | k | Counts used (q8,q10,q12) | Positive margin in 3T minus the bound on 3J0 |
| --- | --- | --- | --- |
| 20 | 2 | (5,5,7) | 75686704238029/815619774532500 |
| 20 | 4 | (5,6,6) | 56366971504679/701433006097950 |
| 20 | 6 | (4,5,7) | 181276347047509858/4935519160639790625 |
| 21 | 2 | (6,6,8) | 1704377202447578362928939/23106409685636961474000000 |
| 21 | 4 | (6,7,7) | 19937025695535908680673/537358364782254918000000 |
| 21 | 6 | (5,6,8) | 14246104316325107855289797/2702375216489959982622000000 |
| 22 | 2 | (7,7,9) | 843786893044715838412787/9723627553202708040000000 |
| 22 | 4 | (7,8,8) | 46854957048641685971319277/1611563324475543558840000000 |
| 22 | 6 | (6,7,9) | 7520029469779518762352747/889967806053658383240000000 |

The smallest margin is approximately 0.00527170, at n=21,k=6. Reproduction:

```bash
python cap_highcut20to22_agent57.py
lean NBCapHighcut20to22Agent57.lean
```

The Python replay uses exact Fraction arithmetic throughout, completes all
nine scalar profiles and all six graph inversions, and prints PASS. It has no
external imports or data-file dependency. Its finite dynamic program checks
only the stated laminar upper relaxation; it does not enumerate graphs.

The Lean file names the three orders' scalar margin theorems, the resistance
and leaf constants, the chord reserve constants, and the six numerical
template comparisons. All decisions use `by decide +kernel`; its final
`#print axioms` commands support an explicit axiom audit after compilation.
The proof of the graph theorem still depends on the analytic reductions and
template completeness given in this manuscript. This work does not claim an
independent review under a separate persistent identity or a complete solution
of the original unrestricted problem.

## Addendum: stronger order-twenty-one cut count

A same-invocation helper supplied the following sharpening after the scalar
files were frozen. At n=21,k=6, the stronger bound is q8<=4.

As in Section 3, the selected centroid-away eight-cut shores have sizes eight
through ten. They form at most two maximal chains, each with at most three
members. If there were at least five selected shores, one chain would have
three members and hence bottom size eight. The other would have at least two
members and hence bottom size at most nine. Their disjoint bottom shores
would consequently have sizes 8+8 or 8+9. The remaining set R would have five
or four vertices and boundary at most sixteen. In either size, its boundary
is at least eighteen if it contains the degree-six root, and at least twenty
otherwise. This is a contradiction.

The count q8<=4 improves the earlier q8<=5 estimate by a further 1/20 in the
bound on 3J0. Even with the original leaf bound Pold=(8/9)^7, the resulting
order-twenty-one degree-six margin is

    893974751007918931/20508759230619712500 > 0.

The degree-two and degree-four profiles at that order already have positive
margins with Pold. Thus the joint cut argument also gives an order-twenty-one
proof using the original leaf bound. The frozen Python checker and audited
Lean scalar statements retain the valid, weaker q8<=5 proof with Pstar. This
addendum changes only the analytic manuscript and requires no graph replay.

The six named scalar blocks in the frozen Lean source passed exact-source compilation, kernel replay, and the declared axiom audit; see the [validation record](cap-agent57-validation.md).
