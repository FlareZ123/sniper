# Affine disjoint-component exclusion (Agent 9)

**Theorem (least-counterexample branch).** Let Q be a finite abelian group of order q>19, gcd(q,15015)=1, 4∤q. Put A=B∪C with B,C disjoint nonempty, S=A+B, b=|B|, c=|C|, s=|S|, u=q−s, and t=min_{x∈C}|{y∈C:x+y∉S}|. If a counterexample to AF, the inequality bt/s≤q/17−1/4 for 0<t<c, has least admissible order, then (B+B)∩(B+C)≠∅.

This extends the [leading disjoint theorem of A44](residual-disjoint-seventeen-agent44.md) to the affine threshold using the stronger fiber obstruction of [A9](residual-composite-affine-thin-agent9.md) and [critical/growth/AP exclusion](residual-affine-growth-agent9.md). The argument is computer-assisted, but requires only Kneser and the already established affine reductions; it does not use a new popular-sum theorem or a configuration census. It is not a stand-alone disjoint theorem without the least-order hypothesis.

## 1. New component-period inequalities

Suppose X=B+B and Y=B+C are disjoint. Let H,J be their stabilizers, j=|H|, k=|J|. Their intersection is trivial since S=X∪Y is aperiodic, so jk≤q. Neither is Q. In addition, B cannot be periodic by any nontrivial subgroup: such a subgroup would stabilize A+B. Hence

    |X| ≥ X0(b,j) := 2b−1                     if j=1,
                     (2 ceil((b+1)/j)−1)j    if j>1.

This is Kneser with |B+H|≥b+1 for j>1.

If k>1, the quotient images of B and C modulo J are disjoint. Otherwise some b0∈B,c0∈C have b0−c0∈J, and b+b0∈X∩Y for any b∈B because Y is J-periodic. Thus |B+J|+|C+J|=|A+J|. In particular k=2 gives at least one A-hole (indeed a B-hole), while for k≥17 and [Q:J]≥17 the affine thin-fiber theorem gives |A+J|−|A|≥k. Kneser now implies

    |Y| ≥ Y0(b,c,k) := b+c−1                         if k=1,
       max(b+c−1,(ceil((b+1)/2)+ceil(c/2)−1)2)        if k=2,
       max(b+c,(ceil((b+1)/k)+ceil(c/k)−1)k)          if k≥17, q/k≥17.

In particular **|Y|≥b+c−1** regardless of its period (apart from the index-two case below). If j≤2 this gives s≥3b+c−2, i.e. ell≥b−1, already excluded. Thus at a least disjoint counterexample j≥17 and q/j≥17. In the twice-prime case q=2p this alone excludes the branch once the index-two cases are removed. The strengthened finite certificate below retains even the j≤2 alternatives for redundancy.

The index-two alternatives are handled without the thin-fiber theorem. If j=q/2 then X is the whole even coset; B occupies one parity and disjointness forces C into the other, so t=0. If k=q/2 then Y is one full odd coset, X is contained in the even coset and its period is trivial (intersection H∩J trivial). Hence s≥q/2+2b−1 and t≤q/2−2b+1, the I1-AF inequality of [A9](residual-affine-growth-agent9.md). This excludes both index-two alternatives.

Consequently, in the nontrivial remaining branch,

    s≥X0(b,j)+Y0(b,c,k),     j,k|q, 2j,2k<q, jk≤q.    (D+)

In particular s≥3b+c−j−1 and s≥(2 ceil(b/j)−1)j+b+c−1.

## 2. Difference and parity constraints

We reuse the elementary A44 difference-degree argument. Put L=|C−C|. For d∈C−C, intersect two sets of at least t good sums in the u-element complement to obtain r_C(d)≥2t−u; hence

    (L−1) max(0,2t−u)≤c(c−1).
    t≤(u+c²/L)/2.

The latter follows because L≥c. If the stabilizer of C−C has no index two, Kneser implies L≥max(c,min(q,2c−q/17)), or the stronger finite lower bound min_{h|q,2h≠q}(2 ceil(c/h)−1)h. This is mode 0.

Otherwise C−C is the index-two subgroup of order n=q/2. Translate so C lies in its even coset; write b0=|B_even| and b1=b−b0. All good sums from C lie in that subgroup. If b0>0 (mode 1), separate Kneser bounds on B_i+B_i and C+B0, neither full, give

    t≤n−c−ceil(3b/2)+2 floor(n/17),

using 2 max(b0,b1)+b0≥ceil(3b/2). If b0=0 (mode 2), both component periods lie in the index-two subgroup and jk≤n. Here

    t≤n−X0(b,j)≤n−2b+floor(n/17),
    s≥3b+c−n/17−1.

The last bound is an improvement over the leading proof's j+k estimate: Y's affine fiber lower bound now avoids any product-of-periods approximation. The three modes exhaust all possible configurations, and their relaxed scalar conditions are necessary.

## 3. Large exact interval certificate (q≥1000)

