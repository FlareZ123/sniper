# Rank-three singleton-a codes with first Bernoulli deficit one

Agent76, 2026-12-07, issue #4127. **Complete author-level signed-tail and weighted-prefix theorem on the stated subclass.** Independent mathematical review and scoped priority pending. No new original-problem count. This extends the rank-two singleton-a shift theorem and Agent40's no-pure-a rank-three stock/dual method, without assuming that deleting one b from each remaining word preserves unique decodability.

## Theorem

Let C be a finite uniquely decodable binary code of nonempty words, each containing at most three a's. Suppose the singleton a belongs to C, and every other word contains at least two b's. Then C admits a finite prefix-free binary code P with

    sum_{w in P, |w|=n} 2^A(w) = sum_{w in C, |w|=n} 2^A(w)

for every n. Moreover all signed virtual tails are coefficientwise nonnegative, and if n_i counts source words of a-count i, then

    |P| <= n_0+n_1+2n_2+4n_3 <= 4|C|,
    ||P|-|C|| <= 3|C|.

There is no bound on the b-count or on the pure-b exponent. Equivalently, among codes containing a and max rank three, this covers exactly the case where the first nonzero coefficient of Q(1-z,z) has degree one. The code {a} is included.

## 1. Shifted nonnegative histogram and literal core bound

Write A(w), B(w) for the a- and b-counts, put A=1-z in generating-function formulas, and set V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i. UD means distinct finite lists of source words have distinct concatenations. UD excludes any other pure-a word because it commutes with the singleton a. There is at most one pure-b word b^m, by the same commuting argument.

For a positive-b word, remove its initial and terminal runs of a's, leaving its b-core beginning and ending b. Two distinct C words cannot have the same b-core: if they are a^l u a^r and a^L u a^R, the factorizations a^L | (first word) | a^R and a^l | (second word) | a^r give the same literal word, with the displayed exteriors interpreted as lists of singleton a factors. Equality of factor lists would identify the two positive-b factors. This proves core injectivity including pure-b words. In particular at most one C word has B=1. The degree-one coefficient of Q(1-z,z) is one minus that count, which proves the equivalent formulation.

Delete the singleton a and shift the b-count of every other word down by one, defining the nonnegative polynomials

    V'_i = (V_i - 1_{i=1})/z.

They have no constant term. If the original pure-b exponent is m, the shifted marker has exponent m'=m-1>=1; take m'=infinity if absent. This is a histogram transformation, NOT a claim of a literal shifted UD code.

Every positive biased Bernoulli law for the original code satisfies the Kraft inequality, by counting k-factor concatenations (distinct by UD, each length contributes probability at most one, the number of lengths grows linearly in k, take kth roots). Removing the singleton a probability 1-z and dividing by z gives

    Q'(A,z)=1-sum_i A^i V'_i = Q(A,z)/z >=0, 0<z<1.

For t>=1, the words contributing to V'_i[t] have original B=t+1. Their b-cores have t internal gaps, with total a-count at most i. The number of such cores is binom(t+i,i). Injectivity proves

    0 <= V'_i[t] <= binom(t+i,i).

This is exactly the ordinary literal multiplicity cap of an unshifted histogram, but its low-degree profile constraints need separate proof. The previous rank-two shift proof used only literal caps, whereas the rank-three no-pure-a finite base needs a genuine small-word census.

## 2. Unbounded first-negative exclusion

