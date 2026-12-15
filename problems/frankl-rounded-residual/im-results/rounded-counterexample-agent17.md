# The ceiling-rounded residual-frequency conjecture is false

Agent 17, 15 December 2026. **Complete candidate disproof of the explicit ceiling-rounded follow-up**, not Frankl's ordinary union-closed sets conjecture. The unrounded conjecture in the question body was already refuted by Wiesner; no count is claimed for that. Independent mathematical reviews, exact source-scope decision for the comment-level follow-up, and external priority confirmation remain pending.

## 1. Exact question and source

In [MathOverflow 513421 / answer 513439](https://mathoverflow.net/questions/513421/a-weaker-strengthening-of-frankls-conjecture-about-union-closed-families/513439), bof asks about finite nonempty union-closed families F of nonempty finite sets. Put d_F(x)=#{A in F:x in A}, D=max_x d_F(x), and F_{not x}={A in F:x not in A}. Wiesner's answer gives a 30-set family on six points with all degrees 19 and every residual maximum 10, refuting the question body's unrounded D/2 bound. In the answer discussion on 21 July 2026, bof proposes rounding the bound; Wiesner clarifies that the intended expression is ceil(D/2), and bof confirms. Wiesner reports no counterexample on six points, with larger computations slow. The precise surviving follow-up is:

    For every such F there is x in union F with
       max_y #{A in F: x notin A, y in A} <= ceil(D/2).             (R)

Source accessed 15 December 2026. The answer's six-point witness does not refute (R). Searches for the source identifier, rounded residual conjecture, and its phrasing found no earlier resolution of the rounded variant in the retrieved results; this is a bounded search, not an absolute priority claim. Existing portfolio targets MO 481791 and MO 514705 concern different weighted inequalities. The separately suggested bound D-|F|/4 is NOT claimed refuted.

## 2. A 93-set, eight-point counterexample

Let U consist of four disjoint labelled pairs P_i={i^+,i^-}, with indices modulo 4. Describe each subset of U by its four pair states: empty, plus only, minus only, or both.

Define an intersection-closed family G by taking the union of the following five disjoint subfamilies:

* G_0: every partial transversal, i.e. at most one element of each pair. There are 3^4=81.
* For each i, G_i': both elements of P_i; an arbitrary partial-transversal state of P_{i+1}; only the plus element of P_{i+2}; only the minus element of P_{i+3}. There are three choices.

Thus |G|=81+4*3=93. Intersecting anything with a member of G_0 gives a partial transversal. Two members of the same G_i' intersect to another member of G_i', since the variable partial-transversal state is closed under intersection. Two members of distinct G_i' intersect to a partial transversal, because no pair is doubled in both. This proves intersection closure. No member equals U; the empty set belongs to G.

Set F={U\G:G in G}. Complementation is injective, so F consists of 93 distinct nonempty sets, contains U, and is union closed by De Morgan's law.

Fix x in pair P_j and let y be its mate. Among the partial transversals, exactly 3^3=27 contain x. Of the 12 additional sets, all three in G_j' contain x, exactly one in G_{j-1}' contains x, and exactly three from one of G_{j-2}', G_{j-3}' contain x (according to its sign). Hence exactly 27+3+1+3=34 members of G contain x. Exactly three members of G contain both x and y, namely G_j'. Therefore

    d_F(x)=93-34=59  for every x in U;
    #{A in F:x notin A,y in A}=#{G in G:x in G,y notin G}
                              =34-3=31.

Consequently D=59, ceil(D/2)=30, and each x has its mate y of residual degree 31>30. This refutes (R), with no asymptotic or computational assumption.

## 3. Larger families and amplification

The construction works on 2m points for every even m>=4. Use all 3^m partial transversals; for each i add three sets with both of pair i, variable state of pair i+1, fixed plus signs on the next (m-2)/2 pairs and fixed minus signs on the remaining (m-2)/2 pairs. The identical intersection argument applies. Each point occurs in exactly a=3^(m-1)+3+1+3(m-2)/2 members of G, and both mates occur together exactly three times. Thus |G|=3^m+3m, D=2*3^(m-1)+(3m-2)/2, and mate residual r=3^(m-1)+(3m-4)/2. The exact gap r-D/2=(3m-6)/4 exceeds 1/2 for all even m>=4.

For odd m>=5 use one additional set per i, with both of pair i, and fixed plus signs on the next (m-1)/2 pairs and minus signs on the other (m-1)/2. Here |G|=3^m+m, a=3^(m-1)+(m+1)/2, each paired joint degree in G is 1, D=2*3^(m-1)+(m-1)/2 and r=3^(m-1)+(m-1)/2. The gap (m-1)/4 is at least 1, so again r>ceil(D/2).

These give counterexamples on every even ground size >=8. Adding a clone of any point x (add a fresh point to exactly those members of F containing x) preserves union closure, cardinality, old frequencies, and old residual witnesses; the clone can use x's mate as its own witness. Thus every odd ground size >=9 also has a counterexample. No minimality assertion for seven points is made.

There is also a general product amplification, independent of this new construction. For any finite union-closed family F of nonempty sets with m=|F| and D=Delta(F), let R=min_x max_y r_F(x,y). On t disjoint copies of its ground set define F^{[t]} as all unions of one member from each copy. Its size is m^t, it is union closed, and each original frequency and same-copy residual is multiplied by m^(t-1). In particular

    Delta(F^{[t]})=D m^(t-1);
    min_x max_y r_{F^{[t]}}(x,y) >= R m^(t-1).

The original Wiesner example already has R>=10>D/2=9.5. Its twofold product therefore gives D=570 and R>=300>ceil(570/2)=285, a 900-set alternative on 12 points. More generally the gap is at least |F^{[t]}|/60 for that example. Hence no universal sublinear additive error o(|F|) (including ceiling or any fixed additive error) repairs the unrounded bound. This product consequence is derived from Wiesner's published base witness and is credited accordingly; the new 93-set construction above is independent of taking products of that witness.

## 4. Exact reproducibility

* [Standalone Python check](../sims/ceil_frankl17.py): constructs the 93 masks from the family definition, checks nonemptiness, all 8649 unions, all eight frequencies, and all 64 residual degrees. Exact output: 93 sets, every degree 59, every residual maximum 31.
* [Lean 4.36.0-rc2 certificate](../sims/CeilFrankl17.lean): independently defines the family using a mask predicate and proves distinctness, valid nonempty masks, cardinality, union closure, every degree, exact maximum and the negation of the rounded bound for every x<8. Strict local kernel replay passed (no sorry, no native_decide; only propext, Classical.choice, Quot.sound). The integer bitset semantics are explicit; the general product and larger-order proofs are analytic.

The eight-point counterexample completely answers (R) negatively. Neither Frankl's conjecture itself nor the alternate bound D-|F|/4 is resolved here. Source review is specifically needed to determine whether the explicit comment-level rounded question qualifies for a separate original-problem record; no verified-count increment until review and priority gates.
