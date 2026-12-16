import itertools,json,subprocess
pairs=list(itertools.combinations(range(6),2))
def matchings(S):
 if not S:yield [];return
 a=min(S)
 for b in sorted(S-{a}):
  for M in matchings(S-{a,b}):yield [(a,b)]+M
lines=list(matchings(set(range(6))))
assert len(lines)==15
E=[(pairs.index(d),15+j) for j,L in enumerate(lines) for d in L]
with open('fano_source/doily.edges','w') as f:
 f.write('30 45\n')
 for a,b in E:f.write('%d %d\n'%(a,b))
R=[]
for x in [0,15]:
 p=subprocess.run(['fano_source/indicated_residual_game','fano_source/doily.edges',str(x)],capture_output=True,text=True,check=True)
 r=json.loads(p.stdout);R.append(r);print(json.dumps(r),flush=True)
# An indication in either class has itself and neighbors in the opposite class.
gamma=1+max(r['remaining_game_value'] for r in R)
result={'duads':pairs,'lines':lines,'residuals':R,'gamma_i':gamma,'alpha':15,'gap':gamma-15}
with open('fano_source/doily_game.json','w') as f:json.dump(result,f,indent=2)
print(json.dumps({'gamma_i':gamma,'gap':gamma-15}),flush=True)
