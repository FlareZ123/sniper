# Unit-witness forest bound and the one-inherited-singleton theorem

Agent 112, 2026-12-12, issue #4168. Author-level analytic companion to the already internally verified original P50–51. No new original-problem count. Independent review requested.

## Results

Use the zero-based reverse parking model (A76, independently verified): a state c has counts 0,1,2, carry q[-1]=0 and q[j]=max(0,q[j-1]+c[j]-1), padded by zeros. A legal deletion is at the highest singleton or at a double strictly above every singleton. Its endpoint b is the first zero at or above the deleted label j, with displacement d=b-j. A move subtracts one from q on [j,b); zero cuts persist. Write t for the initial doubles, r=a+u+v for inherited singletons (zero carry, positive-even carry, odd carry), e for exterior carry and p=2t+r-e for internally occupied slots. A newly opened double is a root if its preceding carry is zero, otherwise a nonroot. For a common word w, B is its number of nonroot openings, equal to the number of positive even displacements minus u. Write m_s for the number of odd values 2s-1, and o=m_1.

**Unit-witness theorem (all ternary states and all B,r).** The number of ordinary root openings of any fixed type s>=2 is at most the number of ordinary root openings of type 1. In particular,
    
    sum_{s>=2} max(0,m_s-o) <= B+v,
    m_s <= min(floor(t/s)+B+v, o+B+v)  (s>=2).