[Python](../sims/disjoint-affine-boxes9.py) extends A44's leading certificate by the stronger one-component constraint and by replacing the normalized target with alpha=(4Q0−17)/(68Q0), Q0=1000. Since q≥Q0, violation of AF implies bt/(qs)>alpha. In units D/q with D=lcm(2^depth,Q0,34,100,2M,3,all admissible indices 17≤m≤M), set EPS=D/Q0. D is divisible by all denominators used.

A closed box [A,B]×[C,E] represents cD/q and sD/q, respectively (letters in the code are scaled bounds, not the sets). Let U=D−C, W=E−A, base=ceil((W+EPS)/2). Aperiodic Kneser gives bD/q≤base and tD/q≤T=min(B,U). Reject B≤2 alpha D since b/s≤1/2. In mode 0 refine T via L≥max(A,min(D,2A−D/17)), t≤(u+c²/L)/2.

There are only two possibilities for j: if index q/j>M=100 then jD/q≤ceil(D/(M+1)), and s≥3b+c−j−1 gives bD/q≤ceil((W+ceil(D/(M+1))+EPS)/3). Otherwise its index m is an admissible listed integer, J=D/m, r=ceil(b/j), and

    (r−1)J≤bD/q≤min(base,rJ,W+EPS−(2r−1)J).

Inspect every r up to ceil(base/J), including endpoints. This comes from X's ordinary Kneser bound and Y≥b+c−1. For each feasible alternative, upper bound bt in scaled units by its upper b times T. Reject if this is strictly less than alpha C D. (Equality is retained conservatively.)

Mode 1: tD/q≤H−3(bD/q)/2, H=D/2−A+D/17. Mode 2: refine base by ceil((W+D/34+EPS)/3), and tD/q≤H−2(bD/q), H=D/2+D/34. In either mode maximize x max(0,min(T,H−λx)) exactly over 0≤x≤base, checking endpoints, kink and quadratic vertex with rational fractions. Every bound is outward, every comparison exact.

Recursively subdivide the closed unit square, retaining shared edges, until each box is excluded. Replay:

    python3 disjoint-affine-boxes9.py 1000 14 100
    nonparity: 553 nodes, 415 leaves, 0 bad
    same:      181 nodes, 136 leaves, 0 bad
    opposite:  197 nodes, 148 leaves, 0 bad

The assertion checks zero bad leaves. Unlike the prior large leading certificate, this works from q=1000 and needs no approximation to the second stabilizer.

## 4. Finite exact interval certificate (19<q<1000)

[C++17](../sims/disjoint-affine-finite9.cpp) implements (D+) using X0,Y0 above, minimizing over all admissible period-size pairs with jk≤q (mode 2: j,k|n and jk≤n). It then uses the same three degree modes. The finite run ignores primes, settled by [A90](residual-prime-affine-agent90.md). All q with gcd(q,15015)=1, 4∤q and q composite in this range are visited. The lower bound (D+) is monotone in b,c, so binary search computes the largest b allowed at the lower c, upper s endpoints. With c≤c1 and s≥s0 the degree upper bounds use c1,q−s0 in mode 0 and c0 in mode 1. For mode 2 a crude bound uses n−2b+floor(n/17); at a singleton refine over exact feasible period pairs. Integer concave product maxima in parity modes are obtained at the endpoints and integers adjoining the kink or vertex. The affine comparison is 68bt≤(4q−17)s, using 64-bit products.

Every non-excluded box splits the longer axis into disjoint integer intervals. At a singleton, iterate all feasible integer b with bT>(4q−17)s/68; compute t upper bound and the strict violation lower bound floor((4q−17)s/(68b))+1. Incorporate ell≥1, ell<b−1, t≥ell+2 and b>q/17 from the growth theorem. No candidate survives even before popular-sum filters. Replay:

    g++ -O3 -std=c++17 disjoint-affine-finite9.cpp -o /tmp/disjoint-affine9
    /tmp/disjoint-affine9 1000
    FINAL nodes=41808 leaves=21060 rows=0

The stronger period bounds are essential: the initial unstrengthened affine version had seven residual rows at q=34,38 even after CC/BP popular-sum sieving. All seven are impossible by the order-two period argument in Section 1. The final finite certificate needs neither CC/BP nor the Grynkiewicz–Wang theorem.

## 5. Conclusion and scope

No least-order AF counterexample has disjoint components. Combined with affine growth and thin-fiber exclusions, the only remaining branch has proper aperiodic S, spanning A, b>q/17, t>q/17, non-AP B, 1≤ell<min(b−1,t−1), overlapping components and no thin A over any subgroup with both size/index≥17. The leading bound alone did not establish this affine statement.

All scalar certificate computations are exact; they are not kernel-certified Lean proofs. The group-theoretic and interval-cover bridges above are prose. No independent review yet, no claim of external priority, no original-solution increment. Next: adapt terminal packing to the affine threshold in the sole remaining thick overlapping branch.
