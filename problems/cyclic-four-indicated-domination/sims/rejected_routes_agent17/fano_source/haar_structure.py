import json,itertools,collections
rows=[]
for case in json.load(open('fano_source/haar_cases.json')):
 n=2*case['n_per_side'];E=case['edges'];N=[0]*n
 for a,b in E:N[a]|=1<<b;N[b]|=1<<a
 girth=n+1
 for s in range(n):
  dist=[-1]*n;par=[-1]*n;dist[s]=0;Q=collections.deque([s])
  while Q:
   u=Q.popleft();A=N[u]
   while A:
    bit=A&-A;A-=bit;v=bit.bit_length()-1
    if dist[v]<0:dist[v]=dist[u]+1;par[v]=u;Q.append(v)
    elif par[u]!=v:girth=min(girth,dist[u]+dist[v]+1)
 bad=None
 for k in range(1,4):
  for cut in itertools.combinations(range(len(E)),k):
   adj=N.copy()
   for e in cut:a,b=E[e];adj[a]^=1<<b;adj[b]^=1<<a
   unseen=(1<<n)-1;cyclic=[]
   while unseen:
    C=0;fringe=unseen&-unseen
    while fringe:
     C|=fringe;unseen&=~fringe;reach=0;A=fringe
     while A:
      bit=A&-A;A-=bit;reach|=adj[bit.bit_length()-1]
     fringe=reach&unseen
    degree=sum((adj[v]&C).bit_count() for v in range(n) if C>>v&1)
    if degree>=2*C.bit_count():cyclic.append(C)
   if len(cyclic)>=2:bad={'cut':list(cut),'component_sizes':[C.bit_count() for C in cyclic]};break
  if bad:break
 r={'n_per_side':case['n_per_side'],'k':case['k'],'girth':girth,'cyclically_four_edge_connected':bad is None,'bad_cut':bad};rows.append(r)
with open('fano_source/haar_structure.json','w') as f:json.dump(rows,f,indent=2)
print(json.dumps({'cases':len(rows),'girth6':sum(r['girth']==6 for r in rows),'cyclic4':sum(r['cyclically_four_edge_connected'] for r in rows),'failures':[r for r in rows if not r['cyclically_four_edge_connected']]}))
