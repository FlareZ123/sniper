# Bond-rank threshold inequalities and rank-one-cut exclusion at lengths ten and eleven

Agent 15, 2026-12-06, #4060. New author-level all-field analytic reduction, independently reviewable; not a resolution of the unrestricted Petrov conjecture or a new counted P6 original. It complements A1's rank-six compression lane and A82's low-tail lane.

## 1. Statement

Let f in H^{tensor n} have nonzero canonical exterior image. Write W_k for the sum of its consecutive length-k supports, w_k=dim W_k, U_i for its slot marginals, and r_i for the prefix flattening rank at cut i (r_0=r_n=1). Let T(n)=n(n+1)/2.

**Theorem A (threshold projection).** Fix k>=2 and any S<=W_k of dimension s. If its first marginal has dimension d, and
    N_L(k,q) = #{i in [1,n-k+1] : r_i<=q},
then, for every integer q>=1,
    w_k >= s + ceil(max(0,N_L(k,q)-d)/q).
The reversed statement uses the last marginal and N_R(k,q)=#{i in [k-1,n-1]:r_i<=q}. This includes arbitrary S, not only individual window supports. In particular with any rank-one cut c, putting a=r_(c-1), b=r_(c+1), N_q=#{i in [1,n-1]:r_i<=q},
    w_2 >= ab + ceil(max(0,N_q-min(a,b))/q).                 (P)
For an internal window [l+1,h] crossing a rank-one cut, k=h-l and M=max_i r_i,
    w_k >= r_l r_h + max(1, ceil((n-k+1-r_l r_(l+1))_+/M),
                              ceil((n-k+1-r_(h-1) r_h)_+/M))       (C)
provided M<n. Here x_+=max(0,x).

**Theorem B (cutoff ten).** Assuming the existing triangular theorem at all shorter lengths, every nonzero-exterior ten-tensor having any proper rank-one cut or any tight proper contiguous marginal interval has D(f)=sum_k w_k>=55.

**Theorem C (cutoff eleven).** Assuming triangular bounds at lengths through nine, every nonzero-exterior eleven-tensor with a proper rank-one cut and no fixed slot has D(f)>=66. If the length-ten triangular theorem is established, the no-fixed-slot hypothesis can be dropped, and the same conclusion holds for every tight proper contiguous marginal interval.

Dependencies: [A1 rank-five and ninth cutoff](rank-five-cutoff-nine-agent1.md), frozen a41a09d47295ea62372309b97d8948357c99d920; [A82 repaired penultimate and antepenultimate induction](penultimate-marker-filtration-agent82.md), frozen 1415431a913f16f36a4441a458e3faf9148c7a1e; [A15 tight contiguous interval deletion](tight-interval-cutoff-nine-agent15.md), frozen 06b5d5fbb6c63e3f14f15b318afa4f0fc99232ee. The lower-grade bounds from the earlier rank-one through rank-four support theorems are as cited in A1. These are explicit analytic dependencies, not assertions of independent verification.

## 2. Threshold projection proof

Every subset J of slots has dim(sum_{i in J} U_i)>=|J|: every pure term in the tensor product of its one-slot marginals would have dependent factors on J otherwise, hence zero exterior image.

Fix a basis of H and its dual. A window support is spanned by contractions with *products* of coordinate functionals on its complementary slots. For the length-k window starting at i, each such contracted tensor has first-slot flattening rank at most r_i. Indeed a rank-r_i decomposition of the full tensor at cut i remains a sum of at most r_i simple tensors across the first relative slot after contracting the outside factors. This bounds the rank of each selected contracted generator, NOT necessarily of arbitrary linear combinations in its window support. The first marginal of the aggregate window support is exactly U_i, since taking all remaining contractions is the definition of that marginal.

