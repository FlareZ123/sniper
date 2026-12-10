#!/usr/bin/env python3
"""Replay existing label censuses; replace puncture lookup with rank-free interpolation.

All outputs stay in SNIPER_REPLAY_OUT or a temporary directory.
Each mode is a separate finite relaxation experiment.
"""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
from functools import reduce
import hashlib, os, subprocess, sys, tempfile

here = Path(__file__).resolve().parent
mode = sys.argv[1]
assert mode in ('zero','one','two','three')
out = Path(os.environ.get('SNIPER_REPLAY_OUT', tempfile.mkdtemp(prefix='direct48-'))).resolve()
out.mkdir(parents=True, exist_ok=True)
def build(source, name):
    subprocess.run(['g++','-O3','-std=c++17',str(here/source),'-o',str(out/name)],check=True)
    return out/name
def run(args,name,check=True):
    path=out/(name+'.out')
    with path.open('wb') as stdout, (out/(name+'.log')).open('wb') as stderr:
        p=subprocess.run([str(x) for x in args],stdout=stdout,stderr=stderr,check=check)
    print(name,'exit',p.returncode,flush=True)
    return path,p.returncode
def parallel(specs):
    with ThreadPoolExecutor(min(4,len(specs))) as ex:
        return list(ex.map(lambda s:run(*s),specs))
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

if mode=='zero':
    k=build('kernel33394.cpp','k333')
    p=build('puncture94.cpp','puncture')
    specs=[([k,b-a,a],f'labels-{a}') for a,b in [(0,70),(70,140),(140,210),(210,277)]]
    inputs=[x[0] for x in parallel(specs)]
    original,_=run([p,*inputs],'original')
    assert sha(original)=='526f94f35058f49f485af8a88f91724841c1c2eb64417ad064fefb2e3d2c44f5'
    oldStart,n=0,710
elif mode=='one':
    k=build('one-double79/ContractionOneDouble79.cpp','contract')
    p=build('one-double79/PunctureOneDouble79.cpp','puncture')
    specs=[([k,r,-1,1,625],f'nonzero-{r}') for r in range(1,6)]
    specs += [([k,r,rep,a,b],f'zero-{rep}-{a}') for r in [0] for rep in [0,1] for a,b in [(1,313),(313,625)]]
    inputs=[x[0] for x in parallel(specs)]
    allp=out/'all.labels'
    allp.write_text('\n'.join(sorted(set(line for pth in inputs for line in pth.read_text().splitlines())))+'\n')
    original,_=run([p,allp],'original')
    assert sha(original)=='2d371d65b1da11ceeeaa6ec61fb9dc12d63a2c7ea12a6e0527aaa1a08375dd55'
    oldStart,n=4,256
elif mode=='two':
    k=build('two-double29/two_double29.cpp','two')
    specs=[([k],'rank4'),([k,'rank3','1'],'rank3-1'),([k,'rank3','2'],'rank3-2')]
    inputs=[x[0] for x in parallel(specs)]
    def labels(p):
        return {tuple(map(int,l.split()[1].strip(',').split(','))) for l in p.read_text().splitlines() if l.startswith('S ')}
    r4,r31,r32=[labels(p) for p in inputs]
    assert (len(r4),len(r31),len(r32))==(357,134,0)
    assert all(len(y)==12 for y in r4|r31)
    original=out/'original.out'
    original.write_text(''.join(' '.join(map(str,y))+'\n' for y in sorted(r4|r31)))
    oldStart,n=12,491
else:
    # Reuse the frozen A8 census, not its deletion domains or pair search.
    source=out/'three.cpp'
    source.write_text('#define main aligned8_main\n#include "'+str(here/'aligned8.cpp')+'"\n#undef main\nint main(){init();for(auto y:census()){std::cout<<"Y";for(int a:y)std::cout<<" "<<a<<" "<<a;std::cout<<"\\n";}}\n')
    k=out/'three'
    subprocess.run(['g++','-O3','-std=c++17',str(source),'-o',str(k)],check=True)
    inputs,_=run([k],'three-labels')
    original=out/'original.out'
    original.write_text(''.join(l[2:]+'\n' for l in inputs.read_text().splitlines() if l.startswith('Y ')))
    oldStart,n=12,31
print('original sha256',sha(original),flush=True)
assert len(original.read_text().splitlines())==n
d=build('PunctureDirect48.cpp','direct')
new,_=run([d,original,oldStart],'direct-domains')
print((out/'direct-domains.log').read_text(),flush=True)
print('direct sha256',sha(new),flush=True)

# Exact endpoint sumsets, with only genuine zero-sum subset necessities.
V=[tuple(x//5**k%5 for k in range(4)) for x in range(625)]
ad=[[sum((a+b)%5*5**k for k,(a,b) in enumerate(zip(x,y))) for y in V] for x in V]
neg=[sum(-a%5*5**k for k,a in enumerate(x)) for x in V]
ms=[m for m in range(1,4095) if reduce(int.__xor__, (4+j for j in range(12) if m>>j&1),0)==0]
assert len(ms)==254
hist=Counter()
domains=out/'pair-domains.txt'
with domains.open('w') as f:
    for i,line in enumerate(new.read_text().splitlines()):
        a=list(map(int,line.split())); y=a[:12]; p0=12; types={}
        for g in range(12):
            n0=a[p0]; ep=a[p0+1:p0+1+n0]; p0+=n0+1
            assert y[g] in ep
            for u in ep:
                for w in ep:
                    x=ad[u][w]; types[x]=types.get(x,0)|(1<<g)
        assert p0==len(a)
        S=reduce(lambda u,w:ad[u][neg[w]],y,0)
        F={reduce(lambda u,j:ad[u][neg[y[j]]],(j for j in range(12) if m>>j&1),0) for m in ms}
        assert S and 0 not in F and S not in F
        D=sorted(u for u in types if u not in {0,S} and u not in F and ad[S][neg[u]] not in F)
        hist[len(D)]+=1
        print(i,S,len(F),*sorted(F),len(D),*(x for u in D for x in (u,types[u])),file=f)
print('relaxed pair domains',sorted(hist.items()),'total',sum(k*v for k,v in hist.items()),'sha256',sha(domains),flush=True)
if '--domains-only' in sys.argv: sys.exit(0)
pair=build('pair_obstruction94.cpp','pair')
bounds=[n*i//4 for i in range(5)]
results=parallel([([pair,domains,a,b],f'pair-{a}',False) for a,b in zip(bounds,bounds[1:])])
for path,rc in results:
    assert rc in (0,1)
    print(path.stem, path.with_suffix('.log').read_text().splitlines()[-1],flush=True)
# A nonzero terminal count is a legitimate negative result for the new relaxation,
# not a failed replay. Do not silently call it a contradiction.
print('safe depth-12 prefix counts',sum(int(line.split()[3]) for pth,_ in results for line in pth.read_text().splitlines() if line.startswith('case ')),flush=True)
