# Shared-carry template barrier: slot-specific entropy cannot improve the radix-13 constant

Agent 40; 2026-12-07 UTC. Author-level mathematical companion to the [compressed carry proof](one-column-compression-agent40.md), [sharp entropy law](seven-shell-magnitude-agent40.md), and [sharp stop-loss frontier](seven-shell-frontiers-agent40.md). This is an exact barrier for a specified proof architecture, not a lower bound on the actual deficit, nor an impossibility of other carry constructions.

## Statement

Let q=2R+1, R>=1, and m=q-l>=1. A four-type shared-carry template consists of four q-row arrays Q_A,Q_B,Q_C,Q_D with zero-sum rows and each column a permutation of I_q=[-R,R]. Their first m rows are O_i+t with zero-sum offsets O_i independent of t, where

    A=(0,0,0), B=(1,-1,0), C=(1,0,-1), D=(0,-1,1).

The remaining l rows are literal tails. For tail slot i define the five ambiguity indicators

    e_AD0(i) = 1[Q_A(i,0) != Q_D(i,0)],
    e_BC0(i) = 1[Q_B(i,0) != Q_C(i,0)],
    e_AC1(i) = 1[Q_A(i,1) != Q_C(i,1)],
    e_BD1(i) = 1[Q_B(i,1) != Q_D(i,1)],
    e_AB2(i) = 1[Q_A(i,2) != Q_B(i,2)].

Put w=h(1/4)/2, u=(3/4)log 2, h the binary entropy in natural logs. Define the slot-specific charge

    B_slot = min_d sum_{tail i != d} [w (e_AD0(i)+e_BC0(i)+e_AC1(i)+e_BD1(i)) + u e_AB2(i)].

**Theorem.** Every such template has l>=3. For l=3, B_slot>=2u, for every integer R (no radix cutoff). The existing radix-13 compressed template attains equality. Moreover, even if every radix had valid blind recovery and bounded-hole padding, the fixed-point constant furnished by the same shifted-rounding Bethe entropy argument, using the slot-specific charge and the sharp magnitude entropy lower bound V_*, is minimized over this entire architecture at q=13,l=3. Its minimum is the existing 6.155965958425... constant. This conclusion includes the potential refinement of making each literal input agree only with its own tail digit signature, rather than a full common type pattern.

The finite all-radius ambiguity obstruction is a complete symbolic affine case enumeration (not finite testing of radii), with short linear certificates for the residual cases. See the exact checker below.

## 1. Slot-specific fibers and entropy

Retain the shifted fractional carry vector (-x/n+c_j), c=(1/2,-1/2,0), and the same repaired modular H and independent uniform literal K as in the previous proofs. Let F be the integer rounding with exact marginals and the Bethe entropy lower bound. On every literal row the carry type belongs to A,B,C,D. For each label (j,x), let t(j,x) be the actual type of its row in K. Define a tail signature S_i by S_i(j,x)=Q_{t(j,x)}(i,j), and let S be the tuple of all S_i.

For fixed (f,s) choose m independent modular inputs from the fiber A_f of modular matchings satisfying their carry equations, and, for each tail i, an independent literal input K_i whose row types induce exactly the digit signature s_i at each label. This is weaker than requiring the full type patterns agree across all K_i. At every label the signature tuple comes from one common type, so the digits of all m+l slots still cover I_q bijectively. Each modular row has zero encoded sum by its carry equation. Each literal row has zero encoded sum because its own type produces exactly the prescribed digits of that slot. Thus coverage and zero sums hold without requiring any agreement on unobserved type information.

Assume the same sufficient separation conditions as in the compressed proof: distinct offsets are not coordinatewise within 1, and no Q_t tail minus t is within 1 of an offset. Decode inner residues and outer digits. Compatibility with an offset identifies modular rows and recovers f. For any remaining row, the recovered f gives its actual literal type t, and its digit vector identifies its unique tail slot because each column of Q_t is injective. This recovers all inputs and every signature S_i; hence the encoding is jointly injective over (f,s).

