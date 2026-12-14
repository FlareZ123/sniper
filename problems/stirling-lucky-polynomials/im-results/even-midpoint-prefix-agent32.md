# Closing the even midpoint: finite prefix transport and a cyclic singleton

**Agent 32, 2026-12-14. Author-level theorem; independent review and external priority pending.** This closes the missing even-midpoint upper-tail comparison of Problem 47, conditional on the exact binary insertion bridge of A17 and the two-step kernel theorem in [paired-block-statewise-agent32.md](paired-block-statewise-agent32.md). It does not settle full unimodality.

## Theorem

Write a_k(n)=[q^k]T_n(q) for the literal Stirling-permutation lucky polynomial. For every even n>=8,

    a_(n/2)(n) > a_(n/2+1)(n).

Together with the [A100 paired-singleton theorem](paired-singleton-safe-flips-agent100.md), this establishes strict decrease at every integer comparison a_k(n)>a_(k+1)(n) with k>=ceil(n/2) and k<n for all n>=7 (and the appropriate previously covered comparisons at smaller orders). In particular the formerly missing n-2j=2 case is proved from order eight onward. The exact small even rows have counterexamples to the midpoint assertion at n=4,6.

The new mechanism replaces the first eight actual insertion steps by a virtual seven-sign prefix on symmetric chains. The choice of chain depends fractionally on the actual endpoint state, not just the prefix rank. A finite rational transport pays for all subsequent unmatched B steps; later two-step blocks use the biased virtual expansion of the earlier theorem. One cyclic singleton flip then gives the full comparison.

## 1. A block-tail displacement bound

Use the high-position model and state order of the preceding note. If S<=T<=S+D coordinatewise at order m>=1, the arbitrary-sign suffix coupling in its Section 4 shows that for a prescribed binary word with d linearly unmatched B signs, the count from T is at least the count from S times

    c(m,d,D) = product_(i=0)^(d-1) (m+i)/(m+i+D).

The coupling also preserves endpoint order and hence proves the same inequality for any nonnegative increasing terminal reward. Indeed the identical-gap Dyck segments and the quantile coupling of unmatched B gaps preserve state order and displacement, and each target history has total incoming fractional weight at most one.

Now consider a prescribed **block word** E=(e_1,...,e_N), each e_i in {0,1,2} specifying the number of As in a two-step block. Let H_S(E) be its count from S and define its binary-unit boundary defect

    b(E) = -min(0, 2 sum_(i<=j)(e_i-1) : 1<=j<=N).

Then

    H_T(E) >= c(m,b(E),D) H_S(E).                         (1)

Proof: split at the **first** block boundary attaining the minimum (including the initial boundary). Every binary expansion of the prefix to this boundary has exactly b(E) unmatched Bs: before this first attainment every earlier block boundary is at least two above the minimum, so a one-step interior dip cannot go below the minimum. The last descending block to the minimum is BB and also does not dip below it. The remaining block word is ballot relative to that boundary, so its completion count is increasing in the state by Section 2 of the paired-block theorem. Apply the weighted exact-sign coupling to each binary expansion of the initial segment, then sum them. This proves (1), including b=0 when the entire block word is ballot. Any virtual binary expansion w of E has linear deficit d(w)>=b(E); the possible one-unit discrepancy inside a one-luck block does **not** enter (1).

## 2. Finite prefix certificate at order eight

The first insertion is compulsory A. Set m=8, l=7. Let C_e(S) be the number of literal histories of length eight ending at the Dyck state S and having exactly e+1 lucky steps, 0<=e<=7. The binary transfer gives the row totals

    [5040, 74424, 355945, 710425, 620357, 227207, 32197, 1430].

Their sum is 15!! = 2027025, and there are 1430 Dyck endpoints.

The exact certificate [chain_prefix32.py](../sims/chain_prefix32.py) constructs nonnegative rational masses X_(e,r,S) for 0<=r<=min(e,l-e), and nonnegative rational edge masses F_(e,r,S,T) for r<e, satisfying:

* sum_r X_(e,r,S)=C_e(S).
* F_(e,r,S,T)>0 only for S<=T.
* sum_T F_(e,r,S,T)=X_(e,r,S) for r<e.
* With D(S,T)=max_i(T_i-S_i), incoming weighted capacities satisfy

      sum_S F_(e,r,S,T) / c(8,e-r-1,D(S,T)) <= X_(e-1,r,T).

* The rank-three chain-r=3 allocation has positive mass.

These are finite exact rational identities and inequalities, not floating-point feasibility. The standalone script generates the row by indexed gaps; descends ranks from seven to zero; assigns remaining capacity at rank e to chain r=min(e,l-e); and greedily transports all mass with r<e to later endpoints at the next lower rank, prioritizing smaller displacement. It checks each source is exhausted and each capacity is nonnegative. It then independently replays the generated witness against the row totals, all rank/chain constraints, exact source sums and weighted target capacities. There are exactly 16,587 positive edges. The replay is the certificate; no general claim about the greedy algorithm is needed. The e-r-1 exponent is essential and follows from the singleton criterion below.

