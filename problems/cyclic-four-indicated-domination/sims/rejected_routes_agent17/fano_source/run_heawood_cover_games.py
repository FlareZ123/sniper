import json,subprocess,time
D=json.load(open('fano_source/heawood_double_cover_orbits.json'))
summary=[]
with open('fano_source/heawood_cover_games.jsonl','w') as f:
 for row in D['orbits']:
  m=row['pattern'];values=[None]*28
  for orb in row['vertex_orbits']:
   x=orb[0]
   p=subprocess.run(['fano_source/indicated_residual_game','fano_source/heawood_cover_%d.edges'%m,str(x)],capture_output=True,text=True,check=True)
   r=json.loads(p.stdout);r['pattern']=m;r['vertex_orbit']=orb
   f.write(json.dumps(r)+'\n');f.flush();print(json.dumps(r),flush=True)
   for v in orb:values[v]=r['remaining_game_value']
  adj=[{v} for v in range(28)]
  for a,b in row['edges']:adj[a].add(b);adj[b].add(a)
  opening=[1+max(values[x] for x in adj[u]) for u in range(28)]
  rr={'pattern':m,'gamma_i':min(opening),'first_selection_residual_values':values,'opening_values':opening,'cyclically_four_edge_connected':row.get('cyclically_four_edge_connected',False)}
  summary.append(rr)
  with open('fano_source/heawood_cover_games_summary.json','w') as s:json.dump(summary,s,indent=2)
  print('SUMMARY '+json.dumps(rr),flush=True)
