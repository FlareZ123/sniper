import sys
expected={10:[2,0],11:[13,0],12:[145,16,2,0],13:[1362,222,51,22,6,0]}
for arg in sys.argv[1:]:
 n=int(arg); bad={tuple(map(int,l.split())) for l in open(f'bad{n}.txt')}
 def canon(p):
  return min(tuple((s*(v-q[0]))%n for v in q) for q in (p,p[::-1]) for s in (1,-1))
 def neighbors(p):
  return [[canon(q[:i][::-1]+q[i:]) for i in range(2,n)] for q in (p,p[::-1])]
 assert all(len(p)==n and set(p)==set(range(n)) and canon(p)==p for p in bad)
 N={p:neighbors(p) for p in bad}
 print('n',n,'bad',len(bad),'max-min',max((min(1+sum(v in bad for v in q) for q in N[p]) for p in bad),default=0))
 for d in range(2,n):
  S=set(bad); sizes=[len(S)]
  while True:
   T={p for p in S if min(1+sum(v in S for v in q) for q in N[p])>=d}
   if T==S:break
   S=T;sizes.append(len(S))
  print('d',d,'layer sizes',sizes)
  if d==3 and n in expected:assert sizes==expected[n]
  if not S:break
