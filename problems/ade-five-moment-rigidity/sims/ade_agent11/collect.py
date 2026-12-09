import json,glob,pickle,math,sys,lzma,collections,os
cols=pickle.load(open('cols.pkl','rb'));N=319
R=[c[2] for c in cols];FAM=[c[1] for c in cols];lo,hi=map(int,sys.argv[1:3]);byroot={}
def rootkey(H):return tuple(H[0])
for fn in glob.glob('recurse*.json')+glob.glob('fast*.json')+glob.glob('proj[0-9]*.json'):
 try:j=json.load(open(fn))
 except:continue
 rem={rootkey(x[1]) for x in j.get('rem',[])};rr=collections.defaultdict(list)
 if 'records' in j:
  for x in j['records']:
   k,H,tag,*z=x;rr[rootkey(H)].append((k,tuple(map(tuple,H)),tag,z[0] if z else None))
 else:
  for k,H,z in j.get('cuts',[]):rr[rootkey(H)].append((k,tuple(map(tuple,H)),'r',z))
  for k,H,tag in j.get('direct',[]):rr[rootkey(H)].append((k,tuple(map(tuple,H)),tag,None))
 for root,rs in rr.items():
  if root in rem:continue
  if root not in byroot or len(rs)<len(byroot[root][1]):byroot[root]=(fn,rs)
expected=[(i,a) for i,c in enumerate(cols) if lo<=c[0]<=hi for a in range(1,N//c[2]+1)]
miss=[(cols[i][:3],a) for i,a in expected if (i,a) not in byroot];print('expected',len(expected),'missing',miss,flush=True)
assert not miss
# exact coverage reconstruction; every recorded branch must be consumed once.
D=[];di={};stream=[];rootdirs=[];allstates=[];counts=collections.Counter();usedfiles=collections.Counter()
for root in expected:
 fn,rs=byroot[root];usedfiles[fn]+=1;d={}
 for k,H,tag,z in rs:
  if H in d:raise RuntimeError(('duplicate',root,H))
  d[H]=(k,tag,z)
 local=set();start=len(stream)
 def visit(k,H):
  assert H in d,(root,k,H);l,tag,z=d.pop(H);assert 0<=l<=k
  gap=k-l
  if z is None:
   assert tag in ('family','budget','nonzero','projdirect'),tag
   stream.append([gap,{'family':-1,'nonzero':-2,'budget':-3,'projdirect':-4}[tag]])
   counts[tag]+=1
  else:
   assert tag in ('r','p','t'),tag
   g=math.gcd(*(abs(int(a)) for a in z));assert g
   z=tuple(int(a)//g for a in z)
   if z not in di:di[z]=len(D);D.append(z)
   d0=di[z];local.add(d0);stream.append([gap,d0*2+(tag=='p')]);counts[tag]+=1
   allstates.append((root,len(stream)-1,l,H,tag,d0))
  if gap:
   counts['split']+=1;p=N-sum(R[i]*a for i,a in H if a>0);q=N+sum(R[i]*a for i,a in H if a<0)
   for i in range(l,k):
    for a in range(-(q//R[i]),p//R[i]+1):
     if a:visit(i,H+((i,a),))
 visit(root[0],(root,));assert not d,(root,len(d))
 rootdirs.append([root,start,len(stream),sorted(local)])
print('counts',dict(counts),'directions',len(D),'stream',len(stream),'rootpool sum',sum(len(x[-1]) for x in rootdirs),'files',len(usedfiles),flush=True)
obj={'range':[lo,hi],'dirs':D,'stream':stream};data=json.dumps(obj,separators=(',',':')).encode();z=lzma.compress(data,preset=9);print('raw',len(data),'xz',len(z),flush=True);open(f'fixed-{lo}-{hi}.json','wb').write(data);open(f'fixed-{lo}-{hi}.json.xz','wb').write(z)
pickle.dump((obj,rootdirs,allstates),open(f'collect-{lo}-{hi}.pkl','wb'))
