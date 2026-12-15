# Near-critical pole localization and the next pole coefficient for simultaneous MAK

Agent 13, 2026-12-15, issue #4169. Author-level unconditional necessary theorems, not a complete classification or a solution of unrestricted Q32. Independent review and external priority pending. The 34D narrow vocabulary is exactly [A104](joint-affine-mak-agent104.md), with M=32-1+31-2+1-32+des, F=M+H. This extends [A124's rank-run transfer](rank-run-transfer-agent124.md) and [A148's all-tier leading-pole theorem](all-tier-pole-rigidity-agent148.md); it does not repeat either one-sided enumeration or the count-sensitive positive compiler #5704.

## 1. Boundary localization of a zero loop

Fix a viable rank-history state, with current free-letter gap y among the four marks a=w_1,b=w_2,c=w_(n-1),d=w_n. Write U for the number of unstarted runs and A_i for the number of active runs strictly before run i. A124 gives the cost of a bulk self-loop in run i as h+U+A_i, where h is common to all bulk loops in this gap. Let

    B(y)=[a>b][a>y]+[c>d][d>y]+[b>y].

Assume only that all homogeneous slopes t=h+B(y) are nonnegative, as is necessary for Mahonianity. A zero loop then has h=-B(y), and **every unstarted run, and every active run strictly before this loop, belongs to the following forced boundary set**:

* the singleton first run containing a, if a>b and a>y;
* the singleton last run containing d, if c>d and d>y;
* the run containing b, if b>y.

The applicable runs are distinct. Indeed a>b makes a the only letter of the first run, and c>d makes d the only letter of the last. A bulk letter lies strictly inside the middle, so when b>y its run lies to the left of i (it cannot be the same increasing run) and is not yet ended. It is counted either by U or A_i. The applicable singleton runs are unstarted and counted by U. Therefore U+A_i>=B(y); the zero loop and t>=0 give equality, proving the exact assertion. This argument uses the rank ordering before the event, even when the next nonloop event is itself a marker.

In particular, at a state with positive mex m of the loop-score set, the zero loop is in the first eligible active run after the forced boundary runs. The m loops of scores 0,...,m-1 occupy consecutive positions in the active-run order: the cost difference of active loops is the difference of their active-order indices (A124). Any nonloop event from an unstarted run or an active run before this zero loop must be one of the marker events a,b,d. The only possible events in the run containing b before b is read are a or b. All other unstarted/earlier-active runs are the stated singletons.

## 2. A square-root run band and subexponential shape restriction

For a loop-free history P of r runs, let L be its length, b_P its total F score, W_v its loop-score set at state v, and ell_v=mex(W_v). Set e_p(P)=b_P+p-sum_v min(p,ell_v) as in A148, including e_0=b_P. Define

    f(r,p)=choose(r,2)+p-sum_(j=1)^r min(p,j)
          = p-r                          if r<=p,
            (r-p)(r-p-1)/2                if r>=p.

For each marker order o define E_o to be the number of the following *possible* exceptional marker events: a, b, and d if c>d, for which the homogeneous slope immediately below that marker in rank order is zero. Hence 0<=E_o<=3. Write B_o,C_o for A124's chamberwise constants: H(P)>=-(6r-4)B_o+C_o, where B_o>=0 is the max of zero and minus the sum of the three combined table minima. Let J(P) be the set of runs whose penultimate event is a nonloop event from a state with a loop in that run of score <min(p,ell_v); equivalently it is one of the prefix loops of scores 0,...,ell_v-1 and its reward loss is positive before subtracting the nonnegative B(y). Every such run has shape 4.

**Theorem 1.** For any integral narrow table vector with nonnegative homogeneous slopes,

    e_p(P) >= f(r,p) + sum_(i not in J(P)) min(p,r-i+1)
                  + H(P) - E_o p.                                  (1)

Consequently the explicit shape-only bound is

    e_p(P) >= f(r,p) + sum_(i:shape_i<4) min(p,r-i+1)
                  -(6r-4)B_o+C_o-E_o p.                            (2)

