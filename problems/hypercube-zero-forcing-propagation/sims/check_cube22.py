"""Exact set-based check of all 18 witnesses; no third-party dependencies."""
MASKS = """
ffffffff
e1f0f0f0f0f0f0f
1e1f0b4f0e0f0f0f
1e1f0b5b0a0f4f0f
3e5f0b1b1a0a4f0f
ae570a9b5f0a6e44
ac570a9b7f0a6e44
ac570ab37f0a6e44
ad5b0ab3592a6e46
ad5b0ab3592a6f44
ad5f8ab2592a4f44
8d7e8a3a790b4599
837ee82b4d0a659d
877eaa32450b659d
873eaa32540bc5dd
626ce2154c7763bc
626ce2154c77e39c
56a676c017bdb149
""".split()
ROUNDS = [[56], [59], [61], [52], [37], [47], [14], [4], [22], [2], [7],
          [5,31,35], [1,11,36], [32,33,40], [48], [17,34,54],
          [9,10,29,30,51], [27,43,63]]
def replay(mask, d=6):
    V = set(range(1 << d))
    B = {v for v in V if mask >> v & 1}
    assert len(B) == (1 << (d-1))
    steps = []
    while B != V:
        F = set()
        for u in B:
            W = {u ^ (1 << i) for i in range(d)} - B
            if len(W) == 1:
                F.update(W)
        assert F, "stalled"
        steps.append(sorted(F))
        B |= F
    return steps
for t, s in enumerate(MASKS, 1):
    steps = replay(int(s, 16))
    assert len(steps) == t, (t, steps)
    if t == 18:
        assert steps == ROUNDS
print("PASS: minimum-size masks at each time 1 through 18; exact 18-round table")
