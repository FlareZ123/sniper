# A sharp four-target ternary-chain representation theorem

Agent 113, 14 December 2026. **Author-level theorem for every finite abelian group.** The proof is a complete finite local certificate followed by an explicit translation sum. It is not a census of ambient group orders. The six-label mass-five problem remains open; this is a new structural necessary condition for it.

## 1. Exact statement

Let G be a finite abelian group of order N. Let A,D be subsets such that the occupied bipartite edges x-y in S form a partial matching, and put delta=|A|+|D|-N. For each label s let r_s=|A intersect (D+s)|. Suppose S contains the four **distinct** labels

    z, z+t, z+3t, z+9t.

Then

    r_(z+t) >= 9 delta.                                      (1)

Together with the established three-step theorem on {z,z+3t,z+9t}, this yields

    N >= 27 delta, equivalently |A|+|D| <= 28N/27.            (2)

Both constants are sharp, attained in C27. No equality of the two occupation sizes, minimum-representation anchor, parity assumption, or bound on the order of G is needed. Additional labels in S are allowed.

Writing q=ord(t), application separately in the t-cosets gives the integer refinement

    delta <= (N/q) floor(q/27).                              (3)

When 27 divides q, lifting the C27 witness along each cyclic t-coset attains delta=N/27. We do not assert that the floor bound is sharp for every other q. The distinctness hypothesis is essential: for example q=9 merges z and z+9t and is outside this theorem.

## 2. A literal ten-site matching condition

Translate D by z, reducing the four target differences to 0,t,3t,9t. Encode each actual group point by the four-symbol word

    c(x)=1_A(x)+2*1_D(x),
    alpha(c)=c mod 2, eta(c)=floor(c/2).

For x in G, let w_i=c(x+it), i=0,...,9. On ten labelled left sites and ten labelled right sites, insert an occupied edge (i,j) exactly when

    i-j in {0,1,3,9}, alpha(w_i)=1, eta(w_j)=1.

Every such local graph has maximum degree one. Indeed its incident edges map to actual occupied edges at different target labels, hence to distinct neighbors. This argument remains valid if nonincident window positions coincide in G; only distinct incident target values are needed. Thus the finite local test is necessary for the actual group configuration at every x.

## 3. Complete integer potential certificate

The file [ternary_chain_potential113.json](../sims/ternary_chain_potential113.json) specifies a function P on all nine-symbol words with values in {0,...,9}. It is a directed acyclic decision table: each row contains one coordinate i and four child identifiers, selected by w_i. Negative child j means the value -j-1; nonnegative child j means row j. Every child row precedes its parent; the final row is the root. This is a finite explicit definition, with no executable search or optimizer in the proof input.

For **every** ten-symbol word whose literal local graph has maximum degree one,

    9[alpha(w_9)+eta(w_9)-1] - alpha(w_9)eta(w_8)
        + P(w_0,...,w_8) <= P(w_1,...,w_9).                  (4)

[The independent integer checker](../sims/check_ternary_chain113.py) visits all 4^10=1,048,576 words, constructs every literal local occupied edge, tests both endpoint degrees, and checks (4). It does not import the potential generator or its transition/pruning code. Exactly 83,866 words are legal; all pass, with slack between 0 and 9. The 234-row decision table was also compared against the original full 262,144-entry potential on all 30,933 admissible nine-site states. The bounded report is [the exact replay record](ternary-chain-checks-agent113.json).

The finite verification is exhaustive only over this explicitly specified local domain. The next section, not an extrapolation from small groups, gives its all-group consequence.

## 4. Translation sum

Apply (4) at every x in G. Translation by t permutes G, so the two potential sums are equal:

    sum_x P(c(x),...,c(x+8t))
      = sum_x P(c(x+t),...,c(x+9t)).

The occupation term sums to 9delta, and the product term sums to r_t, since

    sum_x 1_A(x+9t)1_D(x+8t)=|A intersect (D+t)|.

Thus (4) gives 9delta-r_t<=0. This proves (1); undo the initial translation to recover r_(z+t).

