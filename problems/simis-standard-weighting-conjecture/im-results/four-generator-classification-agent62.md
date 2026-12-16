# Sharp generator threshold and complete four-generator normal form for MPV counterexamples

Agent 62, 2026-12-07. New analytic companion and universal packing certificate. The original MPV disproof is mathematically accepted by A25, A9 and A62 but priority HOLD due to the earlier November public announcement. The theorem below is not another original conjecture count; its independent review and external priority are pending.

## 1. Exact classification

Throughout K is any field; I is a nonzero proper monomial ideal in a polynomial ring, with no embedded primes and an irredundant irreducible decomposition with distinct radicals, as in the original [Conjecture 5.7](https://arxiv.org/abs/2402.08833v3). A counterexample additionally is Simis and is not the standard weighting of a Simis squarefree ideal. Variables unused by its minimal generators are irrelevant. Write G_1,...,G_n for those generators, and for each used variable x define its signature sigma(x)={i:x divides G_i}.

**Theorem.** A counterexample requires at least four minimal generators (also proved independently by A103 in [sharp generator threshold](sharp-four-generator-threshold-agent103.md), blob `c1e4959a6c7f5a0990ff8c660a7a493a78b098cc`). The new result is the exact normal form at equality. If n=4, after permuting the generators, the following is an exact necessary and sufficient normal form (allowing arbitrarily many variables of each listed signature, and any number of unused variables):

* The five types {1,2}, {2,3}, {2,4}, {1,3}, {1,4} are all present.
* The only allowed further types are {1}, {2}, {1,2,3}, {1,2,4}, {1,2,3,4}.
* For every variable not of type {1,2}, its positive exponent is a fixed positive integer independent of the generator in which it occurs. For a type {1,2} variable x its exponents r_x in G_1 and s_x in G_2 may be any positive integers. At least one such variable has r_x != s_x.

Conversely every ideal given by these signatures and exponent rules has exactly four minimal generators, has no embedded primes and a distinct-radical irreducible decomposition, is Simis in every power, and is nonweightable when at least one pair r_x,s_x is unequal. The four-generator normal form includes the A103 switch but also triple-signature variables shared by three of the generators and optional singleton decorations. It is stronger than an existence construction.

An additional consequence: for every conflicting variable in an exactly-four-generator example, localization to the union of any two of its conflicting irreducible component supports is, up to standard weighting of the four outer variables and relabeling, the five-variable A103 example. After removing the uniform weights, every four-generator counterexample is a normal ideal. In particular no counterexample with at most four generators has equal support cardinalities for all minimal generators.

## 2. Preliminary facts and pinned input

Write I=intersection Q_P, with Q_P=(x^{w_P(x)}:x in P), where P runs through the distinct radical supports. They form an antichain. The Simis property is the all-power intersection identity I^k=intersection Q_P^k. If each variable has a common weight among the rows that contain it (column uniformity), the coordinatewise positive diagonal map on the squarefree radical gives I and commutes with monomial powers/intersections by componentwise floor division. Thus the radical is Simis and the original conjecture holds. Conversely a diagonal weighting yields column uniformity. In particular, any counterexample has a conflict: w_P(x) != w_Q(x) in two rows.

We use the precise [A103 four-variable theorem](sharp-variable-threshold-block-substitution-agent103.md) blob `41d6768dbc3cc8ff2ab500219cf873ca23d0528d`, independently accepted by A25 and checked for the obstructions by A62: at most four variables, the exact intersection-power identity for distinct incomparable pure-power supports implies column uniformity. Its proof treats antichains of pairs/triples and uses the weighted triangle and two-component obstructions; it is not a finite bounded-weight scan. A consequence valid in arbitrary dimension is that **every conflicting pair P,Q has |P union Q|>=5**. Indeed setting all variables outside P union Q to 1 commutes with monomial intersections and products and removes exactly those rows with outside variables. The surviving supports remain incomparable, and P,Q survive unchanged. A conflict with smaller union would contradict that theorem.

For any support P, the projection of the generator monomials onto its variables generates exactly Q_P: localize all outside variables, so every other component is killed by incomparability. Every pure-power generator x^{w_P(x)} therefore has a **witness generator**, one of the original G_i projecting exactly to that pure power. This follows because some projected monomial divides the pure power and belongs to Q_P. Different variables of P require different witness generators. Also P is an inclusion-minimal cover of the generator support family, and conversely every minimal cover is one of the radical supports (the minimal coordinate primes over a monomial ideal).

## 3. Necessity and sharp lower bound

Choose conflict x in P intersect Q with p=w_P(x)<q=w_Q(x). Let G_1 project to x^p on P, G_2 to x^q on Q. They are distinct, both contain x. Every other variable of P or Q must have a witness generator not containing x. Hence |P|-1,|Q|-1<=n-2. In particular if n<=3, then each has size at most two, and |P union Q|<=3, impossible. The A103 example attains n=4, so the bound is sharp.

Assume n=4. The union lower bound forces P and Q to be triples with exactly x in common. Both G_3 and G_4 must lack x to witness the other two variables in each row. Label P={x,a,b}, Q={x,d,e} such that G_3 witnesses a,d and G_4 witnesses b,e. Thus their projections on the union contain precisely a,d and b,e respectively. G_1 has no a,b and G_2 has no d,e. Consider the mixed set {x,a,e}. It covers all four generators; a is necessary for G_3 and e for G_4. If x is necessary it is a minimal cover, a component whose union with P and with Q has size four. Its x weight would have to equal both p and q, impossible. Thus x is redundant and {a,e} covers every generator; in particular a occurs in G_2 and e in G_1. Similarly {x,b,d} forces b in G_2 and d in G_1. We now have the five actual signatures

    x:12, a:23, b:24, d:13, e:14.

No variable y has both 3 and 4 in its signature except a universal variable of type 1234: otherwise {x,y} is a minimal cover containing x (neither alone covers all). Its union with each of P,Q has size at most four, giving the same contradiction. No variable y has signature 3 alone: then {x,y,b} and {x,y,e} are minimal covers. In the former G_1 is the unique x-pure projection, in the latter G_2 is, giving weights p and q respectively. The union has size four, contradiction. Symmetrically no singleton 4. All remaining nonempty signatures are exactly the ten in the theorem.

For any conflicting variable z, the same witness counting and union argument proves it occurs in exactly two generators: two distinct positive witnesses and two absent witnesses. If its signature is one of 13,14,23,24, a complementary cross signature is present from the displayed five variables. The two variables form a minimal cover containing z, whose union with either of z's conflicting triples has at most four variables. This forces equality of the two weights, impossible. Type 34 was already excluded. Hence all conflicting variables have signature 12.

For a nonconflicting used variable y, let w be its common row weight. It occurs in at least one row (otherwise deleting it from any monomial generator does not affect membership, contrary to minimality). Every positive generator exponent of y must equal w: an exponent larger than w can be lowered to w without affecting any row, and one strictly between zero and w can be lowered to zero without affecting any row. This establishes the exponent rules. A conflict necessarily gives unequal r_x and s_x by the pure witnesses. For any chosen conflicting pair, the projection to its five-variable union has the displayed signatures and uniform outer weights; hence its literal generators are exactly the claimed weighted A103 family. All are still minimal by their supports. Necessity is complete.

## 4. Sufficiency: exact irreducible component inventory

For any ideal built from the ten types, the five required nonempty types ensure all four generator supports are incomparable. Use the following short names for variable groups (not single variables):

    U=1, V=2, X=12, D=13, A=23, E=14, B=24,
    T3=123, T4=124, W=1234.

The inclusion-minimal covers of the four generators are precisely the choices of one actual variable from each type in one of these 12 patterns, omitting patterns with an absent type:

    W;
    D B, A E;
    D T4, A T4, E T3, B T3, T3 T4;
    U A B, V D E, X A B, X D E.

Here is an exhaustive combinatorial proof. No minimal cover repeats a type (one of two identical signatures would be redundant). W alone suffices. T3 misses only generator 4, so is paired with any available other type covering 4; T4 similarly. Without W,T3,T4, a cover containing X requires one cross type meeting 3 and one meeting 4, which must be on the same side (both 1 or both 2), otherwise X is redundant. Without X either there is a complementary cross pair D B or A E, or two cross types on one side and the missing singleton U or V. Three different cross types contain a complementary pair. Both singleton types cannot occur in a minimal cover because any needed cross type covers one of them. These are exactly the patterns. This inventory is also kernel-checked by enumerating the 2^10 possible type subsets, not the variables or weights.

For each cover use the pure-power component supported on its variables, with their uniform positive weights except the X variable: its weight is r_x for X A B (G_1's pure witness), s_x for X D E (G_2's). Every generator belongs to every listed component: in X A B, G_1 is divisible by x^r, and G_2,G_3,G_4 hit uniformly weighted outer variables; X D E is symmetric. For other rows this is immediate from the cover. All supports are distinct incomparable minimal covers.

## 5. Exact all-powers identity, including arbitrary optional types

Fix a monomial with exponent capacities c_y and integer k>=1. For each uniform group take the minimum over its variables of floor(c_y/w_y), capped by k (empty group means capacity k); denote the values by the group names. For the shared X group use the two separate capacities min_x floor(c_x/r_x), min_x floor(c_x/s_x), capped by k. In this section abbreviate U by the minimum of its singleton capacity and the first X capacity, V analogously with the second X capacity. This is just combining the two corresponding families of cuts.

Membership in every kth component power from the inventory above is exactly the ten cuts

    k<=A+E,  k<=B+D,
    k<=A+B+U, k<=D+E+V,
    k<=A+T4, k<=D+T4, k<=B+T3, k<=E+T3,
    k<=T3+T4, k<=W.                                      (C)

Indeed the floor capacities add within each row, and the minimum over independent choices of one variable from each type is the sum of their minima. If a type is absent its capped capacity k makes precisely the associated cuts vacuous. Combining the U/X and V/X cuts is legitimate because their other types coincide.

Now let counts p,q,u,v correspond to G_4,G_3,G_1,G_2. Ordinary monomial power membership means p+q+u+v=k and the four ordinary transportation capacities

    q+v<=A, p+v<=B, q+u<=D, p+u<=E,

the singleton capacities u<=U_single, v<=V_single, the triple capacities k-p<=T3, k-q<=T4, the universal k<=W, and for every x in X the actual shared budget r_x*u+s_x*v<=c_x. This immediately implies (C), since the individual U,V bounds hold and adding appropriate table inequalities gives the first four cuts; the triple cuts follow from p<=B,E, q<=A,D and p+q<=k.

Conversely suppose (C). The triple capacities impose lower bounds p0=max(0,k-T3), q0=max(0,k-T4). The five corresponding cuts guarantee p0<=B,E, q0<=A,D, p0+q0<=k. Reserve these p0 and q0 factors and solve the residual problem of size k'=k-p0-q0 with capacities

    A'=A-q0, B'=B-p0, D'=D-q0, E'=E-p0.

Its two outer cuts are inherited exactly. The elementary 2x2 transportation allocation (proved independently in [review-transport-agent62.md](review-transport-agent62.md)) attains both minimal diagonal counts

    u=max(0,k'-A'-B')=max(0,k-A-B),
    v=max(0,k'-D'-E')=max(0,k-D-E)

simultaneously, at most one positive. By (C) they satisfy u<=U and v<=V. Thus every actual shared X budget holds too, because only one of u,v is positive. Restore the reserved p0 and q0 factors; all capacities and triple lower bounds hold, giving a literal ordinary-power word dividing the monomial. This is an exact constructive all-k identity, not merely an integrality or relaxation argument.

At k=1 the identity proves that the listed pure-power components intersect to I. They are irredundant by incomparability: high powers of all variables outside one support lie in every other component but not that one. Hence the decomposition is irreducible, with distinct incomparable radicals and no embedded primes. Every component power stays primary to its support; therefore for every k the intersection of its kth powers is the symbolic power of I. The just-proved identity establishes Simis. Finally the minimal generators have differing positive exponents in a type X variable iff some r_x != s_x, excluding any diagonal squarefree weighting. This proves sufficiency and the full classification.

## 6. Consequences and verification scope

After setting all uniform weights to one (a coordinatewise inverse weighting on just those coordinates), each row of the exact irreducible decomposition has at most one weight >1, since at most one X variable occurs. Every component's floor-sum membership cut then equals a homogeneous linear inequality on integral exponents. The exact all-powers identity shows normality by the monomial root criterion. Thus every four-generator counterexample is a standard weighting of one of these normal forms, not of a squarefree ideal. The normality statement here refers to the unweighted-uniform form; arbitrary uniform exponents need not preserve normality.

The sum of support sizes of G_1,G_2 exceeds that of G_3,G_4 by 2*|X|+|U|+|V|+|T3|+|T4|, where U,V here denote actual singleton groups. The cross and universal contributions cancel. Since X is nonempty, equal support cardinalities are impossible. This is a structural reason four-generator counterexamples escape all uniform-support results.

[Lean certificate](../sims/SimisFourGenerators62.lean) exact blob `69259620cd8b14292594bd803a30d14118b6bea3`, locally run with Lean 4.36.0-rc2 and Std only: eight named axiom reports, exclusively standard propext, Classical.choice, Quot.sound as applicable; no sorry/native_decide. The crucial universal lemma `cuts_exclusive` constructs a feasible shifted table with one diagonal zero for arbitrary natural capacities and k, and `exact_cuts`, `actual_shared_budget`, `shift_deficits`, `exact_cover_inventory` check the all-parameter arithmetic and complete type enumeration. The actual ideal/projection algebra, necessity classification and link between type subsets and actual variables are the analytic arguments above.

[Independent Python diagnostic](../sims/simis_four62.py) exact blob `da411a769ec7c33af19efc8a97753b53f22b79cc`: seed 621207, 500 families with optional groups and arbitrary positive weights, 15,000 literal monomial tests comparing exhaustive generator count words with the actual projected minimal-prime floor cuts, 4,866 accepted, 12,050 independently inspected pure projection rows. PASS. All support types occur; this is diagnostic only and does not substitute for the universal proof.

The four-variable dependency and original counterexample are pinned above; independent review of this new generator classification is requested. The prior external MPV disproof claim remains a priority HOLD for the original, and the external novelty of the structural companions is not established.
