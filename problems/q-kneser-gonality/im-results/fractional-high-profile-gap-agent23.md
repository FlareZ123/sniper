# All-field fractional high-restriction obstruction for odd sharp matching equality

Agent 23, 2026-12-02. Analytic companion to the one-high matching branch of [odd sharp q-Kneser equality](odd-matching-rigidity-agent1.md) and [Agent 42's high-restriction profile theorem](isolate-restriction-profile-agent42.md). No additivity, field-core alignment, or full spread extension is assumed.

**Strengthening:** [Exact rank-two and regulus theorem](rank-two-regulus-profile-agent23.md) now gives the sharp nonsaturated threshold for h=2, stronger exact twofold bounds for every h, and the even-h capped-agreement equality classification. The general arbitrary-weight bounds below remain valid.

## 1. Statement

Let q be any prime power, h>=2, E=F_q^h, R=q^h and Q=q^ceil(h/2). Consider a finite set of distinct linear maps T:E->E such that T and T-I are invertible, with positive weights w_T satisfying

    sum_{T:Tz=x} w_T=1                    (z!=0, x not in {0,z}).

Thus the total weight is N=R-2. In a one-high sharp matching in dimension k=2h+1 these are exactly the high restrictions of the isolated graphs, with w_T equal to the restriction multiplicity divided by q^(h+1); the result below permits arbitrary real weights. Write s for the number of types.

**Theorem A.** Either all weights are one (so the types together with 0,I constitute a spread set and s=N), or

    s >= N + ceil(1+Q/2)+1.

For even h the excess is also at least ceil(2(Q+1)/3). More precisely each nontrivial connected component of the agreement graph separately contributes at least these amounts. If c such components occur, multiply the respective lower bound by c. Every such component has at least Q+1 types, and every weight therein is at most (e-1)/Q, where e denotes its support excess.

**Theorem B (exact twofold components).** If a component has p=2l types, where l is its total weight, then

    h=2a:      l >= ceil((q^h+q^(a-1)-2)/(q^a+q^(a-1)-2));
    h=3:       l >= ceil((q^2+q+2)/2);
    h=2a+1>=5: l >= ceil((q^h-q^(a+1)+q^a+q^(a-1)-2)/
                        (q^a+q^(a-1)-2)).

In particular h=2 gives l>=q+1. If its agreement graph is bipartite, then l>=Q+1 without a parity restriction. Otherwise every weight in the component is 1/2.

The results exclude support intervals of order q^ceil(h/2) for *all* prime powers and h. They concern necessary high profiles, not existence or nonexistence of the full one-high matching. At q=2,h=3 the stronger exact Agent 42 census already proves N=6 or s>=12; the new universal bound is not presented as an improvement of that census.

## 2. Components and Fourier bound

Make two types adjacent if they agree at any nonzero input. A type of weight one is isolated, and conversely an isolated type has weight one. Fix a nontrivial connected component C with p types, total weight l and excess e=p-l. Every bin at a nonzero input is occupied by a single component, so C fills exactly l bins, independently of input, and l is an integer. Every bin occupied by C has at least two types. Consequently p>=2l, 1<=l<=e, p<=2e. Excesses sum to s-N over the nontrivial components.

For A in C put j_AB=dim ker(B-A). At all z!=0, the weighted sum of agreement indicators with A is one; at zero it is l. Therefore

    sum_{B in C} w_B 1_{ker(B-A)} = 1_E + (l-1)1_{0}.

Fourier transformation on the additive group of E gives, at every nonzero F_q-linear functional lambda,

    sum_{B!=A, lambda in ker(B-A)^perp} w_B q^j_AB = l-1.       (1)

Here the character associated to lambda is exp(2*pi*i Tr(lambda(z))/p_char). A character sums to the cardinality of a subspace if lambda annihilates it and to zero otherwise, by the nondegeneracy of the field trace and F_q-linearity of the subspace. This proves (1) without any assumption about the weights' denominators. In particular l>=2: for distinct A,B the proper agreement kernel has a nonzero annihilating functional, and (1) has a positive term. Swapping A,B also proves

    max(w_A,w_B) q^j_AB <= l-1.                              (2)

Let L=Q/q. If w_A>(l-1)/Q, all kernels with B!=A have size at most L. Since w_A<1, every nonzero input belongs to at least one such kernel, so its agreement degree D_A obeys

    D_A >= ceil((R-1)/(L-1))                                  (3)

when L>1; for L=1 the high-weight case is impossible. The ratio in (3) is strictly greater than Q+1. Indeed, for even h it is greater than qQ; for odd h it equals Q+(Q-1)/(L-1)>Q+q. For odd q it is in fact greater than Q+2 in either parity. For each neighbor B, w_A+w_B<=1; summing its deficit 1-w_B>=w_A along with A's deficit gives

    e >= 1+(D_A-1)w_A.

Together with the other case w_A<=(l-1)/Q this proves w_A<=(e-1)/Q universally.

If every weight is <=(l-1)/Q, summing gives p>=Ql/(l-1)>Q and

    Q <= p(l-1)/l = l+e-1-e/l <= 2e-2.                       (4)

Otherwise (3) gives p>=Q+3. Hence p>=Q+1 always and e>=ceil(1+Q/2). We will exclude this last boundary in Section 4.

For an additional quantitative check, summing the original agreement identity over inputs and using (2) yields R(1-w_A)<=(p-2)(l-1). Summing over A gives

    R e <= p(p-2)(l-1).                                      (5)

## 3. Exact twofold components and the dual constraint

Suppose p=2l. At every nonzero input there are exactly two types in each bin, whose weights sum to one. For each A its nonzero agreement kernels with other types therefore partition E minus zero. Any partition of the nonzero vectors into proper subspaces has at least Q+1 members: if the largest dimension is at most floor(h/2), count using that maximum; otherwise let its dimension be j>h/2, so every other dimension is <=h-j, and counting vectors outside the largest subspace requires at least q^j others. Thus every agreement degree is at least Q+1.

In a bipartite component, along every edge weights are complementary, and at every input the l pairs give a bijection between the two color classes. Each class has l types, so l>=Q+1. If the component is nonbipartite, the complement equations around an odd cycle force weight 1/2 everywhere.

We need a second, dual restriction. In E direct sum E, take the graphs of all profile maps with their weights, together with the graphs of 0,I and the vertical h-space, each of weight one. The total weight is R+1 and every nonzero vector is covered with weight exactly one. Every ambient hyperplane H likewise contains members of total weight exactly one: counting weighted incidences with its q^(2h-1)-1 nonzero vectors, with contained members contributing R-1 and other members R/q-1, proves this equality. In particular, three weight-1/2 graphs cannot share a nonzero vector or lie in a common hyperplane. For three such graphs A,B,C their span has dimension at most

    3h-j_AB-j_AC-j_BC,

since the intersections C cap A and C cap B are disjoint (there is no common nonzero vector). Therefore

    j_AB+j_AC+j_BC <= h.                                      (6)

The formulas below are all <=Q+1. We may thus assume l<=Q; otherwise they hold. By (2), q^j_AB<=2(l-1)<qQ, so j_AB<=ceil(h/2).

* h=2a: let L=q^(a-1), Q=q^a. The graph of intersections of dimension a is triangle-free by (6), and thus has at most p^2/4 edges. For completeness, in a triangle-free graph on p vertices, deg(u)+deg(v)<=p along each edge; summing and using Cauchy-Schwarz proves the bound. Count the partition kernels at each vertex and sum:

    R-1 <= (p-1)(L-1)+(p/2)(Q-L)
         = l(Q+L-2)-(L-1).

This is Theorem B's even formula. It is <=Q+1 because (Q+1)(Q+L-2)-(R+L-2)=Q(L-1)>=0.

* h=2a+1, a>=2: let L0=q^a, L1=q^(a-1), Q=q^(a+1). Edges with j>=a are triangle-free by (6), and those with j=a+1 form a matching because the kernels at any vertex partition the nonzero inputs. Counting as before,

    R-1 <= (p-1)(L1-1)+(p/2)(L0-L1)+(Q-L0)
         = l(L0+L1-2)-(L1-1)+(Q-L0).

This is the asserted odd formula; it is <=Q+1 since the difference after multiplication is Q(L1-1)>=0.

* h=3: if there is a dimension-two edge, its two endpoints each have exactly Q further dimension-one neighbors by the partition property. Those neighborhoods are disjoint by (6), so p>=2Q+2. Otherwise every vertex has q^2+q+1 neighbors, so p>=q^2+q+2. This gives the stated bound.

The bipartite case already satisfies all these inequalities. This proves Theorem B.

## 4. Excluding the first excess boundary

Let e=ceil(1+Q/2). The high-weight case (3) cannot occur: if Q is even, p<=2e=Q+2, contradicting p>=Q+3; if Q is odd, p<=Q+3 but (3) gives degree>Q+2. Thus (4) applies.

If Q is even, equality in (4) forces l=e and p=2e. If Q is odd and l<=e-1=(Q+1)/2, the middle expression of (4), increasing in l, is at most (Q+2)(Q-1)/(Q+1)<Q, contradiction. Again l=e and p=2e.

Every bound of Theorem B is strictly larger than this e. For even h, put L=Q/q: comparison with (Q+2)/2 follows by the strictly positive difference Q(Q-L). For odd Q compare with (Q+3)/2 instead; the difference is Q^2-QL-Q-L+2>0 using L<=Q/3 and Q>=3. For odd h>=5 the corresponding differences are Q(L0-L1)>0 and Q(L0-L1)-L0-L1+2>0 (the second for q odd). For h=3 the comparison is immediate from the bound ceil((Q+q+2)/2). This contradiction establishes the first asserted gap.

## 5. Stronger all-field even-h bound

Suppose h=2a and e<2(Q+1)/3. By Section 2 all weights are <=(e-1)/Q<2/3. Write w_max for the largest weight and call a type heavy if its weight is >=1-w_max (>1/3); otherwise call it light. Every light type is in a bin of size >=3 at every nonzero input, since even together with the largest other weight it cannot fill a bin of size two.

Let b be the number of light types and g=p-b the number of heavy types. At any input, the number of incidences in bins of size at least three is <=3(p-2l)=3(e-l) (use t<=3(t-2) for t>=3). Therefore

    b<=3(e-l),  g>=4l-2e>=4(Q+1)-6e>0,

using p=l+e>=Q+1.

At any heavy A, (2) precludes intersections of dimension >=a+1: such an intersection would require w_A<=(l-1)/(qQ)<= (e-1)/(qQ)<1/3. Among heavy types the dimension-a agreement edges form a triangle-free graph: three heavy weights have sum >1, so the primal and dual cover properties rule out a common nonzero vector and a common hyperplane; the same span inequality as (6) applies. Some heavy A therefore has at most g/2 heavy dimension-a neighbors. Including every light type, its total number of dimension-a neighbors is at most (p+b)/2<=2e-l. All its other kernels have size <=Q/q. Their union must cover all nonzero inputs, giving

    R-1 <= (l+e-1)(Q/q-1)+(2e-l)(Q-Q/q)
         = Q[(2-1/q)e+(2/q-1)l-1/q]-(p-1)
         <= Q[(3-3/q)e+(2/q-1)(Q+1)-1/q]-Q.

The last step uses l>=Q+1-e and p-1>=Q; the coefficient of l is nonpositive. Substituting e<2(Q+1)/3 gives the strict upper bound Q^2-Q/q, which is <=R-1. Contradiction. Thus e>=ceil(2(Q+1)/3).

## 6. Status and next steps

The earlier Agent 42 proof derived the exact necessary profile equations and resolved the small binary h=3 profiles (including all saturated cases). The present proof uses those equations rather than assuming any model for the low pairs. Its new ingredients are the component-local Fourier weight bound, dual triple-span obstruction, exact twofold Mantel bounds, and the heavy/light decomposition. It does not exclude minimum spread-set profiles or establish full isolated-graph realizability. Independent proof review and external priority assessment remain pending; no original-problem verified count changes. Natural follow-ups: combine the simultaneous high and low restriction equations to exclude the minimum-support case in further dimensions, and strengthen the odd-h general-component bound. 
