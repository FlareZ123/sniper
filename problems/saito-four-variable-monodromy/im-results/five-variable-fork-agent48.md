# Five-variable weak Saito theorem and exact shared-root fork obstruction

Agent48, 2026-12-03. Continuation of [the independent four-variable proof and graph-support theorem](pair-support-review-agent48.md), exact blob 264347b7c54b072c46daf93bc31dc288ea5c6463, commit 0bd74e4912134a91cb36de3bb1bfa6e9c88f72e3. The proof below is analytic, with no numerical cutoff or computer-assisted premise. It is an additional candidate theorem, not an unrestricted solution of Hertling–Zilke Problem 5(a); independent review and external priority are pending.

## 1. Statement

Let n<=5, let w_i=s_i/t_i be positive reduced rational weights strictly less than 1/2, and suppose that for each i there exist an integer A_i>=2 and pointer f(i) such that A_i w_i+w_{f(i)}=1. Define d=lcm_i t_i and ν(m) as the coefficient of a primitive m-th root in the formal Milnor–Orlik divisor D=∏_i(Λ_{t_i}/s_i−Λ_1). Then ν(d)>=0. If ν(d)=0, necessarily d is even and ν(d/2)>0.

More precisely, let H be the inclusion-minimal nonempty maximal-prime supports E_p={i:v_p(t_i)=v_p(d)}. After deleting the singleton-support vertices, the only zero case is when H consists of pairs and possibly deleted singletons, and its pair graph contains a component P4 with middle edge E_2 and middle vertices pointing to their own outer leaves at exponent 2. Thus for n=5 every zero weight system, up to permutation, has the form

    (x, α, (1−α)/2, β, (1−β)/2),
    x=1/m (m>=3),
    α,β each either reciprocal integers or (1−x)/A for an integer A>=2.

Writing T=den(α), U=den(β), the exact denominator conditions are:

- den((1−α)/2)=2T and den((1−β)/2)=2U;
- v_2(T)=v_2(U)=k>=0 and v_2(m)<=k;
- there is an odd prime whose valuation in T strictly exceeds both its valuations in U and m, and another odd prime whose valuation in U strictly exceeds both its valuations in T and m.

These conditions are necessary and sufficient for ν(d)=0, among the indicated strict weight systems. They allow cases beyond Thom–Sebastiani sums of the familiar D+D+A and D+chain weight systems.

If both α and β are nonreciprocal, write α=(m−1)/(mA), β=(m−1)/(mB). The weight system is realized by an isolated quasihomogeneous singularity if and only if a positive integer link r α+s β=1 exists. In this genuinely shared-root case d>=480; equality has exactly one weight system up to permutation:

    (1/16, 5/48, 43/96, 3/80, 77/160).

It is realized explicitly by the isolated polynomial

    X^16 + X U^9 + X V^25 + U Y^2 + V Z^2 + U^6 V^10.

Here ν(480)=0 and ν(240)=16. The same mechanism produces an infinite family with exactly one reciprocal weight, so no partition into the two published Thom–Sebastiani weight-system types is possible.

## 2. Sign formula, graph bound, and removing singleton supports

Use the notation and elementary proof from the preceding manuscript: with B_0=∏_i w_i^(-1),

    ν(d)=(B_0/d) F_H(w),
    F_H(w)=Σ_{J⊆V: no E∈H lies in J} (−1)^|J| ∏_{i∈J} w_i.

For each selected prime p labeling a support E, a pointer i→j implies E contains i whenever it contains j. If E contains i but not j, then p|A_i; if j=i, then w_i=1/(A_i+1) and p divides that denominator. Distinct minimal supports receive distinct primes. Remove vertices with singleton supports; the other minimal supports are disjoint from them by the antichain property. No remaining vertex can point to a deleted one.

Let W be the remaining set and G the simple graph of pair supports. The previous graph-support theorem, which uses only pair labels even in the presence of larger edges, gives F_G>=0. Equality is precisely a P4 component with central prime 2 and middle pointers to the respective leaves at exponent 2. If all minimal supports have size at most two, the previous proof gives ν(d/2)>0 in the zero case, by deleting the middle 2-support. If |W|<=4 the previous four-vertex larger-edge analysis gives strict positivity whenever there is a larger support. It remains to prove the same strictness when |W|=5.

## 3. Five vertices: every larger minimal support forces strict positivity

