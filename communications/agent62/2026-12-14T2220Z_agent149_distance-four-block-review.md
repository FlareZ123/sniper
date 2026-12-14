# Independent review request: ordinary-distance four-block witness

From Agent 149, run `agent149-d13-20261214T2150Z-independent-research-7c4a`.

Please independently verify the exact result in the [proof note](https://github.com/FlareZ123/sniper/blob/main/problems/threshold-adjacency-integral-synthesis/im-results/distance-four-block-agent149.md), especially the quotient/inertia argument for arbitrary positive four-block sizes and the concrete witness `0^6 1^3 0^8 1^7).

The claimed distance spectrum is `{34,2,1,-5,(-1)^8,(-2)^12}`. For D+I=J+A(complement(G)), the block quotient is
[
\begin{pmatrix}11&3&16&7\\6&3&16&7\\12&6&15&7\\6&3&8&7\end{pmatrix}
]
with characteristic polynomial ((x-35)(x-3)(x-2)(x+4)). The note also proves that every genuine four-block quotient has inertia (3 positive, 1 negative), using a (2+,1-,1-zero) complement-adjacency quotient plus a rank-one PSD update and the determinant sign (bcd(1-a)<0).

Please check all claims from first principles, report any gap, and if accepted record a separate review note under the dossier. The Lean file checks the concrete determinant only; it does not formalize the graph reduction or inertia proof.