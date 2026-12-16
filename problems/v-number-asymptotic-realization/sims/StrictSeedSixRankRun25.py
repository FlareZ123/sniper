"""Finite support search and exact integer-certificate replay; never accept OPEN."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1';os.environ['MKL_NUM_THREADS']='1'
import StrictSeedSixRank25 as lp
import sys,json,subprocess,time,hashlib,argparse
from pathlib import Path
from multiprocessing import Pool

PREFIX=('cycle','theta','internal')
EXE=str(Path('./sixrank25').resolve())

def intervals(typ,S=None,A=None):
 args=[EXE,str(typ)]
 if S is not None:args += [format(S,'x'),format(A,'x')]
 p=subprocess.run(args,capture_output=True,text=True,check=True)
 if 'status COMPLETE' not in p.stderr:raise RuntimeError(p.stderr)
 return p.stdout.splitlines()

def check_certificate(line,typ,tri,cert):
 S,A,adj,caps,forb=lp.parse_line(line)
 assert tri in (0,1) and isinstance(cert,list) and cert
 v,M,b,names=lp.make_lp(A,S,typ,tri=bool(tri),agg=True,forbidden=forb,caps=caps)
 z={};rhs=0;seen=set()
 for i,a in cert:
  assert type(i)==type(a)==int and 0<=i<len(b) and a>=0 and i not in seen
  seen.add(i);assert b[i]==int(b[i]);rhs+=a*int(b[i]);row=M.getrow(i)
  for j,w in zip(row.indices,row.data):
   assert w==int(w);j=int(j);z[j]=z.get(j,0)+a*int(w)
 assert rhs<0 and all(w>=0 for w in z.values()),(S,A,rhs,min(z.values(),default=0))
 return 1

def walk(typ,line,recs,counts):
 S,A,_,_,_=lp.parse_line(line);rec=next(recs)
 assert rec[1:3]==[format(S,'x'),format(A,'x')],(rec[:3],S,A)
 if rec[0]=='cert':
  counts[0]+=check_certificate(line,typ,rec[3],rec[4]);return
 assert rec[0]=='split';m=rec[3];assert 0<=m<64 and (A&~S)>>m&1;counts[1]+=1
 for ss,aa in [(S,A&~(1<<m)),(S|(1<<m),A)]:
  for sub in intervals(typ,ss,aa):walk(typ,sub,recs,counts)

def propose(typ,line):
 S,A,adj,caps,forb=lp.parse_line(line)
 for tri in (False,True):
  c,stat,nv,nr=lp.cert(A,S,typ,tri=tri,agg=True,forbidden=forb,caps=caps)
  if c is not None:return ['cert',format(S,'x'),format(A,'x'),int(tri),c]
 if S==A:raise RuntimeError(f'OPEN exact support {S:x}, status {stat}')
 r,v,M,b,names=lp.solve(A,S,typ,tri=True,agg=True,forbidden=forb,caps=caps)
 optional=[m for m in range(64) if (A&~S)>>m&1];scores={m:0 for m in optional};ns={}
 if r.success:
  for x,z in zip(v,r.x):
   if x[0]=='n':ns[x[1]]=z
   elif x[0]=='e':
    for m in set(x[1:])&scores.keys():scores[m]+=z
  m=max(optional,key=lambda m:(scores[m]>1e-8 and ns.get(m,0)<1e-8,scores[m],-adj[m].bit_count()))
 else:m=min(optional,key=lambda m:adj[m].bit_count())
 return ['split',format(S,'x'),format(A,'x'),m]

def generate(typ,line,records,counts):
 rec=propose(typ,line);records.append(rec)
 if rec[0]=='cert':counts[0]+=1;return
 counts[1]+=1;S,A,_,_,_=lp.parse_line(line);m=rec[3]
 for ss,aa in [(S,A&~(1<<m)),(S|(1<<m),A)]:
  for sub in intervals(typ,ss,aa):generate(typ,sub,records,counts)

def gen_worker(arg):
 typ,i,line=arg;records=[];counts=[0,0];generate(typ,line,records,counts)
 # Independently replay the whole coverage tree, not only the solver's certificates.
 replay=[0,0];it=iter(records);walk(typ,line,it,replay);assert next(it,None) is None and replay==counts
 return i,records,counts

def replay_worker(arg):
 typ,i,line,records=arg;counts=[0,0];it=iter(records);walk(typ,line,it,counts);assert next(it,None) is None
 return i,counts

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('case',type=int,choices=(0,1,2));p.add_argument('--verify',action='store_true');p.add_argument('--jobs',type=int,default=3);p.add_argument('--out',type=Path);a=p.parse_args();typ=a.case;st=time.time();fn=a.out or Path(PREFIX[typ]+'_proof.jsonl');lines=intervals(typ)
 print('root intervals',len(lines),flush=True);counts=[0,0]
 if a.verify:
  data={}
  for line in fn.read_text().splitlines():
   i,recs=json.loads(line);assert i not in data;data[i]=recs
  assert set(data)==set(range(len(lines)))
  with Pool(a.jobs) as pool:
   for k,(i,cs) in enumerate(pool.imap_unordered(replay_worker,[(typ,i,line,data[i]) for i,line in enumerate(lines)],chunksize=8),1):
    for j in range(2):counts[j]+=cs[j]
    if k%1000==0:print('checked',k,counts,'sec',round(time.time()-st),flush=True)
 else:
  with Pool(a.jobs) as pool,fn.open('w',buffering=1) as out:
   for k,(i,recs,cs) in enumerate(pool.imap_unordered(gen_worker,[(typ,i,line) for i,line in enumerate(lines)],chunksize=8),1):
    out.write(json.dumps([i,recs],separators=(',',':'))+'\n')
    for j in range(2):counts[j]+=cs[j]
    if k%1000==0:print('checked',k,counts,'sec',round(time.time()-st),flush=True)
 print('EXACT REPLAY PASS',typ,len(lines),counts,'sec',round(time.time()-st),flush=True)
if __name__=='__main__':main()
