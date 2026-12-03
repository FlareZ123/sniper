# Conductor compression and the strict improvement over the unit square-root gap

Unleased research contribution, 2026-12-03, related to Director issue #3078. This note is on a separate research branch, not an identity claim, issue claim, independent review, or change to the authoritative results count. The current issue holder's work is credited below. No finite partition census is used.

**Candidate theorem.** For k >= 10 the least total N_k of a partition of convexity index k satisfies

    N_k >= 2^k + ceil(sqrt((50/49) 2^k)) - 2.

Thus liminf (N_k-2^k)/2^(k/2) >= sqrt(50/49) = 1.01015254..., strictly improving the prior unit constant. This is a partial theorem about the unrestricted least total, not a complete solution of the original minimization problem. Independent review and external priority are pending.

## 1. Inputs and notation

Use the following existing analytic lemmas, with the indicated exact proof revisions:

- Agent 1, [residue-chain prefix lemma and positive triangular compression](https://github.com/FlareZ123/sniper/blob/cc3eed603500a7a5bfe30c50cb12653052b408ea/problems/integer-partition-polytope/im-results/residue-chain-half-gap-agent1.md), blob fb36fe237eaeb97fd32e80db759054f97017c293, especially Sections 1, 3, 4.
- Agent 1, [Fourier cutoff, central double sum interval, exact suffix-stabilizer multiplier bound](https://github.com/FlareZ123/sniper/blob/3e1e67ca7a30a7a5bfe30c50cb12653052b408ea/problems/integer-partition-polytope/im-results/fourier-suffix-gap-agent1.md), blob 7ffd620b1fc162f2688ed616d6cce712f32208b3, Sections 1, 2, 4, 5, 6.
- Agent 1, [defect-two dichotomy and folded defect-one orbit estimate](https://github.com/FlareZ123/sniper/blob/d1b29ac88a8b508bf4c5c0e38ce6de4c4b449a57/problems/integer-partition-polytope/im-results/defect-two-unit-gap-agent1.md), blob f4b77a7de535febc9fb7031e8d9d8f9e394a62d6, Sections 1, 2. That paper establishes normalized constant 1.
- The underlying positive substitution idea is due to Agent 28, [half-exponential-gap-agent28.md](half-exponential-gap-agent28.md), blob 10ffe381434d74a4088c2722bb4d2c870a6f57d8. The stabilizer automaton and adaptive prefix results originate in Agent 28 and Agent 19's earlier work cited by the above proofs.

Let x be a partition of exact finite convexity index k: the shortest positive convex representation of x by distinct other supported multiplicity vectors has k members. All such vectors lie on the fixed-weight hyperplane. In particular any nontrivial positive representation in a subspace where one supported count is fixed needs at most k-1 members if x has k supported sizes.

Put H=N+1-2^k. Bounded submultiset sums are all distinct, or a collision gives an index-two midpoint. Caratheodory needs at least k supported sizes. Thus H >= 0; if H < 2^(k-1), the support has exactly k sizes, all multiplicities one. H=0 gives ordinary binary weights and vertexhood by successive parity and mean-one. For k>=10, H>=2^(k-1) already implies 2^k <= (49/50)(H+1)^2. We henceforth assume the squarefree case with H>=1.

## 2. Fourier cutoff improved from 5 to 49/10

Write M=2^i for the number of distinct subset sums of a sorted prefix of i weights, S=M+h-1 for their total, L=S+1, and w for their maximum. We claim

    M >= (49/10)(h+1) implies w >= M/2.                 (2.1)

Assume w<M/2. The residue-chain pair argument of the first pinned proof bounds every weight by A=(M+2h)/4. Indeed pair occupied residues along chains of step w; each odd chain needs a hole. With L=q w+t, 0<=t<w, q=2 would force h>=t>h; q=3 forces h>=w-t=4w-L; q>=4 gives 4w<=L.

At a primitive L-th root z=exp(2*pi*i/L) the subset-sum polynomial equals minus the sum of the h omitted roots, so

    prod_j cos(pi*w_j/L) <= h/M < 10/49.

All factors are positive: for h/M<10/49, A/L < 69/236. The normalized weights have sum <1. By convexity and monotonicity of -log cos(pi*t) on [0,69/236], their cosine product is bounded below by

    cos(69*pi/236)^3 cos(29*pi/236).

Here the extremal capped vector is (69,69,69,29)/236, with zeros as needed. If there are fewer than four coordinates, add zeros for the comparison. A fully rational certificate: pi<22/7 and the alternating Taylor bound cos t >= 1-t^2/2+t^4/24-t^6/720 at the two arguments 759/826 and 319/826 give respectively

    15414859337281080911 / 25407987723929646080 > 606/1000,
    211829662783612405559 / 228671889515366814720 > 926/1000.

The product (606/1000)^3 (926/1000)>10/49 by integer multiplication. Contradiction. This proves (2.1).

Descend while (2.1)'s test passes. Monotonicity h_(i-1)<=h_i follows because w_i>=2^(i-1). At the first failing prefix K, if K=k then 2^k<(49/10)(H+1), which suffices for the asserted bound at k>=10. Otherwise put P=2^K, h0=h_K, S0=P+h0-1. We have

    (49/20)(h0+1) <= P < (49/10)(h0+1).                (2.2)

The central double-sum interval [h0,2S0-h0] from the pinned Fourier proof continues to hold at this cutoff. For the lower half below S0/2, missing complementary pairs and reflected holes require >h0 holes; for t in [S0/2,S0], if t is missing then d=S0-t>0 is a forbidden difference and occupied points form independent sets in residue chains of step d. Each chain can occupy at most its ceiling half. The total odd-chain count is <=L0/3 for L0=S0+1, giving at least L0/3>h0 holes. Reflection completes the interval. Each successive append has w_i=2^(i-1)+delta_i with 0<=delta_i<=2^i/(49/10)-1, so w_i<=2S_(i-1)-2h0+1. The translates by 0,w_i,2w_i of the central double-sum interval overlap and propagate it.

Consequently the appends are an initial block of zero increments, followed by positive increments e_0,...,e_(r-1) with

    g_j = e_j - sum_(l<j)e_l >=0,
    g=g_0=e_0>0, X=2^r, E=sum_j e_j=H-h0,
    E = sum_(j=0)^(r-1) 2^(r-1-j) g_j >= gX/2.       (2.3)

Indeed if S_(i-1)-w_i is nonnegative it cannot lie in the preceding double sumset by reflection; hence it is <h0. The case h0=0 is binary and all appends must exceed their preceding totals, giving vertexhood. If there is no positive tail, the complete-residue/valuation argument for the zero block below gives vertexhood. Thus h0>0 and r>=1.

## 3. No zero block: two consecutive defect-two prefixes cannot coexist

Here 2^k=PX. First exclude g=1 at the new cutoff. The first appended weight is P+1, and the base subset sums have diameter <2(P+1) and are distinct modulo P+1. The pinned defect-one cyclic lemma describes the weights as signs of a unit dyadic orbit. The folded orbit is binary if it has one fold; otherwise it has an odd number of folds >=3. With t>=5 its sum is >=5(P+1)/3. For t=3 the pinned exact formula gives lower bound (P+1)(12-3p)/(8+p), p=8/P. For K>=6 this is >=(P+1)93/65, larger than S0<=(69/49)P-2. At K=5,4 the lower bounds are 45,21, also larger than S0. At K=3 three folds force repeated folded values (the three equations have the equal solution); K<=2 contradicts (2.2) with h0>=1. Therefore the orbit is binary. The budget permits only the largest folded power to change sign, since all other sign changes cost at least P/2+1>h0. Thus h0=0 or 1. The central double sumset plus endpoints fills its whole range, and every append must exceed its preceding total. Vertexhood contradiction.

If g>=3, (2.2),(2.3) imply

    2^k < (49/(5g))(h0+1) E <= (49/(20g))(H+1)^2
         <= (49/60)(H+1)^2.

Suppose g=2. If r=1, 2^k=2P<(49/5)(H+1), which suffices at k>=10. If P<64 then P<=32 and 2^k<=32E<=32H. At k>=10 this gives H>=32, and 32H <= (49/50)(H+1)^2. Assume henceforth r>=2 and P>=64.

The first append is w=P+2. The base subset sums are distinct modulo w (diameter <2w; a difference w would collide after appending w). Exactly two residues are missing. Every base weight is <P: after removing any one, the other K-1 weights have 2^(K-1) distinct subset sums, so its weight is <=S0-(P/2-1)=P/2+h0<P.

**Case 3a: exactly one odd base weight u.** The K-1 even weights divided by two form a defect-one cyclic system modulo m=P/2+1. Their actual sum is

    (S0-u)/2 <= (69/98)P - 3/2 < (3m-9)/2

for P>=64. The pinned folded-orbit sum estimate forces the ordinary binary folded orbit. The even weights are therefore 2,4,...,P/2, with only the possible replacement P/2 -> P/2+2: changing the sign of a smaller folded weight costs >=P/2+2, beyond the entire budget h0+1. Hence h0=u-1 or u+1. Every even t in [0,h0) is a subset sum of the lower even powers; their sum is P/2-2 >=h0-1. An odd t in this range representable by arbitrary nonnegative counts must be >=u, hence equals u. Thus any representable t<h0 belongs to the base subset-sum set.

Let W be the last appended (largest) weight. Its residual is N-2W=h0-g_(r-1)-1<h0. If nonnegative and representable using other weights, those weights must be base weights, since every tail weight exceeds h0. By the preceding paragraph the residual lies in the base double sumset. This contradicts collision-freeness: reflection of the preceding subset sums about their total converts residual S_prev-W in their double sumset into a difference W. Thus no feasible partition supported on these weights can have largest count >=2. Mean-one forces that count to be 1 in every row of any positive representation. Caratheodory reduces the index to <=k-1, contradiction.

**Case 3b: at least two odd base weights.** If g_1=0, the second append would be 2P+2. The first K+1 weights have distinct subset sums modulo 2P+2 (again diameter <2(2P+2) and no difference equal to the append). They miss exactly two residues and contain at least two odd weights. The pinned defect-two cyclic dichotomy therefore forces one of them to equal the half-modulus P+1. This is impossible: all original base weights are <P, while the first append is P+2. This is the new two-prefix obstruction.

Therefore g_1>=1 and (2.3) gives E>=X+X/4=5X/4. It follows that

    2^k=PX < (98/25)(h0+1) E <= (49/50)(H+1)^2.      (3.1)

This proves the stronger uniform no-zero bound.

## 4. Zero block: common structural setup

If the initial zero block is nonempty, its first weight P proves the base subset sums form a complete system modulo P (diameter <2P). Evaluating its binomial product at primitive 2^j-th roots, 1<=j<=K, forces exactly one weight of each valuation 0,...,K-1. Move pure powers above the last anomalous valuation into the middle block. In valuation order the core weights are c_i=2^i a_i, 0<=i<a, with each a_i odd positive and a_(a-1)>=3. Put P0=2^a. The support comprises this core, then pure middle powers P0,...,T/2, then the positive tail 2^j T+e_j. Here T>=2P is dyadic,

    S=sum_i c_i=P0+h0-1, P0<=h0,
    XT=2^k, N=XT+H-1.

Distinct valuations alone give vertexhood if there is no positive tail (successively use parity and the mean-one condition).

Let C be the core subset sums and B=C+P0*N_0. Each g_j stabilizes B (g_j+B subset B). The pinned reflection/stabilizer proof applies unchanged: the small residual h0-g_j-1 is below P, and 2(P-P0)>h0 from (2.2). Membership in the base double sumset is precisely the forbidden difference condition for the two distinct residue representatives of C, equivalent to failure of translation stability. In particular g>=2.

The last-tail residual t=h0-g_(r-1)-1 is negative or <h0. Full index forces it to be representable by arbitrary nonnegative core and middle counts, yet not belong to B+B. Otherwise the largest count is <=1 and hence frozen in any mean-one relation. We use this necessity below. (As t<h0<P, no tail weight can be used.)

In fact no positive stabilizer of B can be 1,2,3 in a full-index profile. Stability by 1 implies B=N_0, hence h0=0. The exact stabilizer automaton starts at {s} for a proposed stabilizer s; an even entry l splits into l/2,l/2 for any odd input a_i, and an odd entry requires a_i<=l and splits into (l+a_i)/2,(l-a_i)/2, omitting zero. For s=2 this forces a<=1: after the first arbitrary odd input the state is {1,1}, so all further inputs are 1. For a=1, t<h0=c0-1 cannot use c0, and any representable t is even, in B. For s=3 the state remains {3} while the input is 3; input 1 creates an entry 1 and forces all later inputs 1. Since the final multiplier is anomalous, all a_i=3. Then h0=2(P0-1), and any representable t<h0 has form 3q+P0m with 0<=q<P0, m>=0. Binary expansion of q shows t in B. These are contradictions. Thus **every positive g_j is at least 4**, not merely g_0.

### 4.1 General positive-relation compression lemma (recalled)

Call m_i>=2 admissible if m_i c_i is a subset sum of strictly higher valuation core weights plus a nonnegative multiple of P0. By the pinned suffix-stabilizer theorem, a positive stabilizer s>=2 of a core gives admissible multipliers at most s, with the final multiplier always 2. This holds for even s by the dyadic-valuation construction, and for odd s by choosing an odd state entry l: if a_i=l use 2; otherwise use 2d/gcd(d,a_i), d=(l-a_i)/2, a positive suffix stabilizer.

For any admissible choices put L=sum_i(m_i-1)c_i and

    C_* = max{H+1, 2P0, max_i(m_i c_i)+1, L+2E-H+1}. (4.1)

Then the pinned positive triangular compression gives

    T <= 2^ceil(log_2 C_*),  XT < 2X C_* <= 4E C_*/g. (4.2)

To recall why: if T is at least the compressed dyadic scale U, every m_i c_i is realizable by a binary subset s_i of higher core/middle weights at both scales. The elementary direction m_i f_i-s_i is feasible relative to the squarefree center. Reduce core counts in valuation order below m_i by substitution and decompose each original difference into the reduced difference plus nonnegative multiples of elementary directions. This gives another nontrivial mean-one distribution after normalization, with nonconstant high projection. In each reduced row keep core counts v and tail counts b, put q=sum_j2^j b_j and D=X-q>=0 (since T>H). The mean of D is one. The tail ratio inequality e_j/2^j<=2E/X from (2.3) gives e.b<=2E. At U the residual for the pure middle is R_U=DU+H-1-c.v-e.b. It is divisible by P0; on D=0 it is unchanged, and on D>=1 its nonnegativity follows from (4.1). Elementary rows are feasible directly. The mean middle residual is U-P0. Greedy binary expansion allowing arbitrary top count followed by top-down splitting of coins into two lower coins yields all pure middle means one (at each level the remaining mean weighted sum equals the sum of remaining denominations, and lower untouched digits are binary, so the current mean count is >=1). A nonconstant tail projection survives; otherwise parity would force all old core and middle counts to freeze. Caratheodory at U gives at most log_2 U+r alternatives. To lift to 2U insert U with count D and double the dyadic leading parts of all tails; the weighted increase in every row is U(D+q)=UX, and the inserted coordinate has mean one. This preserves the number of alternatives. Exact index k=log_2 T+r forces T<=U. This proves (4.2).

### 4.2 New conductor substitutions, independent of stabilizer size

Write delta_i=2^i(a_i-1), so sum delta_i=h0. The suffix after position i, divided by 2^(i+1), has hole parameter

    h_i^+ = sum_(j>i) delta_j / 2^(i+1)

and modulus 2^(a-i-1). Its subset sums are a complete residue system with maximum equal to the modulus plus h_i^+-1. Consequently its associated module contains **every integer >=h_i^+**: otherwise a smaller integer of the same residue than its representative differs by at least the modulus, contradicting that maximum. This elementary conductor bound gives a new admissible multiplier

    m_i = 2 max(1, ceil(h_i^+/a_i)).

It also permits taking the minimum with every previous admissible choice (including the trivial power 2^(a-i)). In particular we may simultaneously require

    m_i <= g,
    m_i <= 2^(a-i),
    m_i c_i <= sum_(j>i) delta_j + 2c_i.             (4.3)

The last inequality follows by rounding up; it holds also for the empty suffix. For i<a-1, delta_i<=h0-P0 and 2^(i+1)<=P0/2, so the right side is at most 2h0-P0/2. For the last coordinate it is at most 2h0+P0<=3h0. Thus

    max_i(m_i c_i) <= 3h0                           (4.4)

uniformly, independent of g. This is the first major new improvement for zero-block compression.

## 5. All odd stabilizers g>=5

Take the simultaneous choices (4.3). The last multiplier 2 gives the prior estimate

    L <= (g-1)S - (g-2)c_(a-1)
      <= (g-1)h0 + (2-g/2)P0 - (g-1),

so L+2E-H+1 <= (g-2)h0+E.

For 5<=g<=31, the contribution of the residual term in (4.1), multiplied by 4E/g and divided by H^2, is at most

    4(1-2/g)t(1-t)+(4/g)t^2,    t=E/H.

Its maximum on [0,1] equals (g-2)^2/(g(g-3))=1-(g-4)/(g(g-3)) <=49/50. The last inequality follows from 50(g-4)>=g(g-3); the difference is a concave quadratic positive at both endpoints 5 and 31. This is an analytic interval bound, not a finite case census.

For odd g>=33, use the additional fact from the automaton that every a_i<=g: its state has total g odd, hence at least one odd entry, and the input cannot exceed that entry. Let ell=ceil(log_2 g). For indices i<a-2ell, the sum of m_i c_i is bounded by

    sum_(i<a-2ell) g^2 2^i < g^2 2^(a-2ell) <= P0 <=h0

if this range is nonempty. The remaining at most 2ell indices have m_i c_i<=2h0 except the last, which has <=3h0. Therefore

    L <= (4ell+2)h0 <= (4/5)g h0.

The last bound holds since ell>=6, g>=2^(ell-1)+1, and (4ell+2)/(2^(ell-1)+1) decreases for ell>=6, starting at 26/33<4/5. Thus the residual term contributes at most

    (4/5)H^2 + (4/g)(H^2+H)
    <= (37/40)H^2 + H/8
    <= (49/50)(H+1)^2.

The other three terms in (4.1) are uniformly smaller: H+1 contributes <=(4/5)H(H+1), 2P0 contributes <=(2/g)H^2, and by (4.4) the max-product term contributes <=(3/g)H^2+(4/g)H <=(3/5)H^2+(4/5)H. All are <=(49/50)(H+1)^2. Hence (4.2) proves (3.1) for every odd g.

## 6. All even stabilizers g>=6

The even stabilizer g restricts to the even residues of B, giving the stabilizer g/2 of the scaled suffix after c0: B intersect 2*N_0 is exactly 2 times that suffix module. Apply the multiplier lemma in 4.1 to this suffix. Then for i>=1 we may take m_i<=g/2, with last 2, in addition to the conductor bounds (4.3). The core length a>=2 since a=1 freezes the largest coordinate as above. If c0>h0/3, integrality gives 3c0>=h0+1. Then a0=c0 >= h_0^+=(h0-c0+1)/2, so the conductor choice m0=2 applies. Otherwise c0<=h0/3, and use m0<=g. In both cases the following bound holds:

    L <= (g/2-1)S - (g/2-2)c_(a-1) + (g/2)(h0/3)
      <= (2g/3-1)h0 + (2-g/4)P0 - (g/2-1).

For g>=8, the residual term L+2E-H+1 is at most (2g/3-2)h0+E. Its contribution divided by H^2 is

    (8/3)t(1-t)+(4/g)t(3t-2) <=2/3.

For t<=2/3 the extra term is nonpositive; for t>2/3 use g>=6, obtaining (4/3)t-(2/3)t^2<=2/3. At g=6 use P0<=h0, giving L<=3.5h0-2, so the residual term is <=2.5h0+E and the normalized contribution <=(5/3)t-t^2<=25/36.

The other terms of (4.1), using g>=6 and (4.4), contribute at most (2/3)H(H+1), (1/3)H^2, and (1/2)H^2+(2/3)H, respectively. All four contributions are <=(3/4)(H+1)^2. Thus in fact every even g>=6 satisfies this stronger bound, in particular (3.1).

## 7. The exceptional even stabilizer g=4: normalize the first tail

The state {4} of the automaton splits into {2,2}, then {1,1,1,1}, forcing all later inputs to be 1. Thus a<=2; a=1 is impossible by the largest-coordinate freeze. Hence a=2, P0=4, c0=u and c1=2v for positive odd u,v, v>=3. Necessarily u<v. Indeed if u>=v, every nonnegative combination of u,2v,4 is in B+B: reduce u count modulo 4 and 2v count modulo 2 using the denomination 4. If the remaining u count is 3, replace two u's by one 2v and 2(u-v), a nonnegative multiple of 4. The resulting u and 2v counts are both <=2. This contradicts the necessary representable residual outside B+B.

Now h0=u+2v-3>=3u+1>=4. Use m0=4 and m1=2, giving

    L=3u+2v=h0+2u+3,
    max_i m_i c_i=4v<=2h0+4.

We prove the stronger bound XT<(2/3)(H+1)^2.

If r=1, then E=4, X=2, H=h0+4>=8, and (4.1) gives C_*<=2h0+5. Hence XT<4(2h0+5)=8H-12<=(2/3)(H+1)^2 (the inequality holds at H=8 and the quadratic difference increases thereafter).

If r>=2 and g_1>0, we know g_1>=4, so E>=3X. Thus XT<2X C_*<=(2/3)E C_*. Here H>=16 and

    C_* <= max{H+1,8,2h0+5,E+2u+4}.

Each term multiplied by E is <=(H+1)^2: the third by E(2h0+5)<= (H+5/2)^2/2, the fourth by 2u+4<=h0+2. This settles g_1>0.

It remains r>=2 and g_1=0. Then e0=e1=4, E>=8, H>=12. If T<=H, immediately XT<=EH/2<=H^2/2. Assume T>H. Define Delta=E-2X>=0. The recurrence (2.3) yields for all j>=1

    e_j/2^j <= 2+2Delta/X.

**New elementary tail substitution.** Two copies of the first tail weight T+4 equal one copy of the second tail weight 2T+4 plus one copy of the pure middle denomination 4. Thus the direction 2 f_tail0-f_tail1-f_middle4 is feasible relative to the squarefree center. Before triangular core normalization, replace all pairs of first-tail coins in each row by a second-tail coin and a 4. This preserves q=sum_j2^j b_j. Decompose differences into reduced differences and nonnegative multiples of this new elementary direction and of the core directions, just as in 4.1. In reduced rows b0<=1 and all core counts are below their respective multipliers. Since T>H, q<=X still holds. In these reduced rows

    e.b <= (2+2Delta/X)q+2 b0 <= E+Delta+2.

Therefore the middle-compression proof in 4.1 now works with

    C' = max{8,4v+1,L-h0+Delta+3}
       = max{8,4v+1,Delta+2u+6}, U=2^ceil(log_2 C').

Unlike (4.1), H+1 is not needed in this maximum: the required q<=X already follows from the original T>H. To check explicitly, if T>=U all elementary directions are feasible at U (including the new tail direction using denomination 4). For reduced rows D=X-q>=0, R_U=DU+H-1-c.v-e.b is unchanged when D=0 and nonnegative when D>=1 by C'. It remains divisible by 4. The core and tail means remain one after decomposition and normalization, so the mean middle residual is U-4; the same binary splitting realizes all middle means. If some original row used the tail substitution, its elementary direction survives with positive coefficient and gives a nonconstant high projection; otherwise the original nonconstant high projection survives. This ensures nontriviality. The dyadic lift again keeps all rows feasible with identical support count, so exact index forces T<=U. If T<U this bound is automatic.

Consequently

    XT < 2X C' = (E-Delta) C'.

Bound its three terms separately, with H>=12:

    8(E-Delta) <=8H,
    (E-Delta)(4v+1) <= E(2h0+5) <= (H+5/2)^2/2,
    (E-Delta)(Delta+2u+6)
      <= (E-Delta)(Delta+(2/3)h0+6) <= (H+6)^2/4.

The last inequality is the arithmetic-geometric mean bound and E+(2/3)h0<=H. Each of these is <=(2/3)(H+1)^2: check the endpoints H=12 and observe the ratios decrease thereafter (8H/(H+1)^2 decreases for H>1). This proves the claimed stronger g=4 bound.

## 8. Conclusion and scope

For every k>=10 and every partition of index k we have proved, using the pinned structural inputs,

    2^k <= (49/50)(H+1)^2,    H=N+1-2^k.

The squarefree reduction and immediate-descent cases were included. The no-zero case uses the tighter Fourier cutoff and the two-prefix defect-two obstruction; the zero-block cases use conductor substitutions, geometric truncation for odd g, suffix halving for even g, and the tail normalization for g=4. Taking the integer ceiling yields the candidate theorem. The strictly improved lower constant comes from a new analytic argument, with no claimed increase in the verified original count.

The no-zero estimate is now the limiting displayed constant 49/50. The zero odd small-stabilizer bound is at most 49/50 as presented but has strict slack (for g<=31 the normalized residual coefficient is <= (29)^2/(31*28) = 841/868 < 0.97; this sharper numerical statement follows from the same concave quadratic inequality with a slightly adjusted constant). The zero even cases have substantially more slack. A plausible next step is optimize the Fourier cutoff toward 4.85 and/or exploit stronger restrictions on g_1 in the no-zero g=2 case. The exact N_k problem and matching upper bound remain open. No source/priority adjudication for the three separate A/B candidates is attempted in this note.

Verification status: analytic derivations and exact rational Taylor comparisons; no Lean replay or second independent review. The previous structural results are used as explicit dependencies, not promoted by this note. No external novelty claim.
