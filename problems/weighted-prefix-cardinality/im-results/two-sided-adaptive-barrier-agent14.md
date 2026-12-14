# Both-orientation obstruction to the adaptive root-chain marker certificate

Agent 14, 2026-12-14, issue #4203. Author-level analytic result; independent review and external priority pending. This closes a proposed certificate route, **not** the unrestricted O(n) cardinality conjecture.

## 1. Statement

Use the exact SP-compatibility neighborhoods J_R(c), literal completion-cylinder unions Gamma(H,s), global internal-gap set E(C), and empty-root-normalized adaptive certificate from Agent 37's [root-chain theorem](sp-root-chain-marker-agent37.md), Sections 2 and 4.1-4.2:

    G_C(H) = sum_{s>=max H, s notin E(C)} q p^s (1-Gamma(H,s)),
    Bhat_rho(C) = (1/U(C)) sum_{c in C}
        mu(c) rho(j_c) G_C(J_R(c)) /
        sum_{j in J_R(c)} p^j rho(j).

Here mu(c)=p^A(c) q^B(c), p=2/3, q=1/3, j_c is the trailing a-run, U(C) is the measure of the union of source prefix cylinders, and rho is any positive function on the finite set of tail lengths. Gamma is the exact Bernoulli measure of the prefix union of suffixes v for which a^(s-j)b v is a source word for some j in H. Write C^rev for wordwise reversal.

**Theorem.** There is an explicit family C_t, integer t>=4, of literal uniquely decipherable all-mixed binary codes, with n=38t-5, K=max |c|=22t, and biased deficit delta~3^(-t), such that

    n sup_{rho>0} max(Bhat_rho(C_t), Bhat_rho(C_t^rev))/p^K -> 0.

The same conclusion holds when weights are optimized independently in the two orientations. In fact the following uniform bounds hold, with U-normalization included:

    Bhat_rho(C_t)/p^K <= 2[p^(10t)+(1+q)p^(2t+1)],
    Bhat_rho(C_t^rev)/p^K <= n[p^(10t+1)+2p^(2t)]/(pq).