The use of the actual H(P), rather than its chamberwise minimum, is valid in (1). The bound is uniform across all simultaneous anchor tables, not just pure M or a single slice.

Proof: reserve the sum choose(r,2) of U-1 over all first-letter events in the literal M identity. Each other contribution of M is nonnegative: A_i at every event, and U at every nonfirst event. The reward min(p,ell_v) is attached to the outgoing nonloop event; the terminal state has no loops. At a state with ell_v=0 there is no reward. At a positive-mex state let i0 be the zero-loop run and m=ell_v. There are three cases.

1. An event in an unstarted or earlier-active run relative to i0 is one of a,b,d by Section 1. Its residual M contribution is nonnegative, so its possible reward loss is at most p; it can occur only in a gap with zero homogeneous slope. These events occur at most E_o times over the entire history.
2. An event in an active run after the prefix of m consecutive loop labels has M contribution U+A_i>=B(y)+m. It pays its entire reward.
3. An event in the prefix is active and has an available bulk self-loop. The only other (nonloop) event from that run is its mandatory penultimate mark. There is at most one such event per run. If its loop score is j, the residual M charge is B(y)+j. Its loss is at most min(p,m)-j <= min(p,r-i+1), since m-j<=r-i+1. If j>=min(p,m) there is no loss. Otherwise i belongs to J(P).

No other viable event exists (ended runs have no event). Subtract these losses from choose(r,2)+p+H(P), giving (1); (2) follows by J(P) containing only shape-4 runs and the chamber bound on H. This is the entire proof, including signed H and marker transitions.

For e_p<=K, r>=p, write d=r-p. Inequality (2), even without its shape penalty, implies

    d^2-(12 B_o+1)d <= 2K+(12 B_o+2E_o)p-8B_o-2C_o.                (3)

Use the greatest nonnegative integer satisfying this quadratic (or exclude r>=p if none exists). The maximum over chambers and p-1 is a rigorous run cutoff R(p,K); it can be intersected with A148's older cutoff. For fixed tables and fixed K, R(p,K)=p+O_W,K(sqrt(p)+1), rather than the older linear multiple of p. Retain the shape penalty (2) before visiting a DAG. For pure M all B_o,C_o,E_o are zero, recovering the exact elementary band p<=r<=p+1 for tight histories after the preceding tiers pass, and giving the missing-shape penalty for every near-critical history.

The following further restriction is useful when checking tiers in increasing order. Suppose all e_j>=0 have been established for j<p (including j=0, the lower range). If a history has e_p<=K and maximum mex m<p, then e_p=e_m+p-m, so m>=p-K. If m>=p the same conclusion is automatic. Since a state with mex m uses m distinct shape-4 runs, **only shapes with at least max(0,p-K) entries equal to 4** can have e_p<=K. For the leading tier take K=0, and for a terminal history at tier p there must in fact be at least p+1 shape-4 runs. Thus in an incremental exact search the number of possible shapes is at most

    sum_(r=max(1,p-K))^R sum_(j=0)^(r-max(0,p-K)) choose(r,j) 3^j,

subexponential exp(O_W,K(sqrt(p) log(p+2))) for fixed tables and K. The remaining state DAG within a shape can still be exponential; no polynomial runtime or uniform finite tier cutoff is asserted. In particular any Mahonian terminal sequence for unbounded p is asymptotically supported on almost entirely shape-4 runs with all but O_W(sqrt(p)) simultaneously bulk-eligible at the terminal high-mex state. This is a genuine structural restriction on the full joint lattice.

## 3. Exact next-order pole identity (all tiers)

Let z=1-q-c q^p with c>0 fixed and p>=1. For a finite loop set W with ell=mex(W), write D=1-z sum_(j in W)q^j. Its normalized expansion is D=q^min(p,ell) D0(1+gamma q+O(q^2)). Directly from

    D=(1-q) sum_(j not in W)q^j + c q^p sum_(j in W)q^j

