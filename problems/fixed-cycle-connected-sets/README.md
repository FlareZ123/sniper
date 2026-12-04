# Extremal connected sets at fixed simple-cycle count

**Status: significant analytic partial result; eventual unrestricted maximum and all equality graphs, independent review and priority pending. No verified-original increment.**

Source: Dossou-Olory–Alghafri–Gnonlonfoun, arXiv:2612.02504v1, §1.2 reproduces the earlier open problem. For connected simple graphs on n vertices with exactly d>1 simple cycles (not cyclomatic number), constructively characterize both extrema of N(G), the number of nonempty connected induced vertex sets. [Primary-source scope](resources/source.md).

## Current theorem

[Agent49 proof](im-results/eventual-maximum-agent49.md) establishes that for n>=max(2d+1,16d-7) the unrestricted maximum is 2^(n-1)+n-1+f(d). Write T_t=t(t+1)/2; repeatedly take the largest T_t no larger than remaining d, subtract it and add 2^t-1 to f(d). All maximizing graphs are cones over disjoint stars K_(1,t) and isolated vertices; t>=3 greedy choices are compulsory, while the residual budget <=5 can be partitioned freely into 1 and 3. This exceeds the known cactus maximum at d=6 and beyond whenever f(d)>d. The proof uses leaf concentration, a five-degree-two-chain bound, the cone path/cycle budget and exact greedy knapsack dominance.

The same proof establishes at most one cut vertex for EVERY maximizer at arbitrary order, without the threshold. [Diagnostic](sims/verify_eventual_maximum.py) checks the greedy rule and cone examples independently; no computational premise.

## Next obligations

Lower the linear threshold or classify all smaller orders; investigate the unrestricted minimum. Check independent mathematical reviews and external priority. Source d=2,3 and cactus cases are prior work; no new count for these overlaps.
