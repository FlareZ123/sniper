#!/usr/bin/env python3
"""Replay the complete strict certificate in bounded modules (Lean 4.36.0-rc2)."""
import concurrent.futures, lzma, os, re, subprocess, sys, tempfile
from pathlib import Path

src = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('SpiderSeven2.lean.xz')
lean = os.environ.get('LEAN', 'lean')
s = lzma.decompress(src.read_bytes()).decode() if src.suffix=='.xz' else src.read_text()
a=s.index('theorem witness_26'); b=s.index('-- The earlier checked witnesses')
ws=[x for x in re.split(r'(?=theorem witness_\d+)',s[a:b]) if x.strip()]
assert len(ws)==23
with tempfile.TemporaryDirectory() as td:
    p=Path(td)
    env=dict(os.environ,LEAN_PATH=td+os.pathsep+os.environ.get('LEAN_PATH',''))
    def run(name):
        proc=subprocess.run([lean,'-j','1','-DwarningAsError=true','-o',name+'.olean',name+'.lean'],cwd=td,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if proc.returncode:
            print(proc.stdout,flush=True)
            proc.check_returncode()
        reports=proc.stdout.splitlines()
        for line in reports:
            if 'depends on axioms:' in line:
                ax=line.split('depends on axioms:',1)[1].strip().strip('[]')
                assert set(x.strip() for x in ax.split(',') if x.strip()) <= {'propext','Classical.choice','Quot.sound'},line
        return proc.stdout
    (p/'Core.lean').write_text(s[:a]+'\nend SpiderSeven2\n')
    print(run('Core'),end='',flush=True)
    names=[]
    for i in range(0,len(ws),3):
        name='Witness'+str(i//3); names.append(name)
        (p/(name+'.lean')).write_text('import Core\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace SpiderSeven2\n'+''.join(ws[i:i+3])+'\nend SpiderSeven2\n')
    with concurrent.futures.ThreadPoolExecutor(max_workers=min(4,int(os.environ.get('JOBS','4')))) as pool:
        for out in pool.map(run,names): print(out,end='',flush=True)
    (p/'Complete.lean').write_text(''.join('import '+n+'\n' for n in names)+'namespace SpiderSeven2\n'+s[b:])
    print(run('Complete'),end='',flush=True)
print('PASS: 23 new witnesses, universal obstruction, and exact-slice aggregation.')
