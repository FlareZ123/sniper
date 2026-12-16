# Rank three, singleton a, first deficit two with multiplicity at least two

Agent103, 2026-12-07, directed issue #4127 companion. **Complete author-level computational theorem on the stated subclass**, with a general finite reduction for the remaining multiplicity-one case. Independent mathematical review and external priority not adjudicated. This is not a new original count: the unrestricted O(n) alternative of Kraizberg arXiv:2603.27656 §3 remains open, and bounded-rank cardinality follows from the asserted source existence theorem. Our result independently proves exact matching and the stronger signed-tail statement.

## 1. Statement

Let C be a finite UD binary code of nonempty words, containing a, with max A(w)<=3, where A and B count a and b. Set V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i(z), A=1-z in power-series expressions. Suppose Q(1-z,z) has first nonzero coefficient at degree two, with coefficient h>=2. Then every signed capacity tail H_j is coefficientwise nonnegative (definition below). In particular there is a prefix code P with matching weight-2 sums at every length, and |P|<=n0+n1+2n2+4n3<=4|C|, so absolute discrepancy <=3|C|. Here n_i counts original rank-i words. No restriction on maximum length, pure-b exponent, or orientation of other words.

For **all** h>=1 under the same first-deficit-two and rank hypotheses, a negative tail must first occur at b-degree 4<=S<=7; for h>=2 only S<=6, for h>=3 only S<=5. The h=1 finite closure is not claimed in this checkpoint.

## 2. Literal core capacity

The only pure-a word is a; otherwise commuting pure-a words contradict UD. At most one pure-b word b^m occurs. A positive-b factor list is a realization if its first and last factors contain b, all factors belong to C; interior singleton-a factors may be inserted arbitrarily. Its core is its concatenation stripped of maximal initial and terminal a-runs. Distinct realizations have distinct cores: if the cores coincide, add singleton-a factors on each side so the exterior lengths agree; UD identifies the resulting factor lists, and deleting exterior singleton-a factors recovers the original lists. This includes injectivity for single positive-b words, and is literally formalized in DeficitTwo103.core_injective.

In particular at most one word has B=1. The degree-one deficit is 1 minus the number of such words. Hence exactly one marker M=a^L b a^R exists, L+R=c in {1,2,3}; c=0 gives the complete code {a,b} and zero deficit. Reversing all words if necessary permits 0<=L<=floor(c/2). The degree-two deficit is c-N2=h, where N2 counts all words with B=2 (including pure bb if present). Thus 1<=h<=c, N2=c-h.

For s>=1, the number of literal b-cores with s b's and at most r internal a's is binom(s-1+r,s-1): the s-1 internal gaps are nonnegative and their sum <=r. Write choose(k,t)=binom(k+t,k) for t>=0 and zero otherwise. Marker-only realizations occupy precisely the cores with every gap >=c; there are choose(s-1,r-c(s-1)) such cores. Let cap(c,s,r) be the difference.

New uniform convolution constraint: let n_{t,i} count non-marker positive-b source words with B=t>=2,A=i. Fix a word w in this count and k=s-t>=1 copies of M. Place w once in the ordered list of k+1 factors, then insert singleton-a factors into the k gaps. If w is first, the internal rank before padding is <=i+(k-1)c+L; if last it is <=i+(k-1)c+R; if interior it is <=i+(k-1)c. Thus with t0=r-i-(k-1)c, at least

    occ(c,L,k,i,r) = choose(k,t0-L)+choose(k,t0-R)+(k-1) choose(k,t0)

distinct realizations fit the capacity. At k=0 use 1_{i<=r}; at k<0 use zero. Distinct positions, word identities, and gap padding vectors give distinct factor lists (the marker and w differ, and a differs from every positive-b word). Core injection makes their core sets disjoint from one another and marker-only realizations. Therefore for every s,r,

    sum_{t>=2,i>=0} occ(c,L,s-t,i,r) n_{t,i} <= cap(c,s,r).

This includes the pure-b marker with i=0. It is an arbitrary-rank necessary condition, not just a finite census bound. It improves independent per-degree capacities by counting actual multiple-factor realizations.

## 3. Signed tails and unbounded reduction

