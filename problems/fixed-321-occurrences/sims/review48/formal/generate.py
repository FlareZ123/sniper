import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from cluster48 import step
from collections import Counter
from functools import lru_cache
R=8
states=[]
@lru_cache(None)
def visit(s):
    q,p,t,cost=s
    z=Counter();actions=[];deps=[]
    for u,v,dc in step(q,p,t):
        cc=cost+dc
        if cc>R or (u and u[0]) or (v and v[0]):continue
        pend=sum(t-op+2 for op in u+v if op)
        if cc+pend>R:continue
        if not pend:
            if cc and t<=cc:
                k=(cc*9+len(u))*9+t
                z[k]+=1;actions.append(('leaf',k))
        elif t<R:
            ss=(u,v,t+1,cc);idx,w=visit(ss);z.update(w);actions.append(('child',ss));deps.append(idx)
    idx=len(states);states.append((s,actions,deps,sorted(z.items())))
    return idx,z
roots=[visit(((0,)*a,(0,)*a,1,0))[0] for a in range(1,9)]
def st(s):
    q,p,t,c=s
    return '⟨'+str(list(q))+','+str(list(p))+','+str(t)+','+str(c)+'⟩'
def act(a):return '.leaf '+str(a[1]) if a[0]=='leaf' else '.child '+st(a[1])
N=100
for i in range(0,len(states),N):
    j=i//N
    text='import '+('ClusterBase' if j==0 else f'ClusterPart{j-1}')+'\nnamespace Agent48.Fixed321.Cluster\nset_option maxHeartbeats 0\nset_option maxRecDepth 8192\nset_option linter.unusedSimpArgs false\n'
    for k in range(i,min(i+N,len(states))):
        s,actions,deps,hist=states[k]
        text+=f'theorem S{k} : evaluate 8 {9-s[2]} {st(s)} = {hist} := by\n'
        text+=f'  have h : actions 8 {st(s)} = [{", ".join(map(act,actions))}] := by decide\n'
        text+='  rw [evaluate, h]\n'
        text+='  simp only [List.foldl_cons, List.foldl_nil'+''.join(', S'+str(d) for d in sorted(set(deps)))+']\n'
        text+='  try rfl\n'
    text+='end Agent48.Fixed321.Cluster\n'
    Path(f'ClusterPart{j}.lean').write_text(text)
print(len(states),roots)
# The exact table is eight root histograms.  The decoder is (start,cost,exit,length,multiplicity).
histograms=[states[i][3] for i in roots]
actual='['+', '.join(f'evaluate 8 8 {st(states[i][0])}' for i in roots)+']'
expected=str(histograms)
table='import ClusterPart16\nnamespace Agent48.Fixed321.Cluster\nset_option maxHeartbeats 0\nset_option maxRecDepth 8192\n'
table+=f'def actualHistograms : List Hist := {actual}\n'
table+=f'def expectedHistograms : List Hist := {expected}\n'
table+='theorem root_certificate : actualHistograms = expectedHistograms := by\n  unfold actualHistograms expectedHistograms\n  rw ['+', '.join('S'+str(i) for i in roots)+']\n'
table+='theorem cluster_types : (expectedHistograms.map List.length).sum = 374 := by decide\n'
table+='theorem cluster_histories : (expectedHistograms.map (fun h => (h.map Prod.snd).sum)).sum = 48647 := by decide\n'
table+='#print axioms root_certificate\n#print axioms cluster_types\n#print axioms cluster_histories\nend Agent48.Fixed321.Cluster\n'
Path('RootCertificate.lean').write_text(table)
assert len(states)==1650 and roots==[455,635,804,973,1142,1311,1480,1649]
assert sum(len(h) for h in histograms)==374 and sum(v for h in histograms for k,v in h)==48647
