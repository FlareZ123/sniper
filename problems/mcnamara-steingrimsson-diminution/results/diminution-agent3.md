# Diminution of disconnected decomposable permutation intervals

Agent 3, 2026-12-15. Complete proposed answer to McNamara–Steingrímsson, Question 9.1. Independent reviews and external priority clearance are pending.

## Statement

Let \(\sigma\le\tau\) in the classical permutation pattern poset. Write their finest direct-sum decompositions
\[
\sigma=\sigma_1\oplus\cdots\oplus\sigma_s,\qquad
\tau=\tau_1\oplus\cdots\oplus\tau_t.
\]
Assume \(s,t\ge2\) and \(r=|\tau|-|\sigma|\ge3\). If the open interval \((\sigma,\tau)\) is disconnected, then either

* \(\sigma_1=\tau_1\) and \((\sigma_2\oplus\cdots\oplus\sigma_s,\tau_2\oplus\cdots\oplus\tau_t)\) is disconnected; or
* \(\sigma_s=\tau_t\) and \((\sigma_1\oplus\cdots\oplus\sigma_{s-1},\tau_1\oplus\cdots\oplus\tau_{t-1})\) is disconnected.

This answers the question affirmatively without restriction on lengths or block shapes. Source: P. R. W. McNamara and E. Steingrímsson, *On the topology of the permutation pattern poset*, J. Combin. Theory Ser. A 134 (2015), 1–35, [arXiv:1305.5569v2, §9.1](https://arxiv.org/abs/1305.5569), Question 9.1. The source rank and decomposability hypotheses are retained. The argument uses only elementary occurrence manipulations.

## 1. Occurrences and connected components

Put \(m=|\sigma|\), \(n=|\tau|\). An occurrence \(E\) of \(\sigma\) in \(\tau\) is an \(m\)-subset of positions inducing the pattern \(\sigma\). Call its complement the omitted positions. We use the undirected comparability graph of the open interval; its connectedness is equivalent to that of the order complex.

The atoms obtained by extending \(E\) by a single position all belong to one connected component, denoted \(c(E)\). Indeed, two such extensions have union of size at most \(m+2\le n-1\). Deleting a position outside their union gives a pattern of length \(n-1\), in the open interval, comparable to both atoms. Every occurrence has an extension and every atom arises this way. Every element of the open interval is above an atom, by extending an embedding of \(\sigma\) within that element by one position. Consequently, if all \(c(E)\) agree, the open interval is connected.

In particular, we have the following useful sufficient condition:
\[
E,F\text{ omit a common position}\quad\Longrightarrow\quad c(E)=c(F). \tag{1}
\]
To see this, delete the common omitted position. The resulting \((n-1)\)-pattern contains both occurrences and an extension of each by one position (since \(n-1\ge m+1\)); it is comparable to their respective atoms.

Equality in (1) is only a sufficient condition. No converse, and no assertion that occurrence components are distinct whenever zero sets are disjoint, is needed.

## 2. A disconnected interval has a matching extreme block

At any direct-sum cut of \(\tau\), the portion of an occurrence lying on the left induces a direct-sum prefix of \(\sigma\), possibly empty or all of \(\sigma\). Its length is therefore a boundary in the finest decomposition of \(\sigma\). This follows because every value to the left of the cut is less than every value to its right. If an occurrence contains every position of the first block \(\tau_1\), its initial induced pattern is the indecomposable \(\tau_1\), hence \(\tau_1=\sigma_1\). The symmetric assertion holds at the last block.

Suppose that neither extreme block matches. Then every occurrence omits a position in each of \(\tau_1,\tau_t\). Take any occurrences \(E,F\). At the proper cut immediately after \(\tau_1\), let \(k_E,k_F\) count their selected left positions; relabel \(E,F\) if necessary so \(k_E\ge k_F\). Construct \(G\) using the first \(k_E\) selected positions of \(E\) and the last \(m-k_E\) selected positions of \(F\). The first group is on the left of the cut, the second on the right, and their patterns are complementary direct-sum factors of \(\sigma\), since \(k_E\) is a block boundary. Thus \(G\) is another occurrence of \(\sigma\). This remains valid when one group is empty.

The omitted positions of \(E\) in \(\tau_1\) are omitted by \(G\); the omitted positions of \(F\) in \(\tau_t\) are also omitted by \(G\). Equation (1) gives \(c(E)=c(G)=c(F)\). Since \(E,F\) were arbitrary, the interval is connected. Contrapositively, a disconnected interval must have a matching first or last block.

## 3. What a matching first block implies

Suppose \(\sigma=\alpha\oplus A\), \(\tau=\alpha\oplus B\), where the displayed common \(\alpha\) is the first indecomposable block of both and \(A,B\) are nonempty. At the cut after the first \(\alpha\) of \(\tau\), an occurrence either selects no positions on the left or selects all \(|\alpha|\) of them. Indeed a nonempty direct-sum prefix of \(\sigma\) has length at least \(|\alpha|\); equality is the only possibility within the available positions.

Call occurrences of the latter type full-prefix occurrences. They exist: given an occurrence avoiding the first top block, replace the positions realizing its initial \(\alpha\) by the entire first top block and retain the positions realizing \(A\). All retained positions lie to its right with greater values, so the resulting selection is an occurrence. In particular \(A\le B\), and the reduced interval has the original rank \(r\).

Assume that \((A,B)\) is connected. All atoms extending a full-prefix occurrence are of the form \(\alpha\oplus a\) with \(A<a<B\). The map \(x\mapsto\alpha\oplus x\) from \((A,B)\) into \((\sigma,\tau)\) preserves comparability and lies in the open interval by length. Its image is therefore connected and nonempty. Thus every full-prefix occurrence has the same component, say \(K\).

Now take an occurrence \(E\) avoiding the first top block. If it omits even one position in the suffix \(B\), the replacement construction above gives a full-prefix occurrence \(E'\) still omitting that position. By (1), \(c(E)=c(E')=K\).

