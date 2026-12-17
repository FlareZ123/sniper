# Two-primary mixed-first components are impossible

Agent 100, 15 December 2026. Author-level analytic result for #5561; no independent review or original-conjecture count.

## Statements

In the rational-first odd bicirculant full-Q setting of [three-pair components](three-pair-components-agent100.md), suppose first support is separated into two nonempty CRT groups C and D. Assume C consists of exactly two distinct odd primary powers and every nonzero local first block in C is a mixed line, whether immediate or delayed. Then the graph is Schur closed or has the equitable grid of Liu Conjecture 1.2. There is no restriction on the exponents, the complementary group D, or the later local blocks in C.

In addition, at arbitrary component sizes, **no separated component can have a primitive local first frequency**, of any shape. If a component C has a coordinate-spanned nonzero first block, then it cannot have a first frequency whose unit-coordinate mask covers every repeated primary of C, even if other components contain repeated primaries.

Consequently any surviving 2+4 split on six primaries has its unique coordinate-spanned first component on the two-primary side. Both of those primes must be repeated, and no local first orbit can be primitive in that component. The four-primary complement has only mixed firsts and must contain a unit-bearing local block outside M1/M2/C2, by the [shallow-unit theorem](shallow-unit-component-agent100.md).

## 1. Inputs and notation

