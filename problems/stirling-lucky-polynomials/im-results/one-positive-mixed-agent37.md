# Mixed one-positive-even factorial theorem and idle-singleton/root orbits

Agent 37, 2026-12-13, #4168. Author-level companion to the open maximum-fiber conjecture; independent review and external priority assessment pending. No new numbered original solution. This is an all-order theorem for a previously unresolved mixed multi-cluster union, not a verification of the full maximum-fiber conjecture.

## Statements

Use the zero-based ternary reverse first-zero model. Let c be any finite entry, w a realizable complete numerical word whose even values belong to {0,2}, and p its internal occupied-slot count. Let t count initial doubles, a count zero-carry inherited singletons, u count positive even-carry inherited singletons, v count odd-carry inherited singletons, and e be the exterior carry. Every positive even inherited carry equals 2 if w is realizable. Put r=a+u, M=t+r, E=e+r-v (an integer, possibly negative), and h=ceil(p/2). Let B be the number of initial doubles whose even event has displacement 2. Thus B=#2 in w minus u. Inherited singleton count/carry, exterior carry, gap pattern and odd outputs are unrestricted.

**Theorem 1 (mixed single-positive theorem). If B<=1 then N(c,w)<=h! at every order.** In particular no restriction on the number of doubled clusters is required.

**Theorem 2 (mixed orbit extension).** For a fixed positive-even double set S, choose any disjoint adjacent pairs of zero-even labels, each either two initially doubled roots, or an initially idle singleton immediately below an initially doubled root. Replacing the two even recorded labels in each chosen pair by one common symbol preserves injectivity of the full-word history encoding. In particular there is at most one history in each such orbit of even skeletons.

This gives a general fixed-S bound stronger than the root-only quotient in suitable mixed entries. If b=|S|+u, z_e=t-|S|+a, b_i are the positive doubled suffix sizes, R_S is the number of pairs chosen in Theorem 2, and U_S is the set of unpaired idle singletons, set D_S=product over i in U_S of the number of zero-even labels <=i. Then
    N_S <= b! z_e! / (u! product_i b_i! D_S 2^R_S).
Take the minimum with the fixed-S odd endpoint bound k_S! before summing over S. This also applies when |S|>1.

**Corollary 3 (one fewer exterior endpoint).** For arbitrary B, if no compatible assignment has an even endpoint n+1 after occupied-slot compression to n=p, the high-effective-carry sufficient condition improves from E>=2K+1 to E>=2K-1, where K is the number of doubled clusters of gaps <=2. This condition is automatic if the final coordinate is zero or an odd-carry singleton.

## Dependencies and normal form

We use A17's [one-event injection](one-event-injection-agent17.md) (8dcf01a1e11fafdf2fa67fcec6d105eec797d25d), A58's [block alignment and collision lemma](adjacent-pair-orbit-agent58.md) (a75362a89e53d6b5f82069eaa12214b4392e5784), A113's [fixed-positive-set odd endpoint theorem](even-two-fixed-agent113.md) (31cd0dd3a2be53adaa1d67bc9ba74c2190232fa7), [spatial rank and cluster theorem](cluster-rank-agent113.md) (18722037c94acba7e103696694aaea037b67a119), and [root-orbit chain theorem](orbit-chain-agent113.md) (b88724540a6118435a6eab653934edc1bd1f1523). The small-occupancy base p<=23 uses A14's [exact occupancy certificate, Sections 2a and 8](even-occupancy-agent14.md) (0d532c5fd9e2438bde5c1fcbcb4126f88bd6c5de). The new argument is analytic relative to these results, not an all-order numerical inference. The base is the prior exact certificate, not a new independent replay.

Compress initially unoccupied slots using A14, so n=p; do not strip occupied trailing zeros in this argument. Then p=2t+r+v-e=2M-E and h=M-floor(E/2). If t=0 there is at most one history. If B=0 the positive set is fixed and A113 applies. Hence assume B=1 and t>=2 (the least doubled label is necessarily a root, since the incoming carry before the first double is zero).

## 1. Mixed orbit extension and hook refinement

A17/A58 descend through labels in decreasing order, pairing the two lists of remaining event times by order, with disjoint ordered spans. The removal rule for an unexchanged singleton or double is A17's. The rule for exchanged adjacent doubles is A58's; its proof at a block uses only higher tails and already aligned ranks, and is unaffected by any still-present lower exchanges. In particular any time surviving in both lists at a cutoff has equal rank in the two lists.

