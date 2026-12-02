from itertools import product, combinations
TABLES=[((3,)*5,'''02110 11001
22202 01110
10220 01002
01022 10200
20011 01100
11101 00022
12000 01212
00102 12010
21120 00002
02221 10112
11212 00100
12112 00200
01210 10122'''),((3,)*5,'''10010 22121
21112 02021
22100 01021
20221 02100
01020 22111
11201 02120
00102 22021
12022 21111
02210 20121
11111 22000
21000 02111
22001 01120
12120 01001
02011 21120'''),((2,3,3,3,3),'''12101 00212
01120 10011
11210 00002
02000 10111
10022 02210
00202 11011
10220 01112
00211 12022
02212 10120
01021 10110
11012 00221
00112 11200
10010 01121
12222 00000
11202 02010''')]
# Directly evaluate the retraction as a vertex map (not the author's helper).
for dims,table in TABLES:
 V=list(product(*map(range,dims)))
 pairs=[tuple(tuple(map(int,w)) for w in line.split()) for line in table.splitlines()]
 S,T=map(tuple,zip(*pairs));target=set(S+T);k=len(S)
 assert len(target)==2*k and target<=set(V)
 def e(x,y):return sum(a!=b for a,b in zip(x,y))==len(dims)
 assert set(frozenset((x,y)) for x,y in combinations(target,2) if e(x,y))==set(map(frozenset,pairs))
 f={}
 for x in V:
  if x in S:f[x]=x
  else:
   I=[i for i,y in enumerate(S) if e(x,y)]
   assert I
   f[x]=T[I[-1]] # deliberately last rather than first
 assert all(f[x]==x for x in target)
 assert all(not e(f[x],f[y]) or e(x,y) for x,y in combinations(V,2))
 print(dims,k,'all vertex pairs PASS')