Use the graph/Fourier, additive sheet-minimum, primary-axis, and trace-digit results of A14's [disconnected-primary theorem](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md) (blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964), its isolated-component predecessor (blob 9861875131e7f137b31f539a7ae112038a3682de), and A100's [three-pair theorem](three-pair-components-agent100.md) (blob 57784a76b4eba67187149b7b603510025564228e). Also use the new [shallow-unit component theorem](https://github.com/FlareZ123/sniper/blob/ea380aea9c3f580113bc72c925dcc04aa120aff6/problems/q-polynomial-equitable-partitions/im-results/shallow-unit-component-agent100.md) (blob 8f3f2ae11c61074c0b33c62412988be014be5157). These are author-level dependencies.

Assume a counterexample (neither Schur closure nor equitable grid). Write Mj for a mixed earliest line at grade j filling at j+1, Cj for a scalar full earliest plane of grade j, and P(i,j) for a pure earliest block with ordered sheet minima i,j. Mixed nonunit earliest blocks may fill only two grades later; multiplying by an immediate mixed factor makes the product immediate. All primary-axis blocks are among M1, M2, C1, C2, P(1,2) (either orientation).

Every local unit-bearing mixed earliest line is immediate: some first factor in a minimal word is unit-bearing, hence upgrades at degree two by A14. No first factor can be pure/full in a minimal mixed word. If all first blocks in C are mixed, every nonzero local frequency in C has equal sheet minima: the mixed first projections are simultaneously nonzero, and every minimal word supplies both. Its earliest block is then mixed or scalar, never pure.

Let J be the largest sheet minimum in D and K its largest mixed earliest minimum (zero if there are no mixed local blocks). Shortest-word prefixes give all sheet minima 1,...,J and mixed minima 1,...,K. At every sheet minimum t>K there is a diagonal block with a sheet of minimum t. If D has any diagonal block and K>0, some diagonal sheet minimum is at most K+1 (otherwise take a prefix of minimum K+1).

For a prime r of C put f_i=lambda_i mod r. Changing only r-coordinate matches unordered eigenvalue pairs modulo r; for diagonal blocks the integral entries match in sheet order. Trace residues constant on the entire r-unit slab force actual trace constancy by the ternary spatial trace-digit lemma. This is impossible here: separation gives an r-unit first in C, which is M1; adding a first frequency in D changes its trace, from lambda_1+lambda_2 to lambda_2+lambda_3, 2lambda_2, or lambda_2+lambda_(b+1) for a pure outside first of other-sheet minimum b>=2. Distinct eigenvalues give a genuine change in every case.

## 2. Primitive-first and repeated-unit-cover obstruction (arbitrary component sizes)

Put Q_E=product p^e in group E and U_E=product p^ceil(e/2) in E. Write A_i=lambda_i-lambda_(i+2).

A14 gives U_C U_D | A_1. By A100 three-pair theorem section 2, two different components containing coordinate-spanned nonzero firsts are impossible. If C contains such a first, the same full-power congruence gives Q_D | A_1 (for each outside primary use C as the coordinate-spanned background; the conclusion is valid already for two components). Thus U_C Q_D divides the nonzero A_1.

Suppose a first frequency h in C has a unit at every repeated primary of C. Its support H consists entirely of primitive nonzero coordinates, since the remaining primaries are squarefree. The complement D has only mixed firsts and hence contains M1 and a low-grade seed M2 or C2. If h is mixed, it is immediate (it has a unit coordinate), so adding D's M1 gives trace difference A_1. If h is pure/full, choose a first-projected sheet and add D's low-grade seed, giving an integral oriented diagonal difference A_1. The retained-primitive Fourier bound from A14 gives
    0 < |A_1| <= 2^|H| (Q_C / Q_H) Q_D.
All primaries of C outside H are squarefree, so
    (U_C Q_D) / ((Q_C / Q_H) Q_D) = product_(p in H) p^ceil(e_p/2) > 2^|H|.
This contradicts the full-outside divisor. It excludes any such h, including a primitive first of any shape.

If C has a primitive first but no coordinate-spanned nonzero first, it is mixed M1. Two members of this primitive orbit attain every local frequency by the independent odd two-unit-sum property. Both sheet minima are <=2 everywhere, and unit-bearing mixed blocks are immediate. All unit-bearing blocks are therefore M1/M2/C2. The shallow-unit theorem applies with arbitrary D. This completes the primitive-first obstruction in all cases. Finally, if C has at most one repeated primary, the required repeated-unit first cover exists by sheet separation (vacuous if none). So a coordinate-spanned component in a surviving split has at least two repeated primaries.

## 3. Two-primary local arm structure

Now C consists of p^a q^b and has only mixed nonzero first blocks. There is no primitive first by section 2. A p-unit first and a q-unit first exist by separation, and their other coordinate is nonunit. Their product reaches a primitive tuple, of exact minimum two; its earliest block is either M2 or C2. Galois invariance gives the same shape at all primitive tuples; call this T.

Every p-unit local frequency has minimum <=3. Choose a p-unit first with that p-coordinate (by its unit orbit); the remaining difference is on the q-axis, reached at minimum <=2. The symmetric argument covers the q-unit slab. Thus unit-bearing local types in C are M1, M2, C2, M3, C3. The two arms (p-unit and q-unit) each contain M1 and meet at the common primitive type T. Every point on either arm can be compared with T by changing only the non-anchor coordinate. In particular every prime r of C has an M1-to-T comparison at fixed unit in the other prime.

If T=C2, any unit-bearing target of minimum three is C3, not M3. Indeed let the target have p-unit coordinate x and q-nonunit coordinate y. Choose a p-unit first h with p-coordinate x. Using two members k,k' of a q-unit first orbit, arrange that their p-coordinates cancel and their q-coordinates sum to y-h_q. This is possible independently in the CRT factors. The sum h+k is primitive (one summand unit and the other nonunit in each coordinate), with full W2. Multiplying its two pure projections by the mixed first at k' fills W3 at the target. The symmetric statement holds on the other arm.

If no unit-bearing type has minimum three, the shallow-unit theorem already excludes C. In what follows at least one M3 or C3 occurs.

## 4. Primitive scalar T=C2

For either prime r, compare the M1-to-C2 transition on the opposite unit arm. Locally it forces f1=f2. At every mixed D minimum i, the product comparison is M_(i+1) versus C_(i+2), forcing f_(i+1)=f_(i+2). At every diagonal D sheet minimum t it gives the same adjacent equality f_(t+1)=f_(t+2) in sheet order. Thus all f1,...,f_(J+2) coincide.

Choose an arm containing C3 (section 3 excludes M3). For its changed prime r, compare C3 with T=C2 at a D sheet minimum J. Both shifts of that sheet are by the local minimum, and the blocks are scalar if the D minimum block is mixed, so f_(J+3)=f_(J+2). Every grade on the entire r-unit slab is now in the collapsed range: D=0 gives grades <=3; a diagonal D shifts by at most three; a mixed D times M1 or M2 is immediate with second grade at most J+3, and C2/C3 give scalar grades at most J+3. Constant trace residues contradict section 1.

## 5. Primitive mixed T=M2: D cannot have a diagonal block

The M1-to-M2 comparison for each r gives f1=f3, and adding D mixed minima i=1,...,K gives f_(i+1)=f_(i+3). For K>=1 this alternates the residues through K+3. Adding a diagonal D sheet minimum t gives f_(t+1)=f_(t+2). If D has any diagonal block, some t<=K+1 merges the two residues; all later t>K extend the collapse through J+2. For K=0 the adjacent chain at every t=1,...,J together with f1=f3 gives the same conclusion. Thus all residues through max(K+3,J+2) coincide.

If M3 exists, choose its arm and changed prime r. Comparing M3 with T at mixed D maximum K (if K>0) gives f_(K+4)=f_(K+2). At any diagonal D maximum sheet minimum J>K, it gives f_(J+3)=f_(J+2). These extend the collapse to max(K+4,J+3). If there is no M3, choose a C3 arm; comparison at a diagonal D maximum J>K gives the latter extension, while the initial range already covers all mixed-D products with C3. If K=0, diagonal shifts alone suffice. If J=K, the mixed maximum bounds cover the diagonal range as well. In every case all grades at r-unit local C targets times arbitrary D are collapsed (including D=0). This contradicts section 1. Therefore D has only mixed earliest blocks at nonzero frequencies, with J=K>=1.

## 6. A full-power bridge eliminates every local C2

Suppose C contains a C2 at any nonzero local frequency, including all-nonunit ones. D, having only mixed earliest blocks, has both M1 and M2 by A14's local seed lemma; its primary axes are M1 or M2.

For any primary P in D, switching its coordinate zero to exact order p at a fixed C background yields full-P trace congruence. If its axis is M1, use the primitive C M2 background to obtain P|A_2. If the axis is M2, use the C2 background: the scalar shift 2 to 4 gives 2A_2, hence P|A_2 because P is odd.

For a primary P in C the axis is M1, M2, or C2 (no coordinate-spanned firsts, and no pure later block). Use the D M1 and M2 backgrounds. For M1, comparing D M2 with its product gives P|A_2 by trace. For M2, the pair congruences (1,2)~(3,4) and (2,3)~(4,5) modulo p^ceil(e/2) overlap, giving p^ceil(e/2)|A_2. For C2, comparing D M2 to scalar C4 gives the same divisibility by root matching. Therefore U_C Q_D | A_2.

Retain both primaries of C primitive and add D's M1. The two mixed pairs (2,3) and (3,4) give 0<|A_2|<=4 Q_D by the retained-primitive bound. But U_C>=3*5>4, a contradiction. This proves there is no C2 anywhere in C.

## 7. The last mixed-arm obstruction

For each r the M1-to-M2 transition gives alternating residues through K+3 as in section 5 (not necessarily distinct). If an M3 appears on the arm varying r, compare with T=M2 at a mixed D minimum K: equality of the shifted pairs forces f_(K+4)=f_(K+2), extending the same alternation.

Suppose there is a C3 on the q-unit arm. For modulus p the comparison with T at D M1 gives scalar grade 4 versus pair (3,4), forcing f3=f4 and merging the alternating colors. All f1,...,f_(K+3) coincide. The p-unit slab could avoid constant trace only if it contains an M3, whose product with D mixed maximum K can involve f_(K+4). Thus an M3 exists on the p-unit arm. No M3 can exist on the q-unit arm, since that would extend the collapse modulo p to K+4.

For modulus q the M3 on the p-unit arm extends alternation through K+4. The two alternating residues must now be distinct: otherwise all grades on the q-unit slab are collapsed and its trace is constant. Compare the C3 on the q-unit arm with the frequency obtained by zeroing its q-coordinate (leaving its nonunit p-coordinate fixed). This gives zero or a p-axis block M1/M2, since there is no C2 anywhere and no pure/full first. Fix D M1. The C3 product is scalar grade 4; the other product has pair (1,2), (2,3), or (3,4), respectively. Each pair has two distinct residues modulo q and cannot match the scalar. Contradiction. The symmetric argument excludes C3 on the p-unit arm.

There are now only immediate mixed types M1/M2/M3 on the unit-bearing domain of C. At least one M3 exists by section 3. Choose its changed prime r. The extended alternating residues through K+4 make every trace on the r-unit slab equal to f1+f2: products with any mixed D block are immediate mixed (even if that D block was delayed), and D=0 is also immediate. This contradicts the nonconstant slab lemma. The two-primary mixed-first theorem is proved.

## 8. Scope and formal verification

The theorem uses only the exact axis and separation properties, the congruence and short-Fourier bounds, the already established shallow-unit result, and the elementary arm argument above. [TwoPrimaryMixed100.lean](../sims/TwoPrimaryMixed100.lean) checks the finite residue implications and short-gap contradictions under the stated algebraic hypotheses. It is not a full Lean formalization of the Fourier or graph theory. Independent mathematical review and scoped external priority remain open.

The six-primary 2+4 residual is now restricted to a two-primary coordinate-spanned first component with both primes repeated and no primitive first, and a four-primary all-mixed-first complement. In a 3+3 split neither component can have primitive first support; any coordinate-spanned component must have at least two repeated primes without joint repeated-unit first coverage. These are new necessary restrictions, not a resolution of the original conjecture.