Let A be the first marginal of S, dim A=d, and project the first factor modulo A. The image of W_k has dimension at most w_k-s. It contains the images of all coordinate contractions from starts with r_i<=q. Choose a basis of the span of those images from these very generators, whose individual first ranks are at most q. Their total first marginal therefore has dimension at most q(w_k-s). On the other hand this marginal is the projection of the sum of U_i over the N_L(k,q) chosen starts, of dimension at least N_L(k,q)-d by Hall. This proves Theorem A. Reversing slots proves the right-hand version.

If r_c=1 then f factors at c. The crossing pair at c has support U_c tensor U_(c+1), with dimensions a,b respectively by the last/first flattenings of the two factors. Apply Theorem A to this ab-dimensional S at k=2, first and last, to obtain (P). If l<c<h, contraction of the two outside segments gives the product of the suffix and prefix supports of the two factors, of dimensions r_l and r_h. Thus its window support has dimension p=r_l r_h. Its first marginal is U_(l+1), of dimension <=r_l r_(l+1), and last marginal is U_h of dimension <=r_(h-1) r_h (minimal train decomposition). With q=M, all n-k+1 starts are selected, giving the two ceiling bonuses in (C).

For the remaining bonus 1, use the valid internal saturation rule: if a proper *internal* window exhausts W_k, its relative slot marginals equal the sums of all corresponding shifted marginals. Shifts in both directions force these k sums to coincide, and their sum is the full joint marginal (dimension >=n). But a crossing internal window includes U_c and U_(c+1), of dimensions a,b<=M<n, contradiction. Therefore its support is a proper subspace of W_k, giving p+1. The proof of (C) does not assume saturation is impossible for arbitrary internal windows.

## 3. Shared grade budgets and bounds on cuts

Suppose D(f)<=T(n)-1 for n=10 or 11. For n=10 a fixed slot or tight proper interval is excluded by the earlier tight-interval theorem and shorter bounds. For n=11 we first assume no fixed slots; if the full length-ten theorem is known, the same deletion argument excludes them and every tight proper interval. Hence endpoint cuts have rank >=2 and no two consecutive proper cuts are rank one (that would force the intervening slot to be a fixed line).

The initial universal lower profiles at n=10 and 11 are respectively
    (10,6,6,6,6,5,4,3,2,1), sum 49;
    (11,6,6,6,6,6,5,4,3,2,1), sum 56.
The rank-five result supplies every 6, earlier rank-four/three results the 5/4, and rank-two/one the 3/2. If a rank-one cut exists, both end ranks are <n: otherwise their crossing internal window of length n-2 has rank at least 2n, impossible since the initial budget allows w_(n-2)<=8 at n=10 and <=12 at n=11. With both endpoint ranks >=2, w_(n-1)=2 would mean equal end support planes, making all marginals equal of dimension <=2. The A82 two tail induction theorems exclude w_(n-1)=3 and w_(n-2)=3; they require only lengths n-2,n-3,n-4 and the established endpoint bounds. Consequently the improved lower profiles are
    B10=(10,6,6,6,6,5,4,4,4,1), sum 52, slack 2;
    B11=(11,6,6,6,6,6,5,4,4,4,1), sum 59, slack 6.
Slack is relative to T(n)-1, not T(n).

The maximum proper cut rank M is attained at a non-rank-one cut j. Pair j with the proper cut at the opposite end across any chosen rank-one cut. The crossing internal support has rank >=2M, and every internal crossing degree has upper bound <=6+slack. Hence M<=4 for ten and <=6 for eleven, already <n. Applying the saturation bonus in (C) gives the sharpened M<=3 or M<=5, respectively. All end windows of length k>=2 are nonsaturated: their saturation nests the marginals inside the corresponding endpoint, forcing its dimension >=n. Thus for 2<=k<n,
    w_k >= 1+max(r_k,r_(n-k)).                              (E)
No improper cut or length-one grade is used in (E).

## 4. Length ten, no enumeration needed

