#!/usr/bin/env python3
"""Generate every (3,2,2) high-fiber pattern and replay literal tensor rejection.
Run: python3 three_high_355_replay77.py ./three_high_35577
Or: python3 three_high_355_replay77.py --records cover_00.txt ...
"""
from itertools import combinations, permutations, product
from collections import Counter
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
import subprocess,sys
from three_high_replay77 import G,V,TR,tensor

def patterns():
    pack=lambda v:sum(x<<(2*i) for i,x in enumerate(v))
    unpack=lambda a:tuple((a>>(2*i))&3 for i in range(12))
    raw=set()
    for high in combinations(range(12),3):
        if G[high[0]]^G[high[1]]^G[high[2]]==0:continue
        for three in high:
            for low in combinations([i for i in range(12) if i not in high],6):
                v=[0]*12
                for i in high:v[i]=3 if i==three else 2
                for i in low:v[i]=1
                raw.add(pack(v))
    assert len(raw)==51408
    aut=[]
    for A in permutations([1,2,3]):
        for B in permutations([1,2,3]):
            for s,t in product(range(4),repeat=2):
                hi=(0,*A);lo=(0,*B);shift=(0,s,t,s^t)
                aut.append(tuple(((hi[g>>2]<<2)|(lo[g&3]^shift[g>>2]))-4 for g in G))
    assert len(set(aut))==576
    out=[]
    while raw:
        v=unpack(min(raw));out.append(''.join(map(str,v)))
        raw.difference_update(sum(v[i]<<(2*j) for i,j in enumerate(a)) for a in aut)
    assert len(out)==115
    return out

def replay_file(path):
    hist=Counter();first=None;known={}
    for record in Path(path).read_text().splitlines():
        tok=record.split();assert tok[0]=='COVER' and len(tok)==14
        pat=tok[1];m=tuple(map(int,pat));assert pat.count('3')==1 and pat.count('2')==2 and pat.count('1')==6
        yy=list(map(int,tok[2:]));Y=[V[a] for a in yy];assert all(yy[i] for i in range(12) if m[i])
        if pat not in known:known[pat]=[cl for cl in TR if all(pat[i]!='0' for tr in cl for i in tr)]
        ev=tensor(m,Y)
        for cl in known[pat]:
            val=sum(ev(*(Y[i] for i in tr)) for tr in cl)%5
            if val!=1:
                hist[len(cl)]+=1
                if first is None:first=(record,cl,val)
                break
        else:raise AssertionError(('unrejected',record))
    return hist,first

if __name__=='__main__':
    ps=patterns();path=Path('high355_all_patterns77.txt');path.write_text('\n'.join(ps)+'\n')
    if len(sys.argv)>1 and sys.argv[1]!='--records':
        p=subprocess.run([sys.argv[1],str(path)],capture_output=True,text=True,check=True)
        print(p.stderr.splitlines()[-1]);assert 'patterns 115 w 449190 passed 69 covers 630345 top_pass 0 ' in p.stderr.splitlines()[-1]
        records=Path('high355_all_covers77.txt');records.write_text(p.stdout);paths=[str(records)]
    else:paths=sys.argv[2:] or ['high355_all_covers77.txt']
    hist=Counter();firsts=[]
    with ProcessPoolExecutor(max_workers=min(4,len(paths))) as ex:
        for h,f in ex.map(replay_file,paths):hist.update(h);firsts.append(f)
    assert sum(hist.values())==630345
    print('Independent full polynomial rejection: 630345/630345',hist,'firsts:',firsts)
