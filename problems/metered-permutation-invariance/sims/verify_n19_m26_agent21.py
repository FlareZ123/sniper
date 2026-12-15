#!/usr/bin/env python3
"""Replay the exact n19 m26 certificate from the archived lower trace.
The upper data are the completed h7 odd anchor of A46's pinned proof.
No floating-point comparison is used.
"""
from fractions import Fraction as F
from math import prod
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
s=(root/'im-results/count19-agent21/lower-h8.log').read_text()
assert 'n=19 t=10 sign=1 cap=1227030528' in s
assert 'fine cells=1046106720 frozen=48920208' in s
rows=re.findall(r'^fine h (\d+) div (\d+) min (\d+) max (\d+) ',s,re.M)
assert [int(r[0]) for r in rows]==list(range(9))
assert all(9362*1024 <= int(r[2]) <= int(r[3]) <= 1227030528 for r in rows)
assert all(int(rows[j][1])==(361*int(rows[j][3])+1227030528-1)//1227030528 for j in range(9))
d=[int(r[1]) for r in rows[:8]]
assert d==[361,360,356,350,343,333,324,314]
m=re.search(r'^exact h 8 even (\d+) mass (\d+) nodes (\d+) pairs (\d+)$',s,re.M)
assert m and int(m[2])==10*20**9
lo=F(prod(d)*int(m[1]),1227030528)
up=F(prod([361,361,355,350,343,333,318])*224146764297535603873331,252608512)
ratio=lo/up
assert ratio==F(2006876835068547687309621870723072,1900325852902588505153128653253553)>F(1056,1000)
print('PASS n19 m26 exact lower/upper ratio',ratio)
