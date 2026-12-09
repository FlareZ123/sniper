from itertools import combinations
from collections import Counter
from math import comb

rows=[7,28,92,102,108,112,120,120,120,120,124]
parts=[{0,1,2},{3,4},{5,6}]
n=18
adj=[0]*n
def edge(i,j):
    adj[i]|=1<<j
    adj[j]|=1<<i
for part in parts:
    for i,j in combinations(sorted(part),2):edge(i,j)
for j,t in enumerate(rows):
    for i in range(7):
        if t>>i&1:edge(i,7+j)
c=[0]*(n+1)
for m in range(1<<n):
    if all(not(adj[i]&m)for i in range(n)if m>>i&1):c[m.bit_count()]+=1
expected=[1,18,106,295,551,803,841,624,321,109,22,2]
assert c==expected+[0]*7
q=[1,18,104,259,343,285,155,54,11,1]
assert [ (q[i] if i<len(q) else 0)+2*(q[i-2] if 2<=i<len(q)+2 else 0) for i in range(12)]==expected
hist=Counter()
cc=[0]*(n+1)
for m in range(128):
    if any((m&sum(1<<i for i in part)).bit_count()>1 for part in parts):continue
    s=m.bit_count()
    a=sum(bool(t&m)for t in rows)
    assert a>=s
    hist[s,a]+=1
    for j in range(12-a):cc[s+j]+=comb(11-a,j)
assert cc==c
assert hist==Counter({(0,0):1,(1,1):1,(1,2):1,(1,6):1,(1,8):3,(1,9):1,(2,9):4,(2,10):9,(2,11):3,(3,11):12})
vis=1
while True:
    old=vis
    for i in range(n):
        if vis>>i&1:vis|=adj[i]
    if vis==old:break
assert vis==(1<<n)-1
print("PASS: connected n=18, alpha=11, tau=7, exact coefficients",expected)
