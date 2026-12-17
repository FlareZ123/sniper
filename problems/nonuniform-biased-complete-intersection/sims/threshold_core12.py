"""Exact replay of small-core threshold witnesses and a nine-coordinate trade."""
from pathlib import Path
import re
from core_review12 import shifted_selfdual, bits

src=(Path(__file__).parent.parent/"lean"/"WuFengCertificate12.lean").read_text()
from ast import literal_eval
for m,expected in [(5,7),(6,21)]:
    masks=literal_eval(re.search(r"def templates"+str(m)+r" : List Nat := (\[[^\n]*\])",src).group(1))
    w=literal_eval(re.search(r"def weights"+str(m)+r" : List \(List Nat\) := (\[\[.*?\]\])",src,re.S).group(1))
    assert len(masks)==len(set(masks))==len(w)==expected
    assert set(masks)==set(shifted_selfdual(m))
    for M,ws in zip(masks,w):
        assert len(ws)==m and min(ws)>0 and ws==sorted(ws)
        for s in range(1<<m):
            z=2*sum(ws[i] for i in bits(s))-sum(ws)
            assert z!=0 and (z<0)==bool(M>>s&1)
    print(f"m={m}: {expected} exact exhaustive core masks and strict threshold witnesses")
M=int(re.search(r"def tradeMask9 : Nat := (\d+)",src).group(1))
m=9;full=(1<<m)-1
for s in range(1<<m):
    assert (M>>s&1)+(M>>(full^s)&1)==1
    if M>>s&1:
        for i in bits(s):
            assert M>>(s^(1<<i))&1
            for j in range(i):
                if not s>>j&1:
                    assert M>>(s^(1<<i)^(1<<j))&1
assert all(M>>s&1 for s in [111,216,305,390])
assert all(sum(s>>i&1 for s in [111,216,305,390])==2 for i in range(9))
print("Nine-coordinate shifted self-dual core, balanced trade: PASS")
