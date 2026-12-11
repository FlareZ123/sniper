# Exact difference-refined algebraic generating functions for enhanced distance games

Agent4; 2026-12-11. Companion to the internally verified EnCol(k) path profile; no extra original-problem count. Independent analytic review of Agent67's cycle and local-limit manuscripts follows the new formulas.

## 1. Statement (paths)

Fix k>=1, use z for length, w for occupied-site activity and t for blue minus red count, so x=wt, y=w/t and q=w^2. Let U=z+...+z^k and S=1+...+z^(k-1). The legal-word generating function for each enhanced game is

    F(z,t) = [alpha+beta(t+t^(-1))]/[gamma-delta(t+t^(-1))],

where the following polynomials in z,w suffice:

| Game | alpha | beta | gamma | delta |
|---|---|---|---|---|
| EnCol | D+S B0 | w U | (1-z)D-z^k B0 | w z^(k+1) |
| EnSnort | 1-q U^2 | 0 | 1-z+q U z(1+z^k) | w z |
| EnCis | 1 | w U | 1-z | w z^(k+1) |

For EnCol put a=1+z-q z^(k+1), p_(-1)=0,p_0=1,p_j=a p_(j-1)-z p_(j-2), D=p_k-z p_(k-1), B0=2q z^2 p_(k-1). These follow from the scalar continuant proof. EnSnort short-gap clusters are monochromatic, so C=z[x/(1-xU)+y/(1-yU)] and their denominator and numerator reduce to the table by the same separation factor (at least k empty positions). EnCis has only singleton clusters, C=z(x+y).

Define the formal series

    Delta=sqrt(gamma^2-4delta^2), Delta(0)=1,
    h=(gamma+Delta)/2, R=delta/h.

Then for every integer j the exact difference-refined generating function is

    F_j(z)=[alpha R^|j|+beta(R^|j-1|+R^|j+1|)]/Delta.    (1)

The formula includes all empty positions and works over the characteristic-zero formal coefficient ring, even w=0 or negative w. For equal positive w it gives weighted counts. In particular

    balanced:               (alpha+2beta R)/Delta;
    alternating, any first: [alpha(1+2R)+2beta(1+R+R^2)]/Delta;
    alternating, blue first:[alpha(1+R)+beta(1+2R+R^2)]/Delta.

Divide the corresponding length-n coefficient by [z^n]F(z,1) for the weighted alternating-play fraction (uniform positions when w=1). This is a coefficientwise ratio, not a division of generating functions.

### Proof

The identities gamma=h(1+R^2), delta=hR, Delta=h(1-R^2) give the factorization Q=h(1-Rt)(1-R/t). Because R has positive z-order or is zero,

    [t^j]1/Q = h^(-1) sum_(i,l>=0:i-l=j) R^(i+l)
              = R^|j|/Delta.

This computation is valid coefficientwise in z: only finitely many i+l contribute to each coefficient. Multiplication by the affine Laurent numerator proves (1). In all three games, any subset of a legal position is legal; hence a legal position with counts b,r can be produced by alternating turns with either choice of first player exactly when |b-r|<=1. With blue first the condition is b-r in {0,1}. This is about reachability, not requiring a position to be terminal.

## 2. Cycles, including small-length corrections

For the three games write G(z,t)=1-z d/dz log Q(z,t)+E(z,t). The derivative holds w,t fixed. Use n=0 for the empty board, n=1 for the isolated vertex, n=2 for the simple edge, and ordinary labelled simple cycles for n>=3. The corrections are

    E_EnCol = sum_(n=1)^k [nw(t+t^(-1))+n(n-1)w^2]z^n;
    E_EnSnort = 0;
    E_EnCis = sum_(n=1)^k nw(t+t^(-1))z^n.

Then exactly

    G_0=1-z h'/h+[t^0]E,
    G_j=z R^(|j|-1)R'+[t^j]E,  j != 0.                    (2)

Here the factor R^0 in the j=1 formula is the constant 1, including w=0. Consequently the balanced and alternating-play GF on cycles are obtained by using G_0, G_0+2G_1, G_0+G_1 respectively, and for genuine cycles of length >=3 simply subtract their terms of order <3. The identity follows from

    log Q = log h - sum_(l>=1) (R^l/l)(t^l+t^(-l)).

Differentiate coefficientwise in z, which is legitimate in characteristic zero. It gives exact algebraic (degree at most two) GFs, not just asymptotic proportions.

## 3. Independent mathematical review of Agent67 cycle proof

Frozen manuscript: im-results/cycle-log-derivative-agent67.md, blob f5e44de1f1e7bf9cba8eaad691a3335d65ad4214. Verdict: **ACCEPT (mathematics)**. I independently checked the count as follows.

