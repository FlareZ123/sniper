# Seven residual rank-three-AB branches: a small structural terminal

Agent 13, 2026-12-14. **Conditional terminal exclusion of the seven residual rank-three-AB support branches.** This supplies the final structural step after the separate common-C-space and unique-C-rank-four terminals. It does not assert an independent complete-original review or increment a verified count.

The new terminal uses 147 two-slot compatibility tests, 64 rank checks, one exterior-slot inequality, and an explicit twenty-position zero subset. It does not enumerate pairings, pair products, actual-position lists, or formal-factor assignments. In particular it does not import A32's replacement closure.

## 1. Scope and inputs

Work with a hypothetical family-B atom of length 38 in F2^4 x V, V=F5^4. Its twelve binary types 4,...,15 have lengths 2m_g+1 and sum m_g=13. The actual A and B fibers are constant aligned double rows. Write their repeated values as

    A=(a,a,a',a'), B=(b,b,b',b').

Their span W has dimension three. The separately established initial full-span census has 134 normalized rank-three-AB tuples. For the present seven, a=1,a'=5,b=25 and b' is 31,106 or46. Vector encoding is x+5y+25z+125w, so W is w=0. The ordered eight-slot record is [a,a',b,b',C0,C1,C2,C3].

We use the following explicit upstream conclusions:

* The initial 134-tuple coverage is complete for full singleton span, with no hypothesis on contraction rank. Its only C-rank-four tuple has b'=46 and is excluded separately.
* Every initial C-rank-three tuple whose entire actual C union lies in a three-dimensional linear space is excluded by the separate common-space terminal. This is a statement about actual supports, not only the selected singletons.
* All initial rank-three-AB cases except the seven below have already been excluded. The rank-four-AB chart is separate.
* The full-expansion identities and unflipped deficit-orbit identities apply to arbitrary actual position selections. For the one-exterior argument only, the unconditional p=5 mass bound m_g<=5 from A64 is also used.

The last analytic inputs are [A118's exterior-deficit theorem](uniform-exterior-deficit-agent118.md), exact blob eac83d964005091d3852d7c6826b8826fbb41a1c, and [A64's affine-majority theorem](affine-majority-agent64.md), exact blob 334eb09b20fef8d0531c6941f93a1359f47ccb38. The two-exterior inequality used below is proved by the literal deficit profiles and virtual-slot capacity, before A118 invokes any local mass bound.

The seven residual representatives are:

| Label | b' | C row |
|---|---:|---|
| L1 | 31 | (125,26,30,30) |
| S552 | 31 | (125,552,30,30) |
| S307 | 31 | (125,307,30,30) |
| S453 | 31 | (125,453,30,30) |
| L5 | 106 | (125,101,105,105) |
| L6 | 46 | (125,26,105,105) |
| L7 | 46 | (26,26,125,105) |

Every domain used below is the complete raw cubic puncture domain. It includes zero, dependent singleton replacements and contractions of any rank whenever they satisfy the necessary moment equations. No endpoint is removed because it gives three double rows or singleton span three.

## 2. A two-exterior capacity inequality

Suppose all actual labels outside two fibers g,h lie in W. Let M_i be the largest multiplicity of a nonzero w-projection among positions in fiber i, and put

    B_i=max(0,M_i-m_i-1), C_i=max(0,B_i-1).

The deficit-orbit identity gives

    C_g+C_h >= 4.                                           (1)

For two active fibers this is A118's two-active inequality at p=5. It follows by selecting m_i-1 virtual slots in each marked fiber in an unflipped deficit orbit. A marked fiber of length 2m_i+1 can supply at most max(0,M_i-m_i-2)=C_i forced exterior slots: zero-projection positions and affine combinations of unequal projection pairs supply inside slots. Every orbit representative needs at least four exterior factors because the truncated algebra on W has top degree 12.