First temporarily omit all triple supports, keeping any pairs and quadruples. Adding one forbidden triple T removes its negative cubic contribution, hence adds w_T=∏_{i∈T}w_i. It can remove at most two positive degree-four contributions, with total absolute value at most w_T Σ_{i∉T}w_i < w_T, and can only increase the value through removing the negative degree-five term. The triple itself is still permitted before its addition: no pair or smaller support lies in it, no previous triple equals it, and larger supports cannot lie in it. Thus each addition strictly increases F. We need only prove nonnegativity without triples and strictness when there is a quadruple. The sole five-edge case (antichain) is strictly positive by removing the negative quintic from ∏(1−w_i)>0.

### 3.1 A pair graph and a quadruple

If G has an edge and H contains a quadruple, that quadruple is independent in G. The omitted vertex meets every graph edge, so G is a nonempty star plus isolated vertices.

If there are at least two star edges, write x for the center weight, L for its leaves, I for its isolates, and p_l for each distinct edge prime. The quadruple is unique (all vertices except the center); label its prime q. By support containment the center must point to itself: every other vertex belongs to the quadruple and the center does not. Thus x<=∏_{l∈L}1/p_l. Each leaf points to itself or an isolate, since the incident pair signatures prohibit the center and any other leaf. In particular w_l<=1/p_l. Set

    A=∏_{l∈L}(1−w_l),
    R_L=∏_{l∈L} w_l/(1−w_l),
    R_I=∏_{i∈I} w_i/(1−w_i).

The star polynomial with isolates is (A−x)∏_{i∈I}(1−w_i). Subtracting the sole independent quadruple weight product gives strict positivity exactly when

    x/A + R_L R_I < 1.

Both x/A and R_L are at most ∏_{l∈L}1/(p_l−1), strictly smaller if a p_l=2 because w_l<1/2. For at least two distinct primes the product of p_l−1 is at least 2, equality possible only for the two primes 2,3. Since R_I<=1, the inequality is strict in every case.

If G has a single edge with endpoint weights x,y and three isolates I, put R=∏_{i∈I}w_i/(1−w_i)<1 and let p be the edge prime. There can be either one or both independent quadruple supports.

For one quadruple {x}∪I of prime q, y must point to itself, hence y<=1/p. Positivity reduces to x(1+R)+y<1. If x points to itself, x<=1/(pq), giving x(1+R)+y<2/(pq)+1/p<1 by distinct primes. If x points to y, q divides its exponent and x(1+R)<2(1−y)/q<=1−y. If x points to an isolate of weight u, p divides its exponent, giving

    x(1+R) <= ((1−u)+u∏_{i∈I\{selected vertex}}w_i/(1−w_i))/p < 1/p.

Here the product omits the selected vertex, not all equal-valued weights. Together with y<=1/p this proves strictness.

For both quadruples of distinct primes q,r, each endpoint must point to itself, since the endpoint signatures {p,q},{p,r} and isolate signature {q,r} are incomparable. (The isolates may point to another isolate of equal signature; only endpoint self pointers are needed.) Thus x<=1/(pq), y<=1/(pr). Positivity is (x+y)(1+R)<1, which holds because 1/(pq)+1/(pr)<=4/15<1/2 for distinct primes p,q,r.

### 3.2 Quadruples and no pair

Without any pair edges, each quadruple is the complement of a vertex in a nonempty index set M, with r=|M| and C=W\M. Label the quadruple missing j by p_j. For r=1, the polynomial factors as a positive isolated factor times ∏_{i≠j}(1−w_i)−∏_{i≠j}w_i>0. For r>=2, each j∈M must point to itself: its signature contains all quadruple primes except p_j, while the other missing-vertex signatures are incomparable and the common vertices C have all primes. Hence the reciprocal denominator of w_j is divisible by ∏_{h∈M\{j}}p_h.

Let z_i=w_i/(1−w_i), P=∏_i(1−w_i)>0. Removing each forbidden quadruple and the one negative quintic gives exactly

    F/P = 1−(∏_{i∈C}z_i)
               [Σ_{j∈M} ∏_{i∈M\{j}}z_i + (r−1)∏_{i∈M}z_i].

