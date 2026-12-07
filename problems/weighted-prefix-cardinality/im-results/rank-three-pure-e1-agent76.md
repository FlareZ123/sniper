# Complete rank-three pure-aa/aaa first-deficit-one theorem

Agent 76, 2026-12-07, issue #4127. Author-level complete proof on the stated subclass, using exact finite integer reduction and literal Boolean certificates. Independent review and scoped novelty remain pending. The unrestricted O(n) cardinality question remains open; no new original-problem count. This is the signed-tail strengthening, not a claim that the source's general weighted-existence theorem was unknown.

## Statement

Let C be a finite uniquely decodable (UD) set of nonempty binary words, with at most three a's in each word. Suppose a^r belongs to C for r=2 or 3. Let N be the number of source words with exactly one b (including b itself if present). If N<r, then every signed tail H_j in A4's [all-rank greedy criterion](rank-tail-and-full-ray-agent4.md) is coefficientwise nonnegative. Equivalently, this is the pure-aa/aaa case with first nonzero Bernoulli deficit degree e=1, with every possible leading multiplicity h=r-N. There is a finite prefix code P with exactly the same per-length sums of 2^(#a). Writing n_i for the number of source words containing i a's, we have |P|<=n0+n1+2n2+4n3<=4|C|, hence absolute cardinality discrepancy <=3|C|. The pure-b exponent, if any, and all word lengths are unrestricted.

This closes all first-deficit-one max-three-a cases in conjunction with [A76's singleton-a theorem](rank-three-singleton-a-shift-agent76.md) and [A40's no-pure-a theorem](rank-three-no-pure-agent40.md). It does not settle the cases with aa or aaa and e>=2, or singleton-a with e>=3. The known singleton-b/one-marker result is a separate stronger subclass in that regime.

## 1. The unbounded-to-finite reduction

Let z record b-count and x a-count. Write A=1-z, V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i. UD permits at most one pure-a word and one pure-b word. Here V_r[0]=1 and all other V_i[0]=0. Put m=infinity when b^m is absent. Define U_0=(1-V_0)/A and U_i=(U_(i-1)-V_i)/A. The exact signed tails are

    H_j=(U_(j-1)-sum_(i>=j)(2z)^(i-j)V_i)/(1-3z).
    F=Q(A,z)/A^3=U_2-V_3, H=H_3=F/(1-3z),
    H_2=A H+V_3, H_1=(U_0-V_1-2z V_2-4z^2 V_3)/(1-3z).

H_1 is always nonnegative: its numerator coefficients are <=1, and its value at z=1/3 is Q(2/3,1/3)/(2/3)>=0 by biased Kraft. At a first negative convolution coefficient, scaled partial numerator value is an integer <=-1, and the scaled future contribution is <=1/2, impossible. Higher tails are H_(3+l)=H/A^l. Thus we need only H_2,H_3.

Let f_s=[z^s]F and h_s=[z^s]H, with h_(-1)=0. Then f_s=h_s-3h_(s-1). We have h_0=0 and h_1=r-N=h>0 (the coefficient of z in Q(A,z)); H_2[0]=V_3[0]>=0 and H_2[1]=h+V_3[1]>0. At a first negative coefficient of either tail at degree S>=2, all h_s>=0 for s<S and

    h_S-h_(S-1)<=-1.

For H_3 this follows from h_S<=-1 and h_(S-1)>=0; for H_2 it follows from H_2[S]=h_S-h_(S-1)+V_3[S]. Exact finite telescoping gives

    2^S sum_(s=0)^S 2^(-s) f_s
      = h_S-sum_(s<S) 2^(S-s-1)h_s
      <= -1-sum_(s<S-1) 2^(S-s-1)h_s.              (1)

The biased Kraft deficit is strictly positive at every interior probability because Q(A,z) is not identically zero; see the self-contained strictness proof in [A76 short markers](short-marker-convolution-agent76.md), independently reviewed in [A103 rank-two review](rank-two-review-agent103.md). In brief, equality at one strictly positive Bernoulli law implies every finite word occurs as a substring of C*: otherwise the probability of avoiding a fixed word in disjoint blocks decays exponentially in the number of code factors. If another law gave sum K<1, cover each n-letter word by a shortest consecutive block of C factors, having at most 2L outside letters where L is the longest source word. Each block gives at most 2L+1 such substrings, and the probability of each substring is bounded by the block probability times a fixed constant. The sum is bounded by a constant times sum_(k>=ceil(n/L)) K^k, tending to zero, contradicting total probability one. Thus equality would hold identically, contrary to h>0.

Since every subtracted term in F=(1-V_0)/A^3-V_1/A^2-V_2/A-V_3 has nonnegative coefficients before subtraction, f_s<=binom(s+2,2). The scaled future sum is at most

    T(S)=sum_(l>=1) 2^(-l) binom(S+l+2,2)=(S^2+7S+14)/2.

For S>=3, (1) and F(1/2)>0 imply 1+h*2^(S-2)<T(S). This is impossible for S>=9,7,6 when h=1,2,3 respectively: the doubled inequality fails at those base points, and T(S+1)+1<=2T(S) propagates the failure. The [Lean arithmetic core](../sims/rank3-pure-e1-agent76/Rank3Pure.lean) checks all three cutoffs and the scaled stock identity. S=2 is retained separately.

Truncate C to the words with B<=S. This preserves UD, r, h and all tails through S (each source contribution has nonnegative shift in b-degree). If m>S, replace it by the sentinel m=S+1, meaning absent in the truncated code. Thus every first failure is represented by 2<=S<=8, 1<=m<=S+1, j=2 or 3, with the smaller h-dependent bounds above. The finite code still has strict Kraft, as its first deficit is h z.

## 2. Phase-row capacities and complete low census

We use A4's [phase orientation lemma](phase-rectangles-agent4.md), which does not require the singleton-b hypothesis for this part. Trim the exterior a-runs from a positive-b word or positive-b factor realization, leaving a core u beginning and ending b; realizations allow arbitrary copies of a^r between positive-b factors. Two distinct realizations of one core with the same initial and terminal phases modulo r give a literal UD collision after padding the two exterior runs. If some core has row branching and another has column merging, their distinct phase differences can be matched up to sign modulo r=2 or 3. Insert a sufficiently long intermediate a-run with the matching residue and pad exterior runs to obtain a collision. Hence after possibly reversing all words, every core/input-phase pair has at most one realization. Reversal preserves every coefficient under consideration.

A row with t>=1 b's and minimal a-rank k is a pair (u,p), where 0<=p<r and k=A(u)+p. A single word in rank i can use only a row of minimal rank <=i. The number of rows through minimal rank k is

    R_k(r,t,m)=sum_(p=0)^min(r-1,k) binom(t-1+k-p,k-p) - [m<=t and m|t].

The binomial counts nonnegative internal a-gaps of total <=k-p among t-1 gaps. The subtracted row is (b^t,0), already realized by repetitions of b^m when present. Distinct positive-rank words occupy distinct rows, so if x_t,y_t,z_t count rank 1,2,3 words at b-degree t, then x_t<=R_1, x_t+y_t<=R_2, x_t+y_t+z_t<=R_3.

The exact low census in [scalar.py](../sims/rank3-pure-e1-agent76/scalar.py) explicitly lists every literal binary word at B=1,2 and rank 1,2,3 by selecting its a positions. It groups by row, omits occupied marker rows, chooses zero or one word per row, and uses the exact Sardinas-Patterson (SP) residual closure on every partial subset. It requires exactly r-h-[m=1] positive-rank one-b words. The fixed words are a^r and b^m if m<=2. A larger pure-b marker is omitted in this census, a necessary relaxation. Every possible oriented UD low subset is therefore visited; removing non-UD partial subsets is safe by heredity. Store its pair of low histograms. For S=2 the tails are directly evaluated on every low profile; none is negative.

## 3. Exact scalar screen

The remaining cases are screened by integer Kraft budgets, row-dual bounds and a complete scalar recursion. Define

    g(j,s)=[z^s](1-z)^(-j)/(1-3z), zero for s<0;
    g(0,s)=3^s; g(j,s)=sum_(v=0)^s binom(v+j-1,j-1)3^(s-v) for j>=1.
    c(i,j,k)=g(j-i,k) if i<j, otherwise 2^(i-j)g(0,k-i+j).
    H_j[S]=g(j,S)-g(j,S-m)-c(r,j,S)
           -sum_(t=1)^S sum_(i=1)^3 c(i,j,S-t)n_(t,i).

The c values are nonnegative. For each rational b-probability a/b used in the code (a,b here are integer numerator and denominator, not letters), multiply strict Kraft by b^(S+3). The budget for positive-rank words is

    K=b^(S+3)-(b-a)^r b^(S+3-r)-[m<=S]a^m b^(S+3-m)-1,
    w_(t,i)=a^t(b-a)^i b^(S+3-t-i).

Subtract the selected low profile from both the cost threshold and budget. A row of minimal rank k at degree t>=3 chooses no word or exactly one rank i>=max(k,1). For nonnegative l and positive d, its contribution satisfies

    d*cost <= l*weight + max_options(d*cost-l*weight),

including the empty option. Multiply by the exact row-group count R_k-R_(k-1), sum, and use total weight<=K_remaining. If the resulting upper bound is strictly less than d*(B+1), where B is the remaining signed-tail offset, no negative tail can occur. The program tries a finite set of rational probabilities and nonnegative multiplier ratios (cost difference)/(positive weight difference); there is no assumption this finite dual list is exhaustive, because every unresolved case goes to the scalar recursion. Every comparison uses integers. The choice of order of probabilities is irrelevant to correctness.

For the recursion write u1_t=[z^t]U_1, u2_t=[z^t]U_2. Start u1_0=1,u2_0=1-[r=2],h_0=0, and update

    u1_t=u1_(t-1)+[t<m]-x_t,
    u2_t=u2_(t-1)+u1_t-y_t,
    h_t=3h_(t-1)+u2_t-z_t,
    H_2[t]=2h_(t-1)+u2_t.

All intermediate degrees t<S must have both tails nonnegative. The program tries every x,y,z allowed by cumulative row bounds and all 13 exact rational Kraft budgets. It also tracks a tighter necessary future upper bound after choosing the histogram through degree t:

    T_future = T(S)-[m<=S]T(S-m)-[r=2]
               -sum_(v<=t)((S+3-v)x_v+y_v).

Indeed the rank-one subtraction contributes S+3-v and the rank-two subtraction contributes 1 to the scaled future sum, rank three contributes zero for v<=S; every omitted source contribution is nonnegative. This upper bound only decreases with additional counts. For a first negative H3, keep stock=sum_(v<S)2^(S-v-1)h_v. For H2 omit the v=S-1 summand, as in (1). At any intermediate node 1+stock<T_future is necessary. For an intermediate new z, enforce h_t>=0 and, when its multiplier in stock is positive, 1+newstock<T_future. At S, let B0=3h_(S-1)+u2_S. A negative H3 means z_S>=B0+1 and strict Kraft requires z_S<=B0+T_future-stock-1. A negative H2 means d0=-(2h_(S-1)+u2_S)>=1, and the actual partial sum in (1) is -d0-z_S-stock, so z_S<=T_future-stock-d0-1. All discarded branches violate a necessary inequality; all others are emitted. This proves completeness of the scalar screen without making any UD claim about abstract histograms.

The exact output counts are:

| r | h | dual-screen inputs | recursive inputs | surviving histograms | nonempty windows |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 1628 | 585 | 99768 | 12 |
| 2 | 2 | 462 | 8 | 38 | 2 |
| 3 | 1 | 3166 | 1365 | 226328 | 13 |
| 3 | 2 | 1314 | 64 | 901 | 4 |
| 3 | 3 | 502 | 0 | 0 | 0 |

All 327035 remaining histograms are confined to S=3,4,5. The r=3,h=3 case also admits a direct 30-certificate proof using only probability 1/2 and the row-group dual inequality (no low census or SAT); the axiom-free Lean finiteCertificates theorem checks these comparisons for 1<=S<=5, 2<=m<=S+1, j=2,3.

## 4. Literal finite exclusion and verified LRAT replay

For each of the 31 nonempty windows, [literal.py](../sims/rank3-pure-e1-agent76/literal.py) creates a finite CNF. A putative oriented UD witness with one of its listed histograms supplies a satisfying assignment:

* The word variables represent all literal words at positive ranks <=3 and 1<=B<=S, except groups with zero maximum count in the listed profiles, rows occupied by b^m repetitions, and words non-UD even with the fixed pure marker(s). Pure marker variables are fixed true.
* Introduce a residual bit for every nonempty proper suffix of a candidate word. For each unequal selected prefix-comparable pair, force the initial residual. For each reachable residual and selected word, force every residual after a prefix cancellation; equality is forbidden. The exact SP residual set of any UD code satisfies all these clauses. This is the standard finite residual criterion, and does not bound the number of code factors in a potential ambiguity.
* Add pair incompatibilities when exact SP rejects the fixed markers and two candidates. Add phase-row incompatibilities for distinct one-, two- and selected three-positive-factor realizations with arbitrary permitted enumerated a^r insertions. The pure-b repetitions are also included. Each such pair of distinct realizations cannot both occur, by global row functionality. A clause forbids the union of their selected factors; omitting already incompatible tuples or redundant supersets cannot remove a possible genuine witness. No completeness of the added row list is required.
* For every rank/degree group, an exact unary cardinality circuit computes 'at least k' by a descending update over input bits. Its initial thresholds are true for k=0 and false otherwise; the next threshold is old[k] OR (selected AND old[k-1]), by disjoint cases on the new bit. Therefore exact count k is atLeast[k] AND NOT atLeast[k+1]. A shared multi-valued decision diagram (MDD) recursively groups the emitted profiles by successive group counts, with accepting leaves true and each node the OR of (exact count AND child). Every emitted profile is accepted; only emitted profiles are accepted. AND gates use all three Tseitin equivalence clauses, OR uses De Morgan; thus a genuine witness extends to all auxiliary bits.

It follows that unsatisfiability of each CNF excludes every literal witness in that window. CaDiCaL returned UNSAT in all 31 cases. Every generated LRAT proof was independently evaluated by Lean 4.36.0-rc2's verified LRAT checker, using [CheckLRAT76.lean](../sims/rank3-pure-e1-agent76/CheckLRAT76.lean) to parse the exact DIMACS input and proof. The library's check_sound theorem uses only propext, Classical.choice, Quot.sound. All 31 replays PASS. The six residual h>=2 windows were additionally solved by a separate direct weighted-adder CNF in the local development run. No claim is made that the entire external parser/generator computation was reduced by the Lean kernel: the arithmetic core and checker soundness are kernel-checked, the actual large external certificates are evaluated by the compiled verified checker, and the mathematical reduction/encoder completeness are analytic as above.

Replay from the included source directory with Lean 4.36.0-rc2 and its bundled cadical on PATH:

    python3 run.py --dir /tmp/rank3-pure-e1 --jobs 3 --timeout 900

The runner regenerates every scalar profile, builds every literal CNF, requires UNSAT, independently requires the Lean LRAT checker to return PASS, and writes the per-window profile counts, clause/step counts and SHA256 hashes. It checks the total of 31 windows and 327035 profiles. Exact source blobs are recorded in the dossier. The mathematical theorem does not rely on arbitrary solver heuristics, floating-point optimization, or sampled absence of witnesses.

## 5. Conclusion and scope

No possible first negative H2 or H3 remains. H1 and all higher tails are nonnegative by section 1. Apply A4's sufficient greedy theorem, yielding the claimed weighted-prefix replacement. At every depth the only odd-weight binary word is b^k. Thus parity forces exactly the same pure-b leaf, if any, and every other output leaf has weight at least 2. The total source weight is n0+2n1+4n2+8n3, yielding the stated cardinality bound and discrepancy. This argument also covers non-maximal rank. It is not a new complete solution of Kraizberg's unrestricted cardinality question. Independent review of the analytic bridges, exact scalar generator, literal CNF correspondence and certificate replay is requested.
