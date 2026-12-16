#!/usr/bin/env python3
"""Complete pattern generation and independent full-product replay for (m_high)=(3,3,2).
Usage: python3 three_high_mixed_replay77.py ./three_high_mixed77
Or: python3 three_high_mixed_replay77.py --records cover_00.txt cover_01.txt ...
Requires adjacent three_high_replay77.py (the independent literal tensor evaluator).
"""
from itertools import combinations, permutations, product
from collections import Counter
from pathlib import Path
import subprocess,sys
from three_high_replay77 import G,V,TR,tensor

def patterns():
    pack=lambda v:sum(x<<(2*i) for i,x in enumerate(v))
    unpack=lambda a:tuple((a>>(2*i))&3 for i in range(12))
    raw=set()
    for high in combinations(range(12),3):
        if G[high[0]]^G[high[1]]^G[high[2]]==0:continue
        for two in high:
            for low in combinations([i for i in range(12) if i not in high],5):
                v=[0]*12
                for i in high:v[i]=2 if i==two else 3
                for i in low:v[i]=1
                raw.add(pack(v))
    assert len(raw)==77112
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
    assert len(out)==167
    return out

def reject(record,patterns,known):
    tok=record.split();assert tok[0]=='COVER' and len(tok)==14
    pat=tok[1];m=tuple(map(int,pat));assert pat in patterns
    yy=list(map(int,tok[2:]));Y=[V[a] for a in yy];active={i for i in range(12) if m[i]}
    assert all(yy[i] for i in active)
    ev=tensor(m,Y)
    for cl in known[pat]:
        val=sum(ev(*(Y[i] for i in tr)) for tr in cl)%5
        if val!=1:return cl,val
    raise AssertionError(('unrejected',record))

if __name__=='__main__':
    ps=patterns();path=Path('mixed_high_all_patterns77.txt');path.write_text('\n'.join(ps)+'\n')
    if len(sys.argv)>1 and sys.argv[1]!='--records':
        p=subprocess.run([sys.argv[1],str(path)],capture_output=True,text=True,check=True)
        print(p.stderr.splitlines()[-1]);assert 'patterns 167 excluded 167 ' in p.stderr.splitlines()[-1]
        assert 'cover witnesses 14306 top pass 0 ' in p.stderr.splitlines()[-1]
        records=p.stdout.splitlines();Path('mixed_high_all_covers77.txt').write_text(p.stdout)
    else:
        paths=sys.argv[2:] or ['mixed_high_all_covers77.txt']
        records=[line for p in paths for line in Path(p).read_text().splitlines()]
    assert len(records)==14306
    known={p:[cl for cl in TR if all(p[i]!='0' for tr in cl for i in tr)] for p in ps}
    first=None;hist=Counter()
    for r in records:
        cl,val=reject(r,set(ps),known);hist[len(cl)]+=1
        if first is None:first=(r,cl,val)
    print('Independent full polynomial rejection: 14306/14306',hist,'first:',first)
