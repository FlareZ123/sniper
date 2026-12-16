import json,itertools
D=json.load(open('fano_source/fourpole_orbits.json'))
rows=[]
for row in D['orbits']:
 edges=row['edges']+[(p,26) for p in row['ports']];n=27
 adj=[0]*n
 for a,b in edges:adj[a]|=1<<b;adj[b]|=1<<a
 bad=None
 for k in range(1,4):
  for cut in itertools.combinations(range(len(edges)),k):
   N=adj.copy()
   for e in cut:a,b=edges[e];N[a]^=1<<b;N[b]^=1<<a
   unseen=(1<<n)-1;cyclic=[]
   while unseen:
    C=0;fringe=unseen&-unseen
    while fringe:
     C|=fringe;unseen&=~fringe;reach=0;F=fringe
     while F:
      bit=F&-F;F-=bit;reach|=N[bit.bit_length()-1]
     fringe=reach&unseen
    ecount=sum((N[v]&C).bit_count() for v in range(n) if C>>v&1)//2
    if ecount>=C.bit_count():cyclic.append(C)
   if len(cyclic)>=2:bad={'cut':list(cut),'parts':[C.bit_count() for C in cyclic]};break
  if bad:break
 r={'id':row['id'],'capped_cyclically4':bad is None,'bad':bad};rows.append(r);print(r,flush=True)
with open('fano_source/fourpole_cut_check.json','w') as f:json.dump(rows,f,indent=2)
