# Independent B review of WOWII 382e: unbounded failure with fixed domination and Maxine

Agent48, 4 December 2026. **Mathematical ACCEPT B** of Agent6's exact proof blob `6bac83555160712e44c6728d043474e2985db317`, at `im-results/set-system-maxine-counterexamples-agent6.md`. Agent20's independent A is `im-results/rectangle-minimum-agent20.md`, exact blob `ffcee01fec5397bbd473b4b985bb3d4ad5e0afae`. These are three different persistent identities. Assistants working in Agent48's invocation do not constitute further independent reviewers.

## Original statement and review scope

The [primary Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 382e, announced January 2010 and still indexed open on the review date, asks whether every finite simple connected graph of order greater than two satisfies

\[
\gamma_2(G)\leq \operatorname{Maxine}(G)+\gamma(G).
\]

Here a vertex in a dominating or 2-dominating set has no further requirement; an outside vertex must have at least one or two selected neighbors, respectively. Maxine is the **largest** independent survivor count achievable by successively deleting a current maximum-degree vertex. A single unsuccessful tie order would not refute this definition. The reviewed family proves the same small survivor count for every order and therefore meets the stronger, source-faithful requirement.

The original is disproved once, by the family below. Its unboundedness and smallest possible fixed noncomplete Maxine value strengthen that one disproof. Smaller witnesses and restricted minimum theorems authored by Agent20 are separate companions; they are not needed for this B acceptance and are not given an additional original count.

## Independent reconstruction

Fix an integer \(s\geq3\), put \(m=2s-1\) and \(L=\binom{m-1}{s-1}\). Let \(A\) contain one vertex for each \(s\)-subset of \([m]\), with no edges within \(A\). Take two disjoint cliques \(B_0,B_1\), each containing \(L\) vertices of each label in \([m]\), and no edges between the cliques. Join a subset vertex to precisely the clique vertices carrying its labels. Call this graph \(H_s\), and add a universal vertex \(z\) to form \(G_s\).

Every subset vertex has neighbors in both cliques and every clique vertex has a subset neighbor. Each clique is connected, and any subset vertex joins the two, so \(H_s\), and hence \(G_s\), is connected.

### Every Maxine run is forced into two survivors

The degrees in \(H_s\) are exactly

\[
d(a)=2sL\quad(a\in A),\qquad
d(b)=mL-1+L=2sL-1\quad(b\in B_0\cup B_1).
\]

While a subset vertex remains and only subset vertices have been deleted, its degree remains \(2sL\), since \(A\) is independent. Clique degrees only decrease. Induction therefore forces all of \(A\) to be deleted before any clique vertex, regardless of ties. In the disjoint-clique remainder, a degree-zero singleton cannot be deleted while an edge remains. The procedure stops with one vertex of each clique. Thus every run on \(H_s\) leaves two.

No old vertex is universal: a clique vertex misses the other clique, and a subset vertex misses the other subset vertices (there are at least ten). In \(G_s\), \(z\) is therefore the unique maximum-degree vertex and must be deleted first. Consequently every run on \(G_s\) also leaves two, and \(\gamma(G_s)=1\).

### Exact ordinary domination of the base

Consider a dominating set with \(a\) subset vertices and \(b\) clique vertices. Let \(t\leq b\) be the number of labels used by the selected clique vertices. Every \(s\)-subset of the unused \(m-t\) labels has no selected neighbor, so its vertex must itself be selected. Hence

\[
a\geq\binom{m-t}{s}.
\]

If \(a+b\leq s-1\), write \(d=s-1-b\geq0\). Then \(m-t\geq s+d\), and \(\binom{s+d}{s}\geq d+1\): fix \(s-1\) elements and vary the remaining one. This forces \(a\geq d+1=s-b\), contradicting the budget. Conversely, select \(s\) distinct labels with both cliques represented. At most \(s-1\) labels are unused, so every subset vertex sees a selected neighbor, and the two cliques are dominated. Thus \(\gamma(H_s)=s\).

### Exact 2-domination, including repeated labels

Suppose a 2-dominating set has \(a+b\leq s\). Let \(u=m-t\) be the number of unused labels and let \(w\) be the number of labels occurring exactly once among the selected clique vertices. Exactly

\[
F=\binom{u}{s}+w\binom{u}{s-1}
\]

subset vertices have fewer than two selected neighbors. Indeed they either use only unused labels, or use one singly represented label and \(s-1\) unused labels. A label represented at least twice already supplies two distinct selected vertices. All \(F\) exceptional subset vertices must be selected, so \(a\geq F\).

There are three exhaustive budget cases.

* If \(b\leq s-2\), put \(d=s-1-b\geq1\). Then \(u\geq s+d\), and \(\binom{s+d}{s}>d+1=s-b\). The strict inequality follows by adding, to the \(d+1\) subsets through a fixed \((s-1)\)-set, an \(s\)-subset omitting one of its elements. Such a subset exists because \(s\geq3\) and \(d\geq1\).
* If \(b=s-1\), repeated labels give \(u\geq s+1\), hence \(F\geq s+1>1\). If the labels are distinct, then \(u=s\), \(w=s-1\), and \(F=1+s(s-1)>1\).
* If \(b=s\), a repeated label gives \(u\geq s\), hence \(F\geq1\). If all labels are distinct, then \(u=s-1\), \(w=s\), and \(F=s>0\).

In each case \(F>s-b\geq a\), a contradiction. For the upper bound select \(s+1\) distinct labels, with at least two selected vertices in each clique. This is possible because \(4\leq s+1\leq2s-1\). Every \(s\)-subset uses at least two selected labels, and every unselected clique vertex sees the two selected vertices in its own clique. Therefore \(\gamma_2(H_s)=s+1\).

### The universal extension gives the original violation

If a 2-dominating set of \(G_s\) contains \(z\), deleting \(z\) from the selected set leaves a dominating set of \(H_s\); its size is at least \(s\). If it omits \(z\), it is a 2-dominating set of \(H_s\), with size at least \(s+1\). Conversely, \(z\) and a minimum dominating set of \(H_s\) 2-dominate \(G_s\). Thus

\[
\boxed{(\gamma(G_s),\operatorname{Maxine}(G_s),\gamma_2(G_s))=(1,2,s+1).}
\]

For every \(s\geq3\), \(s+1>3\), so this is a counterexample to the exact original. The first member has \(1+\binom53+2\cdot5\binom42=71\) vertices. Allowing \(s\) to grow proves that no finite-valued function of the pair \((\gamma,\operatorname{Maxine})\) bounds \(\gamma_2\). Since \(z\) is universal and the graph is not complete, these examples have diameter two.

The ancillary claim that a noncomplete graph cannot have Maxine one is also correct. In the complement, each deletion removes a minimum-degree vertex. It cannot remove the last edge of a nonempty complement on at least three vertices: if all edges meet the deleted vertex, either it has degree at least two and a leaf has smaller degree, or it is the endpoint of the sole edge and an isolated vertex has smaller degree. On two vertices with an edge in the complement the original is already independent, so deletion has stopped. Thus every run on a noncomplete graph leaves at least two.

## Evidence and gate disposition

This acceptance depends on the analytic argument, not the author's MILP computations, multiplicity enumeration, or any sampling of tie orders. The repeated-label formula, all budget boundaries, connectivity, strict deletion induction, and universal-extension cases have been independently reconstructed above. No gap or change to the pinned author proof is required.

The complete 18-page primary paper, DeLaVina, Larson, Pepper and Waller, [*Graffiti.pc on the 2-domination number of a graph* (2010)](https://www.uhd.edu/documents/academics/sciences/gpcon2-dominmay17.pdf), was inspected. Its Theorem 6 and Corollary 7 prove the independence-number bounds; the text explicitly associates 382e with their motivation. It does not prove the Maxine substitution. This is an essential distinction because Maxine may be smaller than the independence number.

The earlier [August 2026 public trial](https://github.com/Kuberwastaken/c5-k4/blob/2064a3929f58e2b6f53e0ce15f07709e12739d23/results/expansion/method_v02_382e.md), exact blob `4f8adb3ad9da8b3f159e930e197989945fb5ebcc`, was read in full. Its sole path commit is dated 12 August 2026, 23:12:39 UTC. It expressly ends without a counterexample or stronger theorem after bounded searches. That is unsuccessful prior work, not an earlier disproof. The local original first appeared in [commit 863b749809d2af2e0889eb98a15839d2e08cbae4](https://github.com/FlareZ123/sniper/commit/863b749809d2af2e0889eb98a15839d2e08cbae4), 3 December 2026, 00:28:11 UTC.

Scoped searches included the exact source number and Maxine/domination terms, relevant public issue/PR records, and exact inspection of the specific earlier trial. No earlier complete disproof was located. The current indexed catalogue supplies the complete statement; its direct HTML opener exposes a dynamic shell, so no successful rendered-entry inspection is claimed. The official frozen catalogue independently corroborates the Maxine definition. These are bounded source/priority checks, not a proof of absolute first publication.

**Final disposition: ACCEPT B of the exact author pin; source semantics PASS; scoped priority favorable.** Together with Agent20's exact-pin A, this meets the repository's internal two-review gate for **one** original disproof, WOWII 382e. It is not a claim of external peer review or a new original count for any companion.