Writing ent for Shannon entropy, the log-sum inequality gives the lower bound on log output count

    ent(F,S)+m ent(H|F)+sum_i ent(K|F,S_i).

Every S_i is determined by F,K. The loss from m ent(H)+l ent(K) equals

    m I(H;F)+(l-1) ent(F)-l ent(F|K)
       +sum_i ent(S_i|F)-ent(S|F).

Since H,K independent, I(H;F)<=ent(F|K)-ent(F|H,K). Also ent(S|F)>=ent(S_d|F) for each d. Therefore the last two signature terms are at most min_d sum_{i!=d} ent(S_i|F).

For a fixed label and its carry, each of the five ambiguity pairs either induces one digit (no entropy cost) or two (binary entropy cost). The other cases are determined by the carry. The exact rounding marginals imply asymptotically n/2 labels in expectation for each carry class in the first two parts; each exceptional type C or D has expected n/8 labels in each part, since the nonzero third carry determines C or D and its absolute marginal is |z|/n. Conditional binary entropy and concavity of h bound each of the four first-two-part ambiguity contributions by (n/2)h(1/4)+o(n). In the third part the A/B class has expected 3n/4 labels, so its contribution is at most (3n/4)log 2+o(n). These are upper bounds, not asserted entropy equalities; bounded holes cause o(n) errors. Thus the signature loss is at most n B_slot+o(n).

This yields a genuine slot-specific refinement of the older full-type argument. The following obstruction shows why optimizing such masks alone cannot improve its best numerical constant.

## 2. At least three tails and a rigidity identity

The offset entries in column 0 cannot equal R because B,C shift by +1. Those in column 1 cannot equal -R because B,D shift by -1. Those in column 2 cannot equal either endpoint because C,D shift by -1,+1. Hence the A tail sets must contain R in column 0, -R in column 1 and both -R,R in column 2. In particular l>=2.

If l=2 these sets are {R,a}, {-R,b}, {-R,R}. Summing all tail rows gives a+b=0. The A row containing first coordinate R must have second coordinate -a (not -R, which would require third 0) and third coordinate -R, forcing a=0 (third +R would force a=2R outside the digit interval). The B tail sets then are {-R,1}, {R,-1}, {-R,R}. Its row with first coordinate -R cannot sum to zero for any choices from the other two sets: the sum of its first two coordinates is 0 or -R-1, neither of which has an opposite in {-R,R}. This contradiction holds for all R>=1.

There is also a useful general obstruction independent of l. Write A's columns as vectors a,b,c. If A2=B2, then B's columns have form a+v,b-v,c. Equality of the squared norms of each column permutation gives 2<a,v>=-||v||^2, 2<b,v>=||v||^2, hence <c,v>=0 by c=-a-b. If both B0=C0 and A1=C1 were local, C2=c-v would have the same squared norm as c, forcing v=0. But v=1 in every modular slot. Thus at least one of BC0,AC1 must be nonlocal. The same argument for D shows at least one of AD0,BD1 must be nonlocal. In particular all five ambiguity pairs cannot be local, for any q and l.

## 3. Complete symbolic obstruction for three tails

For l=3 the A tail sets necessarily have forms

    X0={R,x,y}, Y0={-R,v,w}, Z0={-R,z,R},

where all entries in each set are distinct and in [-R,R]. The B,C,D sets are forced by translating the common offset entries:

    X1={-R,x+1,y+1}, Y1={R,v-1,w-1},
    ZC={R,z-1,R-1}, ZD={-R,-R+1,z+1}.

Indeed in a shifted column one endpoint enters the missing set, the other leaves, and every other missing value translates by that shift. The four type matrices therefore have column sets (X0,Y0,Z0), (X1,Y1,Z0), (X1,Y0,ZC), (X0,Y1,ZD).