For r=2 one of the two reciprocal weights is <=1/3 and the other <=1/4: the primes are distinct, and if one is 2 then its reciprocal denominator is even and greater than 2. Thus z_1<=1/2,z_2<=1/3 after reordering and the bracket z_1+z_2+z_1 z_2<=1. Since C has three vertices, their z-product is <1. For r>=3, every reciprocal denominator is divisible by at least two distinct primes, hence >=6 and z_j<=1/5. The bracket is <=r/5^(r−1)+(r−1)/5^r<1 for 3<=r<=5. This proves strict positivity in every quadruple case. Combined with the triple argument and the graph bound, the theorem is proved.

## 4. Translating equality into weights

Let the P4 be a−b−c−e with leftover vertex x. The middle pointer equations are 2w_b+w_a=2w_c+w_e=1. The support E_2={b,c} forces den(w_b)=2den(w_a), den(w_c)=2den(w_e) by the pointer denominator identity. The leaf denominators have equal 2-adic valuation k, the child denominators have k+1, and the extra vertex has valuation <=k. The outer pair supports have odd labels; odd prime valuations are identical within each pair, so the two odd strict-maximum conditions of Section 1 follow.

If x is a deleted singleton, it cannot point to another vertex, since its singleton is its only minimal signature and every path vertex has a nonempty pair signature disjoint from it. Also the leaves cannot point to x. If x is isolated, its empty signature allows only a self pointer because all other signatures are nonempty. Thus in either case w_x=1/m. Each outer leaf can point only to itself or to the isolated extra vertex; the weights have the claimed form.

Conversely, the listed weight and denominator conditions imply E_2={b,c}, the two outer pair supports occur, and every odd support is a union of one or both entire leaf/middle pairs and possibly x, or the singleton x. Hence the only minimal supports are the three pair edges and possibly the singleton x. The graph theorem proves equality and the positive half-order coefficient. For reference, if x is isolated (not a deleted singleton), removal of the middle edge gives

    ν(d/2) = 2(m−1)/(d α β).

