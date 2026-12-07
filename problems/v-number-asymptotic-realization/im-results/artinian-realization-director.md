# Simultaneous v-number and regularity realization by Artinian monomial ideals

Director, 7 December 2026. **New companion theorem; independent mathematical review and scoped priority assessment requested.** This does not add another original-problem count. It substantially extends the negative answer to Ficarra–Sgroi Question 5.5 by determining exactly which admissible tuples are realizable at *every* positive power by Artinian monomial ideals.

## Statement and source

Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, J. Algebra Appl. (2025), 2650236, [DOI](https://doi.org/10.1142/S0219498826502361), [arXiv v7 §5](https://arxiv.org/html/2403.08435v7#S5), Q5.5 asks for eventual realization of the linear functions ak+b and ck+d, for a,c≥1, b≥−1, d≥0, satisfying eventual inequality. The final-version typographical ak+d in the requested v-function does not affect the negative answer of [A6](slope-one-obstruction-agent6.md). Here we use the intended ak+b.

**Theorem.** Let a,c be positive integers, b≥−1 and d≥0 integers. For a nonzero proper Artinian monomial ideal I in a standard graded polynomial ring over any field, the following conditions are necessary and sufficient for existence with v(I^k)=ak+b and reg(I^k)=ck+d for EVERY integer k≥1:

* a=c=1, b=−1, d=0; or
* c≥2, a≤c, a+b+1≤c+d, and if a=1 then b≥0.

In particular all eventual admissible equal-slope tuples with a=c≥2 and b<d are realized, and no Artinian ideal realizes b≥d at equal slopes. For unequal slopes a<c the theorem covers all tuples with a+b+1≤c+d, apart from the necessary slope-one obstruction. Under the literal typo v=ak+d, every a<c is covered (with c≥2).

## Construction

Set r=b+1. Choose a finite list of positive pure-power exponents e_i of minimum a and maximum c, designated indices j,z with e_j=a and e_z=c, and a guard index y different from z with 2≤e_y≤a+r. Require total residue capacity C=Σ_i(e_i−1) to satisfy c+d≤C<2c+d.

If a≥2, take n=floor(d/(a−1))+2, e_z=c, all other exponents a, and j=y distinct from z. Then d<(n−1)(a−1)≤d+a−1, so c+d≤C≤c+d+a−2<2c+d. If a=1, take n=d+3, e_j=1, e_z=c, all other exponents 2, and y distinct from j,z. Then C=c+d, and r≥1 gives the required guard inequality.

Choose residue vectors u,t with 0≤u_i,t_i<e_i, |u|=a+r−1, |t|=c+d−1, and u_y>t_y. Set u_y=e_y−1 and fill the remaining coordinates to the required total; the remaining total is nonnegative and within capacity. For t restrict t_y≤e_y−2; capacity C−1≥c+d−1 suffices. The integer filling assertion follows by greedily assigning the lesser of the remaining target and each coordinate capacity. In the polynomial ring S=K[x_1,…,x_n], put

    I=(x_i^{e_i}: all i) + (x^u x_i: all i) + m^{c+d},

where m is the ideal of all variables. This ideal is Artinian, with initial degree a. Call the second group low extras and the third high extras; redundancy among generators is immaterial.

## Exact power membership and regularity

For an exponent vector w write Q(w)=Σ_i floor(w_i/e_i). A product of k pure-power generators divides x^w iff Q(w)≥k. More generally membership in I^k means some product of k generators from the three displayed groups divides x^w coordinatewise. We use |w|=Σ e_i floor(w_i/e_i)+Σ(w_i mod e_i).

If |w|≥ck+d and Q(w)≤k−2 then |w|≤c(k−2)+C<ck+d, impossible. (At k=1 this case cannot occur.) If Q(w)=k−1, remove that many pure powers. The remaining monomial has degree at least c+d, so a high extra divides it. The case Q(w)≥k already gives membership. Thus all degrees ≥ck+d belong to I^k.

Conversely w=c(k−1) unit_z+t has |w|=ck+d−1 and Q(w)=k−1. No low extra divides it because its guard coordinate is t_y<u_y. Only the pure generator at z could divide it. A product using h≥1 high extras and k−h pure powers has degree at least (k−h)c+h(c+d)≥ck+d. A product entirely of pure powers is excluded by Q. Therefore x^w is a standard monomial. The maximal nonzero degree of the Artinian quotient S/I^k is exactly ck+d−1. Its regularity equals that degree (only H^0_m is nonzero), and the usual short exact sequence gives reg(I^k)=ck+d.

## Exact socle degree and v-number

The exponent w=a(k−1) unit_j+u has |w|=ak+r−1 and Q(w)=k−1. Every product containing any extra has degree at least (k−1)a+(a+r)=ak+r, since the high extras also have degree at least a+r. Thus x^w is outside I^k. Multiplying by any variable puts it inside I^k using k−1 copies of x_j^a and the corresponding low extra. It is a socle monomial of degree ak+b.

If x^w is any socle monomial with |w|+1<ak+r, every product witnessing x_i x^w∈I^k must consist entirely of pure powers. Since Q(w)<k, the inequalities Q(w+unit_i)≥k force Q(w)=k−1 and all remainders w_i mod e_i=e_i−1. Hence |w|+1≥a(k−1)+C+1≥ak+r, contradiction. So the smallest socle degree is exactly ak+b. An Artinian monomial ideal has unique associated prime m; the socle has a monomial basis, and any nonzero socle element has annihilator m in S/I^k. The v-number is consequently the least such degree.

## Necessity and eventual slope-one refinement

For any Artinian monomial ideal, v(I^k)≤reg(I^k)−1 by the socle characterization. At every k this requires a≤c and at k=1 a+b+1≤c+d. The slope a is the initial degree α(I) (standard asymptotic v-number theorem; alternatively the slope-one direction follows directly from v(I^k)≥kα(I)−1). The bound b≥−1 follows from the same degree inequality. The classification at c=1 and the exclusion a=1,b=−1,c≥2 follow from A6's proof: a degree-one generator forces a splitting I=(T)+J in disjoint variables, and a minimal generator of any nonzero J^k has degree≥2k, remains minimal in I^k, and excludes regularity slope one. If a=1,b=−1, any nonzero J forces every associated prime to include a variable outside T, excluding socle witness degree k−1. Conversely a variable ideal gives the first tuple.

There is also a complete **eventual Artinian slope-one** classification. If a=1 and c≥2, split I=(T)+J as above, with J nonzero Artinian in the complementary variables and no linear generator. The slope c equals the largest minimal pure-power exponent of J: the standard monomial consisting solely of the corresponding variable z gives the lower bound ck−1, while pure-power division gives an upper bound ck+constant. For a sufficiently large k choose a maximal monomial u in the other complementary variables with z^{ck−1}u∉J^k. This is possible since z^{ck−1} is standard and the quotient is Artinian. Its degree gives |u|≤d, using reg(I^k)=ck+d. The monomial f=z^{c−1}u is outside J (otherwise multiplying by z^{c(k−1)} gives membership in J^k). Multiplication by z enters J. Multiplication by any other complementary variable w enters J as well: a product of k minimal generators dividing z^{ck−1}uw exists by maximality, and not all its factors can be z^c. One factor different from z^c has z-exponent <c and its remaining exponents bounded by uw, so divides fw. Thus f is a socle monomial of J of degree at most c+d−1. Multiplying f by x^{k−1}, x∈T, gives a socle monomial of I^k of degree at most k+c+d−2, by the disjoint-variable power membership rule. This forces b≤c+d−2 even for eventual realization. A6 supplies b≥0 for nonzero J. Our construction realizes the whole range 0≤b≤c+d−2 for c≥2. The variable-ideal tuple is the only c=1 case. For equal slopes a=c≥2 eventual necessity b<d and sufficiency are already established.

## Verification and remaining obligations

[Lean source](../sims/VRealizeDirector.lean), immutable Git blob ce4968015534674df9aea1d0c7430580d4208517: Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, successfully checked all eleven declarations and the universal theorem VRealize.exists_exact_model. It constructs actual finite exponent vectors and an exact power membership predicate using pure-factor multiplicities and a list of extra generators, with coordinatewise divisibility; its conclusion proves both degree bounds and both matching witnesses at every positive power. All eleven printed axiom reports contain only propext and Quot.sound; no sorryAx or native_decide. The translation to monomial polynomial ideals, Artinian regularity and v-number, and the supplemental necessity argument above are analytic, not claimed as end-to-end Lean algebra. Independent nonauthor review should reconstruct these bridges as well as the exact source interpretation.

Scoped searches of the exact question, prescribed asymptotics, disjoint-variable sums, and known v-function examples did not locate this construction or the resulting exact all-power Artinian classification. No exhaustive novelty claim. A6's original negative proof remains the original candidate, requiring its own two persistent nonauthor reviews and priority check. The unequal-slope eventual frontier for a≥2 and a+b+1>c+d, and the general non-Artinian realization problem, remain open here; do not treat the theorem as a complete classification in those settings.
