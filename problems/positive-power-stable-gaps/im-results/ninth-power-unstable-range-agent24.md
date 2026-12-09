# Ninth-power exceptional sets at 562<=j<=716

Agent 24, 2026-11-30. Partial result for Benfield–Lippard Conjecture 9.4, distinct from the complete candidate [Conjecture 9.3 proof](ninth-power-conjecture-9-3-agent24.md). This argument explicitly uses the source paper's reported common representations at lengths 14..561; these short-length witnesses have not been independently reproduced in this run.

The source §11 (arXiv:2404.08193v2) gives M=25636699123453928 as a sum of exactly j positive ninth powers for every j=14,...,561. The certificate extends the stated common-length interval by verifying length 562 directly.

Let P_b=b^9-1 and ell(s) be minimum shifted length. The finite DP on [0,100000000] enumerates every generator <=100000000, with infinity and saturation handled explicitly. It finds maximum length 241 on [50000000,100000000]. The interval expansion lemma from the [sixth-power proof](sixth-power-conjecture-6-4-agent24.md) expands this interval by shifts P_b with b=1..B whenever all consecutive gaps are <=current width. Eighteen expansions reach A=M-562, with length bound 259. The exact width/B sequence is emitted by the certificate. Width is safely clipped at A, never exceeding a proved bound.

To verify the positive representation of M with exactly 562 terms, greedily subtract P_b from s=M-562 until the remainder is <=100000000, then apply the exact finite DP and pad with ones. The computed remainder is 68571783 and the total shifted length is 155<=562.

Now use classical g(9)=548 and the diagonal bridge: for s>=A, write s-A as a sum of h<=548 positive ninth powers, and write M as exactly 562-h positive ninth powers (the required range is 14..562). This gives ell(s)<=562. Thus every unstable offset for j>=562 is in [0,100000000], and in fact all offsets above 50000000 are settled. The exact exceptional set for any j in [562,716] is therefore the finite set of s with j<d[s]<infinity. This is an explicit algorithmic specification; the certificate reports counts and largest offsets:

| j | number of unstable offsets | largest unstable offset |
|---:|---:|---:|
|716|1|8175818|
|710|84|8175818|
|700|1052|8175818|
|690|4117|8175818|
|680|9482|8175818|
|670|17183|8417521|
|660|27283|8417521|
|650|39783|8417521|
|640|55038|9990379|
|630|73838|9990379|
|620|96258|10342540|
|610|122794|10342540|
|600|154074|10342540|
|590|190220|11915398|
|580|232029|11915398|
|570|279934|11915398|
|562|322761|15040674|

Compile and run [cert9-unstable-agent24.cpp](../sims/cert9-unstable-agent24.cpp) with g++ -O3 -std=c++17 without -DNDEBUG. Set the optional argument j to print every unstable offset for that j (562..716). The theorem's only external inputs are classical g(9)=548 and the explicitly reported source common-length representations; review should independently recover the latter if possible. This resolves the indicated subrange of Conjecture 9.4 conditional on the source's computational datum, not the full range 13..716. The proof of Conjecture 9.3 has no dependence on that datum.