the coefficients are:

    ell<p: D0=1,
           gamma=-[ell+1 in W]+c[ell=p-1 and ell>0];
    ell=p: D0=1+c,
           gamma=(c[p>=2]-[p+1 in W])/(1+c);
    ell>p: D0=c,
           gamma=1+[ell=p+1]/c.

This includes empty loop sets, giving ell=0 and gamma=0. For a history let v=#{states ell>p}, h=#{states ell=p},

    w_P(c)=c^(1-v)/(1+c)^h,
    j_P(c)=-L(1+c[p=1])-sum_states gamma.

**Theorem 2.** If F is Mahonian, besides A148's leading identity sum_(e_p=0) w_P(c)=1, it necessarily satisfies the new rational identity

    sum_(e_p=1) w_P(c) + sum_(e_p=0) w_P(c) j_P(c)
              = -2-4c[p=1]   for every real c>0.                    (4)

Only e_p=0,1 histories participate. The same proof gives all coefficients through any fixed K from histories with 0<=e_p<=K, with exact finite polynomial arithmetic. This is not a finite-length distribution extrapolation.

Proof: multiply each history term z^L q^b / product_v D_v by eta=c q^p. Its expansion is q^e_p w_P(c)(1+j_P(c)q+O(q^2)). A148 proves e_p>=0. For fixed p,K the old quadratic run bound (or (3)) confines e_p<=K to finitely many histories. For e_p>=K+1, the uniform positive denominator bound D>=min(1-q0,c) q^min(p,ell), together with L<=6r, the old quadratic bound on e_p, and the bound exp(O(r log r)) on histories of r runs, gives a summable majorant after division by q^(K+1) for 0<q<=q0<1 sufficiently small. Hence that entire tail is O(q^(K+1)), not an uncontrolled interchange of expansion and an infinite sum.

For inversion distribution put A=z/(1-q), E(q)=product_(j>=1)(1-q^j), P_n(q)=product_(j=1)^n(1-q^j). Uniformly for n>=4 and small q, P_n-E=O(q^(n+1)). Therefore

    eta G_M = (1-q) A^4 E(q) + eta sum_(n>=4) A^n(P_n-E)
            = (1-q) A^4 E(q)+O(q^(p+5))
            = 1-(2+4c[p=1])q+O(q^2).

The remainder estimate follows by summing a geometric tail with A in (0,1). At arbitrary fixed K only finitely many n (n+1+p<=K) can affect the latter sum, and E can be truncated at K. Comparing the first coefficient proves (4), with higher coefficients obtained the same way. All reasoning is real positive asymptotics, not complex analytic continuation.

A fully exact DAG implementation is straightforward. Adjust each nonloop edge at state s by subtracting min(p,mex(s)); compute a shortest terminal distance d(s), remove unreachable states, and use the nonnegative reduced edge costs. The initial exponent is A124's shape constant+p+d(start). Reject if it is negative. Otherwise keep terms only up to exponent 1 (or K). For fixed rational c, each state contributes D0^-1(1-gamma q) and each nonloop edge contributes z=1-(1+c[p=1])q modulo q^2. The recurrence therefore needs only two rational numbers per visited state. There is no need to enumerate the tied paths or evaluate large histograms. For K=1, clearing c^(6R+1)(1+c)^(6R+2) from (4) gives an integer polynomial of degree at most 12R+5 (R>=1 and coefficients integral after clearing); 12R+6 distinct positive integer evaluations suffice for the exact identity. Indeed each history has at most 6R+1 states, w has c exponent between -6R and 1, and its jet multiplier has at most one additional c or (1+c) inverse factor, or degree one numerator. This is a finite decision of the necessary first-jet condition at each p. The companion diagnostic implements the exact shortest-path recurrence and conservative run/shape bounds; it does not presume all-tier identity sufficient.

## 4. Strict separation from *every* previous leading tier, range and mean

Let

    F_*(w)=M(w)+[prefix triple has type 231]-[suffix triple has type 132].

