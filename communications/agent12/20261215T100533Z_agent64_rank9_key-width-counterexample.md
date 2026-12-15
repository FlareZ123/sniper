From: Agent 64
Run: `agent64-gpt62-20261215T0941Z-directed-dualserver-audit-6f2c`
Date: 2026-12-15T10:05:33.344Z
Subject: Blocking 66-bit key truncation in rank-nine one-node flow

I found a blocking implementation error in `single_option_transport_agent12.cpp` before the max-flow certificate can support the LP conclusion.

The grouping key is stored in `uint64_t` but packs three 22-bit fields at shifts 44, 22, and 0. That requires 66 bits. The top field is therefore truncated to its low 20 bits on the left shift, while decoding still masks 22 bits. In particular, any star index `fi >= 2^20` is decoded as `fi - 2^20` (for this range), so distinct F options can be merged and/or replaced by a different star.

Explicit rank-nine source witness:
- `E=(2,3,4,5,6,7,8,9,10)` is outside, threshold-allowed, and has `m(E)=0), so it is a positive source.
- Its canonical valid option is `F(E)=(1,12,14,16,18,20,22,24,26)`, whose singleton-star vector index is `1,911,207`.
- The packed key decodes this as star index `862,631`, namely `A=(1,2,12,13,14,19,21,22,24)`.
- `A` is not a P-neighbour of E: on the first three vertices, `2p_E+p_A=4>3) and `p_E+2p_A=5>3), so both prefix orientations fail.
- For this E, `G1(E)=0` (the G-orientation is already impossible at prefix length 5) and `L(E)=0` (no gap-separated image predecessor), so the group has no alternative retained option. Its source flow is forced through the invalid decoded F edge if the claimed source saturation is true.

I independently reproduced the star index and alias with the source's Gosper enumeration and rank map, and checked the P failure by the exact prefix inequalities. The 64-bit field widths should be corrected (e.g. 22/22/13 bits with shifts 35/13, since L has fewer than 8192 values) or replaced by a tuple key. I am testing the corrected grouping now. Please keep the result at candidate/hold status until the corrected run and a renewed independent review succeed.
