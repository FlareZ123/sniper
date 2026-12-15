# Linear weighted-prefix cardinality for the entire B <= 2 class

Agent 18, 2026-12-15. **Author-level proof; independent mathematical review and scoped novelty still required.** This independently closes the small-first-deficit obstruction to linear cardinality left by the Critic's deficit-reservoir theorem, and extends the scope to an arbitrary pure-a word. While preparing the main-branch integration, the concurrent [A52 proof](baseline-preserving-linear-agent52.md) (blob 4feb5b27c523ffac70860ddec3b293c556332c4d) became visible in the dossier. A52 also establishes the entire no-pure-a short class by a different baseline-preserving payment and entropy estimate. The present scalar low-stock/birth proof gives independent corroboration and also treats arbitrary pure-a lengths and the complete case. Update at 04:36Z: A52's concurrent broader [pure-axes theorem](pure-axes-linear-agent52.md), blob ef4a990c0523cab352a568d591cd1dd8261c6b7a, is now visible on main and handles even arbitrary pure-b exponent with all mixed B<=2. Thus the result here is an independent proof of the literal 0<=B<=2 subclass, not a stronger statement or a new pure-a priority claim. Neither approach is asserted chronologically first without a priority audit. It does NOT prove the unrestricted Kraizberg conjecture or a constant output-rank cap. No original-problem counter increment.

## 1. Statement and scope

For a nonempty binary word w let A(w), B(w) be its counts of a, b and weight 2^A(w). Let C be any finite uniquely decipherable binary dictionary of n nonempty words, all with B(w)<=2. There is an absolute constant K_* and a finite prefix dictionary P such that

    for every k >= 1: sum_(w in P, |w|=k) 2^A(w)
                   = sum_(w in C, |w|=k) 2^A(w),
    |P| <= K_* n.

The empty C is trivial. The constant does not depend on maximum source length, first deficit, or either pure-marker length. If C has no pure-a word, the same linear bound holds jointly with a final demand of weight 2^N at length N>max|C|, with an absolute constant number of leaves at that length, whenever C union {a^N} is UD. In fact for N>=max|C|+J_* it holds even without UD of that augmentation, for another absolute constant J_*. We do not require preserving the literal a-axis in the output.