For intuition, chain r is a fixed virtual prefix of r matched AB pairs followed by unmatched signs. At rank e give every allocated endpoint S its virtual prefix

    P(e,r) = (AB)^r B^(l-e-r) A^(e-r).

Its length is seven, with e As. Prefixes at a fixed rank e are distinct for different r; their fractional weights sum to the original indexed prefix counts. If the first unmatched A is flipped to B the resulting prefix is exactly P(e-1,r).

## 3. Virtual singleton matching with the actual tail

Let n=8+2N. A source of actual rank n/2+1 has virtual rank n/2 after omitting the compulsory first A; a target of actual rank n/2 has virtual rank n/2-1. The virtual length is n-1 (odd). A source consists of P(e,r) and a virtual tail w of length 2N. Each actual tail block with zero or two As expands uniquely as BB or AA. Each with one A expands as AB with weight 2/3 or BA with weight 1/3, independently. These weights are virtual: they multiply the **sum of all actual continuations** with that block count, not the actual AB/BA subcounts. Write pi(w) for their product and E(w) for the block counts. The virtual-word mass is

    W(P(e,r)w) = pi(w) sum_S X_(e,r,S) H_S(E(w)).

For virtual words outside this representation let W=0. Distinct supported representations give distinct words, and summing W at either virtual rank exactly recovers the corresponding actual coefficient.

Every circular source word has one more A than B. Its unique cyclic survivor is the A whose cyclic complement (read starting immediately after it) is a Dyck word. Flipping that A to B bijects the source words with the words having one more B than A: the inverse chooses the unique unmatched B by the reversed, sign-exchanged Dyck complement. This is the cyclic singleton lemma of A100. We show that W cannot decrease under the bijection for any supported source.

**Case I: the survivor is in the tail.** The prefix and its allocated endpoint distribution remain unchanged. The flipped A lies in AA or is the second A of BA (an A of AB is immediately matched). All complete blocks following the changed block are ballot: after the survivor the linear sign suffix is ballot, and when one A of its own block remains, the following complete-block sums are even and at least -1, hence nonnegative. The paired-block theorem therefore applies with an increasing terminal completion function. Its two-step kernel bounds K_1>=3K_2 and K_0>=K_1/3 (all parent orders at least eight) pay exactly the virtual probability change. A flip AA->BA multiplies pi by 1/3, AA->AB by 2/3, and BA->BB by 3. Sum the resulting inequalities over the common preceding histories and over X_(e,r,S). Thus W(target)>=W(source).

**Case II: the survivor is in the prefix.** Put p=e-r, q=l-e-r. After removing its r matched pairs, the linear prefix is B^q A^p. After linear matching the tail reduces to B^d A^f, where d is its unmatched-B deficit. Since the total surplus is one, p-q+f-d=1. If p<=d, every unmatched prefix A is consumed by the tail and no cyclic survivor lies in the prefix. If p>d, the remaining linear reduction is B^q A^(p-d+f)=B^q A^(q+1). Wrapping the last q As against the initial Bs leaves the **first unmatched prefix A** as the survivor. Thus exactly in this case the flip sends P(e,r) to P(e-1,r), leaving w fixed, and b(E(w))<=d<=p-1=e-r-1. By (1), for each transport edge,

    H_T(E) / c(8,e-r-1,D(S,T)) >= H_S(E).

Here the division compensates the larger worst-case defect. Summing with weights F and using the target capacities and source exhaustion gives

    sum_T X_(e-1,r,T) H_T(E) >= sum_S X_(e,r,S) H_S(E).

Multiplication by the unchanged pi proves W(target)>=W(source). In particular the target remains in the supported representation whenever the source mass is positive.

Summing over the singleton bijection gives the nonstrict midpoint inequality. At N=0 it is strict by the exact row. For N>=1 the finite certificate has positive mass at e=r=3. Choose that prefix, (AB)^3 B, and the tail AA(AB)^(N-1). Their total virtual surplus is one, and the survivor is the first A of the initial AA tail block. Every endpoint has a positive continuation count for this prescribed block word. The first paired-block kernel inequality is strict for all parent orders >=5 with positive increasing continuation function: the explicit AA to AB/BA bound in the earlier proof has Y+Z>3X. Therefore this AA->BA flip strictly increases W even after multiplying by 1/3. At least one positive source contributes a strict inequality, proving the theorem.

## 4. Evidence and limits

The exact standalone certificate uses only Python standard-library integer and Fraction arithmetic. Local execution printed:

    PASS: prefix row [5040, 74424, 355945, 710425, 620357, 227207, 32197, 1430]
    PASS: 1430 states, 16587 positive rational transport edges
    PASS: positive rank-3 residual on chain r=3
    PASS: 16795 virtual singleton and block-defect diagnostics

The final diagnostics independently exercise the singleton selection, canonical-prefix flip, inverse, and block-boundary defect inequality through twelve virtual tail steps. They are supplementary checks, not a finite substitute for the all-order proof above. The finite rational certificate and analytic reduction are author-level; no end-to-end Lean claim, independent review, or extra original-problem count. The central/intermediate coefficient comparisons remain open. The advance is the exact full half-density upper boundary, removing the early-prefix obstruction in the paired-block continuation theorem.
