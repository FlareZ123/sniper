import json,math,subprocess
cases=[]
for n in range(4,17,2):
 unused=set(range(1,n//2,2))
 while unused:
  k=min(unused);ks={k}
  if math.gcd(n,k)==1:
   ik=pow(k,-1,n);ks.add(min(ik,n-ik))
  unused-=ks
  E=[(i,(i+1)%n) for i in range(n)]+[(i,n+i) for i in range(n)]+[(n+i,n+(i+k)%n) for i in range(n)]
  assert len({tuple(sorted(e)) for e in E})==3*n
  path='fano_source/petersen_%d_%d.edges'%(n,k)
  with open(path,'w') as f:
   f.write('%d %d\n'%(2*n,len(E)))
   for a,b in E:f.write('%d %d\n'%(a,b))
  cases.append({'n_per_side':n,'k':k,'k_class':sorted(ks),'edges':E,'path':path})
with open('fano_source/petersen_cases.json','w') as f:json.dump(cases,f,indent=2)
print('CASES',len(cases),flush=True)
with open('fano_source/petersen_games.jsonl','w') as f:
 for case in cases:
  vals=[]
  for x in [0,case['n_per_side']]:
   p=subprocess.run(['fano_source/indicated_residual_game',case['path'],str(x)],capture_output=True,text=True,check=True)
   r=json.loads(p.stdout);vals.append(r)
  r={'n_per_side':case['n_per_side'],'k':case['k'],'k_class':case['k_class'],'residuals':vals,'gamma_i':1+max(v['remaining_game_value'] for v in vals)}
  r['gap']=r['gamma_i']-case['n_per_side'];f.write(json.dumps(r)+'\n');f.flush();print(json.dumps(r),flush=True)
