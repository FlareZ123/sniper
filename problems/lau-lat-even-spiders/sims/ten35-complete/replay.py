#!/usr/bin/env python3
"""Exact replay of length-ten certificates; no search or SAT trust required.

Run from anywhere. By default uses all earlier and new literal data in the
repository. --new-only is useful when checking this packet in isolation.
"""
import argparse, concurrent.futures, os, pathlib, shutil, subprocess, tempfile
A = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
HERE = pathlib.Path(__file__).resolve().parent
NEW = [43,46,49,50,51,52,53,*range(55,70)]
OLD = ['length10-agent1.txt','length10-witnesses-10-19.txt','length10-witnesses-20-34.txt','ten35/edges.txt']
NEW_FILES = ['new-43-53.txt','new-55-59.txt','new-60-64.txt','new-65-69.txt']

def check(line):
    p=line.split(); k,H,O,h=map(int,p[:4])
    if len(p)==5:
        s=p[4]; assert len(s)==20*k and set(s)<=set(A)
        es=[64*A.index(s[i])+A.index(s[i+1]) for i in range(0,len(s),2)]
    else:
        es=list(map(int,p[4:])); assert len(es)==10*k
        s=''.join(A[x//64]+A[x%64] for x in es)
    assert H!=O and h+sum(es[::10])==H
    vals=[h]+es
    for i in range(k):
        r=es[10*i:10*i+10]+[0]
        vals.extend((O if j%2==0 else H)-r[j]-r[j+1] for j in range(10))
    assert sorted(vals)==list(range(1,20*k+2))
    return k,H,O,h,s

def data(new_only):
    new_files=[HERE/f for f in NEW_FILES]
    files=new_files if new_only else [*(HERE.parent/f for f in OLD),*new_files]
    rows=[check(line) for f in files for line in f.read_text().splitlines() if line.strip()]
    # Every old and new row is checked; the earliest data file is decimal.
    ks=[r[0] for r in rows]
    assert sorted(ks)==(NEW if new_only else list(range(3,70))),ks
    print('PASS literal permutations/incidences:',len(ks),'cases',sum(ks),'legs',sum(20*k+1 for k in ks),'labels',flush=True)
    return rows

def witness(row):
    k,H,O,h,s=row
    es=[64*A.index(s[i])+A.index(s[i+1]) for i in range(0,len(s),2)]
    rs=[]
    for i in range(k):
        r=es[10*i:10*i+10]+[0]
        vs=[(O if j%2==0 else H)-r[j]-r[j+1] for j in range(10)]
        rs.append('['+','.join(map(str,r[:10]+vs))+']')
    literal='[\n  '+',\n  '.join(rs)+'\n]'
    return f'''import Core
namespace SpiderTen35
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
def rows{k} : List (List Nat) := {literal}
theorem witness{k} : LiteralTwo {k} {H} {O} {h} rows{k} := by
  apply check_sound
  decide
#print axioms witness{k}
end SpiderTen35
'''

def aggregate(ks):
    imports='\n'.join('import W'+str(k) for k in ks)
    s=imports+'\nimport Bound\nnamespace SpiderTen35\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
    s+='theorem exact_two10 (k : Nat) (hk : 3 ≤ k) : (∃ H O h rs, LiteralTwo k H O h rs) ↔ k ≤ 69 := by\n'
    s+='  constructor\n  · rintro ⟨H,O,h,rs,hw⟩\n    by_cases h : k ≤ 69\n    · exact h\n    · exact False.elim (no_two10 (by omega) hw)\n  · intro hle\n'
    s+='    have hc : '+' ∨ '.join('k = '+str(k) for k in ks)+' := by omega\n'
    s+='    rcases hc with '+' | '.join('rfl' for _ in ks)+'\n'
    s+='\n'.join(f'    · exact ⟨_,_,_,_,witness{k}⟩' for k in ks)+'\n'
    s+='#print axioms exact_two10\nend SpiderTen35\n'
    return s

def kernel(rows,lean,jobs,new_only):
    lean=shutil.which(lean) or str(pathlib.Path(lean).resolve())
    with tempfile.TemporaryDirectory(prefix='spider-ten35-') as tmp:
        p=pathlib.Path(tmp)
        for f in ['Core.lean','Bound.lean']:shutil.copyfile(HERE/f,p/f)
        for r in rows:(p/f'W{r[0]}.lean').write_text(witness(r))
        env=dict(os.environ,LEAN_PATH=str(p))
        def run(f):
            opts=[lean,'-j1','--trust=0','--error=hasSorry','-DwarningAsError=true','-o',f'{f}.olean',f'{f}.lean']
            r=subprocess.run(opts,cwd=p,env=env,capture_output=True,text=True)
            if r.returncode:raise RuntimeError(f'{f}: {r.stdout}\n{r.stderr}')
            report=r.stdout+r.stderr
            for line in report.splitlines():
                if 'depends on axioms:' in line:
                    ax=line.split('depends on axioms:',1)[1].strip().strip('[]')
                    assert set(x.strip() for x in ax.split(',') if x.strip())<={'propext','Classical.choice','Quot.sound'},line
            assert 'sorryAx' not in report
            print(f'PASS {f}: {report.strip()}',flush=True)
        run('Core');run('Bound')
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:list(pool.map(run,[f'W{r[0]}' for r in rows]))
        if not new_only:
            (p/'Aggregate.lean').write_text(aggregate(list(range(3,70))))
            run('Aggregate')

def main():
    p=argparse.ArgumentParser();p.add_argument('--new-only',action='store_true');p.add_argument('--data-only',action='store_true');p.add_argument('--lean',default='lean');p.add_argument('--jobs',type=int,default=2);a=p.parse_args()
    rows=data(a.new_only)
    if not a.data_only:kernel(rows,a.lean,a.jobs,a.new_only)
if __name__=='__main__':main()
