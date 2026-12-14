"""Exact checks for the sharp three-avoiding-sums theorem. Python stdlib only."""
from pathlib import Path
import re

lean = Path(__file__).with_name("OuyangThree28.lean").read_text()
R, C = [int(re.search(r"def "+name+r"PotPacked : Nat := (\d+)", lean)[1])
        for name in ("row", "col")]

def pot(packed, i):
    return ((packed >> (9*i)) & 511) - 128

def reward(x):
    bit = lambda i: (x >> i) & 1
    c = bit(5)
    empty = not (c or bit(9) or bit(6))
    private = c and ((not (bit(9) or bit(6))) or
                    (not (bit(1) or bit(2))) or
                    (not (bit(4) or bit(8))))
    return c + empty + private

def pack_col(x, s):
    return sum(((x >> (s+4*i)) & 7) << (3*i) for i in range(3))

for x in range(4096):
    assert 144*reward(x) <= (162 + pot(R,x&255)-pot(R,(x>>4)&255)
                            + pot(C,pack_col(x,0))-pot(C,pack_col(x,1))), x

# Independent closed-walk witness for targets F={0,1,4}.
def local9(x):
    b = lambda j: (x >> (4-j)) & 1
    c = b(0)
    return c + (not (b(0) or b(1) or b(4))) + (c and
        any(all(not b(g-f) for g in (0,1,4) if g!=f) for f in (0,1,4)))

def trace(word):
    state, score = 119, 0
    for bit in word:
        x = (state << 1) | int(bit)
        score += local9(x)
        state = x & 255
    assert state == 119
    return score

period = "0110010001110111"
assert trace(period)==18
words = {1:"01100000001110111",3:"0110010010001110111",5:"011001011010001110111",7:"01100101101100001110111",9:"0110010110110010001110111",11:"011000011110110010001110111",13:"0010001110111",15:"011000001110111"}
for r, word in words.items():
    assert len(word)%16==r
    assert trace(word)==9*len(word)//8-(r==1)

# Explicit realization: choose every translate having zero hits, and
# one private translate for each eligible A point.
def construct(word):
    p=len(word); A={i for i in range(p) if word[i]=="1"}; F=(0,1,4)
    V=set(); private={}
    for v in range(p):
        hit=[(v+f)%p for f in F if (v+f)%p in A]
        if len(hit)==0: V.add(v)
        if len(hit)==1: private.setdefault(hit[0],v)
    V.update(private.values()); B={(-v)%p for v in V}
    pairs=[(a,b) for a in A for b in B if (a+b)%p in F]
    assert len({a for a,b in pairs})==len(pairs)==len({b for a,b in pairs})
    return len(A)+len(B)

for r,word in words.items():
    for t in range(4):
        w=period*t+word
        assert construct(w)==trace(word)+18*t
print("PASS: 4096 exact inequalities and periodic witnesses")