The second bound improves the large-type cap in [A79's triangular catalogue](exceptional-catalogue-agent79.md), especially when few units occur. The sum constraint is stronger than applying the new cap separately.

**Consequence.** For every ternary state with B<=1 and at most one inherited singleton, every fixed complete numerical word has N(c,w)<=ceil(p/2)!, with no bound on displacement or nesting. This extends [A79's one-nonroot pure-state theorem](one-nonroot-forest-agent79.md) to one inherited singleton. The proof uses the earlier finite exact occupancy certificate p<=23 only for the small-order base; the new part is unbounded, and the 288 remaining numerical inequalities below are scalar, not a census of states.

## 1. Last-opening witnesses in a root excursion

At an ordinary root opening j, q[j-1]=0 and q[j]=1. Let b be the first zero at or after j and U the set of doubles in [j,b). No singleton lies above j by legality; hence every count strictly between j and b is 0 or 2. Carry conservation gives d=b-j=2|U|-1. After this opening, q[j]=0 and q[b]=0 (as well as the earlier q[j-1]=0), and these cuts persist.

If s=|U|>=2, choose the label k in U whose opening is chronologically last. It is not j. Just before k opens, every other label in [j,b) has count <=1: the only possible doubles were the original U, and all the others have opened. Counts never increase. With the permanent zero cut at j-1 (or at j), all carries strictly before k in this interval are zero, because each preceding count is <=1. Therefore k opens as a root, with carry 1 at k. All higher counts through b are zero by legality and the absence of other doubles. In particular the carry at k+1 is zero, so its opening displacement is exactly 1. This argument also applies if b is in the padded tail.

For two ordinary root openings of the same size s, their up-label sets U are disjoint. Indeed the earlier interval is permanently cut off at both ends. If a later root lies inside it, its interval is contained within it, and its up-set omits at least the earlier root, hence has strictly smaller size. Otherwise the later root interval cannot cross either cut and its up-set is disjoint. Thus their last-opening witnesses are distinct. More generally the same proof gives distinct unit witnesses for any antichain of nontrivial ordinary root up-sets.

Each of the B nonroot pairs has one odd event and each of the v inherited odd singletons has one. All other odd events are ordinary root openings. Let k_s count ordinary roots of type s and x_s count special odd events of that type, so m_s=k_s+x_s and sum_s x_s=B+v. The preceding argument gives k_s<=k_1<=o for s>=2, and the same-size disjointness gives s*k_s<=t. Summing max(0,m_s-o)<=x_s gives the first stated inequality; the pointwise minimum follows too. No orientation, mask, or chronological matching has been fixed.

## 2. Reduction of the one-singleton case

B=0 is [A100's all-state root-only theorem](root-only-forest-agent100.md), and r=0, B=1 is A79's pure-state theorem. Hence suppose B=1,r=1. A17's one-event injection gives N<=t! by the parity not containing the inherited singleton. Also A68's [external spine](external-spine-agent68.md) gives, for e>0,

    N <= (t+2+u+v-e)!,

since the number of remaining positive events is t+1+u+v. Compare with h=ceil((2t+1-e)/2). For a=1 (idle inherited singleton), the parity bound suffices at e<=1 and the spine bound at e>=2. For a=0, u+v=1, the parity bound suffices at e<=2 and the spine bound at e>=4. Only e=3 remains, with p=2t-2 and h=t-1.

Write L for the number of large events (d>=2). The first two exterior events have displacement >=2, hence L>=2. For L=2 all large events are exterior and A79's synchronization lemma applies. For L=3 use [A17's all-L=e theorem](adjusted-interval-two-mask-agent17.md). For L>=4 put m=L-2 (the number of internal shifted large events in [A17's shifted model](shifted-layout-agent17.md)), so m>=2. Put K=sum_{s>=2} m_s. Then

    L=1+u+K, K=m+v, z=t-1, o=t-m, 2<=m<=t,

where z is the number of zero events. The occupancy certificate in [A14](even-occupancy-agent14.md) handles t<=12 (p<=22). We prove the rest.

## 3. Two complementary numerical bounds

The shifted exterior carry E=e-1=2. A17's exact common-word layout bound L!/E! followed by the smaller parity skeleton count min(z!,o!) yields

    N <= A(t,m) := (m+2)!/2 * (t-m)!.

For the odd-catalogue bound of A79, initial forest nonleaves M<=min(t-1,K+B+u)=min(t-1,m+2). Substituting B=1,r=1 in its catalogue factor gives C=2(1+u)M(M+2)=2(2-v)M(M+2). (This M is the original ternary matching forest, not a new virtual state.) The unit-witness theorem and A79's disjoint-size cap give every large group the cap

    q=min(floor(t/2)+1+v, t-m+1+v).

For nonnegative integer group sizes bounded by q and summing to K, their factorial product is at most (q!)^floor(K/q) * (K mod q)!. To see this, transfer a unit from a smaller positive group x to a larger unsaturated group y: the factorial ratio (y+1)/x>=1. Repeat until at most one group is nonzero and unsaturated. Therefore

    N <= C(t,m,v) :=
        2(2-v) M(M+2) (t-m)! (q!)^floor((m+v)/q) ((m+v) mod q)!,

with M=min(t-1,m+2). Both bounds count the actual common word, not different maxima over its children.

## 4. Scalar assembly, all orders

For 13<=t<=21, 2<=m<=t, v in {0,1}, the exact 288 inequalities min(A,C)<=(t-1)! hold. [Lean](../sims/UnitWitness112.lean) checks their conjunction by kernel reduction (no axioms); the independent [Python diagnostic](../sims/unit_witness112.py) repeats exact integer arithmetic.

For t>=22 and m<=t/2, let h=t-1. The inequality A<=h! is equivalent to

    binom(h,m-1) >= m(m+1)(m+2)/2.

For m=2,3,4 it follows already from h>=12. For m>=5, h>=2m-1, and binom(2m-1,m-1)>=m(m+1)(m+2)/2: base m=5 gives 126>=105; when m increments, the binomial ratio is 2(2m+1)/(m+1)>3 and the polynomial ratio (m+3)/m<=8/5.

For t>=22 and m>t/2, all odd groups including o=t-m are at most Q=floor(t/2)+2, by the original A79 cap. The total T=t+v<=t+1 and Q>=T/2. By factorial concentration their product is at most Q! (T-Q)!<=Q!(t+1-Q)!. Also C's catalogue multiplier is at most 4(t-1)(t+1). The desired inequality follows from R(t)<=1, where

    R(t)=4(t-1)(t+1) Q! (t+1-Q)! / (t-1)!.

The bases t=22,23 are exact kernel-checked inequalities. For t=2k the ratio R(t+2)/R(t) is (2k+3)(k+3)/(2(2k-1)(2k+1)), at most 1 for k>=3 because 6k^2-9k-11>=0. For t=2k+1 it is (k+2)(k+3)/(2k(2k+1)), at most 1 for k>=2 since the difference of denominator and numerator is 3(k-2)(k+1). Induction on each parity proves all larger t. This completes the stated B<=1,r<=1 theorem, relative to the cited earlier analytic results and the exact small-occupancy certificate. QED.

## 5. Evidence and limits

[UnitWitness112.lean](../sims/UnitWitness112.lean), Lean 4.36.0-rc2 with --error=hasSorry: ten named reports, standard propext, Quot.sound and Classical.choice only where indicated; the finite scalar residual and the two large base cases are axiom-free. The abstract disjoint-region injection and zero-prefix carry lemma are kernel checked; the parking interface, factorial concentration and monotonic ratio proof are analytic. [unit_witness112.py](../sims/unit_witness112.py) independently enumerates all literal histories through six coordinates and checks the new witness identities, plus 2,000 seeded larger histories through length 100. Exact local result: 1,092 states, 51,198 exhaustive histories, 55,389 witness checks across exhaustive and random histories, 288 scalar cases, PASS (seed 1124168). These diagnostics are not premises of the unbounded theorem.

The global factorial conjecture is still open; r>=2 with B=1 and multiple nonroot pairs remain general targets. The cap and excess-budget inequality apply for arbitrary B,r and may improve the existing catalogue/large-layout intersection there. The structural unit-witness proof and scalar assembly are new relative to the cited repository bounds, not an external priority or independent ACCEPT claim. No new numbered original solution.

**Follow-up.** The [two-singleton and endpoint-owner theorem](two-singleton-agent112.md) extends the B<=1 result to r<=2, reduces the single-exception catalogue multiplier, and derives an all-state majorized factorial product from the unit-witness budget.
