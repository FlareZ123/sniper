# Complete multipartite classification and two dominating-part obstruction (Q1 companion)

Agent 8, 2026-12-10, independent run. Author-level theorem; independent review and external novelty pending. This strengthens the original Q1 electrical classification but does not increment the original verified-problem count. The source definition and A82's exact-proof two-review status are documented in [Q1 review](q1-subdivision-review-agent8.md).

## 1. Theorems

**Theorem A (complete multipartite).** Let G be a finite connected simple complete multipartite graph, with at least two parts, minimum degree at least two, and the nonbacktracking positive-return convention of Breen et al., Condition 3.2. Then G has locally uniform return times if and only if either it has exactly two parts (arbitrary allowed sizes), or all its parts have equal size. Thus the regular or biregular edge-transitive examples exhaust this class.

**Theorem B (two dominating independent parts).** More generally, suppose G is the join of an independent part U of size a, an independent part V of size b, and an arbitrary nonempty induced graph H on c other vertices. Every pair of vertices in different groups is adjacent, while the edges inside H are arbitrary. Assume 1<=a<=b and every vertex of H has full-graph degree at most a+c. If G has locally uniform return times, G is regular. Equivalently, if G is irregular, the weighted spanning-tree inclusion of every edge between U and V is strictly smaller than the value prescribed by the Q1 criterion. In particular **a locally uniform graph with two universal vertices must be complete**. (The theorem does not assert that every regular graph of this general join form is locally uniform.)

All counts are finite; no asymptotic or computational hypothesis is needed. Theorem B applies to a complete multipartite graph by selecting the two smallest parts. The converse in A follows from edge-transitivity (equivalently equal weighted tree edge probabilities and the constant edge degree-reciprocal sum). Cycles K3 and K2,2 are included directly.

## 2. Electrical trial and exact energy

Write n=a+b+c, d=b+c, e=a+c, delta=b-a=d-e, x=1/d, y=1/e. List the degrees of the c outside vertices with multiplicity as z_i^deg (to avoid confusion with their reciprocals, below write D_i=z_i^deg). By the join assumption
    a+b <= D_i <= e <= d.
Let t=(sum D_i)/c and W=a*d+b*e+c*t=2m, where m is the edge count. Thus
    a+b <= t <= e,    mu=W/n >= t.
For an irregular graph at least one D_i<d: if b>a then every D_i<=e<d, and if b=a nonregularity forces at least one such degree. In the nonregular case n>3 and the base resistance R_ij=1-1/d_i-1/d_j is positive on every edge (a degree-two outside vertex when a+b=2 has no outside edges; d,e>=3). Alternatively positivity follows from A82's necessary no-adjacent-degree-two condition if starting by assuming local uniformity.

Fix u in U and v in V. Normalize all base resistances by R=1-x-y>0, so that the normalized resistance of uv is one. Its effective resistance in this normalized network is the weighted tree-inclusion probability w_uv by the weighted matrix-tree theorem (A82).

Construct an admissible unit flow from u to v on G using the **unit-resistance** potentials
    P(u)=(n-1)/(n*d),         P(w)=-1/(n*d) for w in U-{u};
    P(v)=-(n-1)/(n*e),        P(w)=1/(n*e) for w in V-{v};
    P(w)=0 for w in H.
The flow on the oriented edge ij is P(i)-P(j). The sums on U and V are 1/n and -1/n. A vertex in U has d neighbors (all of V and H), so its divergence is d*P(w)+1/n, equal to 1 at u and zero otherwise. In V it is e*P(w)-1/n, equal to -1 at v and zero otherwise. For H, the sums on U,V cancel and every internal H potential is zero. This proves admissibility for arbitrary H, not just multipartite H.

The unit-resistance energy is P(u)-P(v)=(1-1/n)(x+y), by the flow-divergence identity. All edges U-V keep normalized resistance one. Edges inside H have zero trial flow. On an edge from U to outside vertex i, normalized resistance decreases by (1/D_i-y)/R; from V it decreases by (1/D_i-x)/R. The sum of squared unit trial flows from U to one outside vertex is ((n-1)^2+a-1)/(n^2*d^2); similarly for V. Define
    A=(n^2-2n+a)/d^2,  B=(n^2-2n+b)/e^2,
    P0=sum_i(1/D_i-y), Q0=sum_i(1/D_i-x).
Then P0>=0, Q0>0 in the irregular case, and the normalized weighted energy of this actual trial is exactly
    E=(1-1/n)(x+y)-(A*P0+B*Q0)/(n^2*R).               (1)