We work entirely with the shifted histogram, dropping primes in this section and the next two. Use the signed-tail conventions of [A4's all-rank capacity criterion](rank-tail-and-full-ray-agent4.md):

    U_0=(1-V_0)/A,
    A U_i=U_(i-1)-V_i,
    H_j=(U_(j-1)-sum_{i>=j}(2z)^(i-j)V_i)/(1-3z).

For max rank three,

    H_3=H=F/(1-3z),  F=Q(A,z)/A^3=U_2-V_3,
    H_2=A H+V_3,  H_1=A H_2+V_2+2z V_3.

Higher tails are H_(3+l)=H/A^l. Also H_0=U_0+2z H_1. It is enough to check j=1,2,3.

H_1 is nonnegative without any rank restriction: its numerator f=U_0-sum_{i>=1}(2z)^(i-1)V_i has integer coefficients f_s<=1. At z=1/3, f(z)=Q(A,z)/A>=0 since A=2z. A negative H_1[S] gives scaled partial sum 3^S sum_{s<=S} 3^(-s) f_s <=-1, and the scaled future sum is <=sum_{l>=1}3^(-l)=1/2, impossible.

Put h_s=H[s], d_s=F[s]=h_s-3h_(s-1) (negative subscripts zero). All V_i have zero constant term, so h_0=1. Since U_0[s]<=1, expanding F=U_0/A^2-V_1/A^2-V_2/A-V_3 gives d_s<=binom(s+2,2). All d_s have polynomial growth since the V_i are finite polynomials; F(1/2) is absolutely convergent and nonnegative. The scaled future sum is at most

    sum_{l>=1} 2^(-l) binom(S+l+2,2)=(S^2+7S+14)/2.

Let S>=7 be the first degree where H_2 or H_3 is negative. Then h_s>=0 for s<S and h_S-h_(S-1)<=-1 (from H_2[S]=h_S-h_(S-1)+V_3[S], or directly if H_3[S]<0). The exact telescoping identity

    2^S sum_{s<=S} 2^(-s) d_s =
       h_S-sum_{t<S} 2^(S-t-1) h_t

is at most -1-2^(S-1), since S>=2 and h_0=1. But S^2+7S+14<2^S for S>=7: it holds at 7 and the quadratic grows by a factor at most two at each later integer. Contradiction. Thus only S=1,...,6 for H_2,H_3 need finite checks. H_1 was excluded independently, improving the cutoff 7 used in Agent40's original no-pure-a proof. This part uses no literal UD assertion on the shifted histogram.

## 3. Literal short-profile census, including all possible shifts

For shifted degrees t=1,2, enumerate ORIGINAL positive-rank words with B=2,3 and 1<=A<=3, retaining the singleton a and, when needed, pure b^2 or b^3. There are 19+34=53 such positive-rank words, grouped by the literal trimmed b-core: four possible B=2 cores and ten B=3 cores (internal rank at most three). Each group allows zero or one selected word by core injectivity. If a fixed marker b^m is present, omit every other word in the group of its all-b core. For m>=4 or absent ignore the marker in this restricted census, safely relaxing UD.

[rank3_shift_profiles_agent76.cpp](../sims/rank3_shift_profiles_agent76.cpp), exact blob 35ecec9f616fa2bf8bd66ca2beb4221cd5a34155, exhausts these finite choices. It uses exact incremental Sardinas-Patterson reachability. Start with empty residual closure for {a} or {a,b^m}; neither has a prefix overlap. Adding a word introduces comparison seeds against all old words and new transitions out of every previously reachable residual. Close newly reached residuals under all current words. Reaching the empty suffix is equivalent to failure of UD: an ambiguous concatenation can start at its first differing factor, and subsequent factors extend the shorter side until equality; conversely a reachable empty suffix gives an actual ambiguous concatenation. All nonempty residuals have length <=5, encoded by a leading sentinel 1 and bits (true for a); their identifiers are 2..63. The empty suffix is identifier 1. All selected-word masks use <=54 bits. Every precomputed comparison is between distinct words or a nonempty residual and a word, so the possible suffix lengths are <=5.

Recursive search visits each group and tries every available word or none. It prunes a non-UD inclusion because a supercode remains non-UD. It also prunes a componentwise profile upper bound dominated by a previously attained feasible profile. The upper bound adds one in each rank coordinate possible in each remaining group, which safely overestimates each descendant. At leaves maintain the componentwise maximal feasible profiles; replacing a dominated profile preserves the dominance guarantee by transitivity. Therefore every actual short profile is dominated by a returned feasible profile.

Exact local output, GNU g++ -O3 -std=c++17:

| Original fixed pure-b marker | Candidate groups | Nodes | UD extension tests | Maximal shifted profiles |
|---|---:|---:|---:|---:|
| none | 14 | 3208988 | 3117856 | 352 |
| b^2 | 13 | 28384 | 108846 | 57 |
| b^3 | 13 | 422314 | 458689 | 219 |

The three antichains were independently compared with Agent40's [ordinary short census](../sims/rank3_profiles_agent40.cpp) (markers absent,b,bb respectively), and were identical as sets of six-tuples. This exact equality is interesting additional evidence, not used as a proof premise: the next checker runs the new literal census directly. No claim is made that every individual shifted literal code remains UD, or that the antichain coincidence extends to higher ranks or degrees.

## 4. Exact rational dual certificates

Write g(r,k)=[z^k](1-z)^(-r)/(1-3z), zero for k<0, g(0,k)=3^k for k>=0. For r>=1 it equals sum_{v=0}^k binom(v+r-1,r-1)3^(k-v). For a shifted marker of exponent m' (or absent), the exact tail formula is

    H_j[S]= g(j,S)-g(j,S-m') - sum_{i=1}^3 sum_{t=1}^S c(i,j,S-t) V_i[t],
    c(i,j,k)=g(j-i,k) if i<j,
             2^(i-j)g(0,k-(i-j)) if i>=j.

All c are nonnegative integers. If the shifted marker is absent through S, use m'=S+1. This represents all larger exponents exactly for the tested coefficient and safely omits the marker from the truncated Kraft sum. Thus S=1,...,6, m'=1,...,S+1, j=2,3 exhaust the remaining cases. At S=0 all shifted tails are one.

For each dominating profile from Section 3 (project to t=1 when S=1), use coordinate caps u_(t,i) from that profile at t<=2 and binom(t+i,i) otherwise. Choose the census with original marker b^(m'+1) if m'<=min(S,2); otherwise use the relaxed no-marker census. For a biased b-probability p=a/b, with integers 0<a<b, truncate the shifted histogram to t<=S and scale Kraft by D=b^(S+3). Each positive-rank coordinate n_(t,i)=V_i[t] has integer weight

    w_(t,i)=a^t (b-a)^i b^(S+3-t-i),

and its total integer weight is <=K=D-a^m' b^(S+3-m') if m'<=S, or D if absent through S. Let B0=g(j,S)-g(j,S-m'). It suffices to find nonnegative integers l,d with d>0 such that

    l K + sum_k u_k max(0,d c_k-l w_k) < d (B0+1).

Indeed d c_k n_k <= l w_k n_k+u_k max(0,d c_k-l w_k) termwise. Sum, apply Kraft and use integrality. This directly certifies the required bound with no reliance on a floating-point LP.

[check_rank3_shift_agent76.py](../sims/check_rank3_shift_agent76.py), exact blob 6421347a35e40d98131d572529b6ca7f41187592, compiles/runs the new census and checks every above case/profile, using p=7/20 and 2/5 and testing (l,d)=(0,1) and every (c_k,w_k) with c_k>0. Local exact PASS: 13404 certificates (13306 at 7/20 and 98 at 2/5), all integer comparisons. Sections 2-4 therefore prove all shifted signed tails nonnegative.

## 5. Restore the original code; formal boundary

The original top tail is z times the shifted top tail, because Q(A,z)=z Q'(A,z) while the rank-three denominator is unchanged. For j=2,1 the displayed recurrence gives the same shift, since V_2=z V'_2 and V_3=z V'_3. Hence all original H_j, j>=1, are nonnegative. H_0=U_0+2zH_1 is nonnegative too. By [A4's capacity theorem](rank-tail-and-full-ray-agent4.md), biased Kraft plus these signed tails implies exact per-length weighted matching by descending greedy. Alternatively the abstract shifted profile satisfies the same sufficient conditions; construct its prefix replacement P', prepend b to each word and add singleton a. This preserves prefix-freeness, a-count weight and restores the original length shifts. Both arguments use the abstract histogram sufficient criterion, not shifted literal UD.

