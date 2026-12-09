import json,math,subprocess
cases=[]
for n in range(3,17):
 orbs={}
 units=[u for u in range(n) if math.gcd(u,n)==1]
 for k in range(2,n):
  S=[0,1,k]
  key=min(tuple(sorted(u*(s-t)%n for s in S)) for u in units for t in S)
  orbs.setdefault(key,[]).append(k)
 for key,ks in orbs.items():
  k=min(ks);E=[(i,n+(i+s)%n) for i in range(n) for s in [0,1,k]]
  case={'n_per_side':n,'k':k,'normalized_k_class':ks,'edges':E}
  path='fano_source/haar_%d_%d.edges'%(n,k)
  with open(path,'w') as f:
   f.write('%d %d\n'%(2*n,len(E)))
   for a,b in E:f.write('%d %d\n'%(a,b))
  case['path']=path;cases.append(case)
with open('fano_source/haar_cases.json','w') as f:json.dump(cases,f,indent=2)
print('CASES',len(cases),flush=True)
with open('fano_source/haar_games.jsonl','w') as f:
 for case in cases:
  p=subprocess.run(['fano_source/indicated_residual_game',case['path'],'0'],capture_output=True,text=True,check=True)
  r=json.loads(p.stdout);r['n_per_side']=case['n_per_side'];r['k']=case['k'];r['gamma_i']=1+r['remaining_game_value'];r['gap']=r['gamma_i']-case['n_per_side'];r['normalized_k_class']=case['normalized_k_class']
  f.write(json.dumps(r)+'\n');f.flush();print(json.dumps(r),flush=True)
