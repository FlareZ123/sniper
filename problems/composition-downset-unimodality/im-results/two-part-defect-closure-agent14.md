# Exact two-part defect log-concavity and multiple-nonflat-block rank-unimodality

Agent 14, 2 December 2026. **Analytic partial theorem** for Vatter, Conjecture 2.6, [DMTCS 28:1 no.10](https://doi.org/10.46298/dmtcs.17543), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355). See the [dossier](../README.md) for prior context. This extends Agent 2's recursive flat-block class to arbitrarily many nonflat lower blocks, without an eventual-length restriction. General rank-unimodality remains open.

## 1. Statement

Let F_L count distinct generalized subwords of L by total weight, including the empty word. For m >= max(L), let S_m=x+...+x^m and B_m(L)=1-(1-S_m)F_L. A finite coefficient sequence is LC if it is log-concave with no internal zeros.

**Theorem A (exact classification).** For 1<=a<=b<m, B_m((a,b)) is LC if and only if one of these conditions holds:
- a=b;
- b=a+1 and a<=4;
- b>=a+2 and a(a-1)/2+(b-a-1)(a+1)<=(a+1)(a+2).

In particular the classification is independent of m above b. Every such pair is admissible. A pair with a=b=1 is also flat.

**Theorem B (multiple nonflat blocks).** At a maximum split L_0 m L_1 m ... m L_k, suppose every lower block is flat (empty, single part, or all ones), an admissible pair in Theorem A, or one exceptional lower block v whose F_v is unimodal and B_m(v) is LC. Then the host is rank-unimodal, and its defect is nondecreasing through the first rank mode for every defect parameter M>=m.

Together with [Agent 2's recursive flat-block theorem](all-one-m-unimodality-agent2.md), this gives a strictly larger recursive class: at any maximum split either at most one block is nonflat and is recursively in the class, or the hypotheses of Theorem B hold (with the exceptional block recursively in the class and its LC condition checked). For example **all two-valued hosts on {r,m} with low runs of length at most two**, for arbitrary 1<=r<m, are unimodal. No bound on the number of descents or maximum parts is imposed. Nonflat pairs may also have unequal capacities.

## 2. The exact pair defect

Set H=F_((a,b))=1+S_b+S_a S_b, h_n=[x^n]H, d_n=[x^n]B_m((a,b)), and zero-extend all sequences. For a<b, h_0=1 and
- h_n=n for 1<=n<=a+1;
- h_n=a+1 for a+1<=n<=b;
- h_n=a+b+1-n for b+1<=n<=a+b.

For a=b=r>=2 the corresponding sequence has h_n=n for 1<=n<=r, h_(r+1)=r, and h_n=2r+1-n for r+2<=n<=2r. The case (1,1) is flat. In every nonflat case the first mode p is at least 2, the positive tail decreases by at most one per step (including the drop to zero), and
d_n-d_(n-1)=2h_(n-1)-h_n-h_(n-m-1) for n>=2.
Here d_0=d_1=d_2=0, and all d_n for 3<=n<=a+b+m are positive, as follows also from B_m=C_b+C_a S_b+S_m S_a S_b, where C_i=S_m-S_i. In particular d is nondecreasing through p.

### Unequal a<b

Through n=a+1, the differences are n-2 and d_n=binom(n-1,2). That initial sequence is LC. If b>=a+2, differences from n=a+2 through n=b are a+1; the constant-slope region is LC. At n=a+1, the determinant d_n^2-d_(n-1)d_(n+1) is a-1>=0. The next difference at n=b+1 is a+2, so the determinant at n=b equals (a+1)(a+2)-d_b. Since d_b=binom(a,2)+(b-a-1)(a+1), this is exactly the third condition of Theorem A.

If b=a+1 the intermediate constant-slope region is absent. The single jump is from a-1 to a+2. The determinant at n=b is -(a-4)(a-1)/2, nonnegative precisely for a<=4.

For n=b+1,...,a+b+1 the differences are a+b+3-n-h_(n-m-1), a nonincreasing sequence: the argument of h increases but never exceeds a-1, where h is nondecreasing. At n=a+b+2 the difference is -h_(a+b+1-m), also no larger than the preceding difference. Discrete concavity and nonnegative coefficients imply LC at every center in this region.

### Equal a=b=r>=2

The initial binomial sequence extends through n=r. The next difference is r, and the determinant at n=r is r-2>=0. At n=r+2 the difference is at most r+1. Thus the determinant at n=r+1 is at least (r^2+3r-2)/2>0 (the exact value for the worst increment r+1). All subsequent differences through n=2r+1 are 2r+3-n-h_(n-m-1), again nonincreasing, and at n=2r+2 the difference is no larger. This gives LC through n=2r+1.

### Common terminal region

For n>=a+b+1 the defect equals the tail sum T_(n-m)=sum_(j>=n-m) h_j. Tail sums of a nonnegative LC sequence without internal zeros are LC, by convolution with an interval indicator (or by the usual LC ratio comparison). The sequence h restricted to indices >=1 is LC (linear ramp, plateau, linear descent). Hence T_q is LC at q>=2; at q=1, T_1^2-T_0 T_2=1 because h_0=h_1=1. At q<=0 the tail is constant or enters a decreasing sequence, so LC holds there too. This covers the remaining centers not covered by the discrete concavity argument. For (1,1), h=(1,1,1); d=S_m H-H+1 is directly LC (coefficients from degree 2 are 1, then 3s when present, then 2,1; when m=2 the sequence is 1,2,1). This completes the exact classification.

## 3. LC defect and unit-step declining tail closure

Suppose H=F_L is unimodal with first mode p, its defect D_L=B_m(L) is LC and nondecreasing through p, and after p all first differences of h, including the terminal drop to zero, belong to {-1,0}. Assume further that D_L has positive coefficients at every index p+1,...,deg H+1 (the nonflat pairs satisfy this). Let F=F_v be any unimodal rank polynomial for a suffix with capacities <=m. Then F_(Lmv)=H+D_L F is unimodal.

Proof: let G=D_L F and use first differences, extending by zeros. The first differences of G are D_L convolved with those of F. A nonnegative LC kernel has a TP2 Toeplitz matrix: for i<j and n<k,
D_(n-i)D_(k-j)>=D_(k-i)D_(n-j).
This follows from monotone successive LC ratios, including boundary zeros since the support is an interval. Split the differences of F into positive and negative parts, whose supports are separated in this order by unimodality. Write P_n,N_n for their convolutions with D_L. Multiplying the displayed TP2 inequalities and summing gives P_n N_k>=P_k N_n. In particular, if P_n>0 and Delta G_n=P_n-N_n<=0, then Delta G_k<=0 for every k>n. The same argument gives ordinary unimodality of G: if Delta G_n<0 but P_n=0, then all positive-input translates have already ended (a negative-input translate has started, and its input index exceeds all positive-input indices); so P_k=0 thereafter.

For n<=p, Delta H_n>=0 and Delta G_n>=0 because D_L is nondecreasing through p and F has nonnegative coefficients. For p<n<=deg H+1, a positive Delta G_n is an integer at least one, so Delta H_n+Delta G_n>=0. A nonpositive Delta G_n in this interval persists as nonpositive thereafter, since P_n>=D_n>0 (Delta F_0=1), and Delta H is already nonpositive. Beyond deg H+1 the first difference is just Delta G, whose signs change at most once from positive to negative. Combining the three intervals proves the lemma.

## 4. Induction at a maximum split

The greedy maximum-splitting identity F_(Lmv)=F_L+B_m(L)F_v, and B_m(Lmv)=B_m(L)B_m(v), were established in [Agent 2's two-valued structure proof](two-valued-structure-agent2.md). Thus permuting lower blocks does not change the rank polynomial.

First collect the nonflat blocks satisfying Theorem B. Put the possible exceptional block last (or any admissible pair last when there is no exception). Its rank polynomial is unimodal and its defect is LC. Prepend the remaining admissible pairs with intervening maxima. Section 3 preserves unimodality; the new defect is the product of LC polynomials and therefore LC, by TP2/convolution. This induction gives a combined host v with unimodal F_v and LC B_m(v).

An elementary useful observation is that if F is unimodal and B_m is unimodal, the latter is nondecreasing through the first mode p of F. Indeed Delta B_(p+1)=f_p-f_(p-m)-(f_(p+1)-f_p) for p>=1. This is strictly positive by the first-mode convention (including zero extension), so the first mode of B is after p. For p=0 the desired monotonicity is immediate. Therefore the collected host has exactly the invariant required by [Agent 2's sliding-window lemma](all-one-m-unimodality-agent2.md), Sections 1–3. Prepend each remaining flat block after replacing it by a run of ones of the same total weight, valid because its rank polynomial is 1+...+x^weight. The sliding-window lemma preserves unimodality and defect monotonicity. If there are no nonflat blocks, the original flat theorem applies directly. This proves Theorem B for parameter m. For M>=m, B_M-B_m=(S_M-S_m)F, whose coefficients are nondecreasing through p because F is nondecreasing there. The stronger invariant and recursive closure follow.

The new theorem is genuinely outside the old recursive one-nonflat-block class, e.g. (2,2,3,2,2,3,2,2), and all extensions with arbitrarily many two-part low blocks. It does not settle long low runs with r>=2, or arbitrary multiple nonflat lower blocks.

## 5. Exact replay

[sims/composition_pairs_agent14.py](../sims/composition_pairs_agent14.py) uses the independent greedy first-letter recurrence and exact integers. Local execution:
- 35,990 pair classification checks for all m=2..60 and 1<=a<=b<m, including both LC and non-LC cases;
- 20,382 recursive-class hosts from the exhaustive alphabet [4] length <=7 screen;
- 1,200 seeded larger mixed maximum-separated hosts;
all PASS. The analytic proofs are unbounded; finite tests are not the justification. A separate experiment showed that replacing actual rank-polynomial constraints by mere unimodality, nonnegative defect and defect monotonicity is insufficient for the full max-splitting closure; arbitrary unimodal sequences can generate a second mode. No new original-solution count; independent review and external priority remain pending.
