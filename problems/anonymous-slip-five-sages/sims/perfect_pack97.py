import itertools as I, sys
P=list(I.permutations(range(5)))
VV=[[(p[i-1] if i else -1,p[i],p[i+1] if i<4 else -1) for i in range(5)] for p in P];V=sorted(set(v for vs in VV for v in vs));VI={v:i for i,v in enumerate(V)}
SV=[[VI[v] for v in vs] for vs in VV];VM=[sum(1<<v for v in vs) for vs in SV];VS=[[s for s in range(120) if v in SV[s]] for v in range(100)];assert len(V)==100 and all(len(ss)==6 for ss in VS)
pi={p:i for i,p in enumerate(P)};A=[]
for g in P:
 for r in range(2):A.append([pi[tuple(g[i] for i in (p[::-1] if r else p))] for p in P])
sol=[];nodes=0
full=(1<<100)-1

def dfs(covered,p):
 global nodes;nodes+=1
 if covered==full:sol.append(tuple(sorted(p)));return
 opts=min(([s for s in VS[v] if not VM[s]&covered] for v in range(100) if not (covered>>v&1)),key=len)
 for s in opts:dfs(covered|VM[s],p+[s])
dfs(0,[])
assert len(sol)==408
orbits={min(tuple(sorted(a[s] for s in p)) for a in A) for p in sol};print('packings',len(sol),'orbits',len(orbits),'nodes',nodes);assert len(orbits)==7
for p in sorted(orbits):print(*p)
with open(sys.argv[1],'w') as f:
 for p in sorted(orbits):print(*p,file=f)
