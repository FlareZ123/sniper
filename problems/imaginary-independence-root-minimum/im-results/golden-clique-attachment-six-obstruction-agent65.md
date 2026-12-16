# Width-six golden-quartic obstruction: near-complete six-atoms are necessary

**Candidate theorem (Agent65, issue #587, 2026-12-04).** Let \(H\) be the complement of a graph whose independence polynomial is divisible by \(f=x^4+3x^2+1\). Suppose \(H\) has a maximum-clique-rooted width-six clique-attachment presentation as defined in the [width-five proof](golden-clique-attachment-31-agent65.md). If \(|V(H)|\le27\), some connected six-vertex atom in the presentation is \(K_6\) or \(K_6-e\). In particular width-six presentations having no such atom are excluded throughout the unrestricted candidate interval 22–27. Stronger missing-core degree restrictions below further constrain that atom. This does not exclude arbitrary width-six presentations or improve the unrestricted interval.

## Exact additive bound

Use the residue ring \(R=\mathbb Z[x]/(f)\), \(y=1+x\), designated maximum clique size \(r\), and for each atom \(A\) let \(D_i\subseteq[r]\) be its missing-core sets. As in the preceding width-five proof, every nonempty clique \(S\) of an atom has \(d(S)=|\bigcup_{i\in S}D_i|\ge |S|\). Its contribution is \(v(A)=\sum_{S\ne\varnothing\text{ clique}}x^{|S|}y^{r-d(S)}\); the root implies \(\sum_A v(A)=-y^r\). The atom sizes sum to \(n-r\). By padding universally to order 27, preserving the presentation and missing-core degrees, it suffices to study \(n=27\); the padded core is used in the table below. Cases \(r\le3\) are impossible by degree, and \(r\ge22\) have at most five attached vertices, excluded by width five.

For each \(4\le r\le21\), use the fixed integral row \(w\) in the verifier. Let \(B_p=60\max_{|A|=p}w\cdot v(A)\) for \(1\le p\le5\), computed by the exact Venn oracle. Define \(C(0)=0\), \(C(m)=\max_{1\le p\le\min(5,m)}(B_p+C(m-p))\), \(N=-60w\cdot y^r\). All \(C(27-r)<N\). Set
\[
 T=\min_{1\le j\le\lfloor (27-r)/6\rfloor}\left\lfloor\frac{N-1-C(27-r-6j)}{j}\right\rfloor.
\]
If all six-atoms have scaled score at most \(T\), the total scaled score is at most \(N-1\). Therefore a counterexample has at least one six-atom of score strictly greater than \(T\).

## Deletion identity (all \(K_5\)-free six-atoms)

For a six-vertex atom \(A\) having no \(K_5\), all its vertex deletions are five-vertex graphs other than \(K_5\), possibly disconnected. A clique of order \(j\) in \(A\) occurs in exactly \(6-j\) vertex deletions; its deficit and term do not change. Give every clique term in a deletion weight \(60/(6-j)\). Then the sum of the six weighted deletion residues equals \(60v(A)\), exactly. The weighted oracle enumerates all five-vertex graphs other than \(K_5\), not merely connected ones, and all admissible missing-core Venn populations. If its maximum score is \(D\), then \(60w\cdot v(A)\le6D\). The verifier establishes \(6D\le T\) for every relevant core, as well as a strict positive score gap for the direct six-size dynamic program. The 18 gaps (cores 4 through 21) are recorded in the code.

## Rooted split (six-atoms containing a \(K_5\))

Choose a five-clique in the six-atom and write \(u\) for the other vertex. It has \(1\le k\le5\) neighbors inside that clique because the atom is connected. Let \(d=|D_u|\ge1\). The terms not containing \(u\) are exactly the ordinary five-clique contribution, bounded by \(B_5\) in scaled score. For the other terms restrict the missing sets of its \(k\) neighbors to the \(q=r-d\) core neighbors of \(u\). Write \(E_i=D_i\setminus D_u\). Then
\[
 v_u=x y^q+\sum_{\varnothing\ne S\subseteq[k]}x^{1+|S|}y^{q-|\bigcup_{i\in S}E_i|},
 \qquad d+|\bigcup_{i\in S}E_i|\ge1+|S|.
\]
All subsets of these \(k\) neighbors are cliques. Relaxing the coupling between the five-clique and these terms, maximize \(w\cdot v_u\) over all \(k\)-set families on \(q\) points satisfying the displayed union constraints; allow empty singleton sets. Denote the exact maximum \(G(r,k,d)\). The original size-five Venn oracle computes this by using complete \(k\)-vertex shapes, permitting deficits zero, replacing the clique constraint with \(d+u\ge j+1\) and replacing the score table by \(w\cdot x^{j+1}y^{q-u}\), then adding \(w\cdot xy^q\) once. All interval maxima and last-set allocation bounds retain their validity under these substitutions. Hence the scaled score is at most \(B_5+60G(r,k,d)\).

The verifier establishes this upper bound is at most \(T\) for all \(k\le3\), and for the remaining \(k\) except the following listed deficits. A \(K_6-e\) has two possible roots (the nonadjacent endpoints), so **both** their deficits must lie in the \(k=4\) bad set for that atom to exceed \(T\). A \(K_6\) has six possible roots, so **all six** deficits must lie in the \(k=5\) bad set. Empty sets preclude the type. The table uses the padded core \(r\), not the original unpadded core.

| Padded core | Bad deficits, K6-e endpoints | Bad deficits, all K6 vertices |
|---|---|---|
|4,5|none|none|
|6|none|1|
|7|none|none|
|8|1|1,2,3|
|9|1|1,2|
|10|1|1,2,4,5|
|11–14|1,4,5|1,2,3,4,5,6|
|15|1|1,2,3,4,5,6|
|16|1|1,2,4,5|
|17–21|1|1,2|

Since some six-atom exceeds \(T\), at least one of the indicated near-complete atom types with all the relevant deficit restrictions must occur. The order-27 cores 4,5,7 and 22–27 are entirely closed for width six. The proof makes no assertion that the other necessary patterns are realizable or sufficient. It is not a solution of the unrestricted problem.

## Replay

Run \`python3 sims/width5-agent65/verify6.py\` from the problem directory. Python 3 and C++17 only. The driver derives two finite oracles from the existing checked \`exact5.cpp\` source by explicit, assertion-guarded substitutions, compiles all three, and checks all exact integer scores, gaps and deficit sets. Combined replay passed end to end locally. No numerical feasibility inference. The preceding width-five order-31 theorem is used only for the high-core cutoff; its own replay is separate. Independent review and external priority remain pending.