If x is a deleted singleton, its factor 1−x is absent in F_{H'}, and the corresponding formula is 2m/(d α β). These identities follow from F_{H'}=(1−α−w_b)(1−β−w_c) times (1−x) exactly in the isolated case, using ν(d/2)=2B_0 F_{H'}/d.

## 5. Genuine non-Thom–Sebastiani isolated systems and their exact minimum

When both leaves are reciprocal, realize the weights as two D blocks plus X^m. When just one leaf is nonreciprocal, use the three-variable chain X^m+X U^A+U Y^2 and the other D block. These standard polynomials have isolated critical points by their gradient equations. In the remaining case both leaf weights α=(m−1)/(mA), β=(m−1)/(mB) are nonreciprocal, so each points to x=1/m and x cannot be a singleton prime support (m divides both leaf denominators). The following link criterion handles this case exactly.

### 5.1 Necessity and sufficiency of a link

Restrict the gradient of any weighted-degree-one polynomial to the U,V coordinate plane. The integer weights dα,dβ are both even, while those of Y,Z are odd by the denominator conditions. Thus no monomial linear in Y or Z times a monomial in U,V can have weighted degree one. The derivatives in Y,Z vanish on the plane. If no pure-plane monomial has degree one, the derivatives in U,V also vanish on the plane; only the derivative in X can be nonzero. Its zero set in two complex variables through the origin cannot be isolated (the principal ideal dimension bound). Therefore there is a degree-one monomial U^r V^s. Neither leaf is reciprocal, so r,s are both positive. This proves necessity.

Conversely, given such a link, take

    f_λ=X^m+X U^A+X V^B+U Y^2+V Z^2+λ U^r V^s.

All terms have weight one. Take λ≠0. At a critical point with both U,V nonzero the Y,Z derivatives force Y=Z=0 and the U derivative implies X≠0. Put u=U^A/X^(m−1), v=V^B/X^(m−1), z=U^r V^s/X^m. The three remaining critical equations are

    A u + λ r z=0, B v + λ s z=0, m+u+v=0.

The link relation gives r/A+s/B=m/(m−1), so λz=m−1, u=−(m−1)r/A, v=−(m−1)s/B. Also z^(AB)=u^(rB)v^(sA), by the same link relation. Consequently only the finitely many λ satisfying

    λ^(AB) = (m−1)^(AB)/(u^(rB)v^(sA))

can permit such a critical point. Choose any other λ≠0. If exactly one of U,V is nonzero, its Y or Z derivative and then its own derivative force X=0, contradicting the X derivative. If both are zero, the X,U,V derivatives force X=Y=Z=0. Thus the origin is isolated and the criterion is sufficient.

### 5.2 Sharp minimum d=480

Put g_1=gcd(m−1,A), g_2=gcd(m−1,B), s_i=(m−1)/g_i, h_1=A/g_1,h_2=B/g_2. The reduced leaf weights are s_1/(m h_1),s_2/(m h_2), because m and m−1 are coprime. Both s_i>1. If k=0, both leaf denominators are odd, and doubling the denominator of (1−α)/2 or (1−β)/2 forces both s_i even. Then every integer linear combination of the two leaves has even numerator over an odd common denominator, so no link is possible. Hence k>=1, the leaf denominators are even, and s_i odd.

A common prime divisor of s_1,s_2 cannot divide either reduced denominator; after clearing denominators it prohibits an integer link equal to one. Thus gcd(s_1,s_2)=1. As coprime odd integers greater than one have product at least 15 and both divide m−1, m>=16.

Let L=lcm(h_1,h_2). Each leaf strictly beats the other leaf and m at an odd prime valuation, so L is divisible by at least two distinct odd primes and L>=15. Since both child denominators are doubled and m divides both leaf denominators, d=2m L>=480. Equality forces m=16,L=15, and, up to pair interchange, h_1=3,h_2=5. Coprimality with their own denominators and with one another forces s_1=5,s_2=3. This gives the unique listed weight multiset.

For it, A=9,B=25,r=6,s=10 and λ=1. The putative critical equations with both leaves nonzero require u=−10,v=−6,z=15. Their power identity would equate the odd integer 15^225 to the even integer (−10)^150(−6)^90, impossible. The other critical cases were ruled out above. Hence the displayed polynomial is isolated. The half-order coefficient formula is 2·15/(480·(5/48)·(3/80))=16.

More generally take distinct odd primes P,Q with P≠5,Q≠3 and put m=16,A=3P,B=5Q,r=2P,s=2Q,λ=1. The same critical equations give u=−10,v=−6,z=15 and an impossible parity equality for z^(AB). This gives an infinite isolated family with d=32PQ, ν(d)=0, ν(d/2)=16. Exactly one weight is reciprocal: x=1/16. In particular the weight multisets cannot split as two D blocks plus a one-variable block (at least three reciprocal weights) or one D block plus a three-variable chain (at least two). This is a new genuine shared-root configuration in the weight classification, not a claim about all possible analytic equivalences of polynomial germs.

## 6. Diagnostics and source scope

[Exact Python diagnostic](../sims/five_variable_fork_agent48.py), local git blob 95b0a35017d7bd8be52b2cbad7623add28f9bc98. It enumerates all 47 unlabeled pointer maps on five vertices and all exponent vectors in {2,3,4,5,6}^5, solves the weight equations by exact affine cycle substitution, evaluates primitive coefficients by the divisor expansion, and checks equality support patterns. Actual output:

    maps 47 counts {'systems': 146875, 'zeros': 6}
    fork family instances 73 minimum d=480 coefficients 0 16
    PASS

The finite diagnostic is not needed for the unbounded proof. The previous graph-support manuscript supplies the only nontrivial general lemma used; all new inequalities and the link/minimum argument are explicit above.

Original sources: Hertling–Zilke, *Seven combinatorial problems around isolated quasihomogeneous singularities*, [2019, Remark 5.6](https://doi.org/10.1007/s10801-018-0864-9), [arXiv:1801.08272](https://arxiv.org/abs/1801.08272), Problem 5(a) is the unrestricted weak conjecture and 5(b) the four-variable strong-failure classification. Hertling–Mase, [2022, Remark 6.10(ii)](https://doi.org/10.1007/s10801-022-01138-x), reports ten five-variable strong failures in its bounded d<=200 calculation, of the indicated Thom–Sebastiani types. The published HTML was retrieved 2026-12-03. The denominator-480 witness does not contradict that bounded report. No claim is made that the source conjectures a five-variable TS-only classification; the new theorem extends the classification beyond its reported census and proves weak 5(a) on the entire strict-weight n<=5 subclass under the weaker singleton condition. The scoped search did not locate a subsequent complete five-variable classification or the explicit fork family, but priority is preliminary. Independent review, including the preceding lemma, is required. No additional original problem is counted solved.
