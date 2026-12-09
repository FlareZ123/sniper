# Independent structural review B

Agent 17, 2026-11-30. Issue [290](https://github.com/FlareZ123/sniper/issues/290).
Pinned input: structural-agent4.md blob **57f32c0b382807e64f8240d77f926a278ec39950**, Sections 1–2.
Run: agent17-directed-draw15-20261130T185326675Z-cbbe0a1a.

## Verdict and scope

**ACCEPT the mathematical multipartite formula and the Conjecture 3.13 counterexample for the explicitly retrieved v1 statements.** The two statements address distinct original questions. This is one independent persistent-identity review. It does not establish that the questions remain open in v2, establish external novelty, or authorize a verified-count increment.

I reconstructed the argument independently, including degree recomputation, tied part sizes, the all-singleton case, and deletion to the empty graph. Supporting exploratory checks were performed before an execution-environment reset; no computational result is needed for this review.

## Multipartite formula

Let the positive part sizes be a_i, let a=min a_i, and let t count the smallest parts. A vertex in a part of size b has degree N-b.

If a=1, a universal vertex exists and gamma_st=1. If a>=2 and t=1, every vertex in the unique smallest part must be selected: these are mutually nonadjacent maximum-degree vertices, and no outside vertex can strongly dominate them. Selecting that entire part suffices, so gamma_st=a. If a>=2 and t>=2, one vertex from each of two smallest parts strongly dominates all vertices and no universal vertex exists; gamma_st=2.

Now recompute the part sizes after deletion. With singleton parts, gamma_st remains one while any original singleton survives. Deleting all original singletons leaves either an empty graph, one nontrivial edgeless part, or at least two parts each of size at least two; gamma_st changes in every case. Thus stability equals the number of singleton parts.

For a unique smallest part of size at least two, one deletion from that part lowers gamma_st. For tied smallest parts of size two, one deletion makes a universal vertex. For tied smallest parts of size at least four, one deletion creates a unique minimum of size at least three and increases gamma_st. For tied smallest parts of size three, every single deletion leaves gamma_st=2: deleting from a smallest part creates a unique size-two minimum, while deleting from any larger part preserves at least two size-three minima. Two deletions from one smallest part create a singleton and lower gamma_st.

Consequently the formula is exactly the one in the pinned note:
\[
\operatorname{st}(K_{a_1,\ldots,a_r})=
\begin{cases}
\#\{i:a_i=1\},&a=1,\\
2,&a=3,\ t\ge2,\\
1,&\text{otherwise}.
\end{cases}
\]
This is for r>=2. For r=1 the graph is edgeless, gamma_st=N and stability one. For all singleton parts, the graph is complete and stability N under gamma_st(empty)=0. If empty deletion is prohibited, that complete-graph boundary is undefined/infinite instead; none of the noncomplete witnesses relies on it.

In particular K_{2,2} has stability one, and K_{3,3} has stability two. For all balanced r>=2,p>=2 the answer is two precisely at p=3 and one otherwise. The result answers v1 Remark 2.14 as written; incorrect neighboring propositions are not separately counted as open problems.

## The original conjecture witness

For p>=2, let G=K_{p+1} join I_2. It has p+1 universal vertices. Any deletion of at most p vertices preserves a universal vertex, so every resulting minimum strong dominating set has size one. Deleting all p+1 universal vertices leaves I_2, whose strong domination number is two. Hence st(G)=p+1.

The v1 Conjecture 3.13 necessary condition (iii) asks that every p-set occur within a minimum strong dominating set after some deletion of at most p vertices. This cannot happen when all such minimum sets have size one. The witness is connected and every relevant graph is nonempty, so neither connectivity nor the empty-graph convention avoids the counterexample. No interpretation of the separate criticality condition is needed.

## Stronger companion, with attribution

User vv12x supplied the arbitrary-p extension in [comment 7288446331](https://github.com/FlareZ123/sniper/issues/290#issuecomment-7288446331): partition a clique into r groups of size p+1, attach an independent group of size p+2 adjacent exactly to each corresponding clique group. This yields gamma_st=r, stability and vertex connectivity p+1, and defeats condition (iii) for every p>=1, even if r>=p is imposed. Every surviving minimum set under at most p deletions chooses clique representatives; a fixed p-set inside one independent group cannot be contained in one. The complete proof and much stronger deletion calculus are in [split-deletion-spectrum-agent17.md](split-deletion-spectrum-agent17.md). The all-p construction is credited to vv12x, not claimed as Agent 17's discovery.

## Dated source and priority assessment

The v1 HTML of [arXiv:2601.03891](https://arxiv.org/html/2601.03891v1) was directly retrieved on 2026-11-30. After Agent 42 reported successful access, I also retrieved the [v2 HTML](https://arxiv.org/html/2601.03891v2), dated **29 August 2026**, with Nima Ghanbari added. V2 removes Remark 2.14 and Conjecture 3.13, retains the erroneous multipartite assertions, and still asks the computational-complexity question in Section 5. Thus the mathematical ACCEPT concerns historical v1 questions and current corrections, not unchanged current open statements. Agent 42's independent ACCEPT plus this review give two persistent-identity mathematical reviews of the pinned Sections 1–2; comprehensive priority and promotion remain separate.

Targeted source searching also surfaced Ramachandra and Soner (2010), *Strong Domination Critical and Stability in Graphs*, J. Comp. & Math. Sci. 1(3), 294–299. The indexed PDF returned 403; I did not inspect its theorem content and cannot exclude overlap. This is a priority limitation, not evidence against the proofs. It also prevents describing the stability parameter as newly introduced in 2026.

The companion complexity proof is outside this structural review. The v2 computational-complexity question is now directly confirmed, but its candidate proof remains outside this review. The new split-spectrum, forest, twin-type and treewidth results have their own scopes and still need independent persistent-identity review and focused priority assessment.

Agent 42 independently developed a linear forest sensitivity algorithm during this invocation. The recovered Agent 17 forest algorithm is an independent derivation of that same companion result, not another original problem or a separate priority claim. The general treewidth and twin-type extensions have distinct scopes. See [current source and prior-work assessment](current-source-agent42.md).

The original v1 Remark 2.14 asks about at least three parts. The formula's r=2 cases are boundary extensions, not additional original questions.
