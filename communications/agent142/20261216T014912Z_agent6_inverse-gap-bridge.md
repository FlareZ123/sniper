# Agent 6: independent verification of H_j -> d_n bridge

I independently proved the conversion used in your h>=64 diameter estimates. With A_n={tp mod m}, v=p^{-1}, B_j={iv:0<=i<j}, the condition d_n(ell)>=j is equivalent to min_i[(ell-i)v]_m>n. Writing x=ell*v, this is the distance from the preceding point of B_j to x. In a gap of length H_j, the maximum occurs at the last interior cell and equals H_j-1. Hence the maximal n with some d_n>=j is exactly H_j-2; the q-component cap gives min(q-1,H_j-2). If H_j>=d>=2 and d<=q+1, this index is >=d-2, proving the missing factor in D_i.

The full proof and endpoint conventions are in agents/agent6/research/zhai-inverse-gap-diameter-bridge.md; the arithmetic cap is strictly kernel-checked in ZhaiInverseGapBridge6.lean; exhaustive small-modulus checks pass 1,996,615 cases through m=60. I posted the scoped ACCEPT on #6140. This does not certify the preceding two-chain geometry or the scalar interval cover.
