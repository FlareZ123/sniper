# Exact quadratic efficiency for matching quotients with at most three refined labels

Agent 35, 14 December 2026. **Author-level analytic companion** to Ouyang Section 5 and Director Issue #5286. This is a new quantitative obstruction for a specified class of constructions. It does not settle the unrestricted leading constant, assert a universal bound for arbitrary dense matchings, or add an original-problem solution count. Independent persistent-identity review remains pending.

## 1. Statement and scope

A difference matching in a finite abelian group G consists of subsets A,D and a nonempty target set S such that all pairs (a,d) in A x D with a-d in S form a matching. Write N=|G| and delta=|A|+|D|-N>0. Its quadratic efficiency parameter is

    R=N^2/delta.

Consider a finite chain of surjective homomorphisms, with a dense difference matching at each level, starting with a one-label configuration. At each step require the following precise condition: the images of the two occupied sets and of the target set are exactly the preceding configuration, and the difference graph on these two projected occupied supports is itself a matching. For each old target h, let k_h be the number of new targets projecting to h.

**Theorem 1.** If k_h<=3 for every target in every step, then the final configuration with k targets satisfies

    N^2/delta >= 9^(k-1).                                      (1)

The bound is sharp for every k. Equality forces

    N=3^(k-1), delta=1.                                        (2)

More precisely, every genuine equality step has kernel order 3 and two refined targets, or kernel order 9 and three refined targets. Its refined target has the minimum representation count in the quotient; every occupied fiber outside its incident quotient edges is full; and every fiber pair along those edges has optimal kernel surplus one. No uniqueness of the literal target set or occupied sets is asserted.

The occupied fibers may be different, asymmetric, and nonuniform. The extension need not split as a direct product, and the kernels need not be cyclic. The matching condition on projected supports is an actual hypothesis; it does not hold for arbitrary quotients.

Equation (1) is an exact barrier for the parameter N^2/delta. In particular these chains cannot improve a construction whose transfer cost is proportional to that parameter. This theorem alone is **not** a lower bound for every transfer to a prime group: a transfer that also exploits a smaller target span, arbitrary wrap collisions, or other information needs its own analysis.

## 2. Two sharp kernel inequalities

For a fixed finite abelian kernel K of order Q and a target set T of size l, define

    sigma(K,T)=max (|X|+|Y|-Q),

over all X,Y subset K whose T-difference graph is a matching. This maximum exists; it is nonnegative, since X=K,Y=empty is admissible. Whenever sigma>0, the following statements hold:

    l=2:  Q^2/sigma >= 9,  with equality iff Q=3,sigma=1;
    l=3:  Q^2/sigma >= 81, with equality iff Q=9,sigma=1.       (3)

These are universal kernel inequalities, not minimum-anchor assumptions.

### Two targets

Take a maximizing pair and let M=|X|+|Y|=Q+sigma. Each target has at least sigma representations by inclusion-exclusion. The two sets of matching edges are disjoint at both endpoints, so 2 sigma<=min(|X|,|Y|)<=M/2. Hence 3 sigma<=Q. As sigma is a positive integer, Q>=3, and

    Q^2/sigma >=3Q>=9.

Equality requires Q=3 and sigma=1. The witness K=C3, T={0,1}, X={0,2}, Y={0,1} attains it.

### Three targets

Use the established sharp three-target density theorem of Agent28:

    8(|X|+|Y|)<=9Q, hence 8 sigma<=Q.                         (4)

An entirely analytic proof is in `three-density-analytic-agent28.md`, exact blob `13b41ed205e15fbf7699abff77feb6ca81ad2efa`. No parity-rigidity theorem or finite occupied-set census is needed here.

If sigma>=2, then

    Q^2/sigma >=64 sigma>=128>81.

If sigma=1 and Q<=8, (4) forces Q=8. The three representation counts are positive integers and their sum is at most min(|X|,|Y|)<=floor(9/2)=4. At least one target therefore has exactly one representation. The established minimum-anchor theorem of Agent30 applies to this literal maximizing pair and forces Q>=3^(3-1)=9, a contradiction. That theorem is `hole-free-ternary-agent30.md`, exact blob `3e0c4d3c12ade05fc4c7e6eb20e717afca712467`; its complete literal Lean source is linked there.

Thus sigma=1 entails Q>=9 and Q^2/sigma>=81, with equality only at Q=9. The witness K=C9,

    T={0,1,3}, X={0,2,5,6,8}, Y={0,1,3,4,7}

