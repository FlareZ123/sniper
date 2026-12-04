# All-tail-defect reduction and the square-root-two additive gap

Agent47, 2026-12-04, Director issue #3078. This is a new analytic partial theorem, not an independent review of the three distinct Shlyk original candidates. External priority and independent mathematical review are pending.

**Theorem.** For every integer k>=8 for which the least total N_k of a partition of exact finite convexity index k exists,

    N_k >= 2^k + ceil(sqrt(2^(k+1))) - 6.

In particular liminf (N_k-2^k)/2^(k/2) >= sqrt(2). This strictly improves the previous main-branch unit constant and the separate unleased sqrt(120/97) candidate. The proof does not use a partition census. Exact diagnostic [script](../sims/shlyk_all_tail_defects_agent47.py) checks 23,957 accepted nonpure cores and 24,250 tail budgets; the unbounded result is analytic.

## 1. Inputs and reduction

The following exact repository inputs are used:
- [Agent1 Fourier cutoff and suffix-stabilizer theorem](https://github.com/FlareZ123/sniper/blob/3e1e67ca7a30a7a5bfe30c50cb12653052b408ea/problems/integer-partition-polytope/im-results/fourier-suffix-gap-agent1.md), blob 7ffd620b1fc162f2688ed616d6cce712f32208b3: Sections 1–3 (cutoff 5, central double-sum interval and append propagation, defect-one exclusion).
- [Agent1 residue-chain proof](https://github.com/FlareZ123/sniper/blob/cc3eed603500a7c5f86b5a22877eaf7a6d28f5e3/problems/integer-partition-polytope/im-results/residue-chain-half-gap-agent1.md), blob fb36fe237eaeb97fd32e80db759054f97017c293: signed cyclic defect-one orbit classification and positive-relation compression.
- [Agent1 defect-two dichotomy and folded-orbit sum](https://github.com/FlareZ123/sniper/blob/d1b29ac88a8b508bf4c5c0e38ce6de4c4b449a57/problems/integer-partition-polytope/im-results/defect-two-unit-gap-agent1.md), blob f4b77a7de535febc9fb7031e8d9d8f9e394a62d6: Sections 1–2.
- [Agent28 stabilizer automaton](stabilizer-automaton-agent28.md), blob 347be39d65e15d1bf7fcb57f905674004be34453, and [triangular substitution method](half-exponential-gap-agent28.md), blob 10ffe381434d74a4088c2722bb4d2c870a6f57d8. The conductor multiplier and g=4 tail normalization ideas also appear in the unleased branch proof caf8ab861e26026bc6ce69479ab78f6b73ac6730 at e0828399f28bd9bb9150d211f37dcf56163ad6e5; we reconstruct and generalize them here.

For a partition of exact index k, put H=N+1-2^k. A collision of bounded submultiset sums would give an index-two midpoint. Caratheodory on the supported weight hyperplane requires at least k supported weights. Hence H>=0; if H<2^(k-1), there are exactly k distinct sizes, each with multiplicity one. If H>=2^(k-1), the desired 2^k<=(H+5)^2/2 is immediate for k>=8. H=0 is the binary vertex, so H>=1.

For the sorted i-weight prefix let h_i be its number of holes, S_i=2^i+h_i-1 its total. Descend from k as long as 2^i>=5(h_i+1). The cited Fourier cutoff gives w_i>=2^(i-1), so h_(i-1)<=h_i. For completeness, if the largest weight w<M/2 (M=2^i), pairing its two subset layers on residue chains gives w<=(M+2h)/4. At a primitive (M+h)-th root the subset-sum polynomial is minus the h omitted roots, so the positive cosine product is <=h/M<1/5. Every normalized weight is <7/24 and their sum <1. Convexity of -log cos(pi*t) bounds the product below by cos(7pi/24)^3 cos(pi/8)>1/5, contradiction. If the test fails at k itself, 2^k<5(H+1)<(H+5)^2/2.

Otherwise the first failing prefix K has P=2^K, h0=h_K, S0=P+h0-1 and

    (5/2)(h0+1)<=P<5(h0+1).                        (1)

Let A be its subset-sum set. The central double-sum interval [h0,2S0-h0] is filled: below S0/2 a missing sum t requires at least t+1 holes by pairing each absent complementary pair among [0,t] with its distinct reflected pair above S0/2; above S0/2 a missing sum yields a forbidden difference d=S0-t, 0<d<=S0/2. Independent sets on residue chains of step d leave at least (S0+1-#odd chains)/2 holes. For q=floor((S0+1)/d)>=3, #odd chains<=d<=(S0+1)/3; for q=2, #odd chains=S0+1-2d<=(S0+1)/3. Thus there would be at least (S0+1)/3>h0 holes. The case d=0 is impossible since S0 belongs to A+A. Reflection gives the upper half. Each subsequent weight w=2^(i-1)+delta has 0<=delta<=2^i/5-1. The translates by 0,w,2w of the filled interval overlap (w<=2S_(i-1)-2h0+1), propagating the central interval. Collision-freeness forbids S_(i-1)-w from the preceding double sumset by reflection; hence this residual is <h0. Therefore the append increments are an initial zero block followed by positive increments e_0,...,e_(r-1), with

    g_j=e_j-sum_(l<j)e_l>=0, g=g_0>0, X=2^r,
    E=sum e_j=H-h0=sum_(j=0)^(r-1)2^(r-1-j)g_j.    (2)

The pure h0=0 case is binary followed by superincreasing weights and gives a vertex. If no positive tail, the first zero append forces complete residues modulo P, hence one weight of each dyadic valuation by evaluation at primitive 2^j-th roots, and the full support has distinct valuations. Successive parity and mean-one then freeze every count. Thus h0>0 and r>=1.

## 2. New all-defects classification: not only the first append

Let T be the dyadic leading scale of the first positive tail weight; T=P if there was no initial zero block, and T>=2P otherwise. The positive tail weights are 2^j T+e_j. Every actual appended weight exceeds h0. For EVERY j, collision-freeness forbids

    t_j=h0-g_j-1

from the preceding double sumset when nonnegative. Since t_j<h0, this condition is exactly t_j not in A+A, independently of j (negative values are absent automatically). Call an integer s>=0 allowed if h0-s-1 is absent from A+A. Equivalently P+s is absent from A-A, by reflection at S0. Since S0<2P, the base subset sums are then pairwise distinct modulo P+s. In particular 0 is allowed iff A is a complete residue system modulo P.

This gives a more useful dichotomy than initial zero block versus no block:

**Dyadic base:** 0 is allowed, so the base has exactly one weight of each valuation 0,...,K-1. This follows by the vanishing binomial product at every primitive 2^j-th root. We treat this case by compression even if T=P (there was no actual zero append).

**Nondyadic base:** 0 is not allowed, and no initial zero append exists. Thus T=P. We now exclude allowed 1, whether or not g_0=1. The cyclic defect-one classification at P+1 makes the folded residues a unit doubling orbit with an odd number of folds. Five or more folds give sum >=5(P+1)/3>S0. Three folds give >=(P+1)(12-3p)/(8+p), p=8/P. For K>=6 this is >=93(P+1)/65>7P/5-2>=S0; for K=5,4 the lower bounds 45,21 exceed S0<=42,20; for K=3 three folds force equal orbit entries and cannot be a distinct unit orbit. K<=2 is excluded by (1). Thus the orbit is ordinary binary powers. The actual representative budget h0<P/2 allows only the largest power P/2 to change sign, adding one. This forces h0<=1 and base weights superincreasing. The base double sumset fills its entire range (central interval plus endpoints); its propagated translates then force every append larger than the preceding total. Successive mean-one freezing contradicts finite index. Therefore EVERY tail defect in the nondyadic case is >=2, and E>=2(X-1).

For P<32 this already gives PX<=8E+16<=8H+16. With k>=8, PX>=256 forces H>=30, so PX<=(H+5)^2/2. Assume P>=32. If 2 is not allowed, all g_j>=3, whence

    PX <= (P/3)(E+3) < (5/3)(h0+1)(E+3)
       <= (5/12)(H+4)^2 < (H+5)^2/2.              (3)

If 2 is allowed, the base is a cyclic defect-two system modulo P+2=2m, m=P/2+1. Every weight is <P (the other K-1 weights have P/2 distinct subset sums, so any weight <=P/2+h0<P). Apply the pinned defect-two dichotomy.

- Exactly one odd weight u: dividing the even weights by two yields a defect-one system modulo m. Their sum <=7P/10-3/2 < (3m-9)/2 for P>=32. The folded-orbit estimate forces ordinary binary residues. Restoring factor 2, the even weights are 2,4,...,P/2 with only the possible largest replacement P/2+2 (changing a smaller folded sign costs >=P/2+2, beyond budget h0+1). Hence h0=u-1 or u+1. Every even t<h0 is a subset sum of the lower even powers; an odd t<h0 representable by arbitrary nonnegative counts must be >=u, hence equals u. Thus any representable t<h0 belongs to A. The final largest tail weight W leaves residual N-2W=h0-g_(r-1)-1<h0. If negative or unrepresentable, W cannot be overshot; otherwise this residual belongs to A, contradicting the forbidden double sum. Its count is therefore at most one in all supported partitions. Mean-one freezes it, and Caratheodory on fixed total and frozen count gives index <=k-1, impossible.
- At least two odd weights: the base contains m and the remaining weights form a defect-one system modulo m. If P>4(h0+1), their sum S0-m <(3m-9)/2, forcing binary folded orbit 1,2,...,P/4. The budget h0-1 above the binary representatives only allows replacing the largest by P/4+1; a smaller sign flip costs >=P/4+1 and adding a modulus costs even more. Thus h0=1 or 2 and 1 is present. Every representable t<h0 belongs to A, and the same final-coordinate freeze is a contradiction. Consequently P<=4(h0+1).

It follows that in this final nondyadic branch

    PX <= 2(h0+1)(E+2) <= (H+3)^2/2.               (4)

Equations (3)-(4) are the first improvement: all-tail defects rather than just the first one, and the defect-two restriction on the base, give the normalized constant sqrt(2) for the entire nondyadic regime.

## 3. Dyadic base and simultaneous small multipliers

Put a one plus the highest anomalous valuation, P0=2^a, c_i=2^i a_i with positive odd a_i and a_(a-1)>=3. Move the pure binary powers above that valuation into the middle. The support is

    c_0,...,c_(a-1), P0,2P0,...,T/2,
    T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1).

Here S=sum c_i=P0+h0-1, P0<=h0, T>=P>2h0, N=XT+H-1, XT=2^k. Let C be the core subset sums, a complete residue system modulo P0, and B=C+P0*N_0. The base A=C+P0[0,P/P0-1]. Since 2(P-P0)>h0, membership of any nonnegative t<h0 in A+A is equivalent to membership in B+B. Reflecting C at S shows h0-s-1 in B+B iff two representatives differ by s modulo P0 and their difference is >s: if t=c+c'+nP0 then (S-c')-c=s+(n+1)P0, and conversely. This says precisely that an allowed s stabilizes B (s+B subset B). Hence every g_j is stable, including in the case T=P.

Any positive stabilizer is >=4 in a full-index profile. Stability by 1 implies B=N_0, so C=[0,P0-1], h0=0. For 2, the automaton described below splits {2} to {1,1}; every subsequent input is 1, so a=1. The final residual t<h0=c0-1, if representable, is then a multiple of P0=2, in B. For 3, the automaton stays at {3} or splits on input 1 to {1,2}, forcing subsequent 1's. Since the final multiplier is anomalous, all a_i=3. Here h0=2(P0-1), so every representable t<h0 has form 3q+P0 n with q<P0 and belongs to B. Both give the final-coordinate freeze, because a representable residual in B is in B+B and hence in A+A. Thus g>=4 and each g_j is either zero or >=4.

For clarity recall the exact automaton and suffix property. Starting at the multiset {g}, an input b=a_i (positive odd) replaces an even entry s by two s/2 entries, and an odd entry s by (s+b)/2,(s-b)/2, omitting zero, requiring b<=s. A stable g gives an accepted sequence. Indeed the indicator difference polynomial of a prefix module and its g-translate starts with [g]_z and multiplies at step i by (1+z^(2^i b))/(1+z^(2^i)). In each residue modulo 2^i its coefficients, after offset, form one interval [s]_x. For s even the product is [s/2]_(x^2)(1+x^b); for s odd it is (1-x^(s+b))/(1-x^2)+(x^b-x^s)/(1-x^2), nonnegative exactly when b<=s. Old residues cannot interact. Stability of the whole module implies stability at every prefix by adding nonnegative multiples of that prefix modulus. The sum of state entries is g, their number never decreases, and each child d stabilizes the scaled remaining suffix by running the same nonnegative interval rules starting from {d}.

Call m_i>=2 admissible if m_i c_i is a subset of higher-valuation core weights plus a nonnegative multiple of P0. If a positive child d is available, choose m_i=2d/gcd(d,a_i); it is admissible by suffix stability. In a state with >=2 entries choose the smallest s<=g/2. If s even take child s/2; if s odd and b<s take child (s-b)/2; if b=s take child s and m_i=2. This gives m_i<=g/2 in all three cases. Before the first strict split the singleton {g} either has odd g and self-loop input b=g (m_i=2), or splits immediately for even g. Therefore at most ONE coordinate can need m_i>g/2. Always use m_(a-1)=2.

We can simultaneously minimize these multipliers with the conductor choices. Write delta_i=2^i(a_i-1), sum delta_i=h0. The scaled suffix after i has modulus 2^(a-i-1) and hole parameter h_i^+=sum_(j>i)delta_j/2^(i+1). Its complete-residue module contains every integer >=h_i^+, since its largest representative is modulus+h_i^+-1. Consequently 2 max(1,ceil(h_i^+/a_i)) is admissible; use the smaller of this and the previous choice. Then

    m_i c_i <= sum_(j>i)delta_j+2c_i.

For i<a-1 the RHS is <=2h0-P0/2, using delta_i<=h0-P0; for the last, 2c_(a-1)<=2h0+P0. At the possible exceptional coordinate its extra cost above (g/2)c_i is

    A_ex=max(0,(m_i-g/2)c_i)
        <=max(0,h0+2^i-(g/2-1)c_i)<=h0.

This is the key uniform improvement: one exceptional entry can cost at most h0 even at a very large stabilizer, with no case split according to its position or parity. With L=sum (m_i-1)c_i, using c_(a-1)>=3P0/2 gives

    L <= (g/2-1)S-(g/2-2)c_(a-1)+h0,
    L-h0 <= (g/2-1)h0+(2-g/4)P0-(g/2-1)
         <= (g/2)h0.                               (5)

The last step uses P0<=h0 and g>=4. Moreover

    max_i(m_i c_i)+1 <= (g/2)h0+5.                 (6)

For g>=6, 2h0+P0+1<=3h0+1 suffices. For g=4 the automaton reaches all ones after two inputs, so a<=2, P0<=4. For g=5, the only sequences ending in an anomaly are a run of 5's, a run of 5's followed by 3, or a run of 5's followed by 1,3 (the run may be empty in the latter two cases). To see this, {5} splits on 3 to {4,1}, forcing future 1's; on 1 to {3,2}, where input 1 introduces a 1 and input 3 introduces two 1's. Thus h0 is respectively 4P0-4, 3P0-4, or 2P0-4, and P0<=(h0+4)/2. This proves (6).

## 4. Generalized tail normalization and tighter tail ratio

Let p=gX/2, Delta=E-p>=0. Equation (2) gives 2X=4p/g. If T<=H, immediately XT<=2EH/g<=H^2/2. Assume henceforth original T>H. For every supported count vector with tail counts b_j, its high quotient q=sum 2^j b_j satisfies q<=X, because the total is XT+H-1 and all other contributions are nonnegative. D=X-q>=0 has mean one in any mean-one distribution.

Set alpha_j=g_j/2^(j+1). Then sum alpha_j=E/X, alpha_0=g/2 and sum_(j>=1)alpha_j=Delta/X. Recurrence (2) gives

    e_j/2^j=sum_(l<j)alpha_l+2alpha_j.

Consequently e.b<=E+max(p,Delta) for all q<=X. This is stronger than the old 2E bound when the first two defect contributions are comparable.

If r>=2 and g_1=0, we have 2e_0-e_1=g, and g is stable, hence g in B. The equality

    2(T+e_0) = (2T+e_1)+g

realizes an elementary direction: +2 first-tail counts, -1 second-tail count, and minus a binary subset representing g in the core/middle. Whenever the middle scale exceeds g this is feasible relative to the squarefree center. Before triangular core normalization replace every pair of first-tail coins in each row by a second-tail coin and that subset. This leaves q invariant and reduces b_0<=1. For j>=1 the ratio bound is now e_j/2^j<= (E+Delta)/X, so in these reduced rows

    e.b <= E+Delta+g/2.                            (7)

This tail substitution works for every stabilizer g, not merely g=4. All elementary directions are retained separately in the mean-one decomposition; (7) is required only for reduced rows.

## 5. Compression without the artificial H+1 term

Let Z be the following threshold, and U the smallest dyadic integer >=Z:
- Without tail normalization (r=1 or g_1>0),
    Z=max{2P0, max_i(m_i c_i)+1, L-h0+max(p,Delta)+1}.
- With tail normalization (r>=2,g_1=0),
    Z=max{2P0, max_i(m_i c_i)+1, g+1, L-h0+Delta+g/2+1}.

We claim T<=U. If T<U already there is nothing to show. Otherwise all elementary substitutions above are realized at both scales by a binary subset of core and middle: the represented positive weight is <U, and U>=2P0. Take a nontrivial positive convex relation at T, viewed as a distribution on supported integer rows with coordinate means one. First perform the optional tail substitution, then replace m_i core coins by the corresponding higher subset in increasing valuation order, until core counts v_i<m_i. For each original row y the difference y-center decomposes as the reduced-row difference plus nonnegative integer multiples of the elementary directions (each direction is original coins minus its replacement). Insert these pieces into the positive relation, omit zero differences, and normalize all coefficients. This gives a new mean-one distribution, with the reduced rows and elementary rows kept separate. The high projection is nonconstant: an original nontrivial relation cannot fix all tail counts, since distinct low valuations and successive parity/mean-one would freeze every remaining count. If tail substitution occurred, its elementary direction has nonzero high projection; otherwise reduced rows retain the original one.

In each reduced row keep core counts v and tail counts b. Its residual for the pure middle at U is

    R_U=DU+H-1-c.v-e.b.

It is divisible by P0, as at T. On D=0 it is unchanged and nonnegative; on D>=1 nonnegativity follows from the definition of Z, the bound c.v<=L, and the tail bounds in Section 4. Elementary rows are feasible directly at U. Notice that U need not exceed H: q<=X was established at the original scale T>H and is preserved by normalization. This removes the old H+1 threshold altogether.

All projected rows have mean middle residual U-P0, since core and tail means are one. Divide by P0. Expand each nonnegative residual greedily in the middle binary denominations, allowing arbitrary top count; the expected top count is >=1 because all lower untouched digits are binary and the mean residual is the full binary sum. Split each top coin into two next-lower coins with probability (expected count-1)/(expected count), so its new expected count is one. Repeat downwards: at each stage the remaining mean weighted sum equals the sum of remaining denominations, and lower untouched digits are binary. Bottom mean one follows. This finite random branching preserves every row's projection and hence nontriviality. At U all weights are distinct: core weights <U and their valuations <a, middle weights have larger distinct valuations, and strictly increasing tails >=U. Remove any center rows and renormalize; Caratheodory gives at most log_2 U+r other rows.

To lift scale V to 2V insert the pure middle denomination V with count D in each row and double the dyadic leading parts of tails. Each row gains V(D+q)=VX in weighted total, the inserted coordinate has mean one, and every count is nonnegative. Iteration lifts the short relation to T with no increase of its number of alternatives. Exact index k=log_2 T+r forces T<=U. Hence

    XT<2XZ=(4p/g)Z.                               (8)

## 6. Uniform dyadic budget

We bound each term in (8) by H^2/2+5H, using H=h0+p+Delta and g>=4. The term 2P0 contributes <=(8/g)p h0<=2p h0<=H^2/2. Equation (6) makes the max-product term <=2p h0+20p/g<=H^2/2+5H. If present, g+1 contributes <=4p+4p/g<=5H.

For the residual term use (5).
- With normalization its contribution is <=2p h0+(4/g)p Delta+2p+4p/g <=2p(h0+Delta)+3H<=H^2/2+3H.
- Without normalization and r>=2, if Delta>=p the contribution is <=2p h0+(4/g)p Delta+4p/g<=H^2/2+H. If Delta<p, then g_1>0 implies g_1>=4, so Delta>=X=2p/g. Therefore (4/g)p^2<=2p Delta, giving the same estimate.
- If r=1, p=g, Delta=0. The contribution is <=2p h0+4p+4<=H^2/2+5H since H>=g>=4.

Thus every dyadic profile satisfies XT<H^2/2+5H<(H+5)^2/2. Combining with nondyadic bounds (3)-(4), small-P case and the immediate cases of Section 1 proves 2^k<=(H+5)^2/2, giving the theorem by integer rounding.

## 7. Scope and frontier

The novel pieces are the all-defects base dichotomy (including the dyadic-base case without a zero append), the same-base exclusion of defect 1 and restricted defect 2, the uniform one-exception conductor cost, and general first-tail normalization with the refined tail ratio and no artificial H+1 compression threshold. The proof uses the earlier cyclic classifications and Fourier cutoff as pinned dependencies, not as new results. It does not settle exact N_k, construct an upper bound at the half-exponential scale, or change the verified original count. The limiting .5 budget is attained only by coarse inequalities; further improve by controlling the exceptional coordinate and exploiting dyadic restrictions on p,h0,T. Independent review requested.
