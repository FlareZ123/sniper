"""Generate and optionally kernel-check the exact finite nine-vertex certificate.
Usage: python3 generate.py --out /tmp/nine --lean /path/to/lean
The Python search only proposes data; Lean validates all tables and closure.
"""
import argparse,contextlib,hashlib,io,os,runpy,subprocess
from collections import defaultdict
from pathlib import Path

ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,required=True);ap.add_argument('--lean');ap.add_argument('--search',type=Path,default=Path(__file__).resolve().parents[1]/'verify_nine13.py');args=ap.parse_args()
out=args.out.resolve();out.mkdir(parents=True,exist_ok=True)
with contextlib.redirect_stdout(io.StringIO()):ns=runpy.run_path(str(args.search))
R,D,E,P,S=map(ns.get,['R','D','E','P','S']);idx={d:i for i,d in enumerate(D)}
code=lambda s:sum(x<<(5*u) for u,x in enumerate(s))
keys=sorted(map(code,S))
pack=lambda xs,w:sum(x<<(w*i) for i,x in enumerate(xs))
hexn=lambda x:'0x'+format(x,'x')
# A two-level perfect-hash table. Membership always compares the entire key;
# hash placement is not a trusted part of the proof.
m,N=509,1031;buckets=defaultdict(list)
for x in keys:buckets[x%m].append(x)
slots=[0]*N;disp=[0]*m
for b,kk in sorted(buckets.items(),key=lambda x:-len(x[1])):
    raw=[x//m % N for x in kk];assert len(set(raw))==len(raw)
    for d in range(N):
        ids=[(p+d)%N for p in raw]
        if all(slots[p]==0 for p in ids):break
    else:raise RuntimeError('hash placement failed')
    disp[b]=d
    for p,x in zip(ids,kk):slots[p]=x+1
nextT=[]
for u,v in D:
    row=R[v];a=row.index(u)
    pp=[idx[v,row[p[(p.index(a)+1)%len(row)]]] for p in P[len(row)]]
    nextT.extend(pp+[0]*(32-len(pp)))
movT=[]
for d in [4,5]:
    for p in range(32):
        for a in range(5):
            vals=[]
            if p<len(P[d]) and a<d:
                vals=[q+32*P[d][q][(P[d][q].index(a)-1)%d] for q in ns['M'][d][p][a]]
            movT.extend(vals+[0]*(4-len(vals)))
head=[v for u,v in D];rev=[]
for u,row in enumerate(R):rev.extend([idx[v,u] for v in row]+[0]*(5-len(row)))
Es=[(u,v,a,b,idx[u,v],idx[v,u]) for u,v,a,b in E]
fields={'R':str([list(r) for r in R]),'D':'['+','.join('('+str(u)+','+str(v)+')' for u,v in D)+']',
        'P4':str([list(p) for p in P[4]]),'P5':str([list(p) for p in P[5]]),
        'degrees':hexn(pack(list(map(len,R)),3)),'heads':hexn(pack(head,4)),
        'incoming':hexn(pack(rev,6)),'nextTable':hexn(pack(nextT,6)),
        'moveTable':hexn(pack(movT,8)),'disps':hexn(pack(disp,11)),
        'slots':hexn(pack(slots,46)),'initialLabels':hexn(pack([42]*42,6)),
        'edges':'['+','.join('⟨'+','.join(map(str,e))+'⟩' for e in Es)+']',
        'target':str(code(tuple(len(P[len(row)])-1 for row in R)))}
base=Path(__file__).with_name('NinePacked13.lean.in').read_text()
for k,v in fields.items():base=base.replace('@@'+k+'@@',v)
assert '@@' not in base
(out/'NinePacked13.lean').write_text(base)
(out/'NineTables13.lean').write_text('''import NinePacked13
open NinePacked13
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace NinePacked13
theorem successors_checked : nextOk = true := by decide
theorem moves_checked : moveOk = true := by decide
theorem target_reverse : valid target = true ∧ (List.range 9).all (fun u => rankAt target u == (perms (degree u)).length - 1) = true := by decide
#print axioms successors_checked
#print axioms moves_checked
#print axioms target_reverse
end NinePacked13
''')
for j in range(9):
    s='import NinePacked13\nnamespace NinePacked13\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'
    for k in range(j*8,min(65,j*8+8)):s+=f'theorem chunk_{k} : chunk {k} = true := by decide\n'
    s+='end NinePacked13\n';(out/f'NineChunks13_{j}.lean').write_text(s)
s='\n'.join(f'import NineChunks13_{j}' for j in range(9))+'\nimport NineTables13\nnamespace NinePacked13\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\ntheorem all_chunks : (List.range 65).all chunk = true := by\n'
s+='  apply List.all_eq_true.mpr\n  intro k hk\n  have hbound := List.mem_range.mp hk\n  have hc : '+' ∨ '.join(f'k = {k}' for k in range(65))+' := by omega\n'
s+='  rcases hc with '+' | '.join('h' for _ in range(65))+'\n'
for k in range(65):s+=f'  · rw [h]; exact chunk_{k}\n'
s+='''theorem nine_mirror_impossible : ¬ Reach target := not_reachable all_chunks
theorem slot_count : ((List.range 1031).filter (fun i => slot i != 0)).length = 574 := by decide

theorem full_certificate :
    graphOk = true ∧ connectedOk = true ∧ permsOk = true ∧ nextOk = true ∧
    localOk = true ∧ moveOk = true ∧ edgeOk = true ∧ initOk = true ∧
    ((faceData 0).1 = 14 ∧ (faceData target).1 = 14) ∧
    (valid target = true ∧ (List.range 9).all (fun u => rankAt target u == (perms (degree u)).length - 1) = true) ∧
    ((List.range 1031).filter (fun i => slot i != 0)).length = 574 ∧ ¬ Reach target :=
  ⟨graph_checked, connected_checked, permutations_checked, successors_checked,
   local_checked, moves_checked, edges_checked, labels_checked, endpoint_faces,
   target_reverse, slot_count, nine_mirror_impossible⟩
#print axioms nine_mirror_impossible
#print axioms full_certificate
end NinePacked13
'''
(out/'NineResult13.lean').write_text(s)
order=['NinePacked13','NineTables13']+[f'NineChunks13_{j}' for j in range(9)]+['NineResult13']
for mod in order:
    p=out/(mod+'.lean');print(hashlib.sha256(p.read_bytes()).hexdigest(),p.name)
if args.lean:
    env=os.environ.copy();env['LEAN_PATH']=str(out)+(os.pathsep+env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
    subprocess.run([args.lean,'--version'],check=True)
    for mod in order:
        print('Checking',mod,flush=True)
        subprocess.run([args.lean,'-o',str(out/(mod+'.olean')),str(out/(mod+'.lean'))],env=env,check=True)