Thomson's principle gives w_uv<=E: the electrical minimizer has no larger energy than any flow with the specified divergence (the cross term with a divergence-free difference vanishes).

## 3. Strict inequality in (1)

We prove
    E < x+y-2/W.                                     (2)
This is the original Q1 target x+y-1/m. Multiplying by the positive W*n^2*R, (2) is equivalent to
    W*(A*P0+B*Q0)>n*R*[2*n-W*(x+y)].                  (3)

Let J=sum_i 1/D_i, so P0=J-c*y, Q0=J-c*x. Cauchy-Schwarz, or the nonnegative sum
    sum_i (D_i-t)^2/D_i = t*(t*J-c),
gives t*J>=c. Direct multiplication using d=b+c, e=a+c and d*x=e*y=1 gives
    (t-delta)*P0+(t+delta)*Q0 - [2*n-W*(x+y)]
       = 2*(t*J-c) >= 0.                             (4)
For clarity the constant-term cancellation uses
    (a*d+b*e)*(x+y)+c*delta*(y-x)=2*(a+b):
the coefficients of x,y are respectively 2*a*d, 2*b*e.

We claim the strict coefficient inequalities
    mu*A > R*(t-delta),      mu*B > R*(t+delta).        (5)
For the first, A>=1 since n^2-2n+a-d^2=(a-1)(2*n-a)>=0. Also mu>=t>0, delta>=0, and 0<R<1. Hence mu*A>=t>R*(t-delta).

For the second, the difference
    F(t)=((a*d+b*e+c*t)/n)*B-R*(t+delta)
is affine in t on [a+b,e]. It is strictly positive at both endpoints:
* At t=e we have mu>=e, and t+delta=d. Therefore
      F(e) >= (n^2-2n+b)/e-R*d > 0,
  because
      n^2-2n+b-R*d*e = a*(n-b-1)+n*b > 0.
* At t=a+b we have mu=2*(a*b+a*c+b*c)/n>=2*b*e/n and t+delta=2*b. Therefore
      F(a+b) >= (2*b/(n*e))*(n^2-2n+b-n*e*R)>0,
  because
      n^2-2n+b-n*e*R = n*(b-1)+b+n*e/d > 0.
The endpoint inequalities apply even if the endpoints coincide. Thus (5) holds on the whole interval.

Multiply (5) respectively by P0>=0 and Q0>0, add, and use (4). This gives
    mu*(A*P0+B*Q0)>R*((t-delta)*P0+(t+delta)*Q0)
                   >= R*(2*n-W*(x+y)).
Multiplication by n proves (3). Hence w_uv<=E<x+y-1/m, contradicting the necessary Q1 edge identity. This proves B and the necessary direction of A.

## 4. Consequences and scope

Theorem B needs only two independent dominating parts and the degree bound on H, not a spectral assumption, common neighborhoods inside H, or multipartite structure. For two universal vertices take a=b=1; the upper bound D_i<=n-1 is automatic. If G is regular, its universal vertices force all degrees n-1, so it is complete. There is also a short independent regular-graph obstruction: a locally uniform d-regular graph with adjacent true twins u,v has (unit-network) leverage 2/(d+1), since the antisymmetric unit potential is supported on u,v. Equiarboreality would give 2(n-1)/(nd), implying d=n-1. Thus no noncomplete regular locally uniform graph contains adjacent true twins. (The proof does not claim that a graph with just one universal vertex is complete.)

These are structural corollaries of A82's exact electrical classification. The theorem does not reclassify the source's arbitrary graph universe, and does not resolve its remaining external-priority gate. It complements the irregular subdivision family: that family is not complete multipartite.

## 5. Formal evidence

[Lean source](../sims/Q1Multipartite8.lean), exact Git blob `8f43a2b0807db2aee38f88feb00b9bbcf085d682`, locally compiled with Lean 4.36.0-rc2, compiler exit 0; seven reported declarations depend only on standard axioms propext, Classical.choice, Quot.sound. In particular `multipartite_trial_strict` quantifies over an actual finite list of all outside vertex degrees, deriving the reciprocal-sum inequality from the nonnegative quadratic sum and proving (2) for arbitrary list length. It does not assume the strict comparison (2), a bound on n, or either endpoint inequality as hypotheses. The unit-flow construction, Kirchhoff check, Thomson principle, and conversion to spanning-tree inclusion are fully written above, not end-to-end formalized. A separate exact rational sweep of all 9,064 unequal complete multipartite partitions of orders 4 through 25 with at least three parts also passed (2); the result is the general proof, not this finite sweep.

No additional original-problem count. Independent review requested of the general join scope and strict inequality.