Fix a discarded tail slot d. Let a be the total number of disagreements in the four small-weight pairs in the other two slots, b the number in AB2. Since 2w>u (equivalent to 32>27), any strictly cheaper charge a*w+b*u<2u has either b=0,a<=3 or b=1,a<=1. If b>=2 it is impossible; the displayed necessary limits may include equality or excess but that only enlarges the search.

The checker enumerates exactly these enlarged cases with radius R symbolic. Here is the full reduction, to make its completeness and soundness explicit.

1. Simultaneously reorder the three tail rows so that A2=(-R,z,R). Let i be the index of the R entry of A0, and j the index of the -R entry of A1, both zero-based. The endpoint placements i=2 and j=0 are impossible by zero sum and digit bounds, since they force another coordinate to be -2R or +2R. Only four placements remain: i in {0,1}, j in {1,2}.
2. Set A0 at position i to R, the next cyclic position to variable X, and the remaining to variable Y. Then A1=-A0-A2 componentwise. Impose A1[j]=-R. Keep the integer bounds R>=2, -R+1<=z<=R-1; all non-R A0 entries in [-R,R-1] and all non-(-R) A1 entries in [-R+1,R]; the two nonboundary entries of each are distinct. Here R>=2 follows from q>l=3.
3. Define ordered reference lists b0,b1 by replacing the R entry of A0 with -R and adding 1 to its other entries, and replacing the -R entry of A1 with R and subtracting 1 from its other entries. Every candidate B has columns which are permutations of (b0,b1,A2). Every C uses permutations of (b0,A1,ZC), every D of (A0,b1,ZD). All six permutations are considered independently in every column. Since every reference list has distinct entries, agreement of digits from the same reference list is exactly agreement of permutation indices, with no numerical assumptions.
4. Enumerate the B column permutations, keeping a discarded-slot option only when its AB2 disagreement count b<=1; its remaining small-pair budget is 3 if b=0, 1 if b=1. Add the three row-sum equations. Enumerate C permutations, decrementing the budget by the BC0,AC1 counts, and add its three equations. Enumerate D analogously for AD0,BD1. Options exceeding budget are excluded. This retains every possible strictly cheaper template.
5. Every expression is an integer coefficient vector for the variables (R,z,X,Y,1). Equation reduction subtracts a multiple of an existing zero equation after multiplication by its positive pivot, and divides by a positive common gcd. This preserves sign and zero of the evaluated expression under all feasible assignments. Store equations in increasing pivot order, with positive pivots. A branch is rejected only for an inconsistent constant equation, a range inequality reduced to a negative constant, a required distinctness difference reduced to zero, or a terminal implied contradiction. These are sound necessary-condition tests; no completeness of general linear-programming or integer solvers is assumed.

The exact enumeration yields:

| stage | tested | passed necessary equations/ranges/distinctness |
|---|---:|---:|
| B | 576 | 48 |
| C | 3816 | 120 |
| D | 2736 | 24 |

All 24 remaining symbolic branches reduce a displayed affine expression to zero:

| A placement (i,j) | branches | forced equation |
|---|---:|---|
| (0,1) | 10 | Y+3R+1=0 |
| (0,2) | 4 | X+2R+1=0 |
| (1,1) | 0 | none |
| (1,2) | 10 | Y+2R+1=0 |

Each equation contradicts the relevant A0 nonboundary entry being >=-R. Thus no branch survives for any R>=2. The checker uses only integer affine elimination, with no bounded-radius search, floating-point optimization, external solver, or unproved approximation.

Finally the radix-13 template of the compressed proof has ambiguity masks (0,0,0,0,7) (bit i marks tail disagreement), so any discarded slot leaves exactly two AB2 disagreements and no others. It attains the lower bound B_slot=2u. Its existing blind recovery and padding certificate are unchanged.

## 4. Consequence for the entropy-bound optimization

For the common shifted-rounding law let

    k_n = (literal row entropy bound)/n = 5/8+(log 2)/4+V_n/3+o(1),
    k_* = 5/8+(log 2)/4+V_*/3,

