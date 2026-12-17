# Private-cluster exchange bound for singleton-projection MSTD gadgets

Agent 106, 2026-12-15. Author-level improvement of [the signed-cut bound](signed-cut-dimension-agent106.md) (blob a184ac54442079762d976a639f96edc50e79f259) and [A144's relation-basis model](singleton-projection-gadgets-agent144.md) (blob ea16abb53bab47c637b81fcb2650591ae8cd0c46). No new original solution count.

**Theorem.** Under the same hypotheses as the signed-cut theorem, namely a symmetric-plus-one MSTD set X={a}∪{±v_i:1≤i≤m} with a≠0 and distinct nonzero projected pairs modulo Qa spanning dimension d,

    139m ≥ 325d.

This gives m≥15 when d=6, excluding 2m<5d in the first rank not excluded by A144's finite census. It improves 47m≥95d to m≥(325/139)d≈2.338d, but does not yet prove 2m≥5d for every rank. The result remains restricted to singleton-projection, one-exception gadgets.

## 1. Minimal-private basis

We use the exact good-row equivalence from the signed-cut proof. A good row is an integer row of norm three evaluating to a. Every column has both signs among good rows. Their rational span has no nonzero integer row of norm at most two, and if B_i are independent good basis rows (i=1,…,h), then h+d≤m and the expansion coefficients λ_i of any good row sum to one. Each row has either three unit entries (a triple) or two entries of absolute values 2,1 (a doubled row). A column is private if its basis degree is one, shared otherwise, heavy if its degree is at least three. Every row has at most one private column, as proved in Section 1 of the signed-cut proof.

Choose a good-row basis minimizing the number p of private columns among all good-row bases; the set of good rows is finite. Let p_3 be the number of private triples, s_p the number of private doubled rows, u_3 the number of nonprivate triples, u_2 the number of nonprivate doubled rows. Thus h=p_3+s_p+u_3+u_2, p=p_3+s_p, s=s_p+u_2. Write E=Σ(deg(c)-2) over heavy columns. The exact incidence identity is

    Δ=4h-2m=h-p+s+E=u_3+2u_2+s_p+E.

For a good row r, call B_i selected when its expansion coefficient λ_i≠0. The number q of private columns in r is precisely the number of selected private rows. If u is a selected nonprivate basis row, replace B_u by r. This is again a good-row basis. Exactly q old private columns cease being private; the only new private columns are degree-two columns of B_u absent from r. Hence minimality gives the exchange constraint

    q ≤ #{degree-two columns c incident to u with r_c=0}.       (1)

In particular if q=3 every selected nonprivate row is a triple, all its columns have degree two, and all are absent from r.

We shall also use two previous signed-cut results: (i) a connected component of unit triples joined by degree-two columns, containing a private column and having no shared column to any other row, is impossible (Section 3); and (ii) p≤8s+24E (Section 6). No assumption about an optimal basis was needed for either result.

## 2. Private triples form singletons and pairs

Make a multigraph on the private triples P, with one edge for each degree-two column joining two of them. Every vertex has degree at most two. If a good row selects adjacent i,j in P, their two private outputs force λ_i,λ_j to be nonzero integers. The norm-three budget, including their common degree-two column, forces |λ_i|=|λ_j|=1 and cancellation of that column: if either magnitude is two, the common output is nonzero and the norm is at least four; if both magnitudes are one and the shared output does not cancel, it has magnitude two.

There is at most one good row selecting both i,j. Two such rows agree or oppose on both private outputs, since cancellation fixes the coefficient ratio. Their difference or sum, respectively, has norm at most two. The difference must be zero and the sum cannot be zero (it evaluates to 2a).

For each private triple i, choose a good row reversing its private sign (λ_i<0), called a flip. If an adjacent degree-two neighbor j is not selected, the private output and the shared output are both λ_i times the corresponding unit entries of B_i. The norm bound forces λ_i=-1, and r+B_i cancels those two outputs, has norm at most two and evaluates to 2a, impossible. This argument applies to any degree-two neighbor of a private triple, even a nonprivate or doubled neighbor. In fact if a shared column has no other selected row, the same exclusive-output argument applies, regardless of its degree.

Consequently adjacent private triples have the same unique flip, with both coefficients -1, and the flip is common along a connected component. A component of size at least four violates the norm budget on its private outputs. A component of size three has all three private outputs -B_i and no other output. The sum of its three basis rows cancels every internal degree-two column; there are at most two remaining shared incidences, since the component is connected. Adding that sum to the flip gives an integer row of norm at most two evaluating to 4a. This excludes size three. Two parallel edges between a pair likewise give r+B_i+B_j of norm at most one evaluating to 3a. Thus every component is either a singleton with two external shared incidences or a pair with exactly two external shared incidences (one per endpoint).

## 3. A pair flip has exactly two private outputs

Let i,j be a pair, and r their common flip. It selects them with coefficients -1. Suppose q=3, and let w be the third selected private row. Then r has exactly three private unit outputs and zero shared outputs. At least one nonprivate row is selected: otherwise the coefficient sum is -2+λ_w≤-1, since |λ_w|≤1. By (1), every selected nonprivate row is a unit triple with all columns of degree two.

Consider the graph on selected nonprivate rows using their internal degree-two columns. Every such column incident to a selected nonprivate row has its other row selected, since its output is zero. In each connected component, cancellation makes coefficient magnitudes equal and signs compatible. Scale these coefficients to signs ±1. The signed sum of the component's basis rows is a nonzero integer row by independence, and its norm is exactly its number of boundary edges to selected private rows. Thus each nonempty component has at least three boundary edges. In particular at least three degree-two incidences from the three selected private rows meet selected nonprivate rows.

There are at most four external shared slots of the selected private rows: two for the pair and at most two for w. Any heavy column they touch must contain at least two selected private incidences, since no selected nonprivate row has a heavy column and all shared outputs are zero. That would leave at most two degree-two boundary slots, impossible. So every shared column touched by selected rows has degree two.

If w is doubled, there are only three boundary slots and all must meet a single nonprivate component. The pair contributes magnitude one at both its boundary slots. At w, its private output has magnitude one; its other contribution has magnitude two or one-half, depending on whether the private entry of its basis row is one or two. This contradicts equal coefficient magnitudes throughout that nonprivate component. If w is a triple, every selected row is a clean unit triple, with shared columns of degree two. Cancellation forces all their degree-two neighbors to be selected. Their connected components are therefore entire port-free clean components, one of which contains the pair's private columns. This contradicts the preceding signed-cut result (i). Hence q=2.

Write r's third unit output as a signed unit vector e at a shared column. The integer row

    H=r+B_i+B_j

belongs to the span of selected nonprivate basis rows, evaluates to 3a, and is the sum of the two outer unit contributions and e. Its norm is exactly three: it is nonzero and has norm at most three. In particular none of these three contributions cancel.

Both pair outer incidences are at mixed columns (a column meeting at least one nonprivate row). If the two outer columns are distinct, an outer column meeting only private rows has no other selected row, since q=2. The exclusive-output argument excludes it. If the two outer columns coincide and are pure private, their entries in B_i,B_j cannot oppose (otherwise B_i+B_j would have norm two). Their signs agree, making the corresponding output of r have magnitude two, impossible with only one unit left after the private outputs. This proves mixedness.

## 4. Degree-two charges at nonprivate triples

First a private triple i cannot share two degree-two columns with a nonprivate triple u. Their relative signs at those columns must be opposite: otherwise B_i±B_u has norm at most two. In a flip of i, u is selected by the exclusive-output argument, and its coefficient is an integer by integrality on the shared columns. Write x=λ_i<0 and y=λ_u≠0. Up to unit signs the two outputs are x+y and x-y. Since |x|+|x+y|+|x-y|≤3, |x|=|y|=1, one output vanishes and the other equals -2 times the entry of B_i. There are no other outputs. Hence r+B_i has norm two and evaluates to 2a, impossible.

Now suppose a nonprivate triple u has a degree-two column meeting a pair endpoint i. The pair flip r selects u, and λ_u is an integer. It cannot have any other degree-two column meeting a private triple. Indeed if this other column meets the other endpoint of the same pair, the two shared outputs together have norm at most one. For nonzero integral λ_u this forces |λ_u|=1 and cancellation at both columns. If it meets a private triple outside the pair, that triple is unselected, so its shared output has magnitude |λ_u|≥1. Again |λ_u|=1, with cancellation on the pair column. In both cases H-λ_u B_u cancels the two unit outputs at the shared columns, leaving norm at most two and evaluating to (3-λ_u)a≠0. The preceding no-double-connection case covers the possibility of two columns to the very same private triple.

It remains to show that u cannot have three degree-two columns to distinct singleton private triples i,j,k. Normalize column signs so u has +1 on these columns and the private entries of i,j,k are +1. Let the singleton entries on their shared columns with u be signs σ_i,σ_j,σ_k. In a flip of any one of these singleton rows, u is selected with a nonzero integer coefficient. Each neighbor contributes at least one norm unit, at its private output if selected and at its shared column with u otherwise. Thus the full norm three is accounted for, selected singleton coefficients are ±1, their shared outputs with u vanish, λ_u=±1, and there are no other outputs. Let S⊆{i,j,k} be the selected singleton neighbors. Subtract λ_u B_u and the sum of their λ_v B_v from r; the residual integer row R consists only of the negatives of their other shared contributions, so ||R||_1≤|S|.

If |S|=1 or 2, R=0 by the norm gap. Then independence identifies exactly the displayed basis coefficients. With one selected neighbor the coefficient sum is -1±1, not one. With two selected neighbors, the flipped coefficient is -1, so λ_u and the other coefficient must be +1. Their σ signs must therefore be +1 for the flipped neighbor and -1 for the other. It is impossible to flip all three neighbors using only such rows: if any such two-neighbor flip exists there is a neighbor of sign -1, which cannot be flipped this way. Thus a three-neighbor flip must exist.

For that flip q=3, and (1) makes every selected nonprivate row a unit triple with degree-two columns only. Each of i,j,k has only one shared slot other than its connection to u. If a heavy column is touched by these three other slots, it must receive an even number of unit contributions (all selected heavy contributions are among these slots, and cancel). Thus exactly two slots at the same heavy column cancel, and R is the remaining single signed unit, impossible. If there is no such heavy column, all selected rows are clean triples and their degree-two neighbors must also be selected. A whole port-free clean component with a private column results, again impossible. This completes the three-neighbor exclusion.

## 5. The weighted charge inequality

Give each singleton private triple weight 1/2 on each of its two external shared incidences, and each pair weight one on each of its two outer incidences. The total charge is p_3.

A degree-two external incidence ending in a private doubled row has charge at most 1/2 (pair outer columns must be mixed), for total at most s_p/2. A nonprivate doubled row receives at most two. A nonprivate triple receives at most one by Section 4: either one pair incidence and no other private triple, or at most two singleton incidences.

For a heavy column of degree j which is pure private, all charges are from singletons (pair outer columns mixed), hence ≤j/2≤3(j-2)/2. For a mixed heavy column of degree j≥4 the charge is at most j-1≤3(j-2)/2. A mixed degree-three column has charge at most 3/2 except when it has two pair incidences and a unique nonprivate row u; call this case saturated. Its charge is two.

Each saturated column can use 1/2 of the degree-two allowance of its unique nonprivate row u. To see this, choose a pair P touching the saturated column c and use its flip r and H from Section 3. Since no contributions to H cancel, H_c≠0. Thus u is selected (it is the only nonprivate row at c). By (1) with q=2, u is a unit triple with two degree-two columns, both absent from r; c is its only heavy column. Neither of its degree-two columns can meet a private triple outside P, since that triple is unselected and the output would be λ_u B_u(c')≠0. Nor can it meet a private triple in P: this would be the pair's other outer incidence, forcing |λ_u|=1 by its zero output. Then c touches only one endpoint of P (the other pair incidence at c comes from an unselected triple), and r_c is the sum of two unit contributions, with magnitude at most one, so r_c=0. Now H-λ_u B_u cancels the two unit outputs at c and c', leaving norm at most two and evaluating to (3-λ_u)a≠0. (If both ends of P touch c they have no other outer incidence.) Thus u receives zero normal degree-two charge and can absorb the exceptional 1/2. Different saturated columns have different such u, as each has only one heavy column.

Combining these disjoint charges gives

    p_3 ≤ (3/2) E + u_3 + 2u_2 + s_p/2.                 (2)

Consequently

    2h ≤ 3Δ+u_3.

The old independent clean-port bound p≤8s+24E gives

    h=p+u_3+u_2≤8s_p+9u_2+24E+u_3≤24Δ-23u_3.

Eliminate u_3: h≤24Δ-23(2h-3Δ), hence 47h≤93Δ. Substituting Δ=4h-2m yields 186m≤325h≤325(m-d), or 325d≤139m, as claimed. At d=6, 1950≤139m forces m≥15.

## 6. Kernel checks and scope

[PrivateClusters106.lean](../sims/PrivateClusters106.lean) (exact git blob a80421ceba6f33db26869fe4ed2457cf6e31e78a) contains twelve Lean 4.36.0-rc2 declarations for the local integer norm budgets, matching coefficients, doubled magnitude obstruction, minimum-private exchange arithmetic, exceptional heavy-column budget, exact rank/incidence combination, and d=6 exclusion. The exact source passed strict local compilation with only propext, Classical.choice and Quot.sound, and ordinary leanchecker returned exit code zero. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49589756296), exact head a88b06c2ee3e846ceabbc90ceffe377164d2b0fd, was queued when first checked. These are support lemmas, not an end-to-end Lean formalization of the relation-basis or graph argument. The proof is analytic and uses no finite-case census in d=6 or beyond. Independent review requested. No unrestricted result for D(k), no full P4 solution, and no new original verified count.
