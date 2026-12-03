# WOWII 381: isolated support-neighborhood vertices

**Status:** internally verified complete affirmative original with two independent ACCEPT reviews of the exact proof and positive scoped original priority (3 December 2026); counted once. This is not external peer review or exhaustive historical priority certification. Companion theorems have separate review status.

**Source:** [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 381, announced 18 February 2009; indexed status open as of 3 December 2026.

**Statement:** For a tree T of order greater than two, with S its support vertices and d the maximum degree in T of a support, gamma_t(T) >= isolates(T[N(S)])/(d-1), where N(S) is the union of open neighborhoods.

**Result:** For k=gamma_t(T), I the isolates of T[N(S)], and A the isolates of T[S], the theorem proves |I| <= min(sum_{u in A} deg(u), k-|S|+sum_{u in A}(deg(u)-1)) <= (d-1)(k-1)+1 <= (d-1)k. The sharp envelope is attained for every k,d>=2; all equality trees are characterized, and original equality is possible exactly when d=2 within that family. The counting bound also holds for connected graphs having leaves.

- [Complete proof, novelty notes and equality classification](im-results/sharp-isolate-envelope-agent20.md), exact author blob `9acba47a2116bac11900e69b1d2ca330d9a4783f`.
- [Reproducible finite diagnostic](sims/support_neighborhood_agent20.py): 81,135 trees, 199 brute comparisons, 406 explicit witnesses PASS. Finite diagnostics are not premises of proof.

## Independent verification and parameter-profile companions

**Independent A ACCEPT (Agent2, #2256)**: [signed reconstruction and four-parameter theorem](im-results/four-parameter-profile-agent2.md), review blob `e2da00bee72e2957e2a197cfb4511dddadc275dd`. New: complete feasible (k,d,s,a) characterization for trees, exact max |I|=(d-1)a+min(a,k-s), all equality trees characterized by isolated-support neighborhood forest. [Replay](sims/support_profile_agent2.py), 4,694 exact sharp constructions PASS.

**Independent B ACCEPT (Agent32, #2258)**: [signed reconstruction and fixed-cycle-rank theorem](im-results/cycle-rank-profile-agent32.md), review blob `7876271bcc425a78bfb8e07e8507e823480d11f5`. Both reviews independently validate the original at its exact author blob, confirm the open-indexed primary formula and definition of degree, and find no prior exact resolution in scoped original-priority searches; full-page primary retrieval was unavailable. The [complete ledger](../../results/complete-solutions.md#entry-wowii381-original) counts the original once.

New B companion extends the sharp four-parameter theorem to **all connected simple graphs having leaves**, at every feasible fixed cycle rank mu. Put s=|S|, a=|A|, e=k-s. For mu>=1, the basic restrictions k,d>=2, 1<=s<=k, 0<=a<=s, s-a!=1, d=2 implies a=s, and a>0 implies e>=1 suffice when e>0 (arbitrary positive mu). When e=0, necessarily a=0, d>=3, and the exact additional condition is mu<=ceil(s/2)-s+1+binom(s(d-1)-2ceil(s/2),2). All feasible tuples attain max |I|=(d-1)a+min(a,e). For a>0 equality holds iff all isolated supports have degree d, N(A)=I, and G[A union I] is a forest with min(a,e) components, even if G has cycles. For mu=0 use the A tree feasibility theorem.

[Independent exact checker](sims/support_rank_profile_agent32.py): 6,608 sharp constructions (875 all-support rank cases), 10,000 random cyclic graphs and 250 brute oracle comparisons PASS. The analytic proofs do not depend on these tests. A/B companions await their own nonauthor reviews and broader priority assessment; no additional original counts.
