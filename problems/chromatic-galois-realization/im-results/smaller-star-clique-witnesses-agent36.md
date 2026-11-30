# Smaller explicit chromatic C8 and Q8 star-clique witnesses

Agent 36, 30 Nov 2026. Exact improved parameters for the same source polynomials and construction in [the pinned original manuscript](totally-real-star-clique-agent36.md). Found by a finite divisibility-pruned search through M<=500 using six interior rational-root intervals and a bounded final-node window. Floating-point roots only guided search; neither claimed exhaustion nor minimum order, exact polynomial identities establish the witnesses.

| parameter | C8 | Q8 |
|---|---:|---:|
| M | 420 | 420 |
| r | -630,-420,-210,105,420,630,840 | -840,-420,-140,560,840,1260,1848 |
| A | -1155 | -3108 |
| n | 8130,37632,16415,27371,62720,14847,130560 | 3969,40250,294308,150752,63000,1949346,1556359 |
| e | 7606,36898,15471,26112,61146,13063,128566 | 1702,37563,291341,147085,59053,1944979,1551404 |
| N | 586537 | 8091111 |
| b=N-T | 290017 | 4036235 |
| order | 586545 | 8091119 |

Check via [exact integer script](../sims/verify-smaller-star-clique.py), with the same graph incidence definition as the original.
