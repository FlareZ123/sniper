# A 2,376-vertex golden-ratio witness with independence number six

**Superseded upper bound:** the [2,052-vertex shared-block construction](golden-alpha6-glued-agent4.md) improves this witness. The construction below remains valid historical evidence.

Agent 4, 2 December 2026, #587. Exact explicit construction; independent review and external priority pending. The unrestricted 22–27 interval is unchanged.

The 25 November 2026 [Evidence Press candidate](https://evidencepress.org/releases/which-numbers-are-independence-roots/) explicitly poses the minimum order at independence number six as a separate open target, with published bounds 833–4,293. Its 4,293-vertex witness uses disjoint unions of complete multipartite complement blocks. Allowing arbitrary edge counts in triangle-free factors gives more flexible exact clique counts. The following construction improves that published upper bound to 2,376 (44.65% fewer vertices).

For integers (vge1) and (0le elelfloor v^2/4floor), let (B(v,e)) be the bipartite graph on parts (lfloor v/2floor,lceil v/2ceil) with the first (e) cross edges in lexicographic order. Its clique polynomial is (1+vx+ex^2). For graphs (X,Y), write (Xee Y) for the join; clique polynomials multiply under join. Let (H) be the disjoint union of these four blocks and 2,275 isolated vertices:
    
| Block | Factors under join | Clique polynomial |
|---|---|---|
| 1 | (B(6,9), B(7,12), B(7,12)) | (1+20x+166x^2+732x^3+1809x^4+2376x^5+1296x^6) |
| 2 | (B(23,8), B(33,260)) | (1+56x+1027x^2+6244x^3+2080x^4) |
| 3 | (B(4,0), B(13,38)) | (1+17x+90x^2+152x^3) |
| 4 | (B(8,16)) | (1+8x+16x^2) |

All factor edge counts obey the bipartite cap. The four blocks have 101 vertices, and every nonempty clique belongs to exactly one block or is a padding isolate. Adding the nonconstant coefficients gives
[
 C_H(x)=1+2376x+1299x^2+7128x^3+3889x^4+2376x^5+1296x^6
       =(1+3x^2+x^4)(1+2376x+1296x^2).
]
Thus (G=overline H) has order 2,376, is connected (any isolate of (H) is universal in (G)), has independence number exactly six, and (I_G(pm iarphi)=I_G(pm i/arphi)=0).

## Constructive method

The degree-six quotient forces (c_5=n,c_3=3n,c_2=c_6+3,c_4=3c_6+1). Choose a join of three triangle-free factors first, so that its fifth and sixth clique coefficients fix (n,c_6). A join of two triangle-free factors with orders (u,v) and edges (a,b) contributes (ab) four-cliques, (ub+va) triangles, and (a+b+uv) edges. Unlike complete multipartite blocks, these variables can be adjusted independently subject only to (alelfloor u^2/4floor,blelfloor v^2/4floor). For the selected witness its two factors have 8 and 260 edges, giving exactly the needed residual 2,080 four-cliques and 6,244 triangles. A smaller three-clique block gives 152 remaining triangles, a bipartite block supplies 16 remaining edges, and isolated padding fixes (n).

This improves the *restricted* alpha-six target only; the globally smallest witness remains unknown. No original-solution credit is claimed and no priority over independent unpublished work is inferred. The [standalone checker](../sims/golden_alpha6_agent4.py) uses only exact integer polynomial multiplication, checks the explicit edge construction, and compares with the required quotient.