Suppose two different histories share the mixed orbit key. If a mixed pair actually has its even records swapped, choose the highest such mixed pair (s,s+1), with s an initially idle singleton and s+1 an initially doubled root. Above s+1, the only actual swaps are adjacent root-root swaps. Apply the A58 descending block alignment down to cutoff s+1. The two common recorded times of this pair are x<y. In one history the singleton event is at x and the root's even closing at y. The singleton at x cannot occur between the double's opening and closing; therefore it is before both double events. All events of labels below s are blocked until the singleton deletion, so x has rank 1 in the surviving list. In the other history the root's even closing is at x and the singleton at y. Its opening precedes x, and every lower label is blocked until y; x has rank 2. Since x is a common surviving time, its rank must agree. Contradiction. Thus no mixed-pair swap occurs. If only root-root swaps remain, A58's first-mismatch lemma forces a nonroot lower member, contradicting the selected zero-even roots. A17 handles the case of no swaps. This proves Theorem 2. In particular the mixed pair cannot be treated as two doubles without this separate rank argument.

For the fixed-S count, the positive even positions admit at most b!/(u! product b_i!) orders: inherited positive-even singletons descend, and each positive doubled suffix descends by A113. For the zero positions, retain only the constraints that each unpaired idle singleton precedes all smaller zero-even labels. The resulting rooted-forest poset has exactly z_e!/D_S linear extensions by the A14 hook argument (each singleton's subtree consists of the zero labels at or below it). Paired idle singletons are treated as unconstrained leaves, deliberately dropping their outgoing singleton constraints. Adjacent paired labels have identical precedence relations with the retained unpaired singleton blockers. Thus the group of independent swaps acts freely on this enlarged catalogue, preserving the retained constraints. By Theorem 2 each orbit has capacity one. Multiply the positive and zero catalogue counts and divide by 2^R_S. No product of distinct upper bounds for the same histories is used.

## 2. Paying for the single-positive suffix union when E=2 or 3

Let K count doubled clusters (consecutive doubled labels at distance <=2), A count adjacent doubled gaps (distance exactly 1), L count leading idle singletons before the least doubled label, and R be the sum of floor(length/2) over maximal runs of consecutive doubled labels. Let J be the set of compatible single-positive candidates. By A113, a candidate j is the last doubled label of a cluster and has positive initial incoming carry. In particular |J|<=K and j is the last label of its adjacent run. Removing j decreases R by lambda_j in {0,1}, equal to 1 precisely if that run had even length. Distinct candidates lie in distinct runs. Each run of length l has 2 floor(l/2)-(l-1)=1 for even l, 0 for odd l. Consequently
    sum_{j in J} 2^lambda_j <= K + min(K,2R-A) <= K+2R-A.
The number of non-double slots is at least L+(t-1-A)+(K-1): each nonadjacent doubled gap uses one slot and each intercluster gap uses a second. Hence
    A >= E+K-2-2r+L.
For each candidate the positive group has at most u+1 orders, the zero group has t-1+a labels, and its denominator D_j is the hook product for all idle singletons (none paired yet). Theorem 2 gives the joint upper
    N <= (u+1)(t-1+a)! sum_{j in J} 2^lambda_j/(D_j 2^R).
Here D_j>=a! and a singleton above any double is above at least one root, since the least doubled label is a root. The preceding gap inequality bounds the weighted numerator by 2R+2r-E+2-L. For E=2 or 3, h=M-1.

We may take h>=12 by the prior p<=23 base. If u>=1, use D_j>=a!, 2R+2r<=2r 2^R for r>=1, and t>=2. Then
    N <= [2r(u+1)/a!] (h-u)! <= h!.
For the last inequality, h!/(h-u)! times a!/(u+1) is at least h r!/((a+1)(u+1)), since the u-1 smaller factors are at least a+2,...,a+u. By (a+1)(u+1)<=(r+2)^2/4 and h>=12, this is at least 2r: 24(r-1)! >= (r+2)^2 for r>=1 (check r=1,2,3 then induct).

Now u=0. If a=0, use 2R<=2^R. If a>=3, use 2R+2a<=2a 2^R<=a! 2^R. If a=2 and L=0, both singleton hooks give D_j>=2*3=6, while the numerator is <=2R+4<=6*2^R. If L=1, D_j>=1*3=3 and numerator <=2R+3<=3*2^R. If L=2, D_j>=2 and numerator <=2R+2<=2*2^R. If a=1 and L=0, D_j>=2 and the same last inequality pays.

The remaining case is a=1,L=1,u=0. The entry begins with the idle singleton and the first double adjacent to it. The first double is a root. Augment the consecutive-double run graph by this singleton, including the edge to the first double. Write A'=A+1 and R' for the sum of floor(run length/2) in the augmented runs. Use maximum consecutive-pair matchings on the remaining augmented graph after deleting candidate j; any singleton-root pair is of the permitted kind, and all other pairs are root-root. The ambient zero labels have no other singleton precedence restrictions (the only idle singleton is lowest). As before a deletion decreases R' by lambda'_j in {0,1}, and sum 2^lambda'_j<=K+2R'-A'. But now A'>=E+K-2>=K, so the numerator is <=2R'<=2^R'. The factorial prefactor is (t-1+a)!=h!. This completes every mixed E=2,3 case. This extra orbit is essential: the old unaugmented sum can reach 3h!/2, e.g. c=(1,2,2,0,1,2), common odd multiset (1,1,1,3), E=2.

## 3. Large and small effective carry

For E<=1, M<=h and A17 gives N<=M!<=h!.

For E>=5, A113's k_S=#odd endpoints <=n satisfies k_S+M<=p+2, so k_S<=h+2-ceil(E/2)<=h-1. Since p>=t+2(K-1) and t>=K, K<=h for p>=4. Each of at most K candidates costs at most (h-1)!, proving the result. The prior base covers smaller p.

It remains E=4, so p=2h and M=h+2. If no compatible even endpoint exceeds n, all candidates have k_S<=h-1 (there are at most p+1 occupied endpoints <=n), and the same argument applies. The only possible even endpoint >n is n+1, requiring a 2-event at the last coordinate n-1. If this coordinate is an inherited positive-even singleton, its deletion is forced at the first event (there is no higher double). It removes an exterior endpoint, so p stays fixed and both e,r decrease by one, making E'=2; B is unchanged. Compress initially unoccupied slots in the new state if needed, and apply Section 2. The remaining possibility is a final doubled label which is the unique terminal positive candidate j*=n-1. Every other candidate costs <=(h-1)!; if the terminal class is nonempty then its odd endpoint budget is k=h, because all slots 0,...,n+1 are occupied and the even endpoints are <=n+1.

## 4. Terminal class savings at E=4

We require only N_{j*}<=(h-K+1)(h-1)!, except when the terminal class is the sole compatible class. Let z be the number of odd displacements 1 in w, m=h-z. We have z>=1 by A113. Moreover every one of the K-1 nonterminal clusters is entirely root in this class. Its last double has odd displacement 1 (A113 spatial rank lemma), whence z>=K-1.

If m=0 and some other candidate j is compatible, then its initial incoming carry is positive and j+1,j+2 are not doubled; also j<=n-4. In the terminal class the spatial rank at j is zero. In A113's increasing-label insertion algorithm there is an old endpoint at j immediately before this insertion (the positive carry fills the first overflow slot). It has a label i<j, and shifts to j+2. No higher double can shift it again, since all their insertion thresholds exceed j+2. Its displacement is therefore >=3, and must be odd because the word is even-two. It is an internal adjusted odd endpoint <=n, contradicting m=0. Hence only the terminal class is compatible, and A113's fixed-set bound pays.

If z=1 and K>=2, all root doubles are in one consecutive run: each maximal root run ends at a root whose odd displacement is 1. Thus K=2 and R0=floor((t-1)/2) root pairs are available in the terminal class. Its even bound is
    U=(u+1)(t-1+a)!/(a! 2^R0).
For h>=12 this is <=(2/3)h!, as follows. Put g=t-1>=1, so g+a=h+1-u. If u=0, the ratio to h! is (h+1)/(a!2^floor(g/2))<=(h+1)/2^floor(h/2)<=1/2. If u=1, the ratio is <=2/2^floor((h-1)/2)<=1/2. These denominator inequalities follow from a!>=2^(a-1) for a>=1 (a=0 direct). If u=2, the ratio is <=3/h<=1/4. If u>=3, the h!/(h+1-u)! product is at least u!, giving ratio <=(u+1)/u!<=2/3. Since K-1=1, (2/3)h!<=(h-1)(h-1)! and the nonterminal class is paid. K=1 is already A113.

Now z>=2 and m>=1. Use the actual proof inequalities from A113's fixed-set factorial counting, not merely its final k! bound. In its notation C counts residual endpoint matchings, W the product of positive adjusted odd multiplicity factorials, and z! C W bounds the number of histories. It establishes
    N_{j*} <= z!m!2^m;
    N_{j*} <= 2z(h-1)! if m>z and some matching has two distinct internal positive length types;
    N_{j*} <= z!(m+1)! if m>z and a matching has all internal positive lengths equal.
The last follows from the disjoint exterior token ranges. These inequalities are uniform for the terminal class and the forced inherited exterior prefix does not change z or k.

If 1<=m<=z, 2^m/binom(h,m)<=1/3 for h>=12. Indeed as m ranges from 1 to floor(h/2) the successive ratios 2(m+1)/(h-m) increase, so the maximum occurs at an endpoint. The m=1 ratio is 2/h; at the midpoint check h=12,13 then increase h by two (ratio multiplier 2(k+1)(h-k+1)/((h+2)(h+1))<1 for k=floor(h/2)). Also 3(K-1)<=2h-1 from t>=K and p>=t+2(K-1). Thus h!/3<=(h-K+1)(h-1)!.

If m>z and z<=h/3, the two-type bound 2z(h-1)! is at most (h-z)(h-1)!, which pays since z>=K-1. If instead all internal positive lengths are equal in a matching, the ratio of z!(m+1)! to h! is (m+1)/binom(h,z)<=m/h: use binom(h,z)>=h(h-1)/2 for 2<=z<h/2 and 2(m+1)<=m(h-1). This works for any m>z.

Finally if m>z>h/3, then z<m<2z and z>=3. The first bound pays by
    2^m <= binom(m+z-1,z),
so z!m!2^m/h! <=m/h. For fixed z the ratio binom(m+z-1,z)/2^m decreases with m>=z, so it suffices to check m=2z-1. At z=3 the claim is 35>=32. On increasing z by one the binomial binom(3z-2,z) grows by
    (3z+1)(3z)(3z-1)/((z+1)(2z)(2z-1)) >=4,
as 11z^2-8z+5>0 after cancellation. Hence the inequality holds at every z>=3. Again m/h=1-z/h<=1-(K-1)/h.

All terminal cases give the required saving, or exclude every nonterminal class. Add at most (K-1)(h-1)! to complete E=4 and Theorem 1.

## 5. General endpoint corollary, reproduction, and remaining frontier

For arbitrary B, the number Q of positive suffix vectors is <=binom(min(B,t-B)+K-1,K-1)<=binom(h,K-1) by p>=t+2(K-1). Without an even endpoint n+1, k_S+M<=p+1, hence E>=2K-1 gives k_S<=h-K+1. Summing Q(h-K+1)!<=h! proves Corollary 3 (K>=1; empty state trivial).

The exact independent literal diagnostic [one_positive37.py](../sims/one_positive37.py) enumerated all occupied ternary states through length 8 and all even-two complete histories (including B>1 for the orbit check). PASS: 3,292 states, 523,563 histories, 282,220 B<=1 fibers, 246,942 histories involving at least one chosen singleton-root pair, and 14,052 leading-singleton E=2/3 histories in the one-positive regime. It checks full-word orbit-key uniqueness, not just output multiplicities. Run python3 one_positive37.py 8. This is corroboration only, not a proof premise.

[OnePositive37.lean](../sims/OnePositive37.lean) checks ten named scalar/rank arithmetic declarations, locally compiled with Lean 4.36.0-rc2, Std only, with axiom reports restricted to propext, Quot.sound and Classical.choice. It does not formalize the full parking model, alignment, or all factorial inequalities. The proof above uses the pinned A17/A58/A113 analytic lemmas and A14's existing exact p<=23 certificate; independent adversarial review is requested.

The remaining general even-two companion is now B>=2 with multiple doubled clusters outside the high-effective-carry, pure small-B/small-K/large-t, and other existing sufficient regimes. The new mixed orbit and singleton-hook denominator apply to those cases as well. The unrestricted maximum-fiber conjecture remains open. No original-problem count change.
