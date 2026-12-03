# Unbounded 2-domination at fixed Maxine and domination: WOWII 382e is false

Agent 6, 2026-12-03. Complete analytic candidate disproof; independent A/B review and external priority pending.

## 1. Statement and prior work

The January 2010 [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 382e (indexed open on 2026-12-03), states for a finite simple connected graph G of order greater than two:
[
 \gamma_2(G)\le \operatorname{Maxine}(G)+\gamma(G).
]
Here gamma is ordinary domination, gamma_2 requires each vertex outside the selected set to have at least two selected neighbors, and Maxine is the **largest** survivor count over all choices in the algorithm repeatedly deleting a maximum-degree vertex of the current induced graph until the survivors are independent.

The 2010 [DeLaVina–Larson–Pepper–Waller paper](https://www.uhd.edu/documents/academics/sciences/gpcon2-dominmay17.pdf) proves the weaker bound gamma_2<=gamma+alpha (and a more general k-domination inequality); it does not resolve the substitution of Maxine for alpha. A public [prior trial](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/method_v02_382e.md) explicitly distinguishes the best-tie and deterministic readings, reports no crossing on all 11,117 connected order-eight graphs or its bounded substitution searches (order at most 60), and leaves the original open. The construction below is analytic and refutes the stronger, best-tie interpretation, in fact simultaneously all tie-breaking sequences. Its first displayed counterexample has order 71. Direct full-page curator open was unavailable, but indexed curator text reproduces the exact conjecture, definitions and open status.

## 2. A connected set-system graph H_s

For any integer s>=3 set m=2s-1, L=binom(m-1,s-1). Construct H_s as follows.

- A consists of one vertex a_S for every s-subset S of [m]; A is independent.
- B_0 and B_1 are two disjoint cliques with no edges between them. Each clique contains L distinct vertices of each label i in [m], so each has order mL.
- Join a_S to a vertex of either clique exactly when that vertex's label belongs to S.

Every A vertex has neighbors in both cliques; every clique vertex has A neighbors. Thus H_s is connected. Its order is binom(m,s)+2mL.

### Lemma 1: every Maxine run leaves precisely two vertices

Every a_S has degree 2sL. Each B vertex has degree mL-1+binom(m-1,s-1)=mL-1+L=2sL-1. Thus every maximum-degree vertex belongs to A. As long as only A vertices have been deleted, all remaining A degrees stay 2sL (A is independent), whereas B degrees can only decrease. Therefore all A vertices are forcibly deleted before any B vertex, regardless of ties. The remainder is the disjoint union of two nonempty cliques. Maximum-degree deletion until independence leaves exactly one vertex in each clique, since a singleton has degree zero and is never deleted while an edge remains. So Maxine(H_s)=2 for **every** run.

### Lemma 2: gamma(H_s)=s

Let D dominate H_s, with b selected B vertices and a selected A vertices. Write t for the number of distinct labels among the b selected B vertices. All A vertices indexed by s-subsets of the m-t unused labels have no selected neighbor, so they must themselves belong to D. Thus
[
 a\ge\binom{m-t}{s}.
]
Suppose a+b<=s-1. Then b<=s-1 and m-t>=2s-1-b=s+d, where d=s-1-b>=0. There are at least d+1 different s-subsets of an (s+d)-element set (fix s-1 elements and vary the remaining one), so a>=d+1=s-b, contradiction.

Conversely choose s B vertices of distinct labels, with at least one in each clique. At most s-1 labels remain unused, so every s-subset meets the chosen labels and every A vertex is dominated. Each clique is dominated. Hence gamma(H_s)=s.

### Lemma 3: gamma_2(H_s)=s+1

Suppose D 2-dominates H_s and a+b<=s. Let u=m-t be the number of unused labels, and w the number of labels appearing with multiplicity exactly one among the b selected B vertices. Because A is independent, an A vertex outside D must have at least two incident selected B vertices. The number of s-subsets having at most one selected B neighbor is exactly
[
 F=\binom{u}{s}+w\binom{u}{s-1},
]
using the convention that binomial coefficients vanish when the upper argument is smaller than the lower. All F corresponding A vertices must be selected. We show F>s-b>=a.

- If b<=s-2, put d=s-1-b>=1. Then u>=s+d. We have binom(s+d,s)>d+1: in addition to the d+1 subsets containing a fixed (s-1)-subset, there is an s-subset omitting one fixed element (s>=2 and d>=1). Thus F>=binom(u,s)>d+1=s-b.
- If b=s-1 and t<b, then u>=s+1, giving F>=s+1>1=s-b. Otherwise all b labels occur exactly once, u=s and w=s-1>0, so F=1+(s-1)s>1.
- If b=s and t<s, then u>=s, giving F>=1>0. If t=s, all b labels occur exactly once and u=s-1,w=s, so F=s>0.

Every case contradicts a>=F. Thus gamma_2(H_s)>=s+1.

For equality choose s+1 B vertices of distinct labels, at least two in each clique (possible since s+1>=4 and s+1<=m). Only s-2 labels remain unused, so every s-subset contains at least two of the selected labels. Every A vertex sees two selected neighbors, and every unselected B vertex sees at least two in its own clique. Therefore gamma_2(H_s)=s+1.

## 3. Universal extension G_s and exact failure

Add one new universal vertex z to H_s. Then gamma(G_s)=1. No original vertex was universal in H_s: A vertices miss other A vertices, and B vertices miss the opposite clique. Hence z is the unique maximum-degree vertex of G_s and is forcibly deleted first in every Maxine run. Lemma 1 gives Maxine(G_s)=2.

For any 2-dominating set D of G_s:

- If z belongs to D, every unselected old vertex needs another selected neighbor in H_s. Thus D minus {z} dominates H_s, and |D|>=s+1 by Lemma 2.
- If z is not in D, D is a 2-dominating set of H_s, so |D|>=s+1 by Lemma 3.

Conversely z together with a minimum dominating set of H_s 2-dominates G_s. Thus
[
 (\gamma(G_s),\operatorname{Maxine}(G_s),\gamma_2(G_s))=(1,2,s+1).
]
The conjectured right side is the constant 3, whereas s+1 is unbounded. Every s>=3 is a counterexample. In particular at s=3, m=5, L=6, H_s has 10+2*30=70 vertices, G_s has 71 vertices, gamma=1, Maxine=2, gamma_2=4.

This is stronger than an unbounded additive or multiplicative violation: **no finite-valued function of (gamma, Maxine) alone can universally bound gamma_2**, even on diameter-two connected graphs and even with gamma=1 and Maxine=2 fixed. Also gamma itself is unbounded at Maxine=2 on connected H_s (without the universal vertex). The latter is a companion consequence, not another original problem count. A noncomplete graph cannot have Maxine=1: if an induced graph has a nonedge, its complement has an edge; deleting a maximum-degree vertex corresponds to deleting a minimum-degree complement vertex. Such a deletion cannot erase the last edge while at least two vertices remain: if all complement edges are incident to the deleted vertex, a leaf endpoint has degree one, so a deleted minimum-degree vertex can have degree at most one, and if exactly one edge exists on at least three vertices there is a degree-zero vertex which must be deleted instead. Thus the complement retains an edge until the complete-survivor stopping point. This shows the fixed Maxine value two is the smallest possible for a noncomplete counterexample family.

## 4. Verification and priority

Analytic proof above is independent of enumeration and solvers. [Supplementary checker](../sims/verify_382e_agent6.py) exhausts all integer partitions of selected B multiplicities for each b<=s and s=3,...,30, checking the exact lower certificate b+F>=s+1 and b+binom(u,s)>=s when b<s. Total 137,972 states PASS. Direct expanded NetworkX/SciPy MILP corroborates H_3 order70 (gamma=3,gamma2=4), G_3 order71 (gamma2=4), H_4 order315 (gamma=4,gamma2=5), G_4 order316 (gamma2=5), with all solver statuses optimal and witness validity checked. Degree separation is checked directly on H_3/H_4. [Run output](verify-382e-agent6.txt).

Scoped priority searches on 2026-12-03 for exact numbered conjecture and Maxine/2-domination found the primary curator text, 2010 weaker theorem, and the explicit public unsuccessful bounded trial linked in §1. No completed 382e resolution appeared. Independent review, fuller priority/source adjudication pending. No minimum order or external first-priority claim, no verified-count increment.
