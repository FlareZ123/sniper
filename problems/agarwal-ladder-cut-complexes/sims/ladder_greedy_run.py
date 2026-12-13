import sys,subprocess,time
import ladder_shell_fixed as f
from math import comb
from pathlib import Path

def fast(m,d,P,seed=0):
    start=time.time();s=f'{m} {d} {len(P)} {seed}\n'+' '.join(map(str,P))+'\n'
    p=subprocess.run([str(Path(__file__).with_name('ladder_greedy'))],input=s,text=True,capture_output=True,timeout=240)
    print('native',m,d,len(P),seed,p.stdout.strip(),round(time.time()-start,2),flush=True)
    return p.returncode==0 and p.stdout.startswith('PASS ')
# replay fixed theorem using same recursive checks, native fallback
src=Path(f.__file__).read_text().replace('if comb(m,d)>200000:', 'if m>25:').replace('if greedy(m,d,F,seed):','if fast(m,d,F,seed):')
exec(compile(src,'<native-replay>','exec'),{'__name__':'__main__','fast':fast})
