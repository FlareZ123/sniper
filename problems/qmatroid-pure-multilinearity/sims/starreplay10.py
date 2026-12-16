import concurrent.futures, subprocess, re, collections, pathlib
# Prioritize the slow split shards, and lowest anchor columns for every other type.
jobs=[(0,4,x) for x in list(range(20))+list(range(64,84))]
jobs += [(m,c,-1) for c in range(4,128,4) for m in (131,137,157,251,151,173,0) if (m,c)!=(0,4)]
assert len(jobs)==256
pathlib.Path('star-logs').mkdir(exist_ok=True)
def job(a):
 m,c,s=a; text=subprocess.check_output(['./star42',str(m),str(c),'0']+([str(s)] if s>=0 else []),text=True); row=text.splitlines()[-1]; g=re.match(r'mod=(\d+) b0=(\d+) shard=(-?\d+) stop=(\d+) solutions=(\d+) scalar=(\d+) leaves=(\d+)',row); assert g and tuple(map(int,g.groups()[:4]))==(m,c,s,0); pathlib.Path(f'star-logs/{m}-{c}-{s}.log').write_text(text); return m,c,s,tuple(map(int,g.groups()[4:])),row
sums=collections.defaultdict(lambda:[0,0,0,0])
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 for f in concurrent.futures.as_completed([pool.submit(job,a) for a in jobs]):
  m,c,s,counts,row=f.result();print(row,flush=True); sums[m][0]+=1
  for i,x in enumerate(counts):sums[m][i+1]+=x
print('COMPLETE',dict(sums),flush=True)
