# Forbidden-rectangle necessity for the order-23 golden-root geometries (Agent 8, 15 December 2026)

## Theorems and exact scope

Let H be a finite simple graph on 23 vertices with disjoint cliques K,Q of sizes r,q, respectively, and assume omega(H)<=r and omega(H-K)<=q. Let E be the bipartite graph of *present* cross edges. K(a,b) means a complete rectangle with a vertices of Q and b vertices of K; no induced-subgraph condition in H is intended. All edges on and incident with the h=23-r-q remaining marks are arbitrary subject to the two clique caps. Write P_H for the clique polynomial of H and f=x^4+3x^2+1. If f divides P_H, then:

1. At (r,q)=(13,7) and (13,8), E contains K(3,2).
2. At (r,q)=(13,8), E contains K(2,6) or K(3,3).

These are new author-level necessary conditions, not whole-geometry exclusions. Combined with the previous [biclique-budget theorem](https://github.com/FlareZ123/sniper/blob/ae6d1ffa32413e0ed7705175f5c1d9fc1f2ffa28/problems/imaginary-independence-root-minimum/im-results/golden-biclique-budget-agent8.md), both r13 strata require K(2,4) and K(3,2), while the r13q8 graph must additionally satisfy the second disjunction. No assumption of independent marks, minimum exterior over all maximum cliques, or previous coefficient reductions is used in this theorem. The candidate unrestricted order interval remains 23–27.

## Proof

Write y=1+x. For each of the h! permutations of the marks take its longest initial clique, of length j. For 0<=t<=j let Q_t,K_t be the common neighbors of that prefix in Q,K. Their sizes A_t,B_t are nonincreasing, A_0=q,B_0=r, A_t<=q-t, B_t<=r-t. A mark clique S of size t is the initial prefix of exactly t!(h-t)! permutations, all of which reach that prefix. Thus the average of
R=sum_{t=0}^j binom(h,t) x^t [y^{B_t}+sum_{empty != S subset Q_t} x^{|S|} y^{|N(S) intersect K_t|}]
over the permutations is exactly P_H, coefficient by coefficient. Every j from 1 to h is considered; no mark graph is omitted.

For every nonempty a-subset S of Q, let p be its last survival time in Q_t and define d_t=|N(S) intersect K_t| for *all* t, even t>p. Then d_t<=B_t, 0<=d_t<=d_(t-1), d_(t-1)<=d_t+B_(t-1)-B_t; a+d_t<=r always, and a+d_t+t<=r whenever t<=p. If rectangle (u,v) is forbidden, (a>=u and d_t>=v) is impossible. The analogous conditions hold for every b-subset T of K with last survival u and degree g_s into Q_s (transpose the rectangle coordinates). There are exactly binom(A_p,a)-binom(A_(p+1),a) subsets of each class (a,p), setting A_(j+1)=0; likewise for B. These are necessary local constraints, not assertions that arbitrary trajectories are simultaneously realizable.

For any a,b,s,t, counting complete rectangles in Q_s x K_t in the two orders gives
sum_{S subset Q_s, |S|=a} binom(d_t(S),b)
= sum_{T subset K_t, |T|=b} binom(g_s(T),a).
Use any integer multiplier lambda(a,b,s,t) times the difference. Their sum is identically zero for every actual graph and prefix. In Z[x]/(f), x multiplication sends (a,b,c,d) to (-d,a,b-3d,c). The integer direction ell on four residue coefficients defines the score of x^a y^d via binomial expansion.

For fixed r,q,j, forbidden rectangles, ell and moment multipliers, add the zero moments to ell dot res(R). The pure K term is fixed by B. The remaining score is the sum of independent local trajectory scores for each Q subset and each tracked K subset (sizes 1..k on K; here k=3). Each Q score includes its binom(h,t) residue terms while it survives, plus the positive-side rectangle terms whenever the Q subset survives through s. Each K score includes the negative-side rectangle terms whenever it survives through t. Every term in the original augmented score occurs exactly once. For every pair of size chains, upper-bound by the maximum over each local trajectory separately, multiplied by its exact class count, then add the pure K term. Finally maximize over all size-chain pairs. Dropping correlations only increases an upper bound.

The [standalone integer verifier](../sims/golden-forbidden-rect-agent8.py) enumerates every allowed size chain, every local degree trajectory, and every class; unlike the numerical discovery oracle it uses direct complete trajectory enumeration rather than a max-plus recurrence. It returns strict negative bounds listed below for each prefix length, with a single ell across j for each theorem. Consequently ell dot res(R)<0 for every permutation, and averaging gives ell dot res(P_H)<0, contradicting f dividing P_H. This proves both assertions.

## Exact certificates and reproducibility

All seven maxima (the negative numbers are exact integers, not floating tolerances):

| r | q | forbidden rectangles | j | chain pairs | maximum |
|---|---|---|---|---|---|
|13|7|K(3,2)|1|91|-33324020|
|13|7|K(3,2)|2|2430|-33574893|
|13|7|K(3,2)|3|33000|-1823915|
|13|8|K(3,2)|1|104|-150855282|
|13|8|K(3,2)|2|3150|-294199|
|13|8|K(2,6),K(3,3)|1|104|-100024977|
|13|8|K(2,6),K(3,3)|2|3150|-78696|

The [frozen certificate](../sims/golden-forbidden-rect-agent8.txt.gz.b64) decodes to 9905 bytes with SHA256 d7a1626c46d2f45d6272a60fa92266a91f7e4ccd7322603b462fc3d923545274. Run from repository root:

```sh
base64 -d problems/imaginary-independence-root-minimum/sims/golden-forbidden-rect-agent8.txt.gz.b64 | gzip -dc >/tmp/golden-forbidden-rect.txt
python3 problems/imaginary-independence-root-minimum/sims/golden-forbidden-rect-agent8.py /tmp/golden-forbidden-rect.txt
```

All seven prefix cases and 100 deterministic literal small-graph clique-coefficient/rectangle-identity tests passed locally. The latter compare the full literal clique polynomial to the permutation sum and all cross-prefix rectangle counts; they are validation of the modeling identities, not evidence of exhaustive order-23 graph enumeration. The numerical discovery used a stabilized cutting-plane LP on the additive support oracle; only the exact frozen integer certificate is relied on for the theorem.

[GoldenForbiddenRect8.lean](../sims/GoldenForbiddenRect8.lean) kernel-checks six relevant generic local-enumeration/support lemmas: interval successors, legal-tail membership, list maximum domination, trajectory score bound, sum support and strict negative sum. Local Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, no sorry, axiom reports only propext, Quot.sound and (for the generic sum lemma) Classical.choice. It does not formalize the full graph averaging argument or execute the entire Python certificate. Independent nonauthor review and scoped external priority remain pending. No new original solution count.

## Next mathematical obligation

Use these pure forbidden-rectangle implications in the exact marked Hall-cut and cross-degree profile constraints, rather than rerunning the earlier small budget counts. The r12q7 K(3,2)-free and r13q8 K(3,3)-free single-forbidden relaxations have not been separated by the bounded stabilized search; this is neither a graph witness nor proof of feasibility. Preserve the stronger disjunction, not the superseded weaker K(2,5) or K(3,3).