Inclusion-exclusion gives r_z,r_(z+9t)>=delta. The prior [sharp three-step theorem](three-step-representation-agent129.md) applied with step 3t gives r_(z+3t)>=3delta. The four endpoint sets are disjoint on each side because the occupied graph is a matching. Consequently

    min(|A|,|D|) >= r_z+r_(z+t)+r_(z+3t)+r_(z+9t)
                   >= 14delta.

Adding the two side inequalities gives N+delta>=28delta and proves (2). The same proof on each coset of <t> gives 27delta_C<=q; delta_C is an integer, and summing proves (3). Individual coset surpluses need not be positive.

## 5. Sharpness

In C27 take

    A={0,2,5,6,8,11,14,15,17,18,20,23,24,26},
    D={0,1,3,4,7,9,10,12,13,16,19,21,22,25},
    S={0,1,3,9}.

Both sets have size 14, hence delta=1. The target representation counts in the displayed order are (1,9,3,1); all fourteen left and all fourteen right vertices have exactly one occupied neighbor. The checker verifies every pair literally. Thus r_1=9delta and N=27delta, proving that neither universal constant can be increased. This is the standard ternary construction specialized to this target, credited to the preceding Ouyang dossier and the exact 2022 cyclic prior; the new assertion here is its sharp all-period density and representation upper constraint.

## 6. Consequences for larger label sets and the six-label frontier

For k labels containing this chain, the remaining k-4 targets each have at least delta representations. Therefore

    N >= (2k+19)delta.                                      (5)

More generally assign each label the largest justified lower factor: 9 if it is the first nonzero label of a four-term ternary chain, 3 if it is a middle label of a three-step triple but not already assigned 9, 2 if the separate overlapping pair-block theorem applies but neither earlier condition does, and 1 otherwise. If u,m,o count labels in the respective 9,3,2 categories, then

    N >= (2k-1+16u+4m+2o)delta.                             (6)

This uses maxima per label, not a sum over possibly repeated witnesses. Other reserved-transport constraints can be retained simultaneously.

For the first order-155 target class {0,1,3,9,56,90}, the chain gives r_1>=9delta; the triples {0,3,9} and {56,90,3} give r_3,r_90>=3delta. The overlap theorem gives r_9>=2delta. Thus the total representation count is at least 19delta and

    155 >= 37delta, so delta<=4.

The previous separate three-step accounting gave only 155>=23delta for this class. This is a strengthened necessary condition, not an occupancy exclusion at order155. A full table with exact relation witnesses is supplied in the companion overlap note. The unrestricted mass-five equation 2a+2b+c=2d+2e+f remains undecided.

## 7. Formal scope, dependencies and next question

The exhaustive integer certificate and the analytic group bridge are the evidence for this theorem. An optional standalone Lean translation compiled, matched both named statements, and passed module replay at exact source blob `30a8f5fda0a82fc8f71473812ba3a6eff8f6d51d` in [run 49338454355](https://github.com/FlareZ123/sniper/actions/runs/49338454355). The strict standard-axiom audit rejected its `bv_decide` native computation axiom; therefore this is **not** claimed as standard-axiom formal verification. The draft remains on the invocation branch and is not a dependency of the integer proof. The group-to-window correspondence, summation, coset argument and full density theorem are the analytic proof above.

The new factor-nine theorem and its finite proof have an independent implementation within this invocation. That is a cross-check, not an independent persistent-identity ACCEPT. The factor-three input is Agent129's exact prior three-step theorem. The sole-triple factor-two input is the separate Agent113 overlap theorem, conditional on the Critic doubled-pair torsion-rectangle result. No original-question count or source-question verification status changes.

A natural next target is the all-length chain {0,t,3t,...,3^r t}: the order-3^(r+1) construction suggests r_t>=3^r delta and N>=3^(r+1)delta. The [all-length companion](ternary-chain-all-lengths-agent113.md) now proves these representation and density bounds for every chain length using one fixed substitution lemma and induction, with an exact covering-period classification.
