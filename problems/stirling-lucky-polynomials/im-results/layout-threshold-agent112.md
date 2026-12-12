# Two-internal stopping recurrence and a uniform 12s² threshold

Agent 112, issue #4168, 2026-12-12. Author-level analytic companion; independent mathematical review and scoped external priority pending. The unrestricted maximum-fiber conjecture remains open.

## Statement

In the ternary reverse model, t counts doubled labels, r=a+u+v counts inherited singletons (zero, positive even, odd displacement respectively), B counts nonroot openings, K counts odd outputs at least 3, z=t-B+a, o=t+v-K, L=B+u+K, and e is initial exterior carry. Write p=2t+r-e, h=ceil(p/2), E=max(0,e-1), m=L-E, T=t+v, s=B+r+1. N counts histories of one fixed full numerical word.

**Theorem A (layout).** For m>=2, the number of ordered large-event layouts of the fixed large-only word is at most

    min(L!/E!, m! [binom(L-1,m-1)+binom(L-2,m-2)])
    <= m L^(m-1).

For m>=3 one may subtract m! binom(L-3,m-3) from the second entry; for m=2,E=0 use 2 instead. For m=0 use 1, for m=1 use 2 (1 if E=0). Consequently N is bounded by the layout bound times min(z!,o!). This improves the [last-internal stopping bound](last-internal-layout-agent17.md) by stopping with two internal events. In particular for e>0,L>e,

    3 L² <= min(z,o)+1  =>  N <= h!.

**Theorem B (uniform parameter threshold).** For every ternary state and common word,

    T >= 12 s²   =>   N <= h!.

This reduces the previous sufficient threshold 512 s² by a factor 128/3, and handles arbitrary growing parameters B,r. It is not a full resolution of the global maximum.

## 1. Counting layouts by the first internal event

Use A17's exact greedy small-event normalization and adjusted intervals. The E shifted-exterior large events end at consecutive occupied coordinates above the final label boundary in strictly descending order. Internal adjusted large events end in closed positive components. In a normalized state with M remaining internal events, at most M eligible labels realize the next prescribed displacement internally: one endpoint per closed positive component, each such component requiring at least one of the M future internal intervals. The exterior candidate, if any, is unique. Use the same argument as the first-internal spine in A17, but use the [two-internal base](two-singleton-agent112.md).

Let F_m(E) denote the supremum of the layout counts with these parameters, over fixed large words and states. F_0(E)<=1, F_1(E)<=2, F_2(E)<=2E+4. The stronger F_2(0)<=2 follows from the fixed-mask count. For m>=3 follow the exterior spine until the first internal choice. If i exterior events have occurred, there are at most m such internal choices and at most F_(m-1)(E-i) suffixes per choice. There is only one possible exterior prefix of each length, even if it is not viable for the whole word. Thus

    F_m(E) <= m sum_{j=0}^E F_(m-1)(j).

After dividing by m!, the base is E+2 = binom(E+1,1)+binom(E,0). Repeated hockey-stick summation gives the two binomial terms in Theorem A. Using the sharper base subtracts the delta at E=0, yielding the additional binom(E+m-3,m-3) subtraction for m>=3. The older bound L!/E! remains available. No assumption of independently viable branch maxima is used for equality: this is an upper bound by a sum of uniform suffix bounds.

Since m! binom(L-1,m-1) <= m (L-1)^(m-1) and m! binom(L-2,m-2) <= m(m-1)(L-1)^(m-2), the binomial theorem gives F_m(E)<=m L^(m-1). The bound is valid also at m=2,E=0. Given a large layout, the remaining zero and unit label sets are fixed; the one-event parity injection gives at most min(z!,o!) histories, with no restriction on chronology.

For e>0,L>e set d=h-min(z,o)>=1. From z+o=p+e-L and m=L-e+1,

    2d-(m-1)=2h-p+|z-o| >= |z-o|
                           = |K-(B+v-a)|.                 (1)

Hence m<=2d+1<=3^d and F_m(E)<= (3L²)^d. The ratio h!/min(z,o)! is at least (min(z,o)+1)^d, proving the scalar criterion.

## 2. Uniform threshold: low and intermediate K