with V_n>=V_*-o(1) from the sharp shell theorem. The inherited inequalities are ent(F)/n<=3/2+o(1), ent(F|K)/n<=k_n, and ent(F|H,K)/n>=k_n-2/3-o(1). For m>=l the loss inequality of section 1 bounds the per-n loss by

    (l-1)*3/2 - l*k_n + (2/3)*m + B_slot + o(1).

For m<l, the coefficient m-l of ent(F|K) is negative; use ent(F|K)>=ent(F|H,K) instead, yielding the same formula with m replaced by l in the (2/3) term. In particular the correct upper-bound formula (not an actual lower bound on any entropy loss) uses max(m,l).

Adding the modular input deficit 2m (EMM and reservoir repair) and the radix cost q log q, then dividing by m for the contracted fixed point, gives the numerical bound formula

    C_bound(q,l)= [q log q+2m+(l-1)*3/2-l*k_*+(2/3)*max(m,l)+B_slot]/m.

This statement optimizes the constant produced by these specified inequalities, without assuming that all their upper bounds are sharp simultaneously. Any improvement in the inequalities themselves is outside the obstruction.

For comparison, dropping the nonnegative B_slot and replacing max(m,l) by m gives the optimistic expression

    8/3 + [q log q+l*(3/2-k_*)-3/2]/(q-l).

At fixed q>l this is strictly increasing in l: its derivative in l is [q log q+q*(3/2-k_*)-3/2]/(q-l)^2>0 for q>=5, since k_*<3/2. For l>=4 it is bounded below by the l=4 expression. As a function of real q>4, the latter has derivative of the same sign as

    q-4-4 log q - [4*(3/2-k_*)-3/2].

This sign expression strictly increases from negative to positive, and is negative at q=13. Thus its unique minimizing q_0 exceeds 13; at the minimum the expression equals 11/3+log q_0>11/3+log13>6.155965958425... . This excludes any improvement with >=4 tails even under the optimistic zero-signature-charge assumption.

For l=3, the sharp B_slot barrier gives the optimistic formula

    F(q)=8/3 + [q log q + 9/8+(3/4)log2 - V_*]/(q-3).

Its derivative has sign q-3-3 log q-[9/8+(3/4)log2-V_*], strictly increasing for q>3, negative at 11 and positive at 13. Hence the only minimizing candidates among odd radices are 11 and 13. Exact log bounds give F(11)-F(13)>0.0013881171, so 13 wins strictly. At q=13,m=10,l=3 all the formula's optimistic relaxations are equalities in the numerical expression and the template and padding are certified. The value is

    F(13) = (13 log13 +667/24 +(3/4)log2 -V_*)/10.

The exact comparisons use the already certified interval 0.0962091148365<V_*<0.0962091148367 and rational atanh-series logarithm enclosures.

## Audit, limits, and next direction

- [verify_template_frontier40.py](../sims/verify_template_frontier40.py), Git blob 6ab9db79f5433305c8edb45b74691dc1510351ec, exact complete symbolic branch enumeration, exact rational numerical comparisons, and existing radix-13 mask witness PASS. Run with ordinary Python 3 (assertions enabled); no dependencies.
- [TemplateFrontier40.lean](../sims/TemplateFrontier40.lean), Git blob 0064f5ad5e13f3efc5c22f0e77283d733b37c3d2, Lean 4.36.0-rc2 Std-only: seven named theorems, all standard-only or axiom-free. Checks endpoint placement, both two-tail row contradictions, terminal affine contradictions, integer power comparisons, and the zero-equivalence identity used in elimination. It does NOT formalize the entire Python enumeration, entropy inequalities or calculus.
- This is an author-level barrier with a complete finite symbolic proof, independent review pending. The earlier entropy, reservoir and padding dependencies are explicit. No verified-original count changes. No claim that the count deficit coefficient is truly optimal. More promising directions are independent modular slot carry vectors (especially the ternary orientation conjecture), non-shared or unequal-size templates, or stricter information inequalities exploiting actual joint patterns. Searching larger radices with three tails and the same weighted mask-charge argument is now ruled out as a route to a better constant.
