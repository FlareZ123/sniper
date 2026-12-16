import sys,subprocess,pathlib,re,concurrent.futures,datetime
p=int(sys.argv[1]); workers=int(sys.argv[2]); mode=0 if p==12 else 2; min1=2 if p==12 else 3
root=pathlib.Path('.'); prefix=f'p{p}.layer'; todo={}
for l in (root/f'p{p}.maxfamilies').read_text().splitlines():todo.setdefault(int(l.split()[0]),set()).add(l)
for d in range(max(todo),0,-1):
 lines=sorted(todo.get(d,set())); source=root/f'{prefix}.{d}.in';source.write_text('\n'.join(lines)+'\n');print(datetime.datetime.now(datetime.timezone.utc),p,d,'input',len(lines),flush=True)
 if not lines: continue
 def run(i):
  log=root/f'{prefix}.{d}.{i}.log';out=root/f'{prefix}.{d}.{i}.out';
  with log.open('w') as err,out.open('w') as stdout:rc=subprocess.run(['/tmp/pcheck_group',str(source),str(workers),str(i),str(p),'0',str(mode),str(min1),'1'],stdout=stdout,stderr=err).returncode
  final=log.read_text().splitlines()[-1]; print('SHARD',d,i,rc,final,flush=True)
  assert rc==0 and final.startswith(f'PASS anchors {len(lines)} '),(i,rc,final)
  children=out.read_text().splitlines();assert all(int(x.split()[0])==d-1 for x in children);return set(children)
 with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
  for children in pool.map(run,range(workers)):todo.setdefault(d-1,set()).update(children)
print('COMPLETE',p,flush=True)