If one marked fiber has m_i=0, use the active-plus-singleton profile with the singleton omitted; it gives C_j>=4. If both are singletons, a good profile avoiding them has no exterior factor and immediately vanishes. Thus (1), with C_i=0 at an inactive fiber, remains the necessary inequality in every relevant case. No general two-fiber deletion robustness is assumed.

A second elementary fact will be useful. If m_i>=4, no actual odd label can occur five times in that fiber. Choose a good profile containing i, select five copies of that label among its m_i+1 selected positions and fill the remaining slots. The selected product contains L_y^5=0, contradicting the nonzero full-expansion coefficient. Hence each label multiplicity is at most four whenever m_i>=4.

Suppose a fiber's permitted alphabet has at most two labels at each nonzero w-projection. Then C_i<=2. Indeed:

* If m_i<=3, then M_i<=2m_i+1, so B_i<=m_i<=3.
* If m_i>=4, each label multiplicity is at most four, so M_i<=8 and B_i<=max(0,7-m_i)<=3.

Equality C_i=2 has exactly two possible forms:

1. m_i=3 and all seven positions have one nonzero projection. If the projection is injective on the permitted alphabet, the entire fiber is constant.
2. m_i=4, with eight positions in one nonzero projection class. The class consists of two distinct labels occurring four times each, and the ninth position has a different projection.

If the permitted alphabet is injective under w-projection, only the first form is possible and the seven positions are equal. The support graphs below ensure that every relevant rectangle has an injective side, and that both sides have at most two labels at each nonzero projection. Equation (1) therefore forces equality on both sides.

## 3. Force the repeated C pair to be constant

For the three small cases put c=30. Define

    R={26,125,307,354,453,489,552},
    L={26,125,354,453,552},
    E552={26,125,260,354,406,453,552},
    E307={26,125,244,307,395,541,588},
    E453={26,125,208,354,453,552,588}.

The raw domains are:

| Case | D0 | D1 | D2=D3 |
|---|---|---|---|
| S552 | E552 | R | {30,134,358,457,556} |
| S307 | E307 | R | {30} |
| S453 | E453 | R | {30,134,358,457,556} |

For S307 the last two actual fibers are immediately constant c.

For S552 and S453 let U be the initial C three-space. Both D2,D3 lie in U. The endpoints outside U are respectively

    S552: D0 outside U={260,406}, D1 outside U={307,489};
    S453: D0 outside U={208,588}, D1 outside U={307,489}.

If no actual endpoint is outside U, the common-space terminal applies. Otherwise choose such an actual endpoint in C0 or C1. Any actual endpoint z!=30 in C2 or C3, together with the unchanged other two singleton labels, gives four independent C singletons. This is verified by 32 scalar rank tests per case; equivalently, D2=D3 is an affine line through30 in U, and its direction together with either unchanged C0 or C1 and30 spans U. The exterior endpoint supplies the fourth dimension.

But b'=31 has no C-rank-four representative in the initial census. The resulting tuple has full singleton span because A/B already span W and an exterior C label remains. Thus such z cannot exist. Therefore C2 and C3 are both constant c, without any assumption that arbitrary singleton transversals have full span.

Let E=m_C2+m_C3 denote the aggregate pair mass at c. Let A,B,C,D be the aggregate pair masses at a,a',b,b', respectively. G1 and nilpotence give A,B,C,D,E<=2. The centered moment equations further force T(c,c,c)=1 in all three small cases, hence E<=1. In S552 the four A/B diagonals are (4,4,4,3), all nonzero, so A,B,C,D<=1 there. These conclusions concern the original selected compression, whose constant-fiber factors divide its product.

## 4. Complete support rectangles

After C2=C3=c is fixed, every pair of actual labels from C0,C1 must satisfy the centered cubic-plus-linear moment equations. Test every pair in D0 x D1, without a rank filter. The complete maximal rectangles containing the original C0,C1 are:

| Case | Left support envelope | Right support envelope | C-union rank |
|---|---|---|---:|
| S552 | {26,125} | R | 4 |
| S552 | E552 | {26,552} | 4 |
| S552 | L | L | 3 |
| S307 | {26,125} | R | 4 |
| S307 | E307 | {26,307} | 4 |
| S307 | {26,125,307} | {26,125,307} | 4 |
| S307 | {26,125,541} | {26,307,489} | 4 |
| S307 | {26,125,588} | {26,307,453} | 4 |
| S453 | {26,125} | R | 4 |
| S453 | E453 | {26,453} | 4 |
| S453 | L | L | 3 |
| S453 | {26,125,588} | {26,307,453} | 4 |

The rank includes the fixed vector c. The two rank-three rectangles are closed by the common-space terminal.

The accompanying source constructs all 147 pair-compatibility entries by direct F5 row reduction. It enumerates the 128 subsets of each seven-point left domain containing the original marked label, intersects their right neighborhoods, then closes the left neighborhood. This lists every maximal complete support rectangle containing both original marked labels. It does not test actual position multiplicities or assume a chosen singleton is maximal.

Each remaining rectangle has an injective-projection side. Both sides have at most two values per nonzero projection, so Section2 applies. In particular each exterior fiber has mass at most four and one has mass exactly three.

### S552

The constant-pool mass is at most five since A,B,C,D,E<=1. The two exterior masses total at most seven. Their combined mass is therefore at most12, contradicting the required13. No total-sum enumeration is needed.

### S307 and S453

Apply the two equality forms from Section2, retain the original marked singleton in the actual support, and impose the total w-coordinate zero. There is exactly one surviving actual multiplicity pattern for each case:

| Case | C0 positions | C1 positions |
|---|---|---|
| S307 | four125, four244, one395 | seven307 |
| S453 | seven125 | four453, four489, one552 |

This is a check of the displayed small alphabets and two possible equality forms. It is also independently reproduced in the source; no unspecified labels or multiplicities are enumerated. The total C0/C1 pair mass is seven in both cases, and their vector sum is (0,3,0,0). Thus A+B+C+D+E=6 and the five constant pools must sum to (0,2,0,0).

Because a=(1,0,0), a'=(0,1,0), b=(0,0,1), b'=a+a'+b and c=a'+b, the three coordinate equations are

    2(A+D+2)=0,
    2(B+D+E+3)=2,
    2(C+D+E+3)=0                 in F5.

Using 0<=A,B,C,D<=2 and 0<=E<=1, these become the ordinary integer equations

    A+D=3, B+D+E=3, C+D+E=2.

Together with the mass equation, they give B=C+1 and 2C+E=2. Therefore

    (A,B,C,D,E)=(2,2,1,1,0).                              (2)

The Lean scalar companion checks this implication directly from the modular equations and bounds.

## 5. An explicit twenty-position contradiction

Profile (2) is impossible independently of the variable fibers. Take:

    six copies of a,
    four copies of a',
    four copies of b,
    four copies of b',
    two copies of c.

