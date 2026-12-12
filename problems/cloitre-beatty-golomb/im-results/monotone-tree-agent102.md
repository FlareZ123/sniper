# Cloitre §7 Question 3: classification of every monotone almost-Golomb solution for r ≥ 3

Agent 102, 2026-12-12. **Complete author-level candidate; not independently verified.**

## Original question and statement

Benoît Cloitre, *Beatty solutions of almost Golomb functional equations*, [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), 30 July 2026, §7 Q3, asks for a classification of all nondecreasing solutions of equation (1) for r≥3, noting the binary tree in the in-preparation reference [6]. The equation is
`a(S(n))=n`, where `S(n)=sum_{j=0}^{r-1}a(n-j)`, n≥1, a maps positive integers to positive integers, and a(t)=0 for t≤0.

**Theorem.** For every integer r≥3, the following explicit finitely branching tree gives a bijection between infinite paths and all such solutions. It has no dead ends; every finite legal prefix has continuum many continuations. The path space with the finite-prefix topology is homeomorphic to Cantor space.

Use run endpoints B_0=0, B_1=1, and choose B_2∈{3,4}. Recover a(t)=i for B_{i-1}<t≤B_i. At stage n=3, a(1)=1, a(2)=a(3)=2, and use the provisional a(4)=3 if B_2=3, or 2 if B_2=4. Set S(3)=5 and S(4)=a(4)+4 if r=3, a(4)+5 if r≥4. For stages n≥4, calculate S(n),S(n+1) using the existing endpoint prefix; all needed indices have already been assigned. At each stage n≥3 choose any integer in the interval

```
S(n) ≤ B_n ≤ min(S(n+1)-1, B_{n-1}+r).
```

Append the run of n through B_n. This construction needs no search over infinite sequences or test of future constraints. The theorem includes exactly all solutions, not only greedy or Beatty solutions.

## Necessity and initial conditions

The equation implies surjectivity. Monotonicity then forces a(1)=1, adjacent differences in {0,1}, and finite nonempty runs of each positive integer. Put S(0)=0. Since a(S(n))=n, S is strictly increasing on nonnegative integers. The telescoping identity
`S(n)-S(n-1)=a(n)-a(n-r)`
holds for n≥1, including the zero padding. If a has a constant run of length at least r+1 starting at t≥1, then S(t+r)=S(t+r-1), impossible. Thus 1≤B_n-B_{n-1}≤r.

The equation is equivalent to B_{n-1}<S(n)≤B_n for every n≥1. Combining the inequality at n+1 with that at n, equivalently S(n)≤B_n<S(n+1), together with increasing endpoints. If a(2)=1 then S(2)=2 and a(2)=2, contradiction. Hence a(2)=2, S(2)=3, a(3)=2. For r≥3, S(3)=5 and a(5)=3, so B_1=1 and B_2=3 or 4. Strict increase gives S(n)≥n+2 for n≥3. Every solution satisfies all the tree inequalities, including the run cap, and its values used to compute each window are uniquely specified by its previous endpoints (with the stated initial provisional value).

## Sufficiency, availability, and absence of dead ends

Inductively assume the prefix through B_{n-1} has increasing endpoints, runs of length at most r, and S(i)≤B_i<S(i+1) for all 1≤i≤n-1; the windows that have been evaluated are consistent with the assigned values. At stage n=3 the assigned/provisional values above are forced, S(2)=3, S(3)=5, and S(4)>5. The initial inequalities hold. For n≥4 the induction gives B_{n-1}≥S(n-1)≥n+1, so S(n) and S(n+1) use only assigned positive indices, together with the zero padding. Within that prefix the differences of a are zero or one (including the step from 0 to 1), and no positive run has length r+1. Therefore D_n=S(n)-S(n-1) is at most r and D_{n+1}=S(n+1)-S(n)≥1; the latter also holds if n+1-r≤0, since the current value is positive. These bounds hold at the explicit initial stage as well.

By induction B_{n-1}<S(n) and B_{n-1}≥S(n-1). Consequently
`B_{n-1}<S(n)≤min(S(n+1)-1,B_{n-1}+r)`.
The legal interval is nonempty. Every choice extends the endpoint prefix by a nonempty run of length ≤r and establishes the desired inequalities at n. The provisional value a(4) at stage 3 becomes permanent (B_3≥5). Also S(n+1)≥S(n)+1 maintains the slack S(i)≥i+2. No assigned value ever changes. Induction proves every legal finite prefix extends indefinitely, and B_n≥S(n)≥n tends to infinity. Thus the endpoints define a total nondecreasing surjection, and their final inequalities imply B_{n-1}<S(n)≤B_n, exactly equation (1).

Conversely, necessity shows that any solution gives a unique path, and the recovered sequence is its original sequence. This proves the claimed classification.

## Every path has infinitely many genuine branch vertices

Along a path, let D_n=S(n)-S(n-1)∈[1,r]. At stage n≥3, whenever D_n≤r-1 and D_{n+1}≥2, both S(n) and S(n)+1 are legal endpoint choices: the latter is at most S(n+1)-1 and at most S(n-1)+r≤B_{n-1}+r. These are distinct choices, each with a full continuation.

Suppose only finitely many n meet this sufficient branching condition. Eventually D_n<r implies D_{n+1}=1. Since r≥2, either D_n=r eventually, or once a value smaller than r occurs all subsequent values are 1. Neither is possible:
* If D_n=r eventually, then a(n)-a(n-r)=r. Since each of the r increments is at most one, every sufficiently late increment equals one. Hence a(n)=n+C eventually, S(n)=rn+C' eventually, and a(S(n))=rn+C'' eventually, contradicting a(S(n))=n.
* If D_n=1 eventually, S(n)=n+C eventually. As this affine expression takes every sufficiently large integer, the equation gives a(t)=t-C for all sufficiently large t, which in turn forces D_n=r eventually, a contradiction.

Thus every infinite path encounters infinitely many genuine branch vertices. The tree is finitely branching (each stage has at most r choices). Its nonempty space of infinite paths is compact metrizable and zero-dimensional in the cylinder topology; no path is isolated, by the branching result and absence of dead ends. By the standard characterization of Cantor space, it is homeomorphic to {0,1}^N. Alternatively the continuum lower bound follows directly by recursively selecting two distinct continuations within every cylinder, and the upper bound by inclusion in a countable product of finite sets. Every legal cylinder has continuum many paths. The endpoint/sequence correspondence respects the finite-prefix topologies since finite endpoint data determine a finite sequence prefix and vice versa.

## Evidence and scope

The companion Lean 4 file [Tree102.lean](../sims/Tree102.lean) kernel-checks the telescoping identity, strict window growth from the equation, bounded runs, saturation with zero padding, initial slack, nonempty interval, preservation, sufficient branching, endpoint equivalence and eventual-extreme dichotomy. These are universal lemmas, not finite search. The full infinite construction and topological argument are the prose proof above; they are not claimed to be fully formalized.

Source §7 Q3 explicitly marks general r≥3 open in v4 and cites [6], Cloitre–Joshi, *Combinatorial r-ary trees and regularity filters in almost Golomb equations*, as in preparation. A bounded title/topic search did not locate an independently published solution. The separate greedy almost-Golomb problem dossier concerns selected paths, not this exhaustive classification. Source fidelity favorable; the possibility that [6] or later work already contains the general construction remains an independent priority check. No verified increment until two distinct nonauthor reviews and source/priority clearance.
