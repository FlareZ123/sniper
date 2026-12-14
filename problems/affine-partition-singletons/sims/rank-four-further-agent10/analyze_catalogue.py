import ast,itertools,collections,sys
p=17;inf=17
perms=[]
for a,b,c,d in itertools.product(range(p),repeat=4):
 if not (a*d-b*c)%p:continue
 first=next(x for x in (a,b,c,d) if x)
 if first!=1:continue
 def f(x):
  if x==inf:return a*pow(c,-1,p)%p if c else inf
  z=(c*x+d)%p
  return (a*x+b)*pow(z,-1,p)%p if z else inf
 perms.append(tuple(f(x) for x in range(18)))
assert len(perms)==4896
for e in range(6,13):
 fn=f'{sys.argv[1] if len(sys.argv)>1 else "/tmp"}/minhigh{e}_10.out'
 arr=[]
 for l in open(fn):
  if l.startswith('WITNESS '):
   bad,B=ast.literal_eval(l[8:]);arr.append((tuple(sorted(bad+[inf])),B))
 assert len(arr)==[104,16,168,76,120,104,106][e-6]
 profiles={}
 for M,B in arr:
  if M in profiles:continue
  imgs=[(tuple(sorted(g[x] for x in M)),g[inf]) for g in perms];key=min(x[0] for x in imgs);ws={w for N,w in imgs if N==key};profiles[M]=(key,ws)
 ans=collections.defaultdict(set);counts=collections.Counter();shapes=collections.defaultdict(set)
 for M,B in arr:
  key,ws=profiles[M];ans[key]|=ws;counts[key]+=1;shapes[key].add(tuple(sorted(collections.Counter(y for y,x in B).values())))
 print('e',e,'actual cases',len(arr),'M-types',len(ans))
 for M,ws in sorted(ans.items()):print('  M',M,'allowed w',sorted(ws),'count',counts[M],'rowmass shapes',sorted(shapes[M]))