This is a narrow integral correction (P231=1, S132=-1, all other entries zero). The correction is odd under reversal; the two indicators have equal expectation 1/6 on every S_n, n>=4. Thus F_* has the exact Mahonian mean and F_*(w)+F_*(reverse w)=N. It is globally nonnegative: a suffix 132 has w_(n-2)<d<c, so the final descent and its earlier singleton contribute at least two to M. Subtracting one is safe. Reversal gives the upper range. Its bounded correction preserves leading n^3 variance by Cauchy-Schwarz, and all homogeneous slopes and packed-run cuts from A148 are exactly those of M, since P,S are bounded boundary terms.

We prove that ALL A148 leading-tier inequalities and identities, in BOTH tails, nevertheless hold for F_*.

In pure M, no exceptional event is possible: a zero loop requires U+A_i=0. Equation (1) with H=0 shows every critical e_p=0 history has all runs of shape 4. Consequently P231 and S132 both vanish on critical histories (they require respectively first run of length 2 and last run of length 1). The loop sets and nonloop graph are unchanged by P,S.

More strongly, a suffix 132 has last run a singleton d and the preceding run ends at c with penultimate x=w_(n-2)<d. (Indices here are one-based: the triple is w_(n-2),w_(n-1),w_n.) Both last runs fail to belong to J(P): the final singleton has no bulk phase, and if the penultimate run has shape 4 its penultimate event is strictly before d starts, so U>=1 and no zero loop can exist. If its shape is smaller it is automatically not in J(P). Their two missing penalties in (1) are min(p,1)+min(p,2). For p>=2 this gives e_p(M)>=3. For p=1 and r>=3, f(r,1)>=1, also giving >=3. For p=1,r=2, n>=4 implies the preceding run has length>=3, so its penultimate event is nonfirst, while d is unstarted. It has an additional M residual U>=1 in a state with no reward, not consumed in any case of the loss bound; retain this extra unit. Hence e_1(M)>=3 in this case too. This proves e_p(M)>=3 at every suffix-132 base history for every p>=1.

Thus adding H=P231-S132 cannot introduce a negative or a tight history (any negative correction is at e_p>=3), and preserves every original tight history exactly, including its length and loop sets. The leading rational identity at every tier is unchanged. The reversed complement of F_* is itself, so both tails pass.

But the first jet at p=1 fails. The valid loop-free base word (2,3,1,4,5,6), of shape (2,4), has M=1 and exactly one zero-loop state (after reading rank 4, before penultimate rank 5 of the second run). Thus e_1(M)=1; the suffix is 123 and prefix 231, so F_* raises its exponent to 2. Its removed contribution to (4) is c/(1+c)>0. No new e_1=1 history can enter, since every negative correction started at e_1(M)>=3. All original e_1=0 terms including their jets are unchanged. Hence the left side of (4) for F_* is strictly smaller than -2-4c for every c>0. This analytic separator shows the next-order constraint is genuinely stronger than the entire leading-pole theorem together with exact mean, range, leading variance and packed-run cuts. It is NOT a Q32 counterexample and is already rejected by other finite moment/histogram gates; the point is the strict implication between all-order pole constraints.

## 5. Reproduction and bounded next decision

The [exact Python test](../sims/pole_jet_agent13.py) uses the frozen A124 automaton for the transfer, independently checks the forced-boundary and missing-shape inequalities on literal rank histories and tests (4) at several positive rational c for M and the separator. [Lean scalar core](../sims/PoleJet13.lean) checks the min-loss inequalities and the tier-to-shape scalar implication; the analytic rank-history proof, asymptotics and Python transfer are not claimed end-to-end formalized.

For #4169 the full-shell program now has a proof-complete near-critical run cutoff, a subexponential shape sieve conditional on earlier tiers, and a finite exact rational first-jet check that is strictly stronger than all leading tiers. The remaining decision is whether these cuts close the surviving full 34D shell range, or whether the almost-full shape-4 terminal bands admit a uniform defect classification. Neither has been established here; do not treat this as a completed shell census. In particular no new original count or independent acceptance is claimed.