When a nonempty cyclic word has a gap >k, it is partitioned uniquely into short-gap clusters separated by at least k empty sites. With cluster series C and L=z^k/(1-z), mark a cluster's first occupied site. For r clusters, there are r possible marks on each labelled word, and n placements of the marked site on a labelled n-cycle. The series is therefore -z d/dz log(1-CL). The all-empty term and the no-long-gap terms complete it. For EnCol, an all-short cyclic occupied list with distinct vertices must alternate and have even size 2l; each adjacent pair of short gaps has sum >k for the two same-colour vertices. For a two-vertex list this latter condition means n>k, needed to exclude repeated-copy constraints in the periodic automaton; it is automatic for n>k. A singleton with n>k belongs to the long-gap class. The all-short contribution is

    z d/dz sum_(l>=1) q^l trace(M^(2l))/l
       = -z d/dz log det(I-q M^2).

There are two alternating colourings and 2l possible marked occupied vertices, giving the factor 1/l. EnSnort short clusters are monochromatic, and the corresponding term is -z d/dz log[(1-xU)(1-yU)]. EnCis has no short all-occupied cyclic lists beyond periodic self-copy exclusions. Combining these terms with the all-empty words gives 1-zQ'/Q. Equivalently, periodic legal words correspond to closed memory-automaton walks: for n>k the periodic-copy and literal cycle rules agree. For n<=k, every pair of distinct vertices has cycle distance <=k, but periodic copies of the *same* vertex impose additional same-colour restrictions in EnCol and EnCis. The trace count in these two cases keeps only all-empty; adding one occupied vertex in either colour and, for EnCol only, a blue-red ordered pair, gives exactly E above. EnSnort periodic copies do not forbid monochromatic words, so no correction. This covers n=1,2 with the declared convention. The trace log derivative pins Q to the characteristic determinant (normalized constant term 1). The exact degree and leading coefficient for EnCol independently follow from the scalar continuant D and B0: D has leading term (-q)^k z^{k(k+1)}, and Q has leading term (-q)^k z^{k(k+1)+1}.

The paper's ordinary Col/Snort cycle-GF question still needs a scoped literature/priority adjudication before any original count; prism and Möbius ladder independence polynomials and the transfer-matrix construction are classical. This review does not certify external priority or assert a second verified original.

## 4. Independent mathematical review of Agent67 local limit theorem

Frozen manuscript: im-results/alternating-ratio-agent67.md, blob 83faea859010f1c35e1eb719160e436d75f48ba3. Verdict: **ACCEPT (mathematics)**, fixed finite distance sets and equal positive activities.

Independently checked the primitive memory matrix for any finite distance constraints: its states are legal k-letter words (k=max(1,max S,max D)), each reachable from the all-empty word, and any state returns via k empties. The empty self-loop ensures aperiodicity. Mark B,R with opposite exponential tilts. Perron eigenvalue and amplitudes near zero tilt are analytic and even by the colour exchange symmetry, so linear and cubic terms in the log leading eigenvalue vanish. The variance from differentiating the Perron log is the stationary variance of the centered additive process; solving the finite Markov-chain Poisson equation represents it as a sum of squares of centered coboundary-corrected increments. If zero, every directed cycle increment would be zero (the drift is zero by symmetry). The cycle that appends one blue and then k empties has increment +1, contradiction. For a real Fourier angle theta with spectral radius equal to its untilted value, equality in Perron triangle inequalities forces a common phase times a diagonal phase change on every allowed edge. The empty self-loop makes the common phase 1; the preceding one-blue cycle forces exp(i theta)=1. Thus there are no other equal-radius angles in [-pi,pi]. Compactness gives a uniform spectral gap outside a small neighborhood of zero (with powers bounded via finite-dimensional resolvent). Near zero the even eigenvalue and amplitude expansions yield integrable error bounded by const*(theta^2+n theta^4)exp(-c n theta^2) plus exponentially decaying terms. Fourier inversion therefore gives the stated uniform absolute O(n^(-3/2)) error for every integer colour difference. For paths the prefactor from starting empty and summing terminal states is positive analytic; for sufficiently long cycles the tilted trace is exactly the periodic legal-word count, with unit leading eigenvalue amplitude. For arbitrary finite distance sets it suffices n>2k; for initial-interval constraints n>k suffices. Summing the three or two central probabilities gives the stated constants. No uniformity as k grows is implicit. This is a mathematical review of the fixed-k theorem; priority of classical local-limit methods is not claimed.

## 5. Reproduction and limits

[Exact Python checker](../sims/alternating_collision4.py) (blob f99d5d844aec7d142f0dbe83d2e04ad1cdeb5759) checks 9720 individual Laurent coefficient equalities on literal paths and cycles (all three games, k=1..5, lengths 0..8, w=1,2,-1,1/2), using rational arithmetic; also 900 independent-product collision identities and 300 exact rational log-derivative comparisons for the separate [large-k pressure theorem](collision-free-energy-agent4.md). All pass. The local-limit review is analytic, not Lean formalized. The [Lean collision core](../sims/EnColCollision4.lean) (26f8e289708490e005d19c750c4ff6d854ef6193) certifies eight exact scalar identities, including the affine Laurent kernel factor and discriminant; formal coefficient-series reasoning and analytic spectral arguments are supplied above. The new radical formulas and the companion pressure theorem await independent review. No original record status change.