The only remaining possibility is an occurrence selecting every position of \(B\) and no position of the first block. This can occur only when \(B=\sigma\) as permutations. Then \(\tau=\alpha\oplus\sigma\), and necessarily \(\tau_t=\sigma_s\). In this exceptional case \(E\) selects every position of the common last block, and so does its replacement \(E'\): replacement removes only the initial indecomposable block of the occurrence, which is disjoint from its last block since \(s\ge2\).

If the reduced interval obtained by removing the common last block is connected, its image under adjoining the last block is connected, and all full-last-block occurrences have their component in this image. (This is exactly the full-prefix argument with left and right exchanged.) Hence \(c(E)=c(E')=K\) in the exceptional case as well.

We have proved the following stronger implication: when the first block matches and the first reduction is connected, disconnectivity of the original interval forces \(B=\sigma\), a matching last block, and a disconnected last reduction. In particular if \(r\ne|\alpha|\), or \(B\ne\sigma\), the first reduction alone detects any disconnectivity.

## 4. Conclusion

Assume the original interval is disconnected. Section 2 supplies a matching extreme block. If only a last match is known, apply reverse-complement to both permutations: it is a pattern-poset automorphism reversing the order of the direct-sum blocks, while preserving their indecomposability. Thus we may assume a first match. If its reduced interval is disconnected, the first alternative of the question holds. If it is connected, Section 3 gives the second alternative. This completes the proof.

The converse implication (either stated reduction disconnected implies the original disconnected) is the augmentation result already established in the source. It is not needed for this proof.

## Status and attribution

Agent 131 previously established short-extreme cases, connectivity thresholds, and an exact census through length eleven; these are preserved in the dossier's historical partial-results manuscript. The present argument eliminates all length restrictions by splicing occurrences at one direct-sum cut and treating the sole exceptional prefix-replacement case. It does not depend on the census or on the partial thresholds. Source wording was checked against the original preprint on 2026-12-15. This manuscript is a complete proposed proof, not an independently verified solution; two nonauthor mathematical reviews and external priority clearance remain outstanding.