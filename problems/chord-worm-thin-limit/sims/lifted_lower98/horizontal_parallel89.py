from horizontal89 import *
import multiprocessing as mp,os,heapq
from pathlib import Path
T=F(369,1000);m=Model(T)
G=zlib.decompress(base64.b64decode(json.load(open('h368.json'))['tree']));E=parse_guide(G,m)
def worker(job):
 A,j,path=job;stack=[(A,j,path)];raw=bytearray();low=F(4);leaves=0;bad=[];t0=time.time();fn='p369_'+(path or 'root');depth=0;kinds=Counter()
 with open(fn+'.jsonl','w') as f:
  while stack and len(raw)<150000:
   A,gi,p=stack.pop();A=m.restrict(A);depth=max(depth,len(p))
   if A is None:tok=63;raw.append(tok);kinds['empty']+=1;f.write(json.dumps([p,tok])+'\n');continue
   if gi is not None and G[gi] not in(0,63):
    tok=G[gi];cs=m.children(A,tok);off=gi+1;inds=[]
    for _ in cs:inds.append(off);off=E[off]
    assert off==E[gi];raw.append(tok);f.write(json.dumps([p,tok])+'\n');stack.extend(reversed([(c,jj,p+str(i)) for i,(c,jj) in enumerate(zip(cs,inds))]));continue
   assert A;b=MidBox(m,A);R,lb,w=b.solve();kinds['solve']+=1
   if lb is not None:
    tok=0;raw.append(tok);leaves+=1;low=min(low,lb);f.write(json.dumps([p,tok,w])+'\n')
   else:
    widths=[d-c for g,o,c,d in A];k=max(range(len(A)),key=lambda i:widths[i]);tok=k+1
    if R.success and (R.fun<float(T)+.0001 or (max(widths)<F(1,100) and R.fun<float(T)+.0005)) and len(A)<16:
     g,v=choose_graph(b,R.x)
     if g is not None and (v>.0001 or max(widths)<F(1,500)):tok=64+g;kinds['newadd']+=1
    if max(widths)<F(1,100000) and tok<64:bad.append(p);break
    raw.append(tok);f.write(json.dumps([p,tok])+'\n');stack.extend(reversed([(c,None,p+str(i)) for i,c in enumerate(m.children(A,tok))]));kinds['newsplit']+=tok<64
   if kinds['solve']%2000==0:print('P369',path,len(raw),leaves,'pending',len(stack),'elapsed',round(time.time()-t0,1),flush=True);f.flush()
 complete=not stack and not bad;Path(fn+'.raw').write_bytes(raw);info={'path':path,'complete':complete,'nodes':len(raw),'leaves':leaves,'low':str(low),'depth':depth,'kinds':dict(kinds),'elapsed':time.time()-t0};Path(fn+'.meta').write_text(json.dumps(info));print('DONE369',info,flush=True);return info
if __name__=='__main__':
 # Split only along existing guide branch nodes; retain exact parent tokens.
 front=[((),0,'')];parents={}
 while len(front)<64:
  k=max(range(len(front)),key=lambda i:E[front[i][1]]-front[i][1]);A,j,p=front.pop(k);A=m.restrict(A);assert A is not None;tok=G[j];assert tok not in(0,63);cs=m.children(A,tok);off=j+1;ch=[]
  for i,c in enumerate(cs):ch.append((c,off,p+str(i)));off=E[off]
  assert off==E[j];parents[p]=tok;front.extend(ch)
 print('START369',len(front),len(parents),'guide',len(G),flush=True)
 Path('p369_parents.json').write_text(json.dumps(parents));front.sort(key=lambda t:E[t[1]]-t[1],reverse=True)
 with mp.Pool(4) as pool:rs=list(pool.imap_unordered(worker,front,chunksize=1))
 if not all(x['complete'] for x in rs):print('INCOMPLETE369',flush=True);raise SystemExit(1)
 raw=bytearray();n=leaves=0;low=min(F(x['low']) for x in rs);P={x['path']:x for x in rs}
 with open('h369.jsonl','wb') as f:
  def walk(p):
   global n,leaves
   if p in parents:
    tok=parents[p];raw.append(tok);f.write((json.dumps([p,tok])+'\n').encode());n+=1
    k=(1 if not p else len(m.arrays[tok-64])) if tok>=64 else 2
    for i in range(k):walk(p+str(i))
   else:
    x=P[p];fn='p369_'+(p or 'root');raw.extend(Path(fn+'.raw').read_bytes());n+=x['nodes'];leaves+=x['leaves']
    with open(fn+'.jsonl','rb') as src:
     import shutil;shutil.copyfileobj(src,f)
  walk('')
 assert n==len(raw);data={'target':str(T),'norm':str(T),'nodes':n,'leaves':leaves,'sha256':hashlib.sha256(raw).hexdigest(),'encoding':'zlib+base64 uint8 preorder','tree':base64.b64encode(zlib.compress(raw,9)).decode()};Path('h369.json').write_text(json.dumps(data,separators=(',',':'))+'\n');print('COMPLETE369',n,leaves,low,float(low),max(x['depth'] for x in rs),flush=True)