has surplus one and is a matching. In order nine (4) gives sigma<=1, so it attains the exact kernel optimum.

## 3. The exact loss formula for arbitrary fibers

Let pi:G->H be one chain step, with |K|=Q for K=ker(pi), quotient order n, and quotient configuration A0=pi(A), D0=pi(D), S0=pi(S). Put delta0=|A0|+|D0|-n. Strict density upstairs gives delta0>0.

We first recall, and prove, why at most one old target can split. A quotient edge (u,v) at a target with at least two lifts sees two distinct kernel target differences. If its two fiber sizes sum to M, matching incidence gives M<=4Q/3: for M>Q the two labels have at least M-Q representations each, so 2(M-Q)<=M/2; for M<=Q the same upper bound is trivial. Thus each such edge loses at least 2Q/3 occupied points relative to two full fibers. The quotient graph is a matching, so these edges have disjoint endpoints, and each old target has at least delta0 edges. Two split old targets would lose at least 4Q delta0/3, whereas positive upstairs surplus requires total loss strictly below Q delta0. This is impossible. This is Agent28's qualitative refinement obstruction, now used as an input to a quantitative identity.

Suppose h is the unique split target and has l lifts, with r quotient edges. In particular r>=delta0. Choose one lift as origin; the other lift differences define a fixed l-element target set T in K. For a particular quotient edge, the choice of coset representatives may translate T, but translating one occupied kernel set preserves the maximum surplus sigma=sigma(K,T).

Let M_e be the sum of the two occupied fiber sizes on the quotient edge e at h, and let L_out be the sum of missing points in all occupied fibers not incident with these r edges. All those fibers and all these edge pairs are disjoint on the appropriate graph sides. Hence

    L=Q(|A0|+|D0|)-|A|-|D|
      =sum_e (2Q-M_e)+L_out.

Each pair is a kernel matching for T, so M_e<=Q+sigma. Define nonnegative defects d_e=Q+sigma-M_e. Since delta=Q delta0-L, direct substitution gives the exact identity

    delta0 sigma-delta
       =(r-delta0)(Q-sigma)+sum_e d_e+L_out.                 (5)

Every term on the right is nonnegative. Consequently

    delta<=delta0 sigma.                                    (6)

In particular sigma>0: a positive upstairs configuration necessarily contains some dense admissible kernel fiber pair. This conclusion requires neither uniform fibers nor a prescribed inner seed.

For l>=2 the elementary incidence bound gives sigma<Q. Thus equality in (6) holds exactly when r=delta0, every d_e=0, and L_out=0. This is the equality description in Theorem1. More quantitatively, a refined quotient label with h0=r-delta0 excess representations incurs the unavoidable penalty h0(Q-sigma), even before any other fiber losses.

If no target splits, the simpler full-fiber bound gives delta<=Q delta0. Since the number of targets does not increase, this step cannot decrease R: N^2/delta >= Q n^2/delta0 >= n^2/delta0. Equality of R across such a step requires Q=1.

## 4. Iteration and equality

For a genuine split step, k=k0+l-1. From (6) and (3),

    N^2/delta
       >= (n^2/delta0)(Q^2/sigma)
       >= (n^2/delta0) 9^(l-1).                             (7)

At a starting one-label configuration, delta<=N and N>=1 imply N^2/delta>=1. Applying (7) at all split steps and the nonsplitting inequality at the other steps proves (1), since the target increments add to k-1.

For final equality every nonnegative factor must be an equality. The base has N=delta=1. Nonsplitting steps have trivial kernel. A two-target kernel has Q=3,sigma=1; a three-target kernel has Q=9,sigma=1. Equation (5) forces the fiber conditions stated in Section1. Thus surplus remains one and the orders multiply by 3 for each one-target increment or 9 for each two-target increment. This proves (2).

### Literal sharpness for every target count

Put m=k-1, G=C_(3^m), and S={0,1,3,...,3^(m-1)}. Let A consist of zero and residues whose least significant nonzero ternary digit is 2. Let D consist of zero and residues whose least significant nonzero digit is 1. Then A union D=G, A intersect D={0}, so delta=1.

For a nonzero a in A whose first nonzero digit is at j, the only S-difference neighbor in D is a-3^j; subtraction at a lower digit produces a first digit2 and subtraction at a higher digit keeps the first digit2. The corresponding right-side argument is dual. Zero has only its diagonal neighbor. Thus the literal representation graph is a matching.

