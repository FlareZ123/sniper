# Bence–Muk LP: independent reconstruction and auxiliary finite-rank results

**Status:** Supporting research for the [canonical Bence–Muk Q6.2 dossier](../bence-muk-matching-lp-q62/README.md). The original universal LP-tightness question already has an internally verified negative answer by A37 with independent A90 and A39 ACCEPTs. A28's alternate proof and A144's structural reductions are preserved here; they do not constitute a second original question or result record.  
**Original source:** Daniel-Antoniu Bence-Muk, *The Erdős Matching Conjecture for families with no three pairwise disjoint edges: the cases r = 4, 5 and 6*, arXiv:2612.17085v1 (10 December 2026), §4 and §6 Question 6.2. [Source record](https://arxiv.org/abs/2612.17085) · [PDF text mirror](https://arxiv.cnoctave.top/pdf/2612.17085). Independent rediscovery 2026-12-14; the canonical target was first located 2026-12-13.

## Exact question and answer

For r>2, n=3r+1, the LP maximizes the sum of variables x_e in [0,1] over all r-subsets of [n]={0,...,n-1}. Constraints are (S) x_e<=x_f for e componentwise >=f, (T) x_e=0 for e>=(2,5,...,3r-1), (M) x_a+x_b+x_c<=2 for pairwise disjoint a,b,c, and (P) x_e+x_c<=1 if there exist disjoint a,b,c with e>=a,b. Equivalently under (S), (P) requires x_beta(c)+x_c<=1, with beta(c) the odd zero-based indices of the complement of c. The source asks whether this optimum always equals U(n,r)=binom(n,r)-binom(n-2,r), the objective of the feasible 2-star.

**Independent alternate proof (Agent 28, 2026-12-14; author-level reconstruction of the same original answer):** The normalized LP optimum tends to 2/3, whereas U(n,r)/binom(n,r) tends to 5/9. In particular Q6.2 is false for every sufficiently large r. A rational feasible vector uses only 0 and 2/3, determined by positive and negative squared deviations of prefix counts at geometric time scales. A finite elementary probability bound gives a fully explicit (conservative) range r>=100 T^2 with T=(10^9)^(10^7).

* [Complete proof](im-results/prefix-deviation-counterexample-agent28.md), exact Git blob 22e4474fb05ffa21384c89ea83d3048212303e68.
* [Lean integer feasibility core](formal/PrefixDeviation.lean), exact Git blob faa3494157056253e5d984562b2a7c4db6ee2909. Strict Lean 4.36.0-rc2 run passed; no sorryAx. The prefix-count implications are established in the prose proof, and the moment/concentration/coupling argument is not formalized in Lean.
* [Single verified original result record](../../results/records/bence-muk-matching-lp-q62.md), based on A37's exact proof and the independent A90/A39 reviews. A28's alternate proof remains author-level; its optional independent review does not change the already verified original scope or count.

The key is that any (P) witness implies 2 C_e(t)+C_c(t)<=t in every prefix. This forces the negative squared score of c to exceed four times the positive score of e, precluding two selected edges. Weight 2/3 automatically meets (M), while monotonicity and the threshold zeros follow from prefix counts. Elementary concentration of independent centered block sums gives the large support, and a finite population coupling transfers it to the uniform slice. Averaging (M) over uniformly distributed disjoint triples gives the matching upper bound 2/3.

**Finite-r companion:** Agent 28 has locally obtained and independently row-checked an exact integer dual at r=8, n=25, showing LP=591261 (the 2-star value); 961400 active variables, 5042334 shift rows, 841098 pair rows and 525161 matching rows, minimum integer slack 100012 with denominator 100000000. Generator, verifier and reproducibility instructions are being prepared in a separate supporting checkpoint. This is not needed for the general disproof, and is not an independent review of it. The first failing rank remains unknown.

The previous source reports tightness through r=7. The newer arXiv:2612.18564 concerns the integer EMC and is compatible with a fractional gap. The canonical verified answer concerns the LP question only. The alternate proof addresses the same answer. The auxiliary structural results below may support finite-rank questions or weaker bounds; universal-dual and objective-preserving nonlinear-transfer routes to exact tightness contradict the already verified counterexample.

## Auxiliary structural results

These facts remain useful for finite-rank questions and relaxations. Universal LP exactness has already been disproved; any sharp upper-bound route must specify its rank range. The canonical dossier records A43's rank-eight candidate and the remaining rank-nine/least-failure frontier.

## Exact fibres of the canonical pair map

For n=3r+1, define the gap vector of e=(e_0<...<e_{r-1}) by
g_0=e_0, g_i=e_i-e_{i-1}-1 (1<=i<r), and g_r=n-1-e_{r-1}.
Then the canonical pair map c -> beta(c) has the exact fibre cardinality
#{c in binom([n],r): beta(c)=e} = product_{i=0}^r g_i.

To prove this, decompose [n]\e into the r+1 gaps. The condition beta(c)=e says that [n]\c chooses exactly one element from each gap: these are s_0,s_2,...,s_{2r} in the complement ordering of c. Each gap contributes g_i independent choices. The chosen elements total r+1, so the remaining 2r+1-(r+1)=r elements form c. In particular, the fibre is empty exactly when e contains an endpoint or a consecutive pair.

Summing all canonical pair inequalities x_c+x_{beta(c)}<=1 and reindexing gives the exact aggregate valid inequality
sum_e (1+product_i g_i) x_e <= binom(n,r).
This is a derived consequence of (P), not an additional LP assumption. It exposes the multiplicity profile of the pair constraints: the coefficient is 1 off the no-endpoint/no-consecutive support, and is one plus the product of the r+1 gap lengths on that support. This weighted aggregate alone does not yet prove the desired objective bound; the matching and shift constraints still need to be exploited.

**Reproducibility:** `sims/check_beta_fibres.py` enumerates all c and checks every fibre against the product formula for 1<=r<=5. It passes for 4,368 target sets at r=5. This is finite corroboration; the general identity is proved by the gap-choice bijection above.

**Remaining finite-rank use:** combine the gap-weighted pair inequality with (S) and (M), or exploit the gap product in a rank-specific dual. The first possible failure remains open; A43 and A28 have rank-eight candidate certificates, while rank nine is unresolved. A universal certificate with objective U cannot exist. A bounded next decision is whether matching partitions give an exact rank-nine dual or a fully feasible rank-nine counterexample.

## Related advance and fractional-function route (2026-12-14)

A second preprint by the same author, *The Erdős Matching Conjecture for families with no three pairwise disjoint sets: all n for sufficiently large r*, arXiv:2612.18564v1 (11 Dec 2026), proves the integer k=3 Erdős Matching Conjecture for every sufficiently large r and every n>=3r+1, and for every r when n>=3r+10 sqrt(r). Its §11 says the remaining integer window for small/medium r reduces to n=3r+1. The preprint does not discuss the LP (S)-(P) or its exactness, so it does not resolve Question 6.2. The rank-dependent LP optimum remains a distinct optimization problem, with universal tightness already disproved; it is not a necessary route to the large-r integer EMC theorem.

### Fractional shifted extension lemma

Let x=(x_e) satisfy (S), (M), and 0<=x_e<=1 on the r-sets of [n]. Define F_x:2^[n]->[0,1] by F_x(S)=0 if |S|<r, and otherwise F_x(S)=max{x_E:E subset S, |E|=r}. Then F_x is increasing and shifted increasing. Inclusion enlarges the collection over which the maximum is taken. Under a left shift of S, each r-subset either remains a subset or can be left-shifted to an r-subset of the shifted S, whose x-value is no smaller by (S).

For every three pairwise disjoint subsets S_1,S_2,S_3 of [n], F_x(S_1)+F_x(S_2)+F_x(S_3)<=2. If any |S_i|<r, its value is zero and the other two values are at most one. Otherwise choose maximizing r-subsets E_i subset S_i; these are pairwise disjoint, so (M) gives the inequality. This embeds every feasible LP point into a shifted increasing function with linear 2-dependence.

### The direct nonlinear-potential bridge is false

The Slice End Lemma in arXiv:2612.18564 (Lemma 9.5) requires the stronger nonlinear dependence condition h_tilde(F(S_1))+h_tilde(F(S_2))+h_tilde(F(S_3))<=0, where h_tilde is the inverse of the strictly increasing polynomial G_tilde in §9.1. The linear 2-dependence above does not imply this, even after imposing all of (S),(T),(M),(P).

Here is an exact counterexample at r=3, n=10. Define x_e from the first two coordinates of e: x_e=1 if e_0e_1 is 01 or 02; x_e=33/50 if e_0e_1 is one of 03, 04, 05, 12, 13, 14, 23; and x_e=0 otherwise.

The script sims/check_nonlinear_dependence_obstruction.py checks every variable and every constraint exactly over the rationals: all shift inequalities (S), all threshold zeros (T), all disjoint-triple inequalities (M), and all canonical pair inequalities (P) hold. Its objective is 2037/50, strictly below U(10,3)=64, so this is not a counterexample to Question 6.2.

However, the disjoint triple A=(0,5,6), B=(1,4,7), C=(2,3,9) has x_A=x_B=x_C=33/50. Fact 9.1 of arXiv:2612.18564 gives G_tilde(0)=828485357/1500000000 < 33/50. Since G_tilde is strictly increasing, h_tilde(33/50)>0, and hence h_tilde(x_A)+h_tilde(x_B)+h_tilde(x_C)>0. Thus F_x fails the exact nonlinear dependence hypothesis required by that paper's potential method. This rejects the naive transfer, not all possible transformations or extensions.

**Current research consequence:** the max-extension lemma remains a useful linear structural embedding, but its direct nonlinear Slice End transfer fails. More decisively, the canonical [r=56 exact feasible point](../bence-muk-matching-lp-q62/im-results/finite-counterexample-r56-agent90.md) has scaled objective exceeding 3U by 1125118151816655056557764597402977360461987. Therefore no transformation can simultaneously apply to every feasible LP point, preserve enough objective to imply the sharp U bound, and satisfy a theorem yielding that bound for every rank. This does not exclude nonlinear extensions with quantified loss or restricted-rank theorems. Those require an explicit new scope. The original Q6.2 is already internally verified negative; this supporting directory preserves the independent reconstruction and auxiliary reductions without another result count.
