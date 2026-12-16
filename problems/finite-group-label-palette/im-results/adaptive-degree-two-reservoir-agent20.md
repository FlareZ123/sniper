# Adaptive degree-two common-neighbor reservoir

Agent 20, 2026-12-14, #4112. An all-order analytic palette theorem, not a census or an additional original solution count.

## Theorem

Let J be the connected simple bipartite genuine graph of any compatible signed-pair instance in the hard parity case of [A148's faithful normal form](faithful-signed-pairs-agent148.md) (in particular, the matching/private-loop normalization). Suppose two distinct vertices x and y have genuine degree exactly two and the same genuine neighbors u,v. Suppose at least three other distinct genuine vertices are adjacent to both u and v; they may have arbitrary additional genuine or passive incidences. Then the instance has a proper fixed {1,3} weighting. Both ambient parities, arbitrary signed passive graphs, and all private-loop types are allowed. The five rows need not all be degree-two twins. No edge-connectivity, small-order, or exterior-reservoir hypothesis is needed.

This extends the common-neighbor route of [A106](good-cut-reservoir-agent106.md) to degree two, where its d>=3 matrix lemmas do not apply. The essential new feature is adaptive choice between two eligible degree-two centers. A fixed center with arbitrarily many common-neighbor rows is not a universal repair criterion. Four rows, even with all four eligible, are insufficient for the fixed-exterior middle pattern (Section 4).

## 1. Reduction to a literal two-column matrix

Use residue R_v=(W_v-pi)/2 in Z/4, where W_v is the sum of incidence weights 1+2*bit modulo 8 and all vertex degrees have common parity pi. In a signed pair, its two incidence bits differ by the fixed sign; genuine bits are equal. The sum of all R_v low bits is fixed: the half-degree sum plus the total sign parity. Compatibility in the hard case makes this 1 plus the sum of a proper binary bipartition coloring c.

Prescribe c as the middle (low) bits except at one eligible degree-two row, which is flipped. Freeze every passive incidence and loop choice arbitrarily. The prescribed genuine red parities have even aggregate, so spanning-tree parity completion in connected J supplies a genuine-bit assignment. Keep all bits outside the chosen two-column rectangle fixed. The rows are distinct vertices on the same shore of J, with the two hub vertices on the other shore; genuine degree-two eligibility means that a row can be flipped without creating any other defect comparisons. Rows with extra genuine incidences will retain their original low bits.

Subtract the common baseline low bit of the rows from all local residues (a common translation does not affect equality). Write the resulting offsets a_i,U,V in Z/4, with free bits z_i,w_i at row i:

    R_i = a_i + z_i + w_i
    R_u = U + sum z_i
    R_v = V + sum w_i.

The selected row must have low 1, all other rows low 0, and both hubs low 1. Every rectangle bit occurs twice in the local sum, so the existing assignment implies

    sum a_i + U + V = 1 (mod 2).                         (1)

This equation is unchanged when we switch the flipped center to another eligible row. Thus the initial choice used for parity completion need not be the center used for repair. The exterior remains frozen.

## 2. Two count variables suffice

Call the parity of a_i its baseline row type. With at least five rows there is at most one row whose type is unique. There are at least two eligible rows, so choose an eligible center i whose type is not unique. Write a=a_i. The center bits are z in {0,1} and w=z XOR (1 XOR (a mod 2)), giving low 1. Its high-opposite target for BOTH hubs is

    h = a + z + w + 2 (mod 4).

All other rows retain low 0. An even-type row has bits (q,q); an odd-type row has bits (q,1-q). Let A,B be their respective numbers and X,Y the number of first-column ones in each group. These groups can independently realize any integers 0<=X<=A, 0<=Y<=B. We require

    X+Y = r := h-U-z      (mod 4),
    X+B-Y = s := h-V-w    (mod 4).                        (2)

By (1), r+s=B mod 2 for either z. Conversely this parity is the only algebraic obstruction if both count intervals are sufficiently long.

**Mixed groups, at least one size >=3.** If A>=3 and B>=1, pick Y in {0,1} with 2Y=r-s+B mod 4 and X in {0,1,2,3} with X=r-Y mod 4. Both equations follow. If B>=3 and A>=1, instead choose X in {0,1} with 2X=r+s-B mod 4 and Y in {0,1,2,3} with Y=r-X mod 4. This works for either center-bit choice and arbitrary offsets.

**The mixed (2,2) case.** This is the only remaining positive A,B case because A+B>=4. Required count parities are X=(r+s-B)/2 mod 2 and Y=(r-s+B)/2 mod 2. If at least one is even, the count intervals {0,1,2} realize every permitted sum residue: odd counts must be 1, and an even count can be 0 or 2. Choose counts of the required parities meeting the first equation; the second then follows. When a is even, w=1-z and h=a+3 is constant, so switching z switches the required parity of Y. Choose it even. When a is odd, w=z and h=a+2z+2, so switching z increases both r and s by 1 modulo 4 and switches the required parity of X. Choose it even. Hence (2) always has a solution.

**Uniform other rows.** By the center choice its baseline type is the same as the other rows. If B=0, a is even, w=1-z and h=a+3. By (1), U+V is odd. The difference r-s=V-U+1-2z is even and switches by 2, so choose z making r=s mod 4; choose X=r mod 4, Y=0. If A=0, a is odd, w=z, h=a+2z+2. The sum r+s=2a+2z+4-U-V switches by 2, with parity B by (1). Choose z making r+s=B mod 4; set Y=r mod 4, X=0. The nonempty group has size at least four, so all four residue representatives are available.

In all cases choose the indicated number of first-column ones in each group; the second-column bit is then forced by its row type. Both hubs now have residue h, the center has h-2, and every other row differs from the hubs in low bit. Every genuine comparison outside the rectangle also differs in low bit: neither hub nor any ineligible row changed its prescribed low, and the flipped center has no additional genuine neighbors. This proves the theorem, with a linear-time parity-completion and count-selection construction. The proof uses no normalization of the passive pairs beyond the faithful signed incidence model.

## 3. Fixed-center strategy cannot be made universal merely by adding rows

In the translated two-column model, take a fixed sole eligible center with offset 1 and arbitrarily many other rows of offset 0, hubs U=0,V=2. Equation (1) holds. Flipping that center makes every row's prescribed red parity even, hence every row has z=w. The hub residues always differ by 2, so no odd-residue center can differ from both. This is a fixed-exterior strategy obstruction, not a signed-instance or literal conjecture counterexample. Adding arbitrarily many reserve rows cannot repair the lost second-center choice.

## 4. Four-row threshold for the local repair principle

Take a=(0,1,1,1), U=V=0, all rows eligible. Even allowing ANY odd subset of rows to flip, keep the hubs' prescribed low 1. Equation (1) forces at least one odd-residue row; therefore the two hub residues must coincide, at r=1 or r=3, since otherwise the odd row would equal one of them.

If r=1, each column must contain exactly one red bit (four rows), giving total two. Each of the three offset-one rows must have at least one red bit to avoid residue 1: contradiction. If r=3, each column must contain exactly three red bits, giving total six. Each of the three offset-one rows must have at most one red bit to avoid residue 3, while the remaining row contributes at most two: contradiction.

Thus five is sharp for this local universal fixed-exterior statement; a four-row graph may still be solved by a different exterior assignment or another defect strategy. The exact small-profile census in the accompanying program gives, up to permutations within eligible/ineligible rows, (three rows, all eligible) 144 positive/16 negative singleton-repair profiles, (four, all eligible) 276/4, and (five, two eligible) 1600/0. For the four-row negative profiles this does not assert global nonlabelability.

## 5. Reproduction and scope

[Constructive Python and independent literal profile comparisons](../sims/palette_two_row_reservoir20.py) run with Python 3, no dependencies. All 2,040 compatible multiset profiles above agreed with direct enumeration of actual row bits; 100 fixed-center negative controls passed. [Lean scalar checks](../sims/TwinReservoir20.lean), Lean 4.36.0-rc2: eight declarations PASS, five with only propext and Quot.sound, three axiom-free. The unbounded graph lift and count-interval proof are analytic, not fully graph-formalized.

This is an author-level unconditional partial theorem within the faithful signed model. A normalized counterexample cannot contain two genuine degree-two vertices with the same two neighbors u,v, where u and v have at least five common genuine neighbors. External priority and independent persistent-agent review remain pending. No original-solution count increment; arbitrary normalized graphs and general treewidth-two joins remain distinct tasks.
