"""Generate and kernel-check bounded Lean certificates from profiles4/5.txt.
Run from the directory containing EntropyCore.lean and both enumeration files.
Use Lean 4.36.0-rc2 on PATH. The #eval dump is only a witness generator:
every finite arithmetic result and every representative is then kernel checked.
"""
import ast, os, subprocess, sys
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

os.environ['LEAN_PATH']='.'
def lean(*args):
    p=subprocess.run(['lean',*args],capture_output=True,text=True,check=True)
    assert 'sorryAx' not in p.stdout+p.stderr, p.stdout+p.stderr
    return p.stdout
lean('-o','EntropyCore.olean','EntropyCore.lean')
Path('Dump.lean').write_text('''import EntropyCore
open EntropyCritic
def line {α} [ToString α] (xs : List α) : String := "[" ++ String.intercalate "," (xs.map toString) ++ "]"
def lines {α} [ToString α] (xs : List (List α)) : String := "[" ++ String.intercalate "," (xs.map line) ++ "]"
#eval IO.println (lines (profiles 4))
#eval IO.println (lines (profiles 5))
#eval IO.println (line (types 4))
#eval IO.println (line (types 5))
#eval IO.println (lines ((List.range' 1 63).map (fun j => (types 4).map (fun p => fiber 4 p j))))
#eval IO.println (lines ((List.range' 1 63).map (fun j => (types 5).map (fun p => fiber 5 p j))))
''')
p4,p5,t4,t5,b4,b5=map(ast.literal_eval,lean('Dump.lean').splitlines())
def lit(x):return str(x).replace(' ','')
files=[]
for n,ps,ts,bs in [(4,p4,t4,b4),(5,p5,t5,b5)]:
    assert len(ps)==(23 if n==4 else 216)
    assert len(ts)==(24 if n==4 else 75)
    assert len(bs)==63 and all(len(b)==len(ts) for b in bs)
    assert set(ts)==set().union(*map(set,ps))
    lines=Path(f'profiles{n}.txt').read_text().splitlines()
    assert ps==[list(map(int,l.split(':')[1].split())) for l in lines]
    ix=[[ts.index(p) for p in pf] for pf in ps]
    f=Path(f'CertData{n}.lean')
    f.write_text('import EntropyCore\nopen EntropyCritic\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace EntropyCert'+str(n)+'\n'
      +f'def ts : List Nat := {lit(ts)}\n'
      +f'def ix : List (List Nat) := {lit(ix)}\n'
      +f'def ps : List (List Nat) := {lit(ps)}\n'
      +'''def checkSum (n : Nat) (bs : List Int) : Bool :=
  ix.all (fun pf => pf.all (fun i => i < bs.length) &&
    pf.foldl (fun s i => s + bs[i]!) 0 < Int.ofNat n*D)
 theorem index_sound : ix.map (fun pf => pf.map (fun i => ts[i]!)) = ps := by decide +kernel
#print axioms index_sound
'''+f'end EntropyCert{n}\n')
    print(lean('-o',f'CertData{n}.olean',str(f)),end='')
    for j,b in enumerate(bs,1):
        name=f'Cert{n}_{j:02}.lean'; files.append(name)
        Path(name).write_text(f'import CertData{n}\nopen EntropyCritic EntropyCert{n}\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
          +f'def vals : List Int := {lit(b)}\n'
          +f'theorem arithmetic : ts.map (fun p => fiber {n} p {j}) = vals := by decide +kernel\n'
          +f'theorem all_profiles : checkSum {n} (ts.map (fun p => fiber {n} p {j})) = true := by\n  rw [arithmetic]\n  decide +kernel\n'
          +'#print axioms arithmetic\n#print axioms all_profiles\n')
    reps=[list(map(int,l.split(':')[0].split())) for l in lines]
    packed=[sum(x*32**i for i,x in enumerate(w)) for w in reps]
    for off in range(0,len(ps),8):
        name=f'Profile{n}_{off:03}.lean';files.append(name)
        Path(name).write_text(f'import CertData{n}\nopen EntropyCritic EntropyCert{n}\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
          +''.join(f'theorem rep_{i} : profile {n} {packed[i]} = ps[{i}]! := by decide +kernel\n#print axioms rep_{i}\n' for i in range(off,min(off+8,len(ps)))))
if '--generate-only' in sys.argv:
    print(f'Generated {len(files)} proof batches; not checked by this command.')
else:
    def run(f):
        report=lean(f)
        assert 'error:' not in report
        return f,report
    with ThreadPoolExecutor(max_workers=2) as pool:
        for f,report in pool.map(run,files):
            print(f,'PASS',report.strip(),flush=True)
    print(f'{len(files)} proof batches passed')
