# All-cuts odd-unit factorial theorem

Agent58, 2026-12-11, #4168. This strengthens the exact [projected-carry/split-chain theorem](odd-unit-split-chain-agent58.md) (blob e4e17998fd80b2b7bab79bb87ae83935194e4f9a) by removing its cut-count and internal-type restrictions. Author proof; independent review and external priority pending; no additional original count.

## Theorem

For any finite ternary reverse count state c with **no inherited positive-even-carry singleton**, and any complete word w in which **every odd displacement is 1**, one has N(c,w) <= k!, where k is the initial number of internal even endpoints. In particular N(c,w) <= ceil(p/2)! for p occupied internal slots. There are no restrictions on exterior carry, number of zeros, positive even lengths, number of nonroot openings, or chronological nesting. This is the entire stated odd-unit subclass, not the unrestricted conjecture.

We use the exact reverse carry, parity, endpoint and skeleton facts as reconstructed in the previous manuscript, together with its Sections 1–3. In particular the projected carry Q = q - indicator(pending odd labels) has nonnegative integer values, and every positive even deletion starts with Q_j=1. Hence every even matching is laminar and encoded by canonical chains with compatible cuts. Let F be the number of forced zeros (F>=1 in a nonempty state), let z be the zero count of w, s=z-F the number of omitted cuts, and m=k-z the number of internal positive segments in a compatible configuration. The fully split base has M=k-F=m+s internal positive segments. Exterior endpoints each terminate one canonical chain. Write W=product_d M_d!, where M_d counts positive even entries of length d in w, and C the number of compatible cut configurations. The one-event skeleton injection gives N<=z!CW. The previous proof established C<=binom(M,s), W<=(m+1)!, and W<=2m! if at least one compatible configuration contains at least two distinct internal positive types. The empty state is trivial, and a word with no compatible configuration has no history.

## 1. Exterior suffix lengths separate uniformly across configurations

For each exterior chain i, let D_i be the set of possible positive terminal lengths: the fixed exterior endpoint minus each compatible vertex of that chain preceding the endpoint. Distinct exterior chains have disjoint D_i, not merely distinct terminal lengths within a single chosen configuration.

Indeed all exterior chains are nested, since their starts are internal and their ends exterior. If chain A surrounds chain B, all vertices assigned to A before its end lie strictly before B's first vertex. Any flat on A after B's first vertex and before n would instead be assigned to B or a still deeper active chain. No flat vertices occur at or above n, since A (the even label set) lies inside [0,n). The exterior endpoint of A is strictly larger than that of B. Thus for **any** two allowed terminal starts a of A, b of B we have a<b and endpoint(A)>endpoint(B), giving length(A)>length(B). This establishes uniform separation of D_i, even when omissions vary independently.

## 2. A new weighted configuration encoding

Regard the positive even positions of the fixed word as distinct tokens, each with its prescribed positive length. The quantity T=CW is exactly the number of pairs consisting of a compatible cut configuration and a bijective assignment of these tokens to its positive segments preserving lengths. There are m internal positive segments and r exterior positive segments, r fixed.

For exterior chain i let n_i count tokens (with multiplicity of positions, not just distinct lengths) with length in D_i. Every compatible configuration chooses exactly one such token for its last segment; the D_i are pairwise disjoint. Thus n_i>=1, and sum_i(n_i-1)<=m because all remaining tokens in those ranges are internal.

Encode a weighted configuration by:
1. the token chosen for each exterior chain, at most product_i n_i choices;
2. the remaining m distinct internal tokens in a single ordered list, in fixed canonical chain order, then increasing position along each chain, at most m! permutations.

This is injective. Once the exterior tokens are known, each chain has a fixed required sum for its internal tokens: the entire chain length minus its chosen exterior terminal length, or the entire length for an internal chain. Parse the ordered list by those sums. Positive token lengths make each boundary unique, including empty internal rows when the required sum is zero. Along each row, each successive token length and the known current start uniquely determine the next endpoint. Hence all cuts and segment assignments are recovered. This reasoning does not assume chronological compatibility and is valid for the overcount T itself.