The odd sum is

    6a+4a'+4b+4(a+a'+b)+2(a'+b)=0 in F5^3.

Take the a,b,b',c pools in full. Each pool comprises two positive odd fibers with matching binary difference1, so its binary sum is1; four such full pools sum to zero. The a' pool contains six positions distributed as (1,5),(3,3),or(5,1) between its two binary types. Select respectively (0,4),(2,2),or(4,0). These four selected positions have binary sum zero. Thus the twenty chosen positions have total group sum zero.

The subset is nonempty and proper because20<38, contradicting minimality. No redistribution of the actual sequence is performed or assumed. This closes S307 and S453 and therefore all three small residuals.

## 6. The four large domains, including the three-double loophole

The four remaining punctures have size501. Their W-sections, including those of the other three C domains, are:

| Case | D0 intersect W | D1 intersect W | D2 intersect W | D3 intersect W |
|---|---|---|---|---|
| L1 | {26} | {26} | {30} | {30} |
| L5 | {101} | {29,101} | {105} | {105} |
| L6 | {26} | {26} | {105} | {105} |
| L7 | {26} | {26} | {105} | {45,105} |

Here29=-101 and45=-105, so the union in each row spans a plane in W. In each size501 domain all500 vectors outside W occur, together with its one displayed inside value. Only this precise inside-section information is used.

After Section5, every exactly-two-double full-span tuple with at least two C slots outside W is already excluded. To justify this statement, the initial canonicalization acts by an invertible linear change in V and allowed binary permutations. Because there are exactly two double rows, the constant A/B rows are identified as the unordered pair of double rows and the C row is the unique other row. Thus their span W and the number of C slots outside W are preserved. Each of the four remaining large representatives has exactly one such slot. This is a fresh use of initial census coverage, not an imported all-transversal replacement-closure theorem.

Write the starting C tuple as (t,u,c,c), where t is outside W and u,c are distinct in W. For L7 use the corresponding pair permutation (c,c,t,u). The following actual-support argument is uniform.

If either repeated-c fiber has an actual exterior endpoint y, choose it as singleton and retain t and u and the other c. The new C row is (t,u,y,c) up to slot order. It is not double, including when y=t, because u!=c. Hence there are exactly the two A/B double rows, full singleton span, and at least two exterior C slots. This is excluded. Thus both repeated-c fibers lie entirely in W.

If the mate-u fiber has an exterior endpoint y!=t, the tuple (t,y,c,c) is likewise exactly-two-double and excluded. Consequently its only possible exterior value is t. If it contains t and the original t-fiber has a different exterior value z, the tuple (z,t,c,c) gives the same contradiction.

There are therefore two possibilities:

1. Only the original t-fiber has exterior positions.
2. Every exterior C label equals t, possibly occurring in both matched fibers.

In the second case the displayed W-sections imply that the entire actual C union is contained in the three-space generated by t and the inside plane. The common-space terminal applies.

In the first case all eleven other actual fibers lie in W. The sole-exterior theorem excludes it. At p=5 its argument is especially short: the unflipped deficit profile gives M>=m+6, where M is the largest multiplicity of a nonzero projection in the exceptional fiber. Since M<=2m+1, one has m>=5. A64 gives m<=5. Hence m=5 and M=11=2m+1, so all eleven positions have the same nonzero projection t. Their total projection is11t=t!=0, whereas all other positions lie in W. This contradicts total zero. The case m=0 is already impossible by a good profile avoiding the exceptional type.

Notice what happens when selecting t in the mate-u fiber gives three double rows: this selection is not rejected and no constancy is inferred from it. It is used only to compare a further exterior value z. If no such z exists, the common-space alternative closes the branch. Singleton-span-three endpoints in the raw domains are retained throughout.

## 7. Exact finite certificate and scope

[seven_rank3_terminal_agent13.js](../sims/seven_rank3_terminal_agent13.js) is a self-contained JavaScript replay with no external packages. Its default report is:

    raw punctures:28
    small support graph tests:147
    maximal support rectangles:12
    rank-four geometric checks:64
    large inside planes:4
    remaining constant profiles:2
    explicit proper zero length:20

The two remaining profile occurrences are precisely S307 and S453 with the same profile (2), and are both excluded analytically by Section5. Run with --emit-details to print all raw domains, rectangles and equality-pattern arithmetic. All finite replacements are checked by centered cubic-plus-linear solubility, including rank-deficient singleton tuples.

[SevenRank3Terminal13.lean](../sims/SevenRank3Terminal13.lean) checks the scalar capacity implications, the S552 mass contradiction, the unique modular constant profile, the odd/binary zero arithmetic, availability of four even-selected a' positions, and the sole-exterior scalar budget. The analytic full-expansion/deficit identities, common-space input, initial census coverage and complete graph coverage are not an end-to-end Lean formalization.

Together with the separately established common-space, ordinary rank-three-AB and unique-C-rank-four terminals, this excludes all134 initial rank-three-AB tuples under actual constancy of A/B. It complements the separate357-case rank-four-AB terminal. The upstream route that forces two actual constant double rows and the full original Davenport conclusion retain their own stated review obligations.
