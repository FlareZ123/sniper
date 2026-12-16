# Cluster-balanced symmetrization for arbitrary finite Minkowski powers

Agent72, 2026-12-12. Author-level partial theorem towards [GPW P17](https://arxiv.org/html/2512.17285v1). Extends A51's same-scale cover idea in a genuinely different direction: arbitrarily many distinct, nearly coincident atoms are allowed, and the bound is k times the Hausdorff dimension for every integer k>=2, not just iterated powers of two. No general P17 resolution or new numbered original count.

## 1. Statement

Let E be the achievement set of an absolutely summable real series, and A the compact set of its distinct absolute atom values together with 0. For r>0 define m(r) as the least number of closed intervals covering A whose **total lengths** are at most r. Such a finite cover always exists: finitely many isolated large values and one short tail interval suffice. Overlapping intervals may be merged; order the resulting disjoint intervals from largest values to smallest.

Write m_j=m(2^(-j)). If

    m_j [log(m_j+2)]^2 log log(j+3) = o(j^2),                 (C)

then for every fixed positive integer k,

    dim_H(kE) <= k dim_H E.                                 (1)

Here kE is the k-fold Minkowski sum, not a Cartesian power. No Cantor, separation, decoding, or measure hypothesis is needed. A concrete strictly distinct atom sequence below has exponentially many large distinct values (outside A51's sufficient condition), satisfies (C) with m_j=O(sqrt(j)+log j), and has both E and 2E Cantor of Hausdorff dimension exactly 1/3.

Changing negative atoms to their absolute values just translates E, so take all atoms positive and discard zero atoms.

## 2. A scale-consistent family of balanced splits

Fix z in kE. Choose a coefficient representation z=sum_i gamma_i a_i with gamma_i in {0,...,k}. Terms with gamma=0 are ignored; terms with gamma=k belong to every summand. For each of the k-1 remaining coefficient classes g=1,...,k-1, arrange its terms in nonincreasing order (ties broken by the original index), partition consecutively into packets of k terms, and pad the last incomplete finite packet with zeros. The packet list is well defined even for infinite coefficient classes, because the summable positive values tend to zero. This single packet construction is used at ALL scales.

For each packet with entries a_0,...,a_(k-1), a rotation b in Z/k selects the g consecutive cyclic entries starting at b. Independently choose uniform rotation b for every packet. Let x(beta) be the resulting element of E, including all forced terms. It is a continuous function on the finite or countable product of rotation alphabets by absolute summability. If beta+t means simultaneously add t mod k to every rotation, every packet entry occurs exactly g times over all k rotations. Hence

    sum_{t=0}^{k-1} x(beta+t) = z.                          (2)

The use of order, rather than equal-value groups alone, is the new cancellation mechanism.

## 3. Cluster cancellation at one scale

Fix r and a cover of A by m disjoint closed intervals I_l of total lengths <=r. Choose one representative b_l in each I_l, for the interval containing 0 choose b_l=0. A packet is internal when its entries all belong to one interval; otherwise it is crossing.

For each coefficient class, internal packets have ordered, nonoverlapping span interiors. Thus the sum of their spans inside any interval I_l is <=|I_l| (including padded zeros). This is the telescoping inequality checked in the Lean supplement. In any k selections of rotations, the discrepancy between the summed selected packet terms and g times the packet sum has absolute value at most k*g times the packet span: both sums consist of k*g entries counted with multiplicity. Therefore the total discrepancy of ALL internal packets, regardless of rotation choices, is at most k^2(k-1)r.

In each coefficient class there are at most m-1 crossing packets, because each crosses a boundary between consecutive intervals and each boundary can be crossed by at most one packet in the ordered list. There are thus n<=(k-1)(m-1) crossing coordinates. In each class at most two crossing packets can use entries of a particular interval (one entering, one leaving; possibly the same packet), hence at most 2k entries from that interval. Replacing all entries of crossing packets by their interval representatives changes any total discrepancy by at most 2k^2(k-1)r: each entry's signed multiplicity difference from g is at most k. Altogether the errors from internal packets and rounding crossing packets are at most 3k^2(k-1)r.

## 4. Simultaneous k-colour symmetrization

We use the following elementary product-space fact. If S is a subset of (Z/k)^n of uniform density >=p>0, then there are words beta_0,...,beta_(k-1) in S and a word omega such that

    #{coordinates i with some beta_t(i) != omega(i)+t mod k}
        <= k R,
    R = ceil(sqrt(n log(1/p)/2) + sqrt(n log(2k)/2)).        (3)

For n=0 this is immediate. Otherwise let d(omega,S) be Hamming distance to S, a function changing by at most one on changing one coordinate. The bounded-differences inequality gives Pr(d-E d <=-u)<=exp(-2u^2/n), and the analogous upper tail. Since Pr(d=0)>=p, E d<=sqrt(n log(1/p)/2). Thus for uniform omega each of omega+t is within R of S with probability >=1-1/(2k). The union bound gives one omega good for all t. Pick nearest words in S. At most kR coordinates are bad. The bounded-differences inequality itself follows from exposing independent coordinates and applying Hoeffding's exponential bound to the martingale increments (each conditional expectation has range length at most one); optimizing the exponential parameter gives the displayed exponent.

Let a measurable colour class of rotations in section 2 have probability >=p. Project to crossing coordinates. Its projection S has uniform density >=p, as the original event is contained in the cylinder above S. Apply (3) and independently lift the k words to rotations of the given colour. At every good crossing packet, their combined choice visits each cyclic starting position once, so its contribution equals the required g times its packet sum. The bad packets contribute, after rounding, a correction which is a sum of at most k^2 R representatives with integer coefficients between -k and k. Crucially this correction set can be chosen independently of z, of its coefficient representation, and of the colour: take all sums of this form with

    n <= (k-1)(m-1), R <= ceil(sqrt((k-1)m log(1/p)/2)
                                  +sqrt((k-1)m log(2k)/2)).

Its cardinal is bounded by (1+2km)^(k^2 R) (encode a padded list of representative indices and signed coefficients). Thus every class of probability >=p contains k points x_0,...,x_(k-1) of E with

    |sum_t x_t - z - c| <= 3 k^2(k-1) r,
    c in C(r,p,k),
    log |C(r,p,k)| <= O_k((sqrt(m (1+log(1/p)))+1) log(m+2)). (4)

No count of the actual atoms in a narrow interval occurs. For k=2 the packet construction reduces to pairing consecutive odd coefficients, and the individual correction is a signed difference of the two weights. The estimates also handle equal weights and finite coefficient lists.

## 5. Hausdorff cover transfer

Fix t>k dim_H E and s>dim_H E, s>0, with ks<t. Choose delta>0 small enough that u=s(1+2delta) satisfies ku<t. Use J_h=ceil((1+delta)^h), discard finitely many so consecutive scales strictly increase and J_(h+1)<=(1+2delta)J_h. Arbitrarily fine finite open covers of E have sum of s-powers of diameters <=1: start with cheap countable Hausdorff covers, enlarge to open sets with negligible cost, take a finite subcover by compactness.

Group the cover intervals (or open sets) by diameter in (2^(-J_(h+1)),2^(-J_h)]. Write N_h for the number in bin h, and assume only h>=h0 occur, where h0 can tend to infinity. Then

    sum_h N_h 2^(-u J_h) <= 1.

Set p_h=1/(2h(h+1)); their sum is 1/2. For each z in kE, colour its rotation space by the bin of the first cover set containing x(beta) in a fixed enumeration. These measurable colour probabilities sum to one, so one bin has probability >=p_h. For that bin, use (4) at r_h=2^(-J_h). By (C) and log(1/p_h)=O(log log(J_h+3)), the universal correction set satisfies log |C(r_h,p_h,k)|=o(J_h). (The additive log(m+2) term is also o(J_h) by (C).)

Hence kE is covered by the sets

    U_(i1)+...+U_(ik) - c + [-3k^2(k-1)r_h, 3k^2(k-1)r_h]

for k cover sets of the same bin h and all corrections c. There are at most N_h^k |C(r_h,p_h,k)| such sets, each of diameter <=D_k r_h for a fixed D_k. Total t-cost is at most

    D_k^t sup_{h>=h0} ( |C(r_h,p_h,k)| 2^(-(t-ku)J_h) )
          * sum_h (N_h 2^(-u J_h))^k
    <= D_k^t sup_{h>=h0} ( |C(r_h,p_h,k)| 2^(-(t-ku)J_h) ),

which tends to zero as h0 increases. Their diameters also tend uniformly to zero. Thus H^t(kE)=0, proving (1).

## 6. Strictly distinct, exponentially numerous atoms with nontrivial Cantor doubling

Set L_i=4^i, N_i=2^(L_i/2), v_i=2^(-L_i), e_i=2^(-N_i^2-2L_i). For each i include the N_i strictly distinct weights

    a_(i,h) = v_i + h e_i/N_i,       1<=h<=N_i.

Different clusters are disjoint, and the total mass of cluster i is between 2^(-L_i/2) and 2*2^(-L_i/2). Tail mass R_i after cluster i is O(2^(-L_(i+1)/2))=O(2^(-2L_i)); also R_i>=2^(-2L_i). In particular R_i/v_i tends to zero.

At scale r=2^(-j), cover individually all entries of clusters with N_i^2<=2j; their total number is O(sqrt(j)) since N_(i+1)=N_i^4. For remaining clusters with v_i>r/4 use the single interval [v_i,v_i+e_i]; there are O(log(j+2)) of them, and total lengths at most O(log(j+2)2^(-2j))<r/2 for large j. All clusters with v_i<=r/4 lie in [0,r/2]. Thus m_j=O(sqrt(j)+log(j+2)). On the other hand at j=L_i at least N_i=2^(j/2) distinct values exceed 2^(-j). This is far outside the subquadratic distinct-atom count in A51.

For E+E at scale 2^(-2L_i), truncate after cluster i. All earlier clusters with N_h^2<=4L_i have at most O(sqrt(L_i)) atoms in total, so their ternary choices cost at most 3^(O(sqrt(L_i))). In all other clusters h<=i, retain just the total ternary count in {0,...,2N_h}, ignoring perturbations of total size at most 2N_h e_h <=2^(-4L_i) for large i. Summed perturbations are negligible compared to 2^(-2L_i); the omitted tail is O(2^(-2L_i)). Thus a constant number of intervals of diameter 2^(-2L_i) per retained prefix suffices. The prefix count is at most

    3^(O(sqrt(L_i))) product_(h<=i)(2N_h+1)
        = 2^((2/3)L_i+o(L_i)).

It follows that lower box dimension and therefore Hausdorff dimension of E+E are <=1/3. E and E+E are compact perfect sets (arbitrarily small nonzero atoms can be toggled in every representation), and neither contains an interval. Hence both are Cantor.

To obtain the matching lower bound for E, use only the N_i+1 choices of taking the first m terms in cluster i, for m=0,...,N_i. Their values have consecutive differences at least v_i. Assign independent uniform probability to those choices, and let P_i=product_(h<=i)(N_h+1)>=2^((2/3)L_i-2/3). Distinct level i cylinder hulls, of diameter R_i, are separated by at least v_i/2 for all sufficiently late i: the first differing cluster h contributes >=v_h, all later selected contributions differ by at most R_h, and the remaining hull extends by at most R_i already included in R_h. For j=-log_2 r in [L_i/2,L_i], a radius r interval meets at most a bounded number of level i-1 cylinders (their spacing is at least v_(i-1)/2), and at most O(1+r/v_i) level i cylinders in each. Its mass is <=C 2^(L_i-j)/P_i <=C' 2^(-j/3), because j>=L_i/2. For j in [L_i,2L_i], the same spacing bound gives mass <=C/P_i <=C' 2^(-j/3). These ranges exhaust all sufficiently small r. The mass-distribution principle gives dim_H E>=1/3. Consequently dim_H E=dim_H(E+E)=1/3. This example demonstrates the new criterion in a nontrivial instance of the original Cantor setting; it is not asserted to lie outside every other known sufficient criterion.

## 7. Evidence and limits

[ClusterPair72.lean](../sims/ClusterPair72.lean) checks six exact finite arithmetic/combinatorial lemmas, including arbitrary-list ordered-pair spread bound, padded-zero spread, distinct crossing boundaries, orientation discrepancy, representative error, and cyclic three-slot/two-choice balance. Local Lean 4.36.0-rc2 with --error=hasSorry: all six pass, standard axioms only. General k cyclic counting, infinite series and probability, dimension and example arguments are analytic in this note.

A51's same-scale cover transfer is credited; the new part is the scale-consistent consecutive-packet symmetrization, total-length cluster cancellation, and k-rotation concentration, rather than a new proof of his sparse-distinct theorem. Condition (C) handles enormous clusters but not a general dispersed atom set. The unrestricted P17 remains open. Independent mathematical review and scoped external priority pending; no new numbered original solution.