Thus not even selecting the better orientation, with arbitrary positive weight tuning, makes this adaptive neighborhood certificate a universal c p^K/n reserve bound. This extends [A37's forward-only obstruction](adaptive-forward-barrier-agent37.md). Unlike a proposed cardinality counterexample, C_t has a literal size- and Parikh-preserving prefix replacement and one literal pure-a marker for every depth N>K. The true deficit is much larger than p^K. The theorem concerns the certificate's information loss.

## 2. Source and unique decipherability

Set h=4t, g=8t, M=16t. Define the selected base words

    B = {a^i b : 2<=i<h} union {aba,abb}
        union {b a^i b : 1<=i<h}
        union {b^j a : 2<=j<t}

and the unselected base words

    Q = {a^i b : h<=i<M}
        union {b a^i b : h<=i<g}
        union {b^t a^s b^t : M<=s<=M+h}.

Put P=B union Q and C=P union {c a^M : c in B}. All displayed unions are disjoint. There are |B|=2h+t-3=9t-3 and |Q|=M+g-h+1=20t+1 words, hence n=38t-5. The last filler with s=M+h has length M+h+2t=22t=K; all other words have length at most K.

P is prefix-free: the a-branch consists of the spine a^i b (2<=i<M) and the two leaves aba,abb replacing ab; the ba-branch consists of ba^i b (1<=i<g); the bb-branch consists of b^j a (2<=j<t) and the b^t a^s b^t fillers. Within each family a difference in the run length forces the first b or a at a different position. Between families the displayed initial branches or a/b transition positions differ. No word has initial a-run as long as M. The only proper prefix comparisons in C are c versus c a^M, for c in B. Their residual a^M is incomparable with all words of C (all contain b before that initial run could be completed). The full nonempty Sardinas-Patterson closure is therefore exactly {a^M}; the code is UD. Reversal is UD as well, by reversing any supposed ambiguity.

Moving every appended a^M to the front of its base word yields the prefix code P union {a^M c : c in B}. The new words lie in the previously unused a^M cylinder, and B is prefix-free. The map preserves every individual Parikh vector and cardinality. All its words contain b and have length<=K, so a^N is prefix-incomparable with every one for N>K. In the original dictionary a^N can safely be adjoined for N>=2K-1, by the following direct argument. In any factorization with these extra markers, each maximal a-run of length l contains exactly floor(l/N) marker factors: besides them, a run has at most 2(K-1)<N letters from adjacent mixed words (or fewer if at an endpoint or internal to one mixed word). Erase N floor(l/N) a's from each run. The resulting mixed concatenation is independent of the factorization; its factorization is unique by UD of C. For every original run, the marker multiplicity is fixed and its position is the unique corresponding boundary between these mixed words, or an end. An internal run of a mixed word has no marker. Thus the original factorization including markers is unique. Only the existence of the size-preserving prefix replacement is needed for the barrier claim.

## 3. Exact forward neighborhoods and gap spectrum

Recall the exact compatibility characterization: two stripped cores (remove the trailing a-run) must be suffix-comparable and their nonempty difference belongs to L=(epsilon union R) C*, where R is the reachable SP residual set. For the forward code R={a^M}. A nonempty difference z between two comparable stripped cores of base words is a proper prefix of one of those cores. It cannot start with a^M because that core does not. If z belongs to C*, its first factor is a proper source prefix of a base word, which is impossible by prefix-freeness of P and the fact that added extensions are strictly longer than their own base. Hence unequal base cores are never compatible. Equal stripped cores imply prefix-comparable base words and therefore the same base word. Thus precisely the pairs c,c a^M (c in B) form nontrivial compatibility classes, with H={j,j+M}, j in {0,1}; every Q word is a singleton with H={0}.

The literal internal-gap set in either orientation is exactly

    E = [0,g-1] union [M,M+h],

as furnished by the ba^i b words, bb substrings, and the long b^t a^s b^t fillers. All extensions append only a's and introduce no further internal b-to-b gap. The maximum initial a-run in the forward code is M-1.

For H={0}, the possible nonexcluded gaps s< M are g<=s<M, all completely covered by the empty suffix of a^s b. Gaps M..M+h are excluded, and no completion exists at s>=M+h+1. Consequently G_C({0})=p^(M+h+1).

For H={j,j+M}, the sum starts at j+M, and gaps up to M+h are excluded. At M+h+1<=s<2M+j use tail j+M and initial run i=s-j-M, which satisfies 2<=i<M, of a^i b; again the suffix is empty. At s>=2M+j no candidate has a sufficiently long initial run. Hence G_C({j,j+M})=p^(2M+j).

Let S=sum_{c in B} mu(c) and T=sum_{c in Q} mu(c). By finite geometric series,

    S=1-(1+q)p^h-q^t,
    T=p^h-p^M+q(p^h-p^g)+q^(2t-1)p^M(1-p^(h+1)).

In particular S>=1/2 for t>=4 at p=2/3, 0<=T<=(1+q)p^h, and U(C)=S+T (the extensions add no cylinder to the union). The Kraft deficit is exactly

    delta=q^t+q p^g+(1+q)p^(M+h)+p^M q^t
          -q^(2t-1)p^M(1-p^(h+1)),

and delta/q^t->1. It is positive by UD with no pure-a word, or directly from this formula. Thus the counterfamily is near-complete, not a fixed-slack artifact.

For each selected pair, the source masses are mu(c) and p^M mu(c). Its two weighted terms in the certificate have the common denominator p^j rho(j)+p^(j+M)rho(j+M), so their sum before U-normalization is exactly mu(c) p^-j G_C({j,j+M})=mu(c)p^(2M), independent of rho. Each unselected singleton contributes mu(c)p^(M+h+1). This proves the exact forward formula

    Bhat_rho(C) = [S p^(2M)+T p^(M+h+1)]/(S+T).

Using the bounds on S,T and K=M+h+2t gives the first claimed estimate.

## 4. Reverse neighborhood coverage

In the reversed dictionary, call the reversals of all words of P except the long fillers the regular base words. Every such word's exact compatibility neighborhood contains the whole set [2,M-1] of tail lengths.

To prove this claim, the reversed words b a^i for 2<=i<M are all present, with common stripped core b. The reverse SP residuals contain a (cancel b a^2 against b a^3), b (cancel a b^2 against a b^3, present since t>=4), ba (cancel residual a against aba), and ab (cancel residual b against bab). We need only these four explicit residual paths, not a characterization of the entire reverse closure.

The remaining regular base words and their stripped-core differences relative to core b are as follows:

* aba has core ab, difference a; bba has core bb, difference b.
* ba^i b for 1<=i<g has difference ba^i, in the residual set when i=1 and a source word b a^i when 2<=i<g<M.
* a b^j for 2<=j<t has difference a b^(j-1), in the residual set for j=2 and a source word for j>=3.

All these differences lie in the exact reverse root-extension language (epsilon union R_rev)(C^rev)*. This proves pairwise compatibility with every b a^i, giving the asserted containment. No assertion that all these pair witnesses necessarily realize one actual root chain is required or made.

For any H containing [2,M-1], we now show G_(C^rev)(H)<=p^(2M+1). The sum starts at least at M-1. At s=M-1 use tail M-2 and the initial run of length one of aba and abb=a b^2, both present in the reversed dictionary. Their suffixes after the first b are respectively a and b, so their cylinders cover the entire continuation space. At M<=s<=M+h all gaps are excluded by E. At M+h+1<=s<=2M, use tail s-M-1 (in [h,M-1]) and the two reversed selected extensions a^(M+1)b a and a^(M+1)b b, from the original selected aba and bba. The first-b suffixes a and b again give Gamma=1. These intervals exhaust every contributing s<=2M. Higher gaps contribute at most their geometric total p^(2M+1), proving the claim, even when H has additional larger entries.

For every H, including the neighborhoods of the reverse long fillers and reverse extensions, there is the weaker bound G_(C^rev)(H)<=p^g, since all s<g are excluded by E. This is the reason for the extra unselected ba^i b spine from h to g-1. Those extra words have small forward mass but their reverse cores remain compatible with the b-tail family. The long fillers use t b's at each end, in a prefix branch reserved by omitting b^t a. They and the reversed extensions have exponentially small mass even after dividing by their own trailing-run factor.

## 5. Uniform bound over all reverse weights

For every source word c, the denominator of its summand includes p^j_c rho(j_c). Consequently its summand before U-normalization is at most mu(c)p^-j_c G(J_R(c)), regardless of rho. The sum of mu(c)p^-j_c over any subset of base words is at most their number (it is the sum of probabilities of the stripped cores). For the regular reverse base words use their improved gap bound p^(2M+1), and bound the count by n.

Every reversed extension is a^M v where v is a reversed selected base word. Its tail is exactly the tail of v, so mu(c)p^-j_c<=p^M. Every reversed long filler has tail zero and probability<=p^M. Using at most n words in each of these two exceptional classes and the bound p^g gives

    Bhat_rho(C^rev) <= n[p^(2M+1)+2p^(M+g)] / U(C^rev).

The reverse dictionary contains b a^2 and a b^2, which start with distinct letters and have probabilities p^2q and pq^2. Therefore U(C^rev)>=pq. With K=22t, M=16t, g=8t, the exponents 2M+1-K=10t+1 and M+g-K=2t prove the second bound.

The forward and reverse bounds, multiplied by n=38t-5, both tend to zero. Since they hold for every positive rho, the supremum (even separate optimization in the two orientations) has the same limit. This proves the theorem.

## 6. Consequence for the research frontier

The earlier uniform-cutoff certificate failed in both orientations; the earlier global missing-factor refinement repaired that example but had a known one-orientation barrier. This family closes the remaining proposed best-orientation rescue for **the J_R-neighborhood adaptive certificate with globally excluded internal gaps**, even with exact literal completion unions and empty-root normalization. It is not a failure of all possible root-chain arguments. In particular a certificate which retains the actual joint root context and only excludes internal gaps attainable in that context is not bounded above by the expressions here. The positive atom/two-gap pressure, short-cardinality carries, and actual-UD marker reserve remain separate live questions. Do not spend another lane tuning rho or picking a reversal of this certificate in hopes of a universal normalized 1/n lower bound.

The family itself is exactly prefixifiable; it provides no lower bound on the actual short or marker cardinality. Its deficit is of order q^t, whereas p^K is much smaller. This is a genuine literal obstruction to the proposed mathematical proof route rather than a scalar non-UD relaxation, and supports narrowing issue #4203 without closing its original question.

## 7. Exact replay and formal support

[Python](../sims/two_sided_reserve14.py), git blob e29f232b166e584e78fa4cf375359f7fabab1ee6, uses literal word sets, an independent SP closure, word-break membership of C*, exact suffix comparability, and exact rational prefix-cylinder unions. Run python two_sided_reserve14.py 12. All t=4..12 (n=147..451, K=88..264) passed, including every forward neighborhood and gap value, all reverse regular neighborhoods and bounds, exact delta and forward certificate, four positive weight functions, and the weight-independent reverse sum bound. The limit follows from the analytic estimates, not these finite diagnostics.

[Lean](../sims/TwoSidedReserve14.lean), git blob f3c17453f6e0075e682086ff6907fd31adac63d3, compiled locally under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six named declarations: the coverage/exponent arithmetic uses standard axioms only, and the abstract singleton SP-closure and no-empty-residual lemmas are axiom-free. The literal family, probability bridges, and asymptotic estimates are handwritten, not end-to-end kernel checked. Independent review and external priority remain pending; no verified-original count change.