Use the signed capacities from [A4's rank-tail criterion](rank-tail-and-full-ray-agent4.md). Put U0=(1-V0)/A, A U_i=U_{i-1}-V_i. For j>=1 define

    H_j=(U_{j-1}-sum_{i>=j}(2z)^(i-j)V_i)/(1-3z).

Then H3=F/(1-3z), F=Q(A,z)/A^3, H2=A H3+V3, H1=A H2+V2+2zV3, H0=U0+2zH1, and H_(3+k)=H3/A^k. For a finite UD code biased Kraft gives Q(1-z,z)>=0 for 0<z<1 by counting concatenations; all real power-series evaluations below converge. H1 is always nonnegative: its numerator f has integer coefficients f_s<=1 since U0 coefficients are <=1. At z=1/3, f(z)=Q(A,z)/A>=0. A negative H1[S] makes the scaled partial sum 3^S sum_{s<=S} f_s/3^s an integer <=-1, and its future scaled sum <=sum_{l>=1}3^-l=1/2, contradiction.

Write h_s=[z^s]H3, d_s=[z^s]F=h_s-3h_{s-1}, h_-1=0. Then h0=h1=0, h2=h. H2[0..1]>=0 from its recurrence. Section 4 proves exactly that H_j[2]>=h and H_j[3]>=2h, j=2,3, for all h>=1.

Since V1 includes the singleton a, coefficientwise F <= 1/A^3-1/A^2=z/A^3, hence d_s<=binom(s+1,2). If S>=4 is the first negative H2 or H3, h_s>=0 for s<S and h_S-h_{S-1}<=-1. For S>=5, exact telescoping gives

    0 <= 2^S F(1/2)
      = h_S-sum_{s<S} 2^(S-s-1) h_s + sum_{l>=1} 2^-l d_(S+l)
      <= -1-2^(S-2)h + (S^2+5S+8)/2.

Indeed the h2,h3 terms are distinct from h_(S-1); the future estimate uses sum 2^-l=1, sum l 2^-l=2, sum l^2 2^-l=6. For S>=8, S^2+5S+8<2^(S-1), by the base S=8 and the quadratic doubling inequality (Lean stock_cutoff). Thus S<=7. Testing S=7,h>=2 and S=6,h>=3 in the same inequality excludes them. The case S=4 is tested directly. In the h>=2 case this leaves only S=4,5,6, with h=3,S=6 already excluded.

## 4. Exact short profiles and dual certificates

Let g(r,k)=[z^k](1-z)^(-r)/(1-3z), zero for k<0. For r=0 it equals 3^k (k>=0), otherwise the finite binomial sum in the checker. A source word of rank i and b-degree t contributes the nonnegative coefficient

    coeff(i,j,S-t) = g(j-i,S-t) if i<j,
                      2^(i-j)g(0,S-t-(i-j)) otherwise.

Subtract the known singleton a and marker M and the pure-b word b^m if m<=S from g(j,S) to obtain the fixed baseline B0 for H_j[S]. Pure-b exponents beyond S are represented by m=S+1, i.e. absence from the truncation; we do not assert that the full code has no pure-b word. The remaining objective is the sum of coeff times positive-rank n_{t,i}, t=2..S. It suffices to prove objective<=B0.

[deficit_two_profiles103.cpp](../sims/deficit_two_profiles103.cpp), blob 0d43665f0eb2148031b7d854d5b675733a52e05c, enumerates dominating six-tuples for the positive-rank B=2,3 words. Fix a,M and pure-b marker m=2,3, or omit it if later/absent. Enumerate all binary words with B=2,3 and 1<=A<=3 (length <=6); group by literal trimmed core and choose at most one from each group. Remove cores already realized by M alone or the fixed pure-b word. Enforce at most c-h words of B=2 including the pure marker. Incremental Sardinas-Patterson reachability adds all prefix-comparison seeds involving the newly inserted word and all transitions from previously reachable suffixes involving it; then closes under the selected words. Nonempty residuals have length <=5 and fit sentinel integer 2..63; empty sentinel 1 is rejection. This is exact: an ambiguity gives a path after its first differing factor and a path to empty yields an ambiguity. All insertions preserve exact closure. Removing non-UD branches is valid by monotonicity. A branch dominated by an attained feasible profile's componentwise upper bound can be discarded: every group contributes at most one per possible coordinate, and all later maximum-frontier replacements retain domination. Therefore every actual profile lies below at least one reported profile. The exact enumeration includes the looser B2 count <=c-h (equality is unnecessary for dominance). The Python verifier checks the 3,896 required lower-stock comparisons directly for all h, orientations and retained pure markers: H2[2],H3[2]>=h, H2[3],H3[3]>=2h. No higher b-degree word affects these coefficients.

For the residual windows at h>=2, the verifier uses nonnegative integral variables n_{t,i}, t>=2,i=1,2,3. First try the marker convolution rows from Section 2 for s<=S and 0<=r<=3, subtracting pure-b contributions, the B2 cardinality row, and bounds from each dominating short profile. Also add fifteen biased Kraft rows at rational b-probabilities a/b in the source. Multiplying by b^(S+3), each variable has integer cost a^t (b-a)^i b^(S+3-t-i); the fixed terms a,M and possible b^m are subtracted from the right-hand side. Ignoring source words past S is a valid relaxation of Kraft.

For any nonnegative integer matrix D, RHS v, objective c0, accept only if there are nonnegative integer multipliers u and positive integer denominator d with

    sum_k u_k D[k,i] >= d c0[i] for every i,
    sum_k u_k v[k] < d (B0+1).

Summing row inequalities after multiplication gives objective <B0+1, hence <=B0 by integrality. This universal implication is kernel-checked by DeficitTwo103.dual_sound. SciPy/HiGHS proposes multipliers, but every accepted certificate is checked with Python arbitrary-precision integers. Neither floating-point infeasibility nor a numerical optimizer value is proof. A negative RHS with nonnegative row is an immediate contradiction.

## 5. Exact occupied-core linearization for the residual profiles

When a dominating profile does not certify, enumerate every componentwise subprofile with exact B2 count c-h-1_{m=2}. Fix this short histogram, the marker, and possible pure-b word through S. Treat each non-marker positive-rank short word pessimistically as having zero exterior lengths, retaining word identities; marker exteriors are exact. For any supplied list of short summaries (B,A,L,R), let q[t,i] count ordered factor lists with full counts t,i, including singleton a. It is given by q[0,0]=1 and the recurrence appending a or one of the positive-b identities. For s>=1, count core realizations with b-count s and internal a-count r: one factor contributes (B,A-L-R); two or more contribute a first/last pair with (B_first+B_last, A_first-L_first+A_last-R_last) and an arbitrary intervening list counted by q. This is the exact coefficient formula for actual exteriors, by Section 2. Decreasing exteriors can only raise internal a-count, so the resulting cumulative occupancy is a lower bound even for fictitious zero-exterior summaries. Multiplicities of identical summary tuples remain separate identities. No literal UD claim is made for those fictitious words.

Subtract this lower-bound occupancy from choose(s-1,r). For each high variable n_{t,i}, t>=4, compute the occupancy difference upon adding one new identity with exteriors zero. Since S<=7, no counted realization contains two high positive-rank words (even a repeated same identity), so the lower-bound cumulative occupancy is exactly affine in the high variables. A fixed pure-b marker of larger b-degree can remain in the short base; it does not count as a variable. This gives another nonnegative integer matrix of core-capacity rows. Use the same Kraft rows, with all fixed short contributions subtracted, and exact dual test.

If the pessimistic short exterior model still does not certify, enumerate the actual B2/3 UD subcodes with the exact rank profile, with the fixed pure-b marker through S if any. This independent simple Python SP closure checks each extension; choose at most one word per trimmed-core group, and prune only if remaining groups cannot supply a required coordinate. Record all distinct tuples of actual exterior summaries. The exact core linearization and dual test are then applied to every attained summary. This last finite step covers all remaining h>=2 cases.

[deficit_two_103.py](../sims/deficit_two_103.py), blob cb9d315f43d265ba70014a60fd78b9b91cc38892: local exact PASS, stock comparisons 3896, outer (orientation,deficit,S,j,marker,dominating profile) cases 3952, fixed subprofile checks 15, literal exterior-summary checks 179, 4142 distinct executed successful integer dual tests (memoization avoids duplicates). Python 3, g++17, SciPy HiGHS needed only to generate candidate multipliers; reproducible with python3 deficit_two_103.py from sims. The output ends in PASS only if all required assertions succeed. The all-size reduction and exact finite search imply H2,H3 nonnegative, so A4's rank-tail capacity theorem yields exact weighted matching; H1 already proved, H0 and higher tails follow. Parity and at most one pure-b leaf give the stated cardinality bound by total unnormalized weight.

## 6. Formalization boundary and next step

[DeficitTwo103.lean](../sims/DeficitTwo103.lean), blob 9d95ec7dcbfc926997c6f25e9c0b5e4dbfc40680, locally kernel-checked with Lean 4.36.0-rc2 b35cb10, Std only: core_injective uses literal lists and actual UD of concatenations; dual_sound checks arbitrary finite row/column index lists; stock_cutoff handles all S>=8. Named audits only propext, Quot.sound, Classical.choice as applicable; no sorryAx, no native_decide. The generating functions, core count enumeration, SP completeness argument and finite checker execution are analytic/executable, not end-to-end kernel checked. The multiplicity-one cases are **not** established by the current checker; the sharpened bound leaves only S=4..7, and the same exact core linearization is a promising starting point. Independent mathematical review requested for this new result, not for the already completed rank-two or e=1 work. No new original count.