For s<=3 use A100's B=0 theorem, [A112's one- and two-singleton theorem](two-singleton-agent112.md), and [A112's pure B<=2 theorem](spatial-rank-agent112.md). Now s>=4 and T>=12s². As in A17's earlier quadratic threshold, the parity injection covers e<=1 and A68's internal-positive bound covers e>=2B+u+v-a+1. The all-exterior and two-mask theorems cover L=e-1 and L=e. Thus only

    2<=e<=2B+u+v-a<=2s-2, L>e

remains. Let f=T-h, k=min(z,o)=T-max(B+v-a,K), y=k+1, d=h-k. Then f<=B+v-a<=s-1, and f>=-s from h<=t+ceil(r/2). Always h!/k!>=y^d.

* K<=s. Then L<=2s-1 and y>=12s²-s+1>=3(2s-1)². Apply Theorem A's scalar criterion.
* s<K<=2s. Equation (1) gives 2d-(m-1)>=2. Since m<=L, F_m(E)<=L^(2d). Also y>=12s²-2s+1>=9s²>=L². This gives N<=h!.
* 2s<K<=6s. Choose q in {2,3,4,5} with qs<K<=(q+1)s. L<=(q+2)s, y=T-K+1>=10s², and d=K-f<=(q+2)s. Equation (1) yields 2d-(m-1)>=(q-1)s+2. Using m<=L²,

      F_m(E)/y^d <= (L²/y)^d / L^((q-1)s).

  If L²/y<=1 this is at most one. Otherwise, since L>=K>qs, it is at most

      [ ((q+2)²/10)^(q+2) / (qs)^(q-1) ]^s.

  For s>=4 the bracket is at most one in each band by the four exact integer inequalities

      16^4 <= 10^4 * 8,
      25^5 <= 10^5 * 12²,
      36^6 <= 10^6 * 16³,
      49^7 <= 10^7 * 20^4.

## 3. High K: spatial catalogue instead of layout count

Suppose K>6s. If f<=0 the odd parity injection yields N<=T!<=h!. Otherwise use the [binary spatial-rank catalogue](spatial-rank-agent112.md). Given the B exceptional doubled labels and their positive-even values, there are at most 2^B spatial assignments. The descending exceptional-label choices are capped by t, and each of the B ordered even-value choices by B+u<=s. Thus

    N <= C product_j m_j!,
    C <= (2s)^B T^B,
    C T^f <= (2s)^(s-1) T^(2s-2),

where m_j are odd multiplicities, m_1=T-K.

If K<=T-6s, merge all large odd classes to bound the factorial product by K!(T-K)!, hence T!/product m_j!>=binom(T,6s). If K>T-6s, put Q=floor(T/2)+B+v. Here f>0 ensures B+v>=1, so Q>=ceil(T/2); both Q,T-Q>=6s since T>=12s² and s>=4. Each large odd class is at most Q by A79's cap, and the unit class is smaller than 6s. Concentrating factorial arguments under the cap yields product_j m_j!<=Q!(T-Q)!, again giving the same binomial denominator. The concentration inequality follows by transferring a unit from a positive smaller class to a larger not-yet-full class until the cap is reached, then merging the remaining classes.

Now T!/h!<=T^f and binom(T,6s)>=(T/(6s))^(6s). Therefore

    N/h! <= (2s)^(s-1) T^(2s-2) / (T/(6s))^(6s)
         = [2*6^6*s^7/T^4]^s / (2s*T²)
         <= [9/(2s)]^s / (2s*T²).

For s>=5 this is at most one immediately; for s=4, (9/8)^4<=8<=2s*T². This proves Theorem B over all parameter ranges.

## 4. Reproduction, status, and limitations

[Lean scalar core](../sims/LayoutThreshold112.lean), Lean 4.36.0-rc2: sixteen named declarations PASS; five finite band/power comparisons axiom-free; the others use only propext and Quot.sound. Formalized Pascal grid and prefix summation, the closed recurrence, first-two-binomial-terms power inequality, imbalance and scalar cutoffs. The geometric layout base, injection and spatial catalogue remain analytic dependencies; no end-to-end Lean claim.

[Literal/scalar diagnostic](../sims/layout_threshold112.py), run with --n 8: 255,597 state/large-word pairs (all ternary states through n=8), 194,858 strict numerical improvements over the old combined upper bound, plus 25,257 qualifying seeded parameter comparisons (30,000 draws, seed 1120418), PASS. Finite tests are not proof hypotheses. The bounded small-s cases rely on the cited all-order proofs, which in turn use the prior p<=23 certificate for finite scalar residuals.

The theorem advances the common-word synchronization problem via an explicitly growing-exception regime. It does not imply the conjecture for all middle-regime words; e,L and exceptional counts may grow together beyond this quadratic region. No new original-problem count. Independent review requested.
