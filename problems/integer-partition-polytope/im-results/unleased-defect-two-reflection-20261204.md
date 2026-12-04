# Reflection rigidity at defect two and the √(120/97) square-root gap

Unleased research contribution, 2026-12-04, related to Director issue #3078. This note is on a separate research branch: no identity/issue claim, independent-review signature, main-branch synthesis change, or increment of the verified original count. The current issue holder's work is not modified.

**Candidate theorem.** For every integer k>=11 for which a partition of exact finite convexity index k exists, its minimum total satisfies

    N_k >= 2^k + ceil(sqrt((120/97) 2^k)) - 2.

Thus liminf (N_k-2^k)/2^(k/2) >= sqrt(120/97) = 1.112…. This strengthens the prior unit constant and the unleased sqrt(50/49) candidate. The proof is analytic, conditional on the explicit preceding analytic lemmas below, not a finite partition census. Exact N_k and matching upper constructions are still open; independent mathematical review and external priority are pending.

## 1. Inputs and reduction

The following sources are exact pinned revisions:
* [Agent1 residue-chain and triangular compression](https://github.com/FlareZ123/sniper/blob/cc3eed603500a7a5bfe30c50cb12653052b408ea/problems/integer-partition-polytope/im-results/residue-chain-half-gap-agent1.md), blob fb36fe237eaeb97fd32e80db759054f97017c293.
* [Agent1 Fourier cutoff and suffix-stabilizer theorem](https://github.com/FlareZ123/sniper/blob/3e1e67ca7a30a7a5bfe30c50cb12653052b408ea/problems/integer-partition-polytope/im-results/fourier-suffix-gap-agent1.md), blob 7ffd620b1fc162f2688ed616d6cce712f32208b3.
* [Agent1 defect-two dichotomy and folded defect-one orbit estimate](https://github.com/FlareZ123/sniper/blob/d1b29ac88a8b508bf4c5c0e38ce6de4c4b449a57/problems/integer-partition-polytope/im-results/defect-two-unit-gap-agent1.md), blob f4b77a7de535febc9fb7031e8d9d8f9e394a62d6.
* [Earlier unleased conductor compression and tail normalization](https://github.com/FlareZ123/sniper/blob/e0828399f28bd9bb9150d211f37dcf56163ad6e5/problems/integer-partition-polytope/im-results/unleased-conductor-compression-20261203.md), blob caf8ab861e26026bc6ce69479ab78f6b73ac6730. We use its conductor bound (4.3)-(4.4), exclusion of positive stabilizers 1,2,3 in full-index zero-block profiles, even-stabilizer >=6 estimate (3/4)(H+1)^2, and g=4 estimate (2/3)(H+1)^2. Those estimates use only the shortened core and stabilizer structure, not the numerical Fourier cutoff. The underlying triangular positive-relation argument is Agent28's.

Write N for the weight total and H=N+1-2^k. An exact index-k partition has at least k supported weights by Caratheodory; all bounded submultiset sums are distinct for k>=3, since a collision would give an index-two midpoint. Thus H>=0; for H<2^(k-1) the support has exactly k weights, each occurring once. Otherwise the desired bound 2^k <= (97/120)(H+1)^2 is immediate for k>=11. H=0 gives ordinary binary weights and vertexhood. Assume henceforth H>=1 and the squarefree case.

## 2. A slightly sharper Fourier prefix cutoff

Let a sorted i-weight prefix have M=2^i distinct subset sums, total S=M+h-1, and largest weight w. We improve the sufficient cutoff to

    M >= (97/20)(h+1) implies w >= M/2.             (2.1)

If w<M/2, the residue-chain pairing lemma bounds every weight by (M+2h)/4. Indeed pair the subset sums into disjoint adjacent pairs of step w. In chains of length q or q+1, q=floor((M+h)/w), each odd chain needs a hole. If q=2 the number of such chains exceeds h; if q=3 this gives 4w<=M+2h; if q>=4 then 4w<=M+h.

At a primitive (M+h)-th root of unity the subset-sum polynomial equals minus the sum of the h omitted roots. Writing x=h/M<20/97 gives

    prod_j cos(pi*w_j/(M+h)) <= x < 20/97.

All normalized weights are below A=137/468=(1+40/97)/(4(1+20/97)); their total is less than one. Convexity and monotonicity of -log cos(pi*t) on [0,A] give the lower bound cos(pi*A)^3 cos(pi*57/468), by majorizing with (137,137,137,57)/468. Zero coordinates may be added for this comparison.

For an exact rational certificate use pi<22/7 and cos t>=1-t^2/2+t^4/24-t^6/720 at the two upper arguments (22/7)(137/468) and (22/7)(57/468). The arguments are between 0 and 1, and cosine is decreasing there. The lower bounds are respectively

    8424354424555769630111 / 13906437266254283412480 > 60578/100000,
    17695482219181330199 / 19076045632721925120 > 92762/100000.

Their smaller rational replacements still have product (60578/100000)^3*(92762/100000)>20/97 by integer multiplication. Contradiction, proving (2.1).

Descend while the cutoff test passes. The prefix holes are nonincreasing during this descent since removing the largest w>=M/2 removes at least half the dyadic mass. At the first failing prefix K write P=2^K, h0=h_K and S0=P+h0-1. If K=k then 2^k<(97/20)(H+1), enough for the target bound when k>=11 (in particular H+1>6). Otherwise

    (97/40)(h0+1) <= P < (97/20)(h0+1).           (2.2)

The central double-sum interval and append propagation arguments of the pinned Fourier proof apply verbatim: P>2h0 implies L0/3>h0 for L0=P+h0; below S0/2 reflection of complementary-pair holes suffices; above S0/2 a forbidden difference yields at least L0/3 holes by the residue-chain argument. Thus the base double-sum interval [h0,2S0-h0] is filled. Each allowed append w_i=2^(i-1)+delta_i has 0<=delta_i<=2^i/(97/20)-1, which ensures that the three translates of the central double-sum interval overlap. In particular S_prev-w_i, if nonnegative, cannot be in that double sumset by collision-freeness. This forces delta_i>=h_prev-h0.

The appends consist of an initial zero block followed by positive increments e_0,...,e_(r-1). Put

    g_j=e_j-sum_(l<j)e_l >=0,  g=g_0>0,  X=2^r,
    E=sum e_j=H-h0=sum_(j=0)^(r-1) 2^(r-1-j)g_j >=gX/2.    (2.3)

Every t_j=h0-g_j-1, if nonnegative, is absent from the corresponding preceding double sumset. This is just S_prev-w at that append. If h0=0 the base is pure binary and all appends exceed the preceding total, yielding vertexhood. If no positive tail, the complete-residue/valuation argument for the zero block gives vertexhood. Thus h0>0 and r>=1.

## 3. No zero block: the reflection of the unique missing residue

Here 2^k=PX. We record why the existing exclusion of g=1 survives the tighter cutoff. For the first append P+1 the base is a cyclic defect-one system modulo P+1. Agent1's signed dyadic orbit lemma and exact folded-orbit sum exclude >=5 folds by the lower bound 5(P+1)/3; three folds have sum at least (P+1)(12-3p)/(8+p), p=8/P. For K>=6 this is >=93(P+1)/65, above S0<=(137/97)P-2. At K=5,4 the lower bounds 45,21 also exceed S0. At K=3 three folds force equal orbit entries; K<=2 is impossible by (2.2) with h0>=1. Only the binary folded orbit remains. The base budget allows only the largest binary power to change sign, adding one. Hence h0=0 or 1, the central interval plus endpoints fills the entire double sumset, and all later appends must exceed their preceding totals. Mean-one freezing gives vertexhood.

If g>=3, (2.2)-(2.3) imply directly

    2^k < (97/(10g))(h0+1)E
         <= (97/(40g))(H+1)^2
         <= (97/120)(H+1)^2.                      (3.1)

Now g=2. If P<64, P<=32 and 2^k<=32E<=32H. For k>=11 this gives H>=64, hence the target inequality. For P>=64 the base has distinct subset sums modulo P+2, since its diameter is <2(P+2) and a difference P+2 is forbidden by the first append. Each base weight is <P: removing it leaves P/2 distinct subset sums, so its weight is at most P/2+h0<P. Apply the pinned defect-two cyclic dichotomy.

### 3.1 Exactly one odd base weight u

Divide the K-1 even weights by two. They are a defect-one cyclic system modulo m=P/2+1, with actual sum <=(137/194)P-3/2 < (3m-9)/2 for P>=64. The pinned folded orbit bound forces the binary orbit. The even weights are 2,4,...,P/2, with only the possible replacement P/2 -> P/2+2, since any other sign change costs >=P/2+2, above the budget h0+1. Thus h0=u-1 or u+1. Every even t<h0 is a subset sum of the lower even powers; any odd t<h0 representable by arbitrary nonnegative counts must be >=u, hence equals u. The largest-tail residual N-2W=h0-g_(r-1)-1<h0, if nonnegative and representable, is therefore a base subset sum. This contradicts collision-freeness by reflection, so the largest count is <=1 in all supported rows. Mean-one freezes it, and Caratheodory in the fixed-weight and frozen-count hyperplanes gives index <=k-1, contradiction.

### 3.2 At least two odd base weights: new all-appends obstruction

The dichotomy forces the base to contain m=P/2+1, and the subset sums B of its remaining K-1 weights are distinct modulo m, missing precisely one residue rho. Their maximum is

    S_B=S0-m=m+h0-3.

Since B=S_B-B, its missing residue must satisfy

    2 rho = h0-3 (mod m).                          (3.2)

If h0=1 then N-2W=-g_(r-1)<=0; equality contradicts the forbidden double sum 0, and a negative residual freezes the largest coordinate. Thus h0>=2. Also h0<m-1 by (2.2).

Equation (3.2) implies rho is neither m-1 (that would require h0=1 modulo m) nor m-2 (that would require h0=m-1 modulo m). Both m-1 and m-2 therefore occur as actual elements of B, not just residues: S_B<2m-2 excludes their only possible higher representatives. Reflecting gives

    h0-2 = S_B-(m-1) in B,
    h0-1 = S_B-(m-2) in B.                        (3.3)

These are base subset sums, so are in the double sumset of EVERY subsequent prefix (add zero). The forbidden residual t_j=h0-g_j-1 cannot be either. Consequently

    g_j >= 2 for every j=0,...,r-1;
    E >= 2(X-1).                                  (3.4)

This strengthens the earlier two-prefix obstruction (which only forced g_1>=1) without any further cyclic classification or search. It includes r=1. Hence

    2^k=PX < (97/40)(h0+1)(E+2)
            <= (97/160)(H+3)^2.

If H<=11 this would contradict k>=11. For H>=12, 3(H+3)^2<=4(H+1)^2, since their difference is H^2-10H-23>=1. Thus (3.1) holds in this case too.

## 4. Zero block: odd stabilizers and the first strict split

Recall the shortened core c_i=2^i a_i, a_i positive odd, 0<=i<a, a_(a-1)>=3, P0=2^a, S=P0+h0-1, P0<=h0. The pure middle is P0,...,T/2, T>=2P, then tails 2^j T+e_j. We have XT=2^k. The base residues and exact stabilizer argument are unchanged: P>2h0 ensures the base diameter <2P and 2(P-P0)>h0. Each g_j stabilizes the module C+P0*N_0 of core subset sums C. The prior pinned arguments exclude every positive stabilizer 1,2,3 in a full-index profile. Thus g>=4.

The existing conductor compression and tail normalization estimates (Section 1 references) give XT<(3/4)(H+1)^2 for even g>=6, and XT<(2/3)(H+1)^2 for g=4. They do not use the cutoff numerically beyond the structural conditions just established. We strengthen the odd-stabilizer case below.

Let g>=5 be odd. Call m_i>=2 admissible if m_i c_i is a subset of higher core weights plus a nonnegative multiple of P0. Write

    L=sum_(i<a)(m_i-1)c_i,
    C_*=max{H+1,2P0,max_i(m_i c_i)+1,L+2E-H+1}.

The pinned triangular positive-relation compression gives XT<4E C_*/g. In brief it realizes the admissible substitutions, decomposes differences into reduced rows plus positive elementary differences, lifts the resulting mean-one distribution through the pure binary middle at U=2^ceil(log_2 C_*), and then doubles the middle scale, keeping its number of alternatives. Exact index forces T<=U. The conductor bound from the earlier unleased proof allows simultaneous choices

    m_i c_i <=3h0 for every i,  m_(a-1)=2.         (4.1)

For clarity, the conductor bound uses the scaled suffix's hole parameter h_i^+=sum_(j>i)2^j(a_j-1)/2^(i+1). Its complete residue module contains every integer >=h_i^+, since the maximal representative is modulus+h_i^+-1. So 2 max(1,ceil(h_i^+/a_i)) is admissible and its product with c_i is at most sum_(j>i)2^j(a_j-1)+2c_i<=3h0. Taking the minimum of any valid choices preserves admissibility.

### 4.1 New smallest-entry multiplier bound

Use the exact automaton for the odd stabilizer g. A state entry s even splits into two s/2 entries on input b=a_i. An odd s requires b<=s and splits into (s+b)/2 and (s-b)/2, omitting zero. All positive entries of the new state stabilize the scaled suffix (Agent1's suffix theorem). If a positive child d is available, choose m_i=2d/gcd(d,b), because (m_i/2)b is a multiple of that suffix stabilizer, and rescaling yields the desired higher-valuation substitution. If an odd parent has b=s, choose m_i=2 using the child s itself.

If a state has at least two entries, choose its smallest s<=g/2. If s is even use child s/2, obtaining m_i<=s. If s is odd and b<s use child (s-b)/2, obtaining m_i<=s-b. If s is odd and b=s use m_i=2<=g/2. The state size never decreases.

Before the first strict split the state is the singleton {g}; every prior input equals g and admits m_i=2. There is therefore at most one exceptional position j with m_j>g/2, namely the first input b=a_j<g that splits {g}. At it m_j<=g-b. If j=a-1 use the last multiplier 2 instead. For all other positions choose m_i<=g/2 simultaneously with (4.1). Define A=0 if no exception, and otherwise

    A=(g/2-b)_+ c_j.

The highest anomalous weight c_(a-1)>=3P0/2 gives

    L <= (g/2-1)S -(g/2-2)c_(a-1)+A
      <= (g/2-1)h0+(2-g/4)P0-(g/2-1)+A.

Consequently

    L+2E-H+1 <= (g/2-2)h0+(2-g/4)_+h0+E+A.      (4.2)

We bound the exceptional charge in two ways. If j=0, c_j=b and A<=g^2/16 by the maximum of b(g/2-b). If 1<=j<a-1, the preceding inputs are all g, and the final anomaly contributes at least P0, so

    h0 >= (2^j-1)(g-1)+2^j(b-1)+P0
       >= 2^j(g/2+b).

Here (2^j-1)/2^j>=1/2 and P0/2^j>=4. Therefore

    A <= (g/8)h0,                                (4.3)

because b(g/2-b)_+<=g^2/16 and g/2+b>=g/2. The same bound trivially applies if there is no exception. The improvement is that a large multiplier cannot be charged at every core coordinate.

### 4.2 Uniform odd-stabilizer budget

Multiply each term of C_* by 4E/g. The first three terms contribute respectively at most

    (4/5)H(H+1), (2/5)H^2, (3/5)H^2+(4/5)H,

using g>=5, P0<=h0, (4.1) and E h0<=H^2/4.

For the residual term (4.2), first let g=5 or 7. Its coefficient of h0 is at most g/4. If j>=1 or absent, the normalized charge is bounded by

    (3/2)E h0+(4/5)E^2 <= (4/5)H^2,

as t=E/H gives 1.5t-0.7t^2 increasing on [0,1]. If j=0, the charge is at most E h0+(4/5)E^2+gE/4 <= (4/5)H^2+(7/4)H.

For odd g>=9, (4.2) has h0 coefficient <=g/2-2. With j>=1 or absent its charge is at most

    (5/2)E h0+(4/9)E^2 <= (225/296)H^2 < (4/5)H^2.

The middle inequality maximizes the concave quadratic in t. With j=0 use g<=E (from E>=gX/2 and X>=2) to get

    4E A/g <= gE/4 <= E^2/4.

Hence the charge is at most 2E h0+(25/36)E^2 <= (36/47)H^2 < (4/5)H^2, again by completing the square.

All four terms are therefore <=(4/5)H^2+(7/4)H. Finally

    (97/120)(H+1)^2 - [(4/5)H^2+(7/4)H]
       = ((H-8)^2+33)/120 >0.

The compression yields XT<(97/120)(H+1)^2 for all odd g. Together with the cited even cases this settles the whole zero-block regime at the new constant.

## 5. Conclusion and remaining frontier

All profiles for k>=11 now satisfy 2^k <= (97/120)(H+1)^2. Integer rounding, with H=N+1-2^k, proves the displayed theorem.

New contributions beyond the cited branch: the all-appends reflection obstruction (3.2)-(3.4), a uniform smallest-entry suffix charge for odd stabilizers that isolates a single exceptional coordinate, and the exact rational Fourier-cutoff refinement. The no-zero first defect g>=3 is now the limiting estimate; in particular a stronger bound on the cumulative tail defects for g=3 would be useful. No census, Lean replay, independent review, or external priority determination was performed. No separate Shlyk original-source gates are adjudicated and no verified solution is counted.