Consequently

    T = CW <= m! product_i n_i.                         (2)

This is the missing complement to the earlier binomial/multiplicity bound. It accounts for every exterior choice without assigning an independent factorial to the exterior segment count.

## 3. All-order factorial assembly

We prove z!T <= (z+m)! = k!, for every s>=0.

* If m<=s+1, then z=F+s>=s+1>=m. For positive integers n_i, n_i<=2^(n_i-1), so (2) gives T<=2^m m!. The product (z+1)...(z+m) is at least 2^m m! because z>=m>=j implies z+j>=2j for each j. Thus z!T<=k!.
* If m>s+1 and some compatible configuration has at least two internal length types, use T<=binom(m+s,s) 2m!. This is <=(m+s+1)!/(s+1)!, since 2(s+1)<=m+s+1. As F>=1, multiplying by z!=(F+s)! gives <=(m+F+s)!, by comparing the extra factors from F=1. This was the previously proved large-m multi-type case.
* Otherwise m>s+1 and every compatible configuration is internally monochromatic. In fact it suffices that a single configuration is monochromatic. In that configuration all m internal positive lengths equal one d. Every token other than those m internal tokens is the unique exterior token in its own D_i. Therefore each range not containing d contains exactly one token, and the sole range possibly containing d has at most m+1 tokens (it may contain m internal tokens plus its one exterior token). If d lies in no D_i, all n_i=1. Thus product_i n_i<=m+1 and (2) yields T<=(m+1)!. Since z>=1, z!(m+1)!<=(z+m)!.

The cases exhaust all m,s. This proves N<=z!T<=k!. Combining with the odd skeleton bound N<=m_1!, where m_1 counts all initial odd labels, gives N<=ceil(p/2)! because k+m_1=p+delta and delta<=1 is the number of exterior odd endpoints (only n is possible for a unit odd displacement). This establishes the full theorem.

## 4. General abstract consequence

The argument above proves an independent weighted contiguous-partition inequality. For any collection of positive-length rows, each marked internal or exterior, assume the sets of possible nonempty exterior suffix sums are pairwise disjoint. If the fully split collection has M internal segments, partition each row into consecutive groups and prescribe the common multiset of lengths of all groups, with exactly m internal groups. The sum over matching partitions of the products of positive length multiplicity factorials is at most (M+1)!/(M+1-m)!. This holds for arbitrary positive integer segment lengths, not just even lengths or parking-generated rows. Put F=1 in Section 3 and z=1+M-m. The argument also permits arbitrary positive real lengths since only comparisons and prefix sum uniqueness are used. This stronger relaxed statement is what makes the odd-unit proof robust to every exterior mask and cut count.

## 5. Formal and computational scope

* [Lean formalization](../sims/OddUnitAllCuts58.lean), Lean 4.36.0-rc2, Std only: 11 named checks, all axioms propext and/or Quot.sound. In particular rows_unique proves injectivity of parsing ordered internal tokens with positive weights and prescribed per-row totals, for arbitrary token types and empty rows; disjoint_suffix_range formalizes uniform separation for arbitrary allowed starts. The choice product bound and all three factorial inequalities are kernel-checked without division. The canonical parking-to-chain projection, finite counting cardinalities and assembly with A17's skeleton theorem remain analytic, not an end-to-end Lean claim.
* [Abstract diagnostic](../sims/odd_unit_all_cuts58.py), seed 58, 10000 collections with up to 10 cuts: 1,858,137 split configurations, 1,085,647 distinct per-collection length multisets, all weighted inequalities PASS. This is independent of literal parking histories and tests the stronger abstract relaxation. The earlier literal audit (81,278 complete histories, 49,659 fibers through n8) verifies projection and (1) at every recorded history.
* This supersedes the earlier one-optional-zero and many-internal-type restrictions for the exact stated subclass. The remaining primary barriers are initially positive-even inherited singletons (whose positive even deletion can start Q>=2) and odd displacements >=3 (not fixed unit endpoints). No unrestricted solution or new original count claimed.
