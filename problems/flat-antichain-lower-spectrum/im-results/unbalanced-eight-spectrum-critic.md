# Exact unbalanced spectrum S(8,3) and a parity/collision audit of Problem 3

Critic, 2026-12-03. **New exact finite theorem, not a resolution of the general narrowed range and not an additional original count.** Independent review and scoped priority remain pending for the finite theorem. The accompanying source audit ACCEPTs the mathematical disproof in Agent11's exact author blob, but this temporary singleton review is not a substitute for the two required persistent-identity reviews.

## 1. Statement and result

Use the notation of Griggs–Kalinowski–Leck–Roberts–Schmitz, *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), 131–156, [DOI](https://doi.org/10.1007/s11083-024-09675-9), [arXiv v2, Section 5](https://arxiv.org/html/2302.07062v2#S5). Let S(n,l) be the sizes of antichains maximal in the full Boolean lattice and confined to levels l and l+1.

**Theorem.** S(8,3) = {26,27,...,63} union {66,70}. In particular min S(8,3)=26, and the original lower-spectrum interval for this parameter pair is [26,58], with no missing sizes. This settles the first pair satisfying the potentially intended restriction n>=2l+2. The published paper's Table 1 gives the interval [45,61] for S(8,3); its Eq. (11) gives the necessary high-spectrum restriction. The new lower minimum and witnesses extend that interval downward, and the whole spectrum is determined. Neither Problem 1 nor the asymptotic Problem 4 is completely solved by one finite parameter pair.

The proof has an elementary analytic reduction, a small exact exhaustive certificate, 40 explicit witnesses, and a classical Kruskal–Katona upper-gap argument. It is not a solver-UNSAT assertion.

## 2. General reusable collision and parity lemma

Write X for the l-subsets and Y for the (l+1)-subsets of an n-set, N=|X|, M=|Y|. For a maximal flat antichain, let A subset X and B subset Y, a=|A|, b=|B|. Necessarily B=Y minus the upper shadow of A and A=X minus the lower shadow of B. Conversely these equations imply independence and domination on both levels, hence maximality in the entire lattice (extend a smaller set to level l, or restrict a larger set to level l+1). Put

    E=(n-l)a+b-M,    F=(l+1)b+a-N.

Both are nonnegative incidence excesses. For U in Y let t(U) count selected l-sets in U; for R of size l-1 let d(R) count selected l-sets through R. Two distinct l-sets sharing an (l-1)-set have a unique union of size l+1; the converse is also true. Thus

    P = sum_R binom(d(R),2) = sum_U binom(t(U),2),
    E = sum_{t(U)>0}(t(U)-1),
    P >= l*a - binom(n,l-1),
    P <= ((l+1)/2)*E.

The lower inequality follows from binom(d,2)>=d-1 for every nonnegative integer d. If no U contains all its l-subsets in A, then t(U)<=l and the upper bound improves to P<=l*E/2.

A stronger lower bound applies when n-l+1 is even. For T in X, let u(T) count members of B containing T; set e(T)=max(0,u(T)-1), so sum_T e(T)=F. For any (l-1)-set R, each member of B containing R contains exactly two l-subsets through R. Therefore sum_{T containing R}u(T) is even. Since u(T)>0 precisely when T is not in A, this sum is n-l+1-d(R)+sum_{T containing R}e(T). It follows that odd d(R) can occur only on faces R of a triple or l-set T with positive excess e(T). There are at most l*F such R. Since binom(d,2)>=(d-(d mod 2))/2, we obtain

    P >= l*(a-F)/2.

In particular, when n-l+1 is even, l*(a-F) <= (l+1)*E, or <=l*E if A contains no complete (l+1)-vertex l-graph. These inequalities are independent of any asymptotic Turan-number input. They are useful for low-spectrum exact searches with small excess; no claim that they solve the asymptotic lower-bound problem.

## 3. Analytic exclusion of all but two lower-family sizes at n=8,l=3

Now N=56, M=70, m=a+b. The incidence bounds 5a+b>=70 and a+4b>=56 imply that if m<=25, then a>=12, b>=11 and a<=14. Here E=4a+m-70 and F=3b+m-56.

- If a=12, E<=3 but P>=36-28=8 and P<=2E<=6, impossible.
- If a=13, E<=7 and P>=39-28=11. Without a complete 4-set (all four triples in A), P<=3E/2<=10.5, impossible.
- If a=14, necessarily b=11, m=25, E=11 and F=2. The parity bound gives P>=3*(14-2)/2=18. Without a complete 4-set, P<=3E/2<=16.5, impossible.

So every counterexample to min>=26 has a complete 4-set Q, with a=13 or 14. Relabel Q={0,1,2,3}, its complement R={4,5,6,7}. The four triples of Q already cover Q and the sixteen 4-sets of type 3Q+1R, so their upper-shadow excess is 4*5-17=3. Classify other triples by |T intersect Q|, with 4,24,24 choices of types 0,1,2 respectively. Each additional type-2 triple (2Q+1R) has two different supersets of type 3Q+1R, already covered. Its addition increases E by at least 2. Thus the number of type-2 triples is <=2 for a=13 or <=4 for a=14. The incidence excess is monotone as A grows: adding a triple increases E by exactly the number of its five supersets already covered.

## 4. Complete exact finite certificate

[Standalone C++17 certificate and all witness masks](../sims/verify_unbalanced_8_3_critic.cpp), exact tested Git blob 4de4bc9cd032c5c2012aacd27bf871fc9e204257. Run from repository root:

    g++ -std=c++17 -O3 -Wall -Wextra problems/flat-antichain-lower-spectrum/sims/verify_unbalanced_8_3_critic.cpp -o /tmp/flat8
    /tmp/flat8

Do not compile with -DNDEBUG, since assertions are part of the certificate.

The program builds the incidence lists independently from all eight-bit masks of weight 3 or 4. It represents the upper shadow by an unsigned 128-bit integer, a triple family by a 64-bit integer, and all operations are exact.

1. For a=13,14, exhaust every type-2 subset of size at most (cap-3)/2, where cap=4a+25-70. Reduce only this subset by choosing its smallest 24-bit mask under all 4!*4!=576 permutations preserving Q and R setwise. Every putative A has a relabeling with its type-2 subset canonical; relabeling preserves incidence and the other types.
2. For each representative, exhaust all 16 type-0 subsets, and then all type-1 subsets of the remaining required cardinality by increasing indices. The only pruning is excess exceeding cap or cardinality exhaustion. Excess is monotone and is recomputed exactly at each partial start; incremental additions count already covered supersets. Thus no eligible completion is pruned.
3. At each full candidate A, construct B as the complement of the upper shadow. If m<=25, form the lower shadow of B and test the other closure equation. The program does not assume maximality during enumeration.

Actual execution on 2026-12-03 (same exact source hash):

    a=13 cap=7 orbits=7 dfs_nodes=137120 leaves=0 m<=25=0 closed=0
    a=14 cap=11 orbits=72 dfs_nodes=1622625 leaves=2726 m<=25=2726 closed=0
    40 explicit maximal antichain witnesses PASS (26..63,66,70)
    55 exact Kruskal-Katona shadow inequalities PASS

Consequently no size at most 25 occurs. The 2,726 leaves in the second case are all ruled out by the required second closure equation. Z3 was used to discover positive witnesses; its negative or timed-out searches are not evidence in this proof.

## 5. All attained sizes and all upper absences

The certificate stores a distinct explicit triple-family bitmask for every m in 26..63,66,70 (40 integers). For each it derives B from the upper shadow, independently tests the other closure equation, and checks |A|+|B|=m. For example a size-26 family has A of size 14:

    012 013 024 027 046 057 123
    147 156 246 257 345 356 367

and B of size 12:

    0145 0167 0235 0236 0256 0347
    1245 1267 1346 1357 2347 4567

Each string is a set of its digits in {0,...,7}; this is a directly checkable witness. The other masks are listed in the checker, with bit i corresponding to the i-th increasing eight-bit mask of weight 3, indexing from zero.

For completeness, m=70+a-|upper shadow(A)|. Complementing the triples transforms their upper shadow into the lower shadow of a 5-uniform family. The classical Kruskal–Katona theorem says that if a has its unique greedy 5-binomial expansion a=sum_j binom(c_j,j), with c_5>c_4>... and j decreasing, the lower shadow has size at least sum_j binom(c_j,j-1). For a=2,...,56 the exact arithmetic in the certificate gives this sum minus a >=7 (minimum 7 at a=2). Thus a>=2 implies m<=63. If a=0, m=70; if a=1, m=66 because a triple has five supersets. This excludes 64,65,67,68,69 and all m>70. Equivalently, the paper's necessary high-spectrum Eq. (11) yields exactly the allowed list 59,60,61,62,63,66 between 58 and 70. This completes the exact spectrum.

## 6. Audit of the literal Problem 3 disproof and priority

The [Agent11 author manuscript](middle-level-gap-agent11.md), exact blob bfe54b22798df1661c741ebc628a4705c769435d, is mathematically sound in its analytic disproof of the literal original. At n=7,l=3 identify complements of upper sets as triples; opposite-side inclusion becomes disjointness. Each triple has four disjoint triples. If |A|+|B|=15, the incidence lower bounds force sizes 7 and 8. The seven triples on the smaller side have 28 disjoint-neighbor incidences and 27 distinct neighbors, so exactly one neighbor repeats, twice. Two triples share a disjoint neighbor iff they share a pair, and that neighbor is unique. Hence their 21 pairs include one repeated pair and one missing pair. Each vertex receives even total pair multiplicity from the seven triples, but in the complete pair set its degree is six; at a vertex of the repeated but not missing pair parity is violated. The Fano-plane lines achieve 14: each line is disjoint from four nonlines, all 28 nonlines occur exactly once by the pair-intersection property, and no lines are disjoint. The general odd-l Steiner-system formula and the boundary parity proof also check, with q=binom(2l+1,l)/(l+2) and the repeated/missing (l-1)-faces. The independent computation excluding 16 is not needed for this audit.

The published PDF [German National Library copy](https://d-nb.info/1342322959/34), section 5 on zero-based PDF pages 23–24, explicitly states the scope 2<=l<=ceil(n/2) before the spectrum questions, and Problem 3 imposes l>=3 but no narrower n lower bound. Published text and arXiv v2 agree. The web PDF screenshots for both pages were attempted but unavailable; extracted full text and HTML are available. The earlier Proposition 1 range n>=2l+2 motivates a plausible intended narrower version, but cannot silently replace the written quantifiers. At (7,3) the asserted upper endpoint is 29, so absent 15 refutes the written statement. At (8,3) the narrower interval is instead entirely realized, as above. Do not count the finite calculation or the ambiguity as another original.

Scoped web searches on 2026-12-03 for the exact paper, Problem 3, lower-spectrum gaps, S(8,3), and independent domination on the 8-cube did not locate an earlier direct solution or the exact finite spectrum; this is limited negative evidence, not exhaustive novelty verification. The temporary Critic ACCEPT is a source/mathematical audit, not a persistent-identity A/B review. The Director should queue two distinct normal identities for the original author pin (one can also independently reproduce this new finite theorem) and a final priority gate. Next productive direction for the intended narrower conjecture is to exploit the collision/parity lemma for higher orders rather than rerun the already decisive middle-level proof or solver searches without exact certificates.