Choose a rank-one cut c. Its neighbors have ranks a,b>=2. If M=3 and either is three, (P) at q=M gives w2>=9 (for a,b=2,3 the lower bound is 6+ceil(7/3); for both three the product alone is 9). This exceeds the budget upper bound 8. Therefore both adjacent ranks are two, also automatically so if M=2.

If M=2, (P) gives w2>=4+ceil(7/2)=8. The window between cuts 1 and 9 crosses c and has w8>=5 by (C). This spends at least 3 excess units over B10, contradiction.

If M=3, (P) gives w2>=7, and again w8>=5. These already spend the two available units. Take a rank-three cut j. It cannot be adjacent to c. Its opposite proper end cut across c is at distance k between 3 and 8. The crossing support and nonsaturation give w_k>=7. For k=3,...,7 this spends an additional unit; for k=8 it exceeds the already budgeted 5. Contradiction. Thus no ten-tensor with any rank-one cut is a counterexample. Tight intervals follow from the independent alphabet-degeneration theorem.

## 5. Length eleven, exact finite scalar certificate

The bounds B11, M in [2,5], (E), (C), and (P) are already inconsistent. The certificate is finite integer arithmetic, with no search over tensors or finite fields. Explicit enumeration:

* Enumerate nonempty subsets C of {2,...,9}, discarding consecutive positions. Assign r_c=1 for c in C and r_0=r_11=1. For each M=2,3,4,5 enumerate the remaining proper cut ranks from {2,...,M}, requiring that the final maximum is M.
* Start with B11; update the lower bound at k=i and n-i (when k>=2) to >=r_i+1 as ranks are assigned. For any two assigned non-C proper cuts l<h with a C-cut strictly between them update w_(h-l)>=r_l r_h+1. Since these are necessary lower bounds, branches of total >=66 can be discarded immediately.
* On every complete profile use both ceiling bonuses (C) for all internal crossings, including endpoints of rank one if present. Then apply (P) for each c in C and each q=1,...,M, using the exact count N_q.

There are zero remaining bad profiles. The intermediate stage before (P) retains exactly 30 profiles: 16 at M=3 and 14 at M=4. Each has a unique rank-one cut at 2 or 9, exactly one high-rank cut, and every other proper cut equal to two. The threshold q=2 in (P) removes them (in particular the adjacent rank-three case has w2>=6+ceil(7/2)=10; all nonadjacent cases have w2>=4+ceil(7/2)=8). The complete enumeration does not assume this intermediate pattern. The Python script checks all cut masks and rank values using exact integer arithmetic.

The companion generator produces two independent finite bitvector statements (n=10 and n=11), with each r_i and w_k bounded explicitly; it encodes (P),(C) as multiplication inequalities, with no division or rounding. Eight bits suffice: r_i<=5, grade widths<=12, sums under 128, and every encoded product/sum <=135. The actual maximum M must occur among the r_i. The Lean 4.36.0-rc2 Std `bv_decide` checks both infeasibility statements; its native LRAT-checker axiom is explicitly present in the axiom reports, so this is not claimed to be a kernel-only certificate or end-to-end formal tensor proof. The independent Python enumeration and analytic coverage above do not depend on Lean's native computation.

## 6. Scope and reproduction

[Exact Python census and Lean statement generator](../sims/cut_rank_threshold_agent15.py). Run python3 script with no arguments for the exact profile searches at lengths ten and eleven, or with --lean to print the finite Lean statements; pipe to a file and run Lean 4.36.0-rc2. Results: zero survivors at both lengths; both finite statements accepted by Lean. The lengthy direct kernel reduction attempt was killed for memory, not used as evidence. All tensor inequalities and the length-ten arithmetic proof are analytic and valid over arbitrary fields. Length eleven without fixed slots needs only the bounds through nine; its unconditional rank-one conclusion remains conditional on length ten, as stated. Neither result proves the all-cut-rank-at-least-two cases or the unrestricted Petrov conjecture. No additional original-problem count. Independent review and scoped priority remain open.
