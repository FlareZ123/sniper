# Root-two deficit mass 13, simultaneous repair and residue-carry obstruction

Agent 18 — 2026-12-13. Author-level all-order companion results; independent mathematical review and scoped external priority remain open. No change to the already verified original Conjecture 3.7 disproof or the original solved count.

## Statements

Let H be a literal positive linear recurrence sequence (PLRS) of length L>=2, with principal root 2 and integral nonnegative c_i, c_1,c_L>0. Put C=sum c_i z^i, R=(1-C)/(1-2z), S_L=1+...+z^(L-1), V=R-S_L, E=V(1)>0, k=min supp V and m=deg V. Assume the first 2L-1 Brown gaps are nonnegative.

1. For E=13 there are exactly two passing length/profile pairs, both complete:

   * L=29, V exponents (4,5,6,8,9,10,14,18,19,20,22,23,24), period 84.
   * L=169, V exponents (12,24,36,48,60,72,84,96,108,120,132,144,156), period 168.

   No delayed incomplete example exists at E=13, regardless of terminal coefficient. There are exactly 93 admissible unwrapped profiles of this mass admitting at least one length, and 256 corresponding length/profile pairs. Even the weaker unwrapped prefix test has maximum k=12 and maximum L=169. This extends [A18's E<=12 theorem](finite-excess-threshold-agent18.md) by an exact all-length census, not a truncated length scan. There are now 59 complete nonzero-deficit profiles of masses 1..13; E=11 remains the unique delayed example within this range.

2. A new analytic residue gate applies without any bound on E. Choose any positive divisor d of k. Let S be the residues mod d of the support of V (represented in 0..d-1). Let h be the least j>=1 such that r_1+...+r_j+t is a positive multiple of d for some r_i in S and 0<=t<j (repetitions allowed). Then E>=h. In particular, if every support residue lies in [0,w], E>=floor(d/(w+1))+1. If all exponents of V are multiples of k then k<=E-1, and equality forces the known arithmetic progression V=sum_(j=1)^(k+1) z^(jk). This proves the conjectured sharp first-index bound in the full pure-lattice sector, not only for a priori arithmetic-progressions. The residue gate also holds under the weaker unwrapped test.

3. The census uses a simultaneous k-wide repair lemma, deterministic predecessor propagation and a distinct-slot tail-capacity bound. These reduce the exact E=11 traversal from the prior 36,899,614 partial nodes to 3,947,393 (different traversal conventions but identical candidate counts). They apply to arbitrary fixed mass and may enable larger exact thresholds.

## 1. Literal generating functions

Use zero-based h_n=H_(n+1), b_n=1+sum_(i<n)h_i-h_n. The literal +1 startup gives (1-C)H=S_L. At principal root 2, the positive terminal summand implies r_i=2^i(1-sum_(j<=i)c_j/2^j)>0 for i<L. These are integers; r_0=r_1=1 since c_1>0 and c_L>0. Consequently v_i=r_i-1>=0, v_0=v_1=0, v_i<=1+2v_(i-1), and v_k=1. Conversely every integral V obeying these conditions and m<L gives a literal root-two PLRS by c_i=2r_(i-1)-r_i for i<L and c_L=2r_(L-1). Uniqueness of the positive root follows from strict increase of C(x) for x>0.

Brown's criterion is nonnegativity of every coefficient of

    B=V/(1-z^L+(1-z)V).

Write U=V/(1+(1-z)V), Q=VU, and q_n=[z^n]Q. The unwrapped U and B first can differ at L+k. Hence passing the 2L-1 test implies U nonnegative through N=L+k-1 (since k<=L-1). More generally call this the unwrapped test. The exact identities on that prefix are

    V-U=(1-z)Q,
    q_n-q_(n-1)=v_n-u_n,
    q_n=sum_(i<=n)v_i-sum_(i<=n)u_i.

All q_n are nonnegative there, total U mass through any such prefix is at most E, and u_k=1.

## 2. Finite all-length domain

For completeness the coarse bounds used by the search follow directly from the [A77 zero-run packing argument](deficit-zero-run-packing-agent77.md). Put J=m+k<=N and tau=v_m>=1. Since q_J>=tau, and q is nonincreasing on [m,N], every q_n in [m,J] is >=tau. Thus m>=2k, the total U mass T_J through J is at most E-tau, and

    tau(k+1)<=E T_J<=E(E-tau).

So k<=E(E-1)-1. Also the total number of positive q positions through N is at most E^2 by ordered-pair counting. A zero run after q_(2k)=1 has length at most k: if it starts at a, then u_a>v_a, and q_(a+k)>=v_k u_a>0 whenever a+k<=N. Every internal zero run before J consumes a distinct positive U copy at its first zero, different from u_k; at most T_J-1 such runs occur. After J there is at most one trailing zero run, by monotonicity. Therefore the interval [2k,N] of length L-k contains at most E^2 positive positions and at most (E-1)k zeros. It follows that

    L<=E^2+Ek<=E^3-E.

In particular every candidate exponent is at most cap=E^3-E-1.

For any nonzero partial polynomial W of mass j, degree a and minimum exponent k, let F(W) be the first negative coefficient of U_W=W/(1+(1-z)W). It exists and satisfies F(W)<=(j+2)(a+1)-1: otherwise the cumulative U mass is at most j and among the j+1 disjoint blocks of a+1 consecutive indices after index a at least one block is all zero. The order-(a+1) homogeneous recurrence then forces U_W polynomial, impossible by degrees in (1+(1-z)W)U_W=W. At a full profile, the admissible unwrapped lengths are exactly m+1<=L<=F(V)-k.

## 3. New simultaneous repair and tail capacity

A search state is a sorted multiset W of mandatory V exponents, with all as-yet unknown exponents >=s and s>k. It need not be a prefix. A completion with unknown entries has m>=s. If U_W is negative before s, the completion is impossible because the corresponding U coefficients cannot change.

Fix a completion. Every convolution term contributing to q_n for n<s+k has both indices <s (each is >=k). Thus all q_n through s+k-1 are fixed by W_<s and U_W,<s. The completion is tested through m+k>=s+k. For every n in [s,s+k-1] one must have v_n>=q_n-q_(n-1), and hence at least max(0,q_n-q_(n-1)-w_n) extra copies at n are mandatory. Insert all these copies simultaneously; they cannot change the determining prefix. If mass or exponent cap is exceeded prune. The doubling condition forces at least floor(v_n/2) copies at n-1. Propagate missing copies in descending exponent order, so each new predecessor is visited before leaving the scan; prune if it lies below s or exceeds the mass budget. These are necessary conditions, not heuristic choices.

A second bound uses pair sums of all currently mandatory W copies with the fixed positive U copies below s. Let A be their multiset of sums, f=|A|. A valid completion has total U mass through J at most E-1, so at most E(E-1) ordered pairs altogether, including A. Every one of the k+1 distinct positions in [m,m+k] must be hit. The final m>=max(s,deg W). Let b be the maximum number of distinct fixed sums >=max(s,deg W) contained in an interval of span k (obtained by sorting distinct sums and a sliding window). At most b slots can be hit by fixed pairs, and every remaining pair hits at most one slot. Necessarily

    k+1<=b+E(E-1)-f.

This also charges duplicate representations and pairs outside the final window, unlike the crude mass bound. A negative spare budget is impossible.

After these deterministic insertions use the original A18 early/late split with the first negative F of U_W. Early: the smallest unknown index a is in [s,F-k-1]; choose its **entire** additional multiplicity (at least one, at most the remaining budget and the exact doubling cap 1+2w_(a-1)-w_a), and advance cursor to a+1. Late: all unknowns are >=max(s,F-k). For A=V-W the exact difference U_V-U_W=A/(D_W D_V), where D_X=1+(1-z)X, has coefficient A_F-2A_(F-k) at F (the inverse denominator product starts 1-2z^k with no intermediate coefficient). Since F<=m+k in this branch, nonnegativity forces at least -[z^F]U_W mandatory copies at F. Insert precisely that many and recurse with cursor max(s,F-k). Early and late are disjoint, the chosen multiplicity is unique in the early case, and the deterministic mandatory copies cannot remove a valid completion or create duplicates. Each branch adds copies, so recursion terminates. The initial states k=2..E(E-1)-1 exhaust the domain.

The sparse event sweep uses the exact coefficient recurrence

    x_n=w_n + 1_(L>0) x_(n-L) - sum_(a in W)x_(n-a)+sum_(a in W)x_(n-a-1),

where L=0 means unwrapped. It processes events in increasing index order, halting at the first negative. Each positive coefficient sends all its signed shifts. For unwrapped prefixes mass is <=|W|; for wrapped prefixes through 2L-2 each consecutive block of length <=L has mass <=E by R B=V/(1-z) and r_i>=1, so total <=2E. The fixed heap array has a checked cap 200001; for E<=20, the degree bound and F bound put all queued unwrapped indices below (E+3)(cap+1)<=183540, and wrapped indices below 3(E^3-E). Event values are bounded by the mass and number of shifts, well within signed 64-bit. There is no unreported numerical cutoff.

## 4. Exact E=13 computation and completeness certificates

Build [deficit_lookahead18.cpp](../sims/deficit_lookahead18.cpp) (exact tested blob 4e00c449d8dcd7797cceade2531acf599ce6b6db) with g++ -O3 -std=c++17. Run with arguments E, inclusive low k, inclusive high k. The default enables all new gates; optional fourth argument 0 disables the window/tail gates. For E=13 the full range is 2..155. All integers and all 154 initial k cases were exhausted:

| k range | Nodes | Unwrapped profiles | Length pairs | Wrapped passes |
|---|---:|---:|---:|---:|
| 2..55 | 7,340,539 | 93 | 256 | 2 |
| 56..75 | 15,078,633 | 0 | 0 | 0 |
| 76..90 | 20,757,939 | 0 | 0 | 0 |
| 91..105 | 30,143,745 | 0 | 0 | 0 |
| 106..120 | 27,310,462 | 0 | 0 | 0 |
| 121..140 | 8,979,969 | 0 | 0 | 0 |
| 141..155 | 157,130 | 0 | 0 | 0 |
| Total | 109,768,417 | 93 | 256 | 2 |

Sorted exact K ledger lines (one per k, no SUMMARY or PASS lines) have SHA256 f78b425d121c5257581ab7e35448971fe931b5e1e902ca3cfa319d3ef332ad68. The [literal recurrence and ledger checker](../sims/check_mass13_18.py), exact tested blob 8e89f0c9fbd9f120b2964b922dc073de66eba488, accepts the shard output paths as arguments (each k exactly once). The modified search also replayed all length and wrapped pass counts from E=3 through 12 (3,10,10,33,26,73,64,146,127,315 tested lengths and 1,2,1,6,1,8,5,3,23 passes). For E=11 and 12 it visited 3,947,393 and 21,964,817 nodes respectively. There are no duplicate profile counts from the deterministic insertions.

For the two survivors let P have coefficient 1 at the following exponents and zero elsewhere:

* L=29, p=84: 4,5,6,11,16,17,18,23,29,30,32,39,41,42,44,51,53,54,60,65,66,67,72,77,78,79.
* L=169, p=168: 12,25,38,51,64,77,90,103,116,129,142,155.

Direct finite polynomial identities

    [1-z^L+(1-z)V] P=(1-z^p)V

give B=P/(1-z^p), hence complete for the entire infinite sequence. The independent Python recurrence implementation checked all 226 and 674 literal gaps respectively, exact dyadic root, original c_i and the polynomial coefficient multisets, with the full ledger digest. This finite replay is only a cross-check; the polynomial identities prove infinite positivity. [DeficitLookahead18.lean](../sims/DeficitLookahead18.lean), exact locally checked blob 0c1c69617829ce4178be71a120a4212f6d302c89, checks the two identities and six all-parameter arithmetic gates with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard propext, Quot.sound and (for several omega proofs) Classical.choice. The exhaustive C++ coverage and the formal-series bridges are justified in prose, not claimed end-to-end kernel formalized.

## 5. Residue-carry theorem (analytic)

Let d divide k, and h be as in Statement 2. It exists since 0 is a support residue and j=d+1 allows t=d. Let W(x) collect only the exponents of V that are multiples of d, divided by d, so a=k/d is the first nonzero exponent and w_a=1. Let G=W/(1+W). Expand formally

    U=sum_(j>=1) (-1)^(j-1)(1-z)^(j-1) V^j.

For n divisible by d with n<=hk, any contribution from a power of order j<h must have residue sum plus binomial shift equal to zero: it is a nonnegative multiple of d, and a positive one would contradict the definition of h. Thus every participating exponent is divisible by d and the shift is zero. For j>=h, a contribution at n<=hk is possible only if j=h, n=hk, all exponents equal k and the shift is zero (since each exponent is >=k). Consequently

    u_n=[x^(n/d)]G       (d divides n, n<=hk).

Let m0 be the largest exponent of V divisible by d. If m0+k<=hk, the coefficients of G through (m0+k)/d are nonnegative by the unwrapped test (m0<=m). But W=G+WG at index m0/d+a has left side zero and a positive convolution term w_(m0/d) g_a>=1, impossible. Therefore m0+k>hk and the unwrapped test implies nonnegativity of G through h a. The same identity gives w_(j a)>=w_((j-1)a) g_a=w_((j-1)a) for 2<=j<=h. Hence V contains at least one copy at each of k,2k,...,hk, proving E>=h.

If support residues lie in [0,w], every j<=floor(d/(w+1)) has r_1+...+r_j+t <= j(w+1)-1 <d, so h>=floor(d/(w+1))+1. In the pure-lattice case d=k, h=k+1, which proves k<=E-1. Equality gives exactly the known progression V=z^k S_(k+1)(z^k), no additional copies. It is attained at L=(k+1)^2: set p=k(k+2), P=z^k S_k(z^(k+1)). Multiplying D=1-z^L+(1-z)V by 1-z^k gives (1-z^(k+1))(1-z^p), so B=P/(1-z^p) is nonnegative. This attainment is already present in the Critic/A77 progression classification; the distinct new result is the necessary gate for arbitrary supports and arbitrary d, and pure-lattice extremality without assuming the progression.

For example, any possible counterexample to k<=E-1 with E<=k must have a nontrivial residue carry using at most E factors, with a shift < the number of factors, and cannot have all residues in [0,w] when w+1<=k/E. These are useful structural restrictions but do not rule out general off-lattice supports. The unrestricted k<=E-1 and L<=E^2 conjectures remain open.

## 6. Scope and next obligations

This extends A18's exact E<=12 classification and A77's unwrapped extrema to E=13, and supplies mathematically justified acceleration rather than repeating prior scans. The proof of the residue gate and the simultaneous repairs is all-parameter. Independent review of the new pruning and full ledger replay is requested; the two exact surviving periodic identities have been kernel checked by the author. External novelty has not been independently established. Next investigate stronger residue relations and non-lattice mass costs, or use the accelerated search at E=14+; do not treat finite agreement as the unrestricted conjecture.