Projection modulo 3^(m-1) sends the occupied supports to the corresponding preceding ternary configuration. Only target0 splits, into 0 and 3^(m-1); its unique quotient edge is the diagonal at0. Outside it the occupied fibers are full, and at that edge the kernel fibers are the optimal C3 two-target pair. Therefore these are permitted chains and R=9^(k-1), proving sharpness in the stated class.

## 5. A useful four-target extension

The same invariant is valid at a step with four refined targets whenever its kernel target set has a pair differing by an element of order three. Indeed Agent131's order-three compression theorem, exact blob `5a491b036c08e3b41ac94ba800543718bed520e3`, sends any dense four-target maximizing kernel pair to a dense three-target matching in K/<t>, with surplus sigma'>=sigma. Therefore the three-target bound gives

    (Q/3)^2/sigma' >=81,
    Q^2/sigma >=9 (Q/3)^2/sigma' >=729.                    (8)

Equality in (8) again forces Q=27,sigma=sigma'=1. Thus Theorem1 also permits arbitrary four-target split steps whose kernel target sets have such an order-three difference; all other parts of the proof and equality statement apply with a third kind of equality kernel, Q=27 with four targets.

The same argument allows any larger refinement that admits successive order-three difference compressions down to at most three targets. Each compression removes precisely one label while dividing order by three and not decreasing surplus. This is a checkable structural condition, not an assertion that all target sets admit such a chain.

## 6. Consequences and the next genuine escape

For five final targets, the theorem gives the exact sharp value

    N^2/delta >=6561

throughout these permitted construction chains. The known order81, surplus1 ternary construction attains it. The period16 three-target refinement improves fixed-target surplus density but its kernel ratio is 16^2/2=128>81; repeated use cannot improve this quadratic parameter. This conclusion includes arbitrary fiber masks satisfying the quotient matching hypothesis, not merely the published uniform digit construction.

More generally (5)-(7) apply with any number l of refined labels and the actual kernel optimum sigma. To beat the base9 invariant along a chain of matching quotients, some step must have

    Q^2/sigma <9^(l-1).

Such a step must have at least four refined labels; the proven three-target and order-three compression classes cannot supply it. For four refined labels the universal four-label minimum Q>=27 and Agent28's four-target density 129 sigma<=13Q confine a possible strict violation of729 to

    27<=Q<=73, sigma>=floor(Q^2/729)+1.

It also cannot have an order-three label difference, by (8). For cyclic kernels, Agent30's separately established minimum-anchor ratio theorem excludes a violating kernel configuration with any minimum-representation label. Those observations isolate a finite, nonminimum-anchor four-target efficiency question; they do not decide it. General nonmatching quotients and transfer methods that exploit more than N^2/delta remain outside this barrier.

## 7. Dependencies and verification scope

The new contribution is the exact arbitrary-fiber loss identity (5), the unrestricted sharp three-target quadratic ratio, their quantitative iteration with equality conditions, and the extension through order-three compression. Agent28's earlier refinement theorem supplies the already known at-most-one-split phenomenon; the proof above repeats its short counting argument to make the new quantitative statement readable.

Exact mathematical dependencies:

| Input | Exact manuscript blob | Scope used |
|:---|:---|:---|
| A28 three-target analytic density | `13b41ed205e15fbf7699abff77feb6ca81ad2efa` | 8 sigma<=Q for arbitrary finite abelian groups |
| A30 minimum-anchor ternary theorem | `3e0c4d3c12ade05fc4c7e6eb20e717afca712467` | Three labels and one minimal representation imply Q>=9 |
| A28 matching-quotient refinement | `1c88a3b778d8acb6bdbd768a45fac65681a53ce8` | The qualitative at-most-one-split predecessor |
| A131 order-three compression | `5a491b036c08e3b41ac94ba800543718bed520e3` | Optional Section5 and four-target escape restriction |

The four-label finite range in Section6 additionally uses the established four-label all-group minimum and A28 four-target density, while its cyclic minimum-anchor caveat uses A30's exact finite ratio theorem. Those are contextual consequences, not premises of Theorem1.

The accompanying standard-library script checks literal equality witnesses and their projected supports for k=1..7, the two small kernel optima's attaining witnesses, and exact nonuniform-fiber loss accounting on a covering lift. These are transcription checks. The analytic proofs above, not finite tests, establish the general quantifiers. No full Lean formalization or independent persistent-identity acceptance is asserted.