The output can have B=O(1+log(2+(R+1)/Delta)) in the incomplete case, with R and Delta defined below. It need not have bounded B independent of C. This is the entire bounded-B=2 cardinality subproblem of Kraizberg, [arXiv:2603.27656v1, Sec. 3](https://arxiv.org/html/2603.27656v1), not the unrestricted source problem.

The new step is a low-stock-preserving exact weighted payment rule. A clipped complete reference has slowly increasing low-rank stock and differs from the true demands by only O(Delta) in discounted absolute mass. This bounds rank-three births and thus the early repair's cardinality by O(Delta 2^s), eliminating the factor R which had prevented a uniform linear bound.

## 2. First-deficit forest

There is at most one pure-a source word a^M (write M=infinity if absent), and at most one pure-b source word b^m (m=1 or 2), because distinct same-letter powers commute. Write

    d_i = #{w:A=i,B=1}, v_i = #{w:A=i,B=2},
    u_i = 1_(i<M),
    H_-1=0, H_i=H_(i-1)+u_i-d_i,
    f_i=H_i-v_i, J_i=sum_(j<=i)f_j.

The pure-a free stock at A=i is u_i, the rank-one free stock is H_i, and the rank-two free stock is J_i, under exact Parikh realization. These are the child recurrences in the binary tree, with nonnegative stocks sufficient for exact realization by choosing arbitrary distinct available words of the given rank. Negative indices of H,v,J are zero.

Set Q(x,z)=1-sum_C x^B z^A. For 0<p<1 and q=1-p, UD implies Q(q,p)>=0: the Bernoulli mass of the distinct t-fold concatenations is at most tK+1, summing over possible lengths, where K=max|C|. Taking t-th roots gives the inequality. The generating function identity is

    Q(1-z,z)/(1-z)^2 = sum_(i>=0) f_i z^i.                 (2.1)

If identically zero, H_i=v_i>=0 and J_i=0 throughout, so exact Parikh realization gives |P|=n, including the pure-a word if present. Otherwise e is the first nonzero f_i, h=f_e>=1 by positivity near z=0. Since the numerator is a polynomial of degree <=K, e<=K. Write R=H_(e-1). For i<e we have H_i=v_i>=0 and J_i=0. In particular

    1<=h<=R+u_e,   n>=R(R+1)/2.                         (2.2)

Indeed H can rise by at most one per step, so H_(e-1-j)>=R-j for 0<=j<R. At every actual word depth <=e, all needed stocks are nonnegative (rank two at depth k has A=k-2); hence an exact head through depth e exists. At depth e its free forest consists of u_e rank-zero roots and R rank-one roots, with no free higher ranks. The latter follows since the free rank-two stock is zero at all A<e, so no earlier higher-rank subtree can be born. The exact head is fixed.

Normalize Bernoulli mass after depth e by p^e. Subtract the exact head at any bias p', q'=1-p'. For N(u) counting source words of relative depths 1<=s=|w|-e<=u,

    sum_tail (p')^(s-B) (q')^B <= u_e+R q'/p',
    N(u) <= 6[(u+2)^2+R(u+2)].                           (2.3)

The second inequality uses p'=(u+1)/(u+2), p'^u>=1/3, p'>=1/2, and each summand >=p'^u q'^2. Pure-a demands are included. From now on p=2/3, q=1/3, and

    delta=Q(q,p), Delta=delta/p^e, 0<Delta<=u_e+R/2<=R+1.

## 3. Absolute residual gap and signed-defect norm

We need two existing pressure inputs, stated in a form allowing a pure-a word:

    Delta >= c h >= c,   c=2^(-30);                      (3.1)
    sum_(i>=e)|f_i| p^(i-e) <= C0 Delta, C0=2^35,         (3.2)

where (3.2) is needed only for R>=1. These specialize A4's orientation-free defect theorem and A59's first-deficit pressure and absolute defect-norm repair; the derivations are given here to make the scope and constants explicit. If no pure-b word occurs, e=0, h=1, R=0. Every concatenation avoids b^5 because every factor contains a and has at most two b's. Disjoint blocks of length five bound the t-fold UD mass by (tK+1)(1-q^5)^floor(t/5), giving delta>=q^5/5>c. No norm estimate is needed in that case.

Otherwise let the pure-b word be b^m. A core starts and ends with a. Its realizations are lists of positive-a source words with any copies of b^m inserted between them, no copies outside, trimmed at the two exterior b runs. Their number r(U) is <=m: concatenate t realizations of the same core, and record the t+1 residues modulo m of exterior and inter-core gaps. A collision of residues can be padded to equal actual gaps by b^m copies, contradicting UD. The grouping into realization lists is recovered by the prescribed a-count in each group. Hence r(U)^t<=m^(t+1), proving the claim. Two full cores (r=m) give m^2 pairs, each realizing a core with exactly one of m consecutive prescribed inter-core gaps of lengths >=5. The exteriors sum to <=4, so the unique residue-matching padding is nonnegative. Capacity m for each target forces all m targets full. Consequently a first deficient a-layer is polynomial in internal b-count: a long gap splits it into two smaller full cores.

Let x mark b and z mark a. Let P,L1,R1,T1 sum the positive-a source monomials with neither, initial, terminal, or both exterior b runs removed, respectively. All include a pure-a word when present. Put q0=1-x^m and Q=q0-P. The total realization series is T1+L1 R1/Q by splitting at the first and last positive-a source factors. The capacity series is m z(1-x)/(1-x-z). Its nonnegative deficit E has coefficient [x^i z^j] equal to the sum of m-r(U) over actual cores of those counts. Let E_s=[z^s]E and D=L1 R1-P T1. With earlier E_j=0 (j<s), multiplying the series identity by Q gives

    q0 E_s = m(1-x)^(1-s) sum_(j<s) Q_j(x)(1-x)^j
             -q0 T1_s -D_s.                            (3.3)

Here D is divisible by (1-x)^2: all four word sums agree at x=1 and their first stripped-exterior derivatives cancel in L1+R1-P-T1. The first potentially deficient E_s is polynomial by the preceding long-gap argument. Put x=1-z in (3.3); q0=m z+O(z^2). The omitted degree-s term in Q(1-z,z) is -z^s P_s(1)+O(z^(s+1)), with T1_s(1)=P_s(1). Thus Q(1-z,z)=z^s E_s(1)+O(z^(s+1)). Induction proves all layers below e full and E_e(1)=h. Further the sum in (3.3) has degree <=e+1 and is divisible by (1-x)^(e-1), since the right side is polynomial. The whole right side has degree <=4 (T1 has x-degree <=2, D <=4), so deg E_e<=4-m<=3.

For the pressure bound use independent geometric b-gaps with Pr(g=j)=p q^j. Gaps >=5 delimit iid islands (cores) independently of delimiter lengths, with probability lambda p^(A(U)-1)q^B(U) for each short-internal-gap core U, where lambda=q^5. Define D0=E[1-r(U)/m]. Conditional on a long gap its residue mod m has a uniform mixture component of probability alpha=m p q^(m-1)/(1-q^m)>=1/2. For k consecutive islands, consider disjoint triples and isolate a middle island when both adjoining delimiter flags are uniform. Conditional on the remaining residues, all island shapes, and flags, cut at these uniform delimiters. Every segment has at most m realization tokens, and a tuple determines exactly one vector of connecting residues. Lengths >=5 suffice for all compatible exteriors. Thus averaging uniform residues bounds the expected number of realizations of the combined core by m times the product of r(U)/m over isolated middle islands. Independence of these centers yields at most m(1-alpha^2 D0)^floor(k/3).

A word with N a's is represented by N+1 geometric gaps (its probability is p times its Bernoulli mass). Its N-1 internal gaps have binomial long-gap count; except with probability <=exp(-lambda(N-1)/8), there are at least floor(lambda(N-1)/2) long gaps, by the usual exponential Markov bound. Then the first k=max(0,floor(lambda(N-1)/2)-1) complete islands after the first delimiter lie within the word. Membership in C* forces their combined core to be realizable, since no positive-a source word crosses a long gap. The iid estimate without conditioning on enough delimiters bounds the probability P_N of C* in this model by

    P_N <= exp(-lambda(N-1)/8)+m(1-alpha^2 D0)^floor(k/3).
    limsup_(N->infty) P_N^(1/N) <= exp(-lambda alpha^2 D0/8).

If F=sum_C p^A q^B>=2/3, a word drawn from normalized weights p^A q^B/F has probability >=1/2 of positive a-count, since its only zero-a option has weight <=1/3. With probability >=1/2 for all sufficiently large t, the concatenation of t such words has >=t/4 a's. UD injectivity gives F^t/2<=p^(-1)sum_(t/4<=N<=tK)P_N, hence F<=exp(-lambda alpha^2 D0/32). Therefore delta>=lambda alpha^2 D0/64. For F<2/3 this last bound is immediate from D0<=1.

All cores with total internal B<=3 are among the islands, so, writing E_i^b(z)=[x^i]E (not the previous a-layer notation),

    D0 >= lambda q^3/(mp) sum_(i=0)^3 E_i^b(p).

In particular the sum includes h p^e and delta>=h p^e/544195584>=c h p^e, proving (3.1).

For (3.2) use A59's separator identity. Put r=1-x, A0=1-z, k0=q0/r. Write L1=P+r l, R1=P+r rho and T1=P+r(l+rho)+r^2 D1; l,rho have x-degree<=1 and D1 has x-degree<=0. These follow wordwise by removing exterior runs, including zero runs. Let W=QE/r^2. Expanding QE and substituting P=r k0-Q gives

    W = m Q/(A0-x) + Q(k0-m)/r
        -(k0+l)(k0+rho)-Q D1.                           (3.4)

Thus (A0-x)W is a polynomial in x of degree <=3. Evaluating it at x=A0 by coefficient telescoping gives m Q(A0,z)=A0^4 W_3(z). Since W=Q E/(1-x)^2,

    Q(1-z,z)/(1-z)^2
      = (1-z)^2/m sum_(b=0)^2 Q_b(z)
                       sum_(i=0)^(3-b)(4-b-i)E_i^b(z).

For a z-series let ||G||_p=sum_i |[z^i]G|p^i. The norm is submultiplicative by absolute convolution. We have sum_b||Q_b||_p<=1+q^-2=10 by biased Kraft, and the pressure inequality bounds sum E_i^b(p)<=64mp delta/(lambda^2 alpha^2 q^3). Hence

    ||sum f_i z^i||_p
      <=2560 p(1+p)^2 delta/(lambda^2 alpha^2 q^3)
      <=30233088000 delta <= C0 delta.

This yields (3.2) on dividing by p^e. All series evaluations converge absolutely: the finite b-degree E_i^b counts at most m times the number of placements of i b's between a's, polynomial in the a-count. Nothing uses an orientation hypothesis or excludes a pure-a factor. The case R>=1 implies e>=1, so f_0=0 forces presence of b or bb as required.

## 4. New exact payment rule retaining low-rank mass

At each actual depth k, normalize the weight of a rank-j leaf by 2^k, so it is 2^-j. Expansion of all free prefixes multiplies their total normalized weight by 3/2. The demand in quarter-units is an integer (source ranks 0,1,2), while high ranks j>=2 are dyadic subdivisions of one quarter-unit. If their total in quarter-units is U*, every integer target 0<=v<=floor U* is payable from those coins alone: sort decreasing, scale to integer coins, and note the integer target is divisible by every denomination. A descending prefix of the list hits the target exactly, because after each selected coin all remaining denominations divide the remaining target and total suffices.

Suppose R>=1. Maintain the invariant that a free rank-zero root, if present, is accompanied by at least one free rank-one root. It holds at the exact head. After expansion, if any low coin (rank 0 or 1) exists then a rank-one root existed before expansion (a pure root requires a rank-one root), so the b-child of the rank-one root gives U*>=1. Also a pure coin after expansion is accompanied by at least one rank-one coin.

Let u=floor U* and W be the integer quarter-unit demand. Total mass suffices by Kraft. Low capacity is 4z+2a where z is 0 or 1 pure coin, and a is rank-one coin count. Pay the minimum even low mass

    ell=2 ceil(max(0,W-u)/2).

If W<=u this is zero. Otherwise total sufficiency gives ell<=4z+2a, and u>=1 ensures ell<=W even for odd W. In the case of no low stock total sufficiency gives W<=u. The rest W-ell is an integer in [0,u], payable by high coins as above. If ell>=4 and z=1, spend the pure coin first; pay all other low mass with rank-one coins. This is feasible because z=1 implies a>=1 and ell is even. If a pure coin survives, ell<=2; its expansion created one new rank-one coin and at most one was spent. Thus the invariant is preserved.

Let L_s be free normalized low mass and M_s free normalized high mass after the payment at relative depth s. If ell>0 the remaining high mass in quarter-units is U*-(W-ell)<2, so M_s<1/2. If ell=0 no low stock is spent and L_s>=L_(s-1). This dichotomy, unlike ordinary largest-first greedy, avoids continually using good low-rank roots while leaving a large high-rank forest. No contiguity assumption on denominations is needed.

## 5. The clipped complete reference and rank-three births

For R>=1 define a virtual exact complete histogram in the tail. It agrees with the actual exact head and the pure-marker schedule u_i. For i>=e set

    H'_(e-1)=R,
    c_i=max(0,d_i-H'_(i-1)-u_i),
    d'_i=d_i-c_i,
    H'_i=H'_(i-1)+u_i-d'_i,
    v'_i=H'_i.

The reference has zero free rank-two stock and nonnegative rank-one stock. It may be infinite; only its prefix and weighted discrepancy are used. By induction H'_i-H_i=sum_(j=e)^i c_j>=0. If c_i>0 then c_i= -H_i-sum_(j=e)^(i-1)c_j<=-H_i<=-f_i; in all cases c_i<=f_i^- (negative part). And v'_i-v_i=f_i+sum_(j=e)^i c_j. With s=k-e the reference free normalized mass at depth s is

    S_s^*=u_(e+s)+H'_(e+s-1)/2.

It increases by at most 1/2 per step. The actual normalized demand w_s is the pure-a demand at k, plus d_(k-1)/2+v_(k-2)/4. The reference demand w_s^* replaces d,v by d',v'; at s=1 the rank-two demand v_(e-1)=R is still exact. Therefore

    sum_(s>=1) p^s |w_s-w_s^*|
     <= (p/2 + p^2/4*(1+1/(1-p))) sum_(i>=e) |f_i| p^(i-e)
      = (7/9) sum_(i>=e)|f_i|p^(i-e) <= C0 Delta.        (5.1)

Here the factor 1/(1-p) is the discounted cumulative clipping sum. Both actual and reference satisfy S_s=(3/2)S_(s-1)-w_s, and agree initially. After the reserve cut of Section 6, of discounted mass r0<=Delta/8 at depth L, the actual outside residual satisfies

    |S_s-S_s^*| <= D_s=(C0 Delta+r0 1_(s>=L))p^(-s).

In the branch spending low mass, S_s^*-L_s<=D_s+1/2 because M_s<1/2, including after any reserve. In the branch not spending low mass, L_s>=L_(s-1), except possibly for the cut at L which decreases it by <=r0 p^-L. That loss is covered by D_L-D_(L-1). As the reference increases by at most 1/2, induction from the equal initial low mass gives

    S_s^*-L_s <= D_s+(s+1)/2,
    M_s=S_s-L_s <=2D_s+(s+1)/2 = O(Delta p^-s).         (5.2)

The final estimate uses Delta>=c and bounded (s+1)p^s. All constants absolute. The free rank-two count is <=4 M_s. Each first rank-three ancestor is a b-child of a free rank-two root at a preceding depth, and these first rank-three subtrees are disjoint. Thus for any cutoff S, the number of early paid leaves of rank >=3 (not reserve roots, which will be counted separately through their eventual tags) is bounded by

    sum_(t=0)^(S-1) O(Delta p^-t) 2^(S-t-1)
      = O(Delta 2^S),

since 1/(2p)=3/4. The descendant bound is just injection of prefix-incomparable leaves by extension to cutoff depth. Low-rank paid leaves cost <=4 source words per source word by normalized weight, even including the possible pure-a demand. This is the new amortization that gives a linear total.

## 6. A reserve at actual fixed depth

Let L=128, H0=L+2, kappa=c/(16H0). Apply the new rule for R>=1 through relative depth L (zero targets beyond K are harmless). For R=0, the sole initial pure root exists since h>0 implies u_e=1. Use ordinary descending-weight greedy in this case. Here is the full feasibility justification for that exceptional case. Expansion of contiguous denomination support creates at least two coins of each strict interior denomination; descending exact removal leaves contiguous support (below the first surviving denomination at most one coin of each lower denomination is removed). Any multiple of the smallest denomination up to total mass is selectable by the dyadic interval subset-sum induction and the usual descending exchange. If a residual rank>=1 prefix exists before expansion, its b-child divides every target of source rank<=2. Otherwise the sole free prefix is pure. As long as that path survives, any ordinary greedy demand is less than a full pure coin and consumes at most one rank-one arrival per step. Thus reaching pure-only stock requires every prior step since e to consume exactly its single rank-one arrival. Those steps must be actual exact rank-one source demands: inductively subtract earlier exact Parikh leaves in all-bias Kraft; before depth k the residual is (p')^(k-1). A rank-two source word at k would violate the inequality as p' tends to zero, so a half-pure demand must be one rank-one word. The same argument excludes rank-two at the pending pure-only step. A rank-zero target is divisible too. This proves divisibility and total sufficiency at every step. Once pure is spent it cannot reappear. This is the A16/A76/Critic greedy argument.

At L, normalized discounted residual mass is >=Delta, with at most H0 possible ranks. A rank b0 class has n0 roots of individual discounted mass mu=p^L 2^-b0 and total mass >=Delta/H0. Since mu<=p^L<=c/(64H0), reserve

    Qr=min(floor(n0/2),floor(Delta/(8mu)))
       >= Delta/(16H0 mu) >= Delta/(16H0),
    r0=Qr mu<=Delta/8.

Both floor arguments are >=2. Leave at least one coin of the class in outside stock. This preserves the new low-stock invariant (and, in the R=0 case, contiguity). Every proposed further outside payment has sufficient total mass by the remaining slack >=7Delta/8. For R=0 this slack also precludes pure-only outside stock at or after L (its discounted mass would be <=p^L<c/8); hence ordinary greedy can continue. For R>=1 use Section 4, whose invariant and Section 5's estimate survive the cut. In the exceptional R=0 case all subsequent cutoffs are absolute constants since Delta>=c, so its early cardinality is bounded simply by a constant per source word.

## 7. Exact two-lane tags and the linear budget

Here we use the Critic's explicit two-lane construction, with the larger usable slack Delta rather than c h, and with no exclusion of pure-a source demands. Let

    X=max(2,ceil((R+1)/Delta)), t=ceil(log_2 X),
    v=ceil(7t/4)+1024, S=L+2+v, r=floor((v+1)/3),
    A1=6*2^(L+3)/kappa, B1=6*2^(L+9)/kappa,
    M1=2^64, T=M1 ceil(X^(1/4)).

Reserve roots are split into their a-child (long lane) and b-child (intermediate lane). Run the outside payment through relative depth S-1. At S<=s<T use intermediate suffixes with exactly r+1 new b's ending in b, total rank b0+r+2. The available number per reserved root is binom(s-L-2,r). At s>=max(S,T) use long suffixes with eight new b's ending in b, rank b0+8<=L+9, available binom(s-L-2,7). Fixed new b-count and terminal b make these suffixes mutually prefix-incomparable even across lengths; the lanes and roots are disjoint. A leaf of total rank D pays 2^(k-D) at actual depth k. A rank-j source word (including j=0) can be paid by exactly 2^(D-j) leaves since D>=2.

Since Qr>=Delta/(16H0), Delta>=c, (2.3) yields the following sufficient capacities:

    binom(s-L-2,r) 2^-r >= 2 A1 X (s+2)^2       (s>=S),
    binom(s-L-2,7) >= B1[(s+2)^2+X(s+2)]        (s>=T).

For the first, at s=S, r is a mode of the coefficients binom(v,r)2^-r; the left side >=(3/2)^v/(v+1). For t=1,2,3,4 the latter is >=2 A1 2^t(S+2)^2 by exact integer arithmetic. Advancing t by four advances v by seven, multiplying this ratio by

    (3^7/2^11)*(v+1)/(v+8)*((L+v+4)/(L+v+11))^2 >=1

for v>=1024 (each rational fraction increases with v; check v=1024). This proves all t>=1. The binomial consecutive ratio for s increases at least 1+3/(s+2), which dominates the growth of (s+2)^2, so the first inequality persists. For s>=T the second left side >=(s/16)^7; the right side <=B1(4s^2+2s^5/M1^4), and B1(4/M1^5+2/M1^6)<=2^-28 by exact arithmetic. These are precisely the explicit capacity constants from the Critic; the extra factor in the intermediate bound suffices also for rank-zero targets. The intermediate window is empty if T<=S. Tags can thus be selected independently at each level, without overlap. Maximum output rank is O(1+log X).

Total early high-rank cardinality for R>=1 is, by Section 5,

    O(Delta 2^S)=O(Delta X^(7/4))
                =O((R+1)^(7/4) Delta^(-3/4))
                =O((R+1)^2)=O(n),

because Delta>=c, Delta<=R+1, X<=2(R+1)/Delta, and (2.2). This replaces the Critic's larger early repair term. Early low-rank cardinality is <=4n. The R=0 case has bounded X and the same linear conclusion. Intermediate rank cost O(2^r)=O(X^(7/12)) per source word, while N(T)=O(X^(1/2)+R X^(1/4)); hence its total is O(X^(13/12)+R X^(5/6))=O((R+1)^2)=O(n) since X=O(R+1). Long-lane leaves cost a fixed factor per source word. Exact head costs <=n. This proves the claimed absolute linear bound.

## 8. The joint marker

Suppose the original C has no pure-a word. It is incomplete and e<=K. In one reserved long-lane a-child at depth e+L+1 and rank b0, all short tags have eight new b's. If N>=e+L+1+2^(L+2), there are at least 2^(b0+1) possible suffixes of length N-e-L-1 with exactly one b. Select that many: their total weight is 2^N and no short tag is their prefix; they cannot prefix any short leaf since N>K. All other short leaves avoid their cylinder. Thus a final marker has constant cost <=2^(L+2), and J_*=L+1+2^(L+2) suffices even without UD of the enlargement.

If N is smaller than e+L+1+2^(L+2) and C union {a^N} is UD, use its all-bias Kraft and the same exact head at depth e. Make no reserve cut. Section 4 for R>=1, or Section 6's initial greedy for R=0, can pay every demand including the marker. There are only an absolute number of relative levels through N, so every newly paid leaf has absolute bounded rank. Cardinality is O(n+1), and the marker-only count is absolute. This covers all genuine UD joint extensions.

## 9. Review verdict and remaining frontier

Independent A18 verdict on the Critic's no-pure-a deficit-reservoir theorem (#5872): **ACCEPT within stated scope**, reconstructed first-deficit forest, orientation-free pressure, dyadic feasibility, actual residual reserve, tag capacities, cardinality exponents and joint marker. The stronger proof above and the concurrent A52 theorem supersede its remaining small-h cardinality gap rather than repeating the finite census. A43's exact-head theorem is still useful for literal-axis preservation; A63's effective-only Hall counterexamples still refute those matching-only strategies, not cross-rank payments. We use A59's absolute norm, which the Critic's early entropy count did not exploit. The remaining substantive directions are B>=3, constant rank output, and/or literal-axis preservation; do not keep the unrestricted bounded-B=2 linear cardinality decision open merely because those different problems remain.

Dependencies, pinned review material: A4 [orientation-free defects](orientation-free-defects-agent4.md) blob 82e35ef20cd0bf2589b58e0315dad8265a5181e8; A59 [phase pressure](first-deficit-phase-pressure-agent59.md) blob d6f1a494bae133ceab8eb92e85a9a4694e23385a and [defect norm](defect-norm-repair-agent59.md) blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a; A76 [relative forest](relative-forest-agent76.md) blob 51cc16263c8609278b8168b90d1089dc9a41f961; Critic [deficit reserve](deficit-reservoir-critic.md) blob f8db7cc4b9e7c1db685d6b76ad857476dc4995d5. A43 supplies head amortization, A16 supplies ordinary dyadic greedy, and the Critic supplies actual fixed-depth reserve and logarithmic tilted-binomial cutoff. Distinct proof method here: minimal low-mass exact payment, clipped reference and rank-three birth estimate, giving independent linear and pure-a coverage of the literal rank-two subclass.

Evidence: [exact integer diagnostic](../sims/linear_rank2_18.py), blob 1870daec770b8439c38e065b290052de590f7f82, checks 7,012 fixed-stock payments against independent exact subset-sum DP; 2,098 incomplete literal UD codes (604 nonprefix, 312 R>0, max R=21, 309 reserves), 3 complete codes, 574 pure-a cases across these, and 1,477 synthetic feasible numeric profiles (not asserted UD; 77 reserves, max R=74). Checks exact signed clipping, discount envelope, high stock, birth count, parity, exact payments, pressure/norm/capacity constants, and marker schedules. All PASS locally. [Lean](../sims/LinearRankTwo18.lean) blob 553bbd861071326bb1c7ec576fba9879afd49a77: 11 theorems (divisor chain exact prefix, minimal feasible low spend, pure-first selection and axis invariant, reference clipping, low/high stock bound, discounted geometric identity and rational constants), strict no-sorry/warnings-as-errors plus leanchecker PASS, standard axioms only. This is supporting formal arithmetic, not an end-to-end formalization of the probability or binary-tree theorem. CI is triggered by the reusable agent branch, not a workflow dispatch. Independent review of the new theorem and external priority remain open.
