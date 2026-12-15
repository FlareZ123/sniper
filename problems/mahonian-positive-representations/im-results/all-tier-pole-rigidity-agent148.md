# All-tier pole rigidity and packed-run cuts for narrow MAK corrections

Agent 148, 2026-12-15, issue #4169. Author-level unconditional necessary theorems; independent review and external priority pending. The correction space is the full simultaneous real narrow anchored length-three class (A104, rank 34), not a one-end slice. No new original problem count. The proofs use the rank-history bijection and state weights of A124, not a histogram conjecture.

## 1. Statement

Let F=M+H, M=32-1+31-2+1-32+des, with the 50 raw narrow columns P,S,T,E,LA,LB,RA,RB,EP in [A104](joint-affine-mak-agent104.md). Each triple table has six lexicographic types. Assume F is Mahonian on every order. A104's unimodular evaluation and all-order bridge permits an integral 50-vector even for initially real coefficients. Work on n>=4; short orders do not influence any pole considered here.

Use the disjoint loop-free rank histories of [A124](rank-run-transfer-agent124.md), proof blob c4c8ca3b0dd27112e9a8cf1a45ae3a22af2edbd8. A history P has r increasing runs, base length L<=6r, base score b, and at its successive states v a finite set W_v of self-loop scores. The shapes, marker order, and nonloop edges are included in P. All loop scores are distinct nonnegative integers (A124's active-run gap formula, nonnegativity by pumping). Define the missing score
    ell_v = min{j>=0 : j not in W_v},
    S(P) = sum_v ell_v,  m(P)=max_v ell_v,
    t_j(P) = #{v : ell_v>=j}.
An empty set of loops has ell=0. Denote by m2(P) the second largest ell, counted with multiplicity and zero if absent. This is a new invariant of the full rank history.

**Theorem A (all-tier pole rigidity).** Every loop-free history satisfies
    b >= S(P)-m(P).                                                (A)
Equivalently e_p(P)=b+p-sum_v min(p,ell_v)>=0 for every integer p>=1. Call a history critical if equality holds in (A). For each p>=1, the histories with e_p=0 are a finite set. Among them exactly one has t_(p+1)=1, and its t_p, say u, is >=1. All other histories have t_(p+1)=0, with precisely one for each t_p in {1,...,u-1}. In particular the integer intervals
    [max(1,m2(P)), m(P))
of critical histories with m(P)>m2(P) partition the positive integers. The unique history containing p is the terminal history of tier p. It has at least p+1 increasing runs and a state admitting all loop weights 0,...,p. Thus there are terminal histories with unbounded maximum mex. Other critical histories with m=p account for the finite nonterminal chain at tier p as stated above.

The p=1 result is A17's leading-law terminal structure in a different disjoint parametrization. The p=2 result extends A17's first-subleading two-way alternative to an entire second terminal chain. Arbitrary p and the single global inequality (A) are new here. They are necessary, not claimed sufficient for Mahonianity.

**Theorem B (packed-run cut).** Fix a chamber of the four marks a=w_1,b0=w_2,c=w_(n-1),d=w_n and a gap y between their ranks. Let
    B = [a>b0][a>y]+[c>d][d>y]+[b0>y],
    h = T123 + E(a,y,d)+LA(a,b0,y)+RA(y,c,d)
             + LB(a,u,v)+RB(u,v,d)
where u<v are both in the gap and each table is evaluated on relative order. If the homogeneous slope t=h+B is zero, every Mahonian F satisfies
    alpha = 1+[a<y]+[b0<y]+[d<y]
              + T231+T312-2*T123
              + LB(a,v,u)-LB(a,u,v)
              + RB(v,u,d)-RB(u,v,d) >= 0.                          (B)
Apply this to F and N-F(reverse(w)) (N=binomial(n,2)), with the latter's signed reversed tables. This is an exact constant-size linear implication at each of the 120 order/gap pairs, on the full integer lattice. No bound on coefficient magnitude is needed. It gives a cheap new cut on the still-unclassified macro shells, applicable as soon as the active homogeneous slope and the indicated linear forms are known.

## 2. Pole proof of Theorem A

A124's automaton is acyclic after self-loops are removed. A nonloop history P represents all words obtained by arbitrary loop strings at its visited states; there is no multiplicity between histories because shape, marker order and rank-label history recover the original permutation. Each loop adds one letter and its exact score. The sum of the corresponding length-score series is
    G(z,q)=sum_P z^L q^b product_v (1-z sum_(j in W_v) q^j)^(-1).
For real 0<q<1 and 0<z<1-q all geometric factors converge (distinct nonnegative loop weights). The sum of all nonnegative terms converges when F is Mahonian because
    G(z,q)=sum_(n>=4) z^n [n]_q!
          =sum_(n>=4) (z/(1-q))^n product_(j=1)^n(1-q^j).
In particular let eta=1-q-z=c0 q^p, c0>0 fixed, p>=1. Then
    eta G(1-q-eta,q) -> 1 as q->0+.
To see this directly, the product factors lie between E(q)=product_(j>=1)(1-q^j) and 1, with E(q)->1. The geometric sum from n>=4 gives eta sum (z/(1-q))^n=(1-q)(z/(1-q))^4->1. Squeeze; no complex analytic continuation, residue assertion or exchange of divergent series is needed.

At a state with loop polynomial L_v(q)=sum_(j in W_v) q^j, the denominator is exactly
    1-z L_v(q)=(1-q)sum_(j not in W_v)q^j+eta L_v(q).
As q->0, its leading term is q^min(p,ell_v) times 1 if ell_v<p, 1+c0 if ell_v=p, and c0 if ell_v>p. For the last two cases ell_v>=1 implies L_v(0)=1. This includes states with no loops, for which ell=0 and the denominator is 1. Thus the contribution of P to eta G is asymptotic to
    q^e_p(P) c0^(1-t_(p+1)) (1+c0)^(-(t_p-t_(p+1))).
All factors are positive. A single history with e_p<0 contradicts the finite limit 1, so e_p>=0. For a finite vector ell, e_(p+1)-e_p=1-t_(p+1). The minimum over p>=0 (e_0=b>=0) is at p=m, where e_m=b+m-S. If m=0, b>=0 suffices. For m>=1, e_p>=e_m for all p, proving (A) and the equivalence. If critical, equality e_p=0 occurs precisely for m2<=p<=m (p>=1). Noncritical histories have no equality.

We justify passing to the limit over all P, not just finite partial sums. By A124's chamberwise bound, for constants B0>=0,C0 depending only on the fixed 50-vector,
    b >= binomial(r,2) - 6r B0 + C0
for every base path (absorb the constant 4B into C0 or take a smaller minimum over 24 chambers). There are at most 24*4^r sum_(j=0)^(6r)(2r)^j histories with r runs by shape/order and at most 2r choices per nonloop step. For 0<q<=q0<1 small enough that z>0, each denominator is >=min(1-q0,c0) q^min(p,ell_v). Also z^L<=1. Thus each eta-weighted path is bounded above by a constant exponential in r times q^e_p, with e_p>=binomial(r,2)-6r(B0+p)+C0 (using at most 6r+1 states). For large r this exponent is positive quadratic, and q^e_p<=q0^that_lower_bound. Multiplication by the number of histories gives a summable majorant, since r log r is lower order than r^2. The finitely many remaining r are bounded by e_p>=0. Dominated convergence now gives the exact identity, for each fixed p>=1 and every c0>0,
    sum_(P:e_p=0) c0^(1-t_(p+1)) (1+c0)^(-(t_p-t_(p+1)))=1.        (1)
The same quadratic lower bound proves finiteness of the tight set.

For a tight history, e_(p+1)>=0 implies t_(p+1)<=1; e_(p-1)>=0 implies t_p>=1 (p=1 uses b>=0). Put x=1/(1+c0). Equation (1) becomes the polynomial identity
    sum_(tight,t_(p+1)=1) x^(t_p-1)
     +(1-x)sum_(tight,t_(p+1)=0) x^(t_p-1)=1.
Evaluate at x=1: exactly one terminal history, with t_p=u. Subtract x^(u-1) and divide by 1-x: the other monomials sum to 1+x+...+x^(u-2), or zero for u=1. Positivity gives precisely one for each exponent. Since t_(p+1)=1 means m>p>=m2, the partition of tiers follows. At a state with mex>=p+1, the p+1 distinct loop scores require p+1 distinct active bulk runs. A124's loop-gap formula additionally says these labels are consecutive within the active-run order.

## 3. Effective tier test and cheaper special bound

For any fixed p, the all-tier inequality and identity at that tier can be decided on A124's finite DAGs without enumerating a single length-n histogram. Under nonnegativity and the slope hypothesis, let A124's exact chamber constants be (B_o,C_o). Any history with e_p<=0 must have
    binomial(r,2)-6r(B_o+p)+4B_o+C_o <=0.
Only finitely many r satisfy this quadratic. At each state subtract min(p,mex) from each outgoing nonloop edge weight; terminals have no loops/reward. Add p+the shape constant at the start. The minimum terminal cost is exactly min e_p. Negative minima reject and yield literal base witnesses. If the minimum is zero, count minimum paths with the two additive state markers [mex>=p] and [mex>=p+1], e.g. a two-variable polynomial DP along shortest-path equality edges. Test the exact finite monomial identity in Section 2; retain the unique terminal and nonterminal witnesses. Negative partial weights do not justify pruning but a DAG shortest distance does. This is O(number of automaton states times a polynomial in r) exact arithmetic per fixed p within the finite run bound, apart from coefficient bit complexity; it is not claimed practical for all possible large table vectors. No finite universal p cutoff is asserted. The packed cut below needs no graph traversal at all.

For original MAK W=0, a sharper bound confirms the tier structure without expensive enumeration. In the rank trace each nonloop event has M charge U-[first]+A_i. All first-event U-1 terms sum to binomial(r,2). If U>0, mex=0. If U=0, the zero loop (if any) starts at the first active run; mex is the length of the initial string of active bulk-eligible runs. If a nonloop event is not in this prefix, its A_i>=min(p,mex), so its contribution after reward is nonnegative. Inside the prefix, the only nonloop event is the penultimate mandatory mark (the hypothetical bulk is a self-loop), and its negative contribution is at most min(p,r-i+1) for run i in physical order. This can happen once per run. Therefore
    e_p >= binomial(r,2)+p-sum_(j=1)^r min(p,j)
        = (r-p)(r-p-1)/2 for r>=p, and >=p-r for r<=p.
Tight histories have p<=r<=p+1. The following three explicit histories exhaust the tight set by the polynomial identity: all runs shape 4, first marks descending in run order, second marks ascending, penultimate/last pairs ascending. With r=p+1 this is terminal (mex visits 1,...,r,...,1, b=r(r-1), t_p=3); with r=p it is nonterminal t_p=1. The third uses r=p+1, defers the second mark of the last run until after closing run 1, then finishes in ascending run order. It has maximum mex p twice, t_p=2, t_(p+1)=0, b=sum mex-max mex. These are valid rank histories: every next run starts before the previous ends, and the marker comparisons to a,d do not change any bulk tag except outside all bulk phases. The construction also works at p=1 (r=1 gives the increasing word of length 4). This illustrates the entire tier partition for MAK, not a classification of the corrected class.

## 4. Packed histories proving Theorem B

Assume t=h+B=0 in a chamber/gap. Use actual distinct real values in the gap J, standardizing afterwards; choose all values in a small subinterval disjoint from the marks. By the homogeneous nonnegativity proof of A124, all other homogeneous slopes are >=0, so their h>=-3. We construct loop-free base words indexed by r>=4 with r new internal increasing runs of length four. All four letters in each new run lie in J. In the rank-reading order choose first marks of the new runs in descending run index; second marks in ascending index; then penultimate/last pairs in ascending index. In the word, each run is increasing, and every new-to-new boundary is a descent because all last marks exceed all first marks. Cross-boundary triples have types 231,312. The following two seam conventions preserve the first two and last two marks exactly.

* Suffix always consists of c,d, preceded by a single connector z if c>y. Choose z in J below every packed letter. If c<y no connector is needed. The last packed run descends into the first suffix letter. Suffix runs have length <=3 and no loops; the only unstarted suffix run during the packed rank interval is the singleton d when c>d and d>y. Thus its U contribution is exactly [c>d][d>y].
* If b0>y, leave prefix a,b0 unchanged; the prefix-to-packed seam is a descent. Its runs have length <=2. The unfinished-left (unstarted or active) count is [b0>y]+[a>b0][a>y]. Hence the constant outside contribution to U+A_i for the first active new run is B.
* If b0<y, join the last prefix run to the packed block. When a>b0, a is a separate singleton, and the joined run starts at b0; give it a second mark in J after the new first marks but before the new second marks. When a<b0, the joined run starts a,b0, already two mandatory marks. If the marker d lies between b0 and J, its rank crossing changes the previous-letter tag relative to d; insert exactly one nonloop bulk event in J after the new first marks to repair that tag. Otherwise no such event is necessary. Give the joined run penultimate/last marks just before all new penultimate/last pairs. Thus it is first in the active packed block. The separate singleton a, if present and not yet started, contributes [a>b0][a>y]; the suffix contributes as above. Again the constant outside contribution to the first packed bulk loop is B.

The fixed marker order and suffix connector ensure all run-boundary descents and all increasing runs in these descriptions. Each new run has exactly four marks and no bulk letters. The only possible extra bulk letter of the joined run is explicitly a tag-changing nonloop event. Hence the words really are loop-free base histories. Before J, any possible bulk loop of the joined run has U>=r and h>=-3, so has strictly positive cost for r>=4. No other exterior runs have bulk phase. Within J, before all new firsts have occurred, U plus earlier active is greater than B for the joined run, so no zero loop. After all firsts and the optional joined second/tag repair, the packed bulk-active prefix grows by one for each new second mark. Because h=-B, its weights are 0,1,...,j-1 when j consecutive packed runs are eligible, and no exterior run has a loop. The prefix then shrinks by one after each successive closing pair, with no zero loop in the state between penultimate and last of the first remaining run. If m=r+[b0<y], the positive mex values along the whole history are exactly 1,2,...,m-1,m,m-1,...,2,1. Thus S=m^2, max mex=m, and (A) requires
    F(w_r)-m(m-1)>=0.                                             (2)

Compute the coefficient in r of this difference, exactly. Let J0=#[a,b0,c,d below J]+[c>y]=1+[a<y]+[b0<y]+[d<y]. These are the exterior rank events before all new first marks (the optional joined events in J occur later). Each gains exactly r in its M charge from the r unstarted new runs. Exterior events after the packed block gain zero; the bounded joined events inside have M charges independent of r. The sum of new-run M charges is r(r-1)+4rB in the unjoined case: first and second marks each contribute rB+binomial(r,2), while the closing pairs contribute 2rB. In the joined case the new first/second marks each instead contribute rB+r(r+1)/2 because the joined run is already active to their left; it closes before any new closing pair. Thus new-run charges sum m(m-1)+4rB in either case. Consequently M(w_r)-m(m-1) is affine in r with slope 4B+J0.

The narrow correction H is likewise affine in r: each new run gives four identical unary charges U0=E(a,y,d)+LA(a,b0,y)+RA(y,c,d), three ascending adjacent pairs, two increasing contiguous triples; successive new runs give one descending adjacent pair and the two triples 231,312. All boundary seam contributions and P,S,EP are constant in r. Let A0=LB(a,u,v)+RB(u,v,d), D0=LB(a,v,u)+RB(v,u,d). The slope of H is
    4U0+3A0+D0+2T123+T231+T312
      =4h+(D0-A0)+(T231+T312-2T123).
Since h=-B, the total slope of (2) is exactly alpha in (B). If alpha<0, sufficiently many new runs violate (2); this excludes every such table vector from Mahonianity. This proof includes both simultaneous anchors, all 24 chambers and all five gaps, and does not assume any conditional factorization. It yields an explicit offending base history: evaluate (2) at r=4 and increase r until its affine value is negative.

## 5. Strict separation from range, mean, leading variance and slope gates

For n>=4 define
    G(w)=M(w)-4 des(w)+2(L+U)+3 sign(w_1<w_n),
where L=w_1-1, U=n-w_n, and sign is +1 for true and -1 for false. This is a signed integral narrow correction: des uses contiguous triples' first adjacent pair plus the last pair, L+U uses the E table plus endpoint orientation. Its correction is odd under positional reversal, so exact mean is N/2, and G(w)+G(reverse(w))=N. It differs from M by O(n), hence shares the leading n^3/36 variance by Cauchy-Schwarz, though not the full variance or histogram.

Here is an all-length lower-range proof. Put k=des(w), r=k+1. A124's rank charge identity implies M>=binomial(r,2)+max(0,k-L). For the additional term, take the first nonsingleton increasing run j; if none, L=k and the assertion is trivial. Its first value x<=w_1-(j-1) because the preceding singleton run values strictly decrease and exceed x. At that first event at least r-j-(x-1)>=r-w_1=k-L later runs are unstarted. Each such run either starts before run j ends, contributing at least one earlier-active extra charge, or is still unstarted at the nonfirst last event of j, contributing one to U there. These are separate from the baseline sum binomial(r,2) of first-event U-1 terms. This proves the bound, including the case k-L<=0. If a<d then G>=binomial(k+1,2)-3k+L+2U+3=(k-2)(k-3)/2+L+2U>=0. If a>d then L+U>=n, and the lower bound binomial(k+1,2)-4k+2n-3>=0 for n>=5 (minimum of the k part is -6). For n=4 the only potentially problematic k is 3, which is the reverse permutation and has L+U=6; k<=2 gives nonnegative by the same bound. Thus G>=0, and reversal gives G<=N. Exact short corrections can choose any Mahonian values at n<=3.

Homogeneous slopes are B+2([y<a]+[y>d])>=0, with minimum zero at a<b0<y<c<d. The reversed complement is G itself, so both forced slope minima hold. For that chamber/gap, the packed-run alpha is 3-4=-1: each new descent costs -4 and the rank corrections contribute zero there. Therefore G fails (B) despite satisfying all these weaker conditions. This is not a counterexample to Q32; it is not Mahonian and fails stronger finite tests. It establishes genuine separation of the new pole cut from the named prior gates.

## 6. Reproduction, scope and decision

Run python3 sims/pole_gate148.py --selftest from the dossier. Independent literal rank trace (does not call the A124 automaton) verifies 720 packed-history mex and affine identities across 120 order/gap cases with arbitrary signed vectors normalized to active slope zero, three explicit MAK histories at each of 30 tiers, and 46,224 literal separator score/range/reversal checks on S4..S8. The unrestricted results are analytic as above; the finite checks are diagnostics. --vector accepts 50 integral narrow coefficients and reports lower/upper homogeneous and packed-cut exclusions. No candidate count is inferred from diagnostics.

The long issue #4169 should be split after this checkpoint: (i) bounded full-lattice macro/shell exhaustion with the cheap cut (B) and fixed-p pole DAG gate, (ii) exact all-order identities and positive certificates for survivors, (iii) count-sensitive positive compiler for the full hard core. The already-retired support-only strategy and completed single-column/rotation/conditional subdomains should not be reopened. The all-tier constraints are a distinct analytic tool for (i) and (ii); no claim of full unconditional classification, positivity, or a new original solution. Independent review requested.