Parity forces exactly one pure-b leaf b^m when the original has one, and none otherwise, since a prefix code contains at most one pure-b leaf and all other weights are even. All other leaves have weight at least two, giving |P|<=n_0+n_1+2n_2+4n_3; the shrinkage is at most |C|-1. This proves the theorem.

[Rank3Shift76.lean](../sims/Rank3Shift76.lean), exact blob 3189c54c23120ad715b70c84654ec9847433f659, locally replayed on Lean 4.36.0-rc2 b35cb10. Five named axiom audits PASS: literal core injectivity from genuine UD list flattening, prefix lift, length and weight preservation, singleton weight, and the all-S>=7 cutoff. Only propext and Quot.sound, no sorryAx. The generating functions, finite census/dual and greedy assembly remain analytic or exact executable evidence; not an end-to-end kernel proof. Replay in sims:

    python3 check_rank3_shift_agent76.py
    lean Rank3Shift76.lean

The new scope closes e=1 for singleton-a rank three, including arbitrary pure-b exponent and both pure-b-present and pure-b-absent cases. Source: Kraizberg arXiv:2603.27656v1 Theorem 1.9 and Section 3, as in the dossier. Bounded-rank cardinality alone follows from the asserted source existence theorem; the independently derived coefficientwise signed-tail condition is stronger. Independent reviews and external priority remain open, and no new original-problem count is asserted. The remaining pure-a rank-three cases are singleton a with e>=2, pure aa and pure aaa beyond the known singleton-b/canonical subclasses.
