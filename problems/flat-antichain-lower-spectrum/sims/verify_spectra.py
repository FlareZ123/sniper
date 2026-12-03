from itertools import combinations
from math import comb
W7='''14 A 012 034 135 245 236 146 056
17 A 012 034 135 245 236 146
18 A 012 013 023 124 345 156 256
19 A 012 013 023 145 246 356
20 A 012 034 135 245 236
21 A 012 013 234 045 256
22 A 012 013 023 145 246
23 A 012 034 135 245
24 A 012 013 234 045
25 A 012 013 023 045
26 A 012 034 135
27 A 012 013 234
28 A 012 013 023
29 A 012 034
30 A 012 013
32 A 012
35 A'''
W8='''26 A 012 025 036 047 125 134 156 157 167 237 246 345 567
27 B 0124 0147 0157 0234 0256 0357 0467 1236 1356 1467 2367 2457 3456
28 B 0134 0137 0146 0157 0234 0256 0357 0467 1245 1346 2367 2457 3456
29 B 0134 0135 0156 0234 0247 1234 1256 1357 1467 2367 2457 3456
30 B 0156 0235 0236 0246 0256 0257 0456 1247 1256 1345 1347 1367 2347 4567
31 B 0134 0156 0167 0235 0256 0457 1246 1256 1367 2347 2367 2456 2457
32 B 0125 0127 0234 0245 0256 0257 0356 0457 1234 1237 1256 1347 1367 2456 3467
33 B 0136 0145 0146 0156 0235 0237 0356 0457 1247 1256 1346 1457 2347 2356 2367
34 B 0124 0127 0146 0156 0167 0234 0346 0356 1237 1247 1367 1467 2367 2567 4567
35 A 026 037 056 057 134 135 137 145 146 157 247 345 347 357 457 467
36 A 012 016 025 045 046 067 134 156 346 347 357 457 467
37 A 013 016 017 036 067 124 157 235 257 346 357 367 567
38 B 0156 0167 0256 0257 0267 0357 0457 0567 1256 1467 2347 2357 2567 4567
39 A 013 037 046 125 127 135 136 137 345 347 357 467 567
40 A 013 027 036 037 067 137 145 157 167 347 356 357 567
41 A 026 046 135 145 156 157 236 256 257 267 345 456 457 467 567
42 A 014 023 134 136 167 246 345 356 357
43 A 057 067 125 126 135 145 157 235 236 257 345 357
44 A 012 017 024 045 067 123 127 167 246
45 A 012 013 014 056 234 257 367
46 A 012 034 056 135 146 236
47 A 012 013 045 067 146 157
48 A 012 013 023 045 067 146
49 A 012 013 014 056 234 257
50 A 012 034 056 135 146
51 A 012 013 045 067 146
52 A 012 013 023 045 067
53 A 012 013 014 056 234
54 A 012 034 056 135
55 A 012 013 045 067
56 A 012 013 023 045
57 A 012 013 014 056
58 A 012 034 056
59 A 012 013 045
60 A 012 013 023
61 A 012 013 014
62 A 012 034
63 A 012 013
66 A 012
70 A'''
def verify(n, data, expected):
 L={frozenset(s) for s in combinations(range(n),3)}
 U={frozenset(s) for s in combinations(range(n),4)}
 found=set()
 for line in data.splitlines():
  m,side,*sets=line.split();m=int(m);F={frozenset(map(int,s)) for s in sets}
  assert len(F)==len(sets)
  if side=='A':
   A=F;assert A<=L
   B={b for b in U if not any(a<=b for a in A)}
  else:
   assert side=='B';B=F;assert B<=U
   A={a for a in L if not any(a<=b for b in B)}
  assert A=={a for a in L if not any(a<=b for b in B)}
  assert B=={b for b in U if not any(a<=b for a in A)}
  assert len(A)+len(B)==m and m not in found
  found.add(m)
 assert found==expected
 print(n, len(found), 'explicit witnesses PASS')
verify(7,W7,{14,32,35}|set(range(17,31)))
verify(8,W8,{66,70}|set(range(26,64)))
# Kruskal-Katona shadow lower bounds, complement to 4-sets at n=7
for a in range(2,18):
 r=a;k=4;s=0
 while r:
  x=k
  while comb(x+1,k)<=r:x+=1
  r-=comb(x,k);s+=comb(x,k-1);k-=1
 assert s-a>=5
# Published necessary high-spectrum form for n=8,l=3, d=4.
values=set()
for t in range(1,7):
 for a in range(1,t+1):
  for b in range(min(a,t-a)+1):
   for c in range(b+1):
    D=4*t-comb(a,2)-comb(b,2)-c
    if 0<D<12:values.add(70-D)
assert values=={59,60,61,62,63,66}
print('upper-gap arithmetic PASS')
