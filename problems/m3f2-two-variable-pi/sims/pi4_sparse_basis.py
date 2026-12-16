from pathlib import Path
from collections import Counter
path=Path('/tmp/pi4_canonical_d15.txt');leads=[]
with path.open() as f:
    for l in f:leads.append(int(l.split(' ',1)[0]))
S=set(leads)
choice={};minimal=set()
for w in leads:
    d=w.bit_length()-1;best=None
    for size in range(11,d):
        for start in range(d-size+1):
            tail=d-start-size
            p=(1<<size)|((w>>tail)&((1<<size)-1))
            if p in S:best=(p,start,tail);break
        if best:break
    if best:choice[w]=best
    else:minimal.add(w)
print('two-sided minimal',Counter(w.bit_length()-1 for w in minimal),'total',len(minimal))
P={}
with path.open() as f:
    for l in f:
        lead=int(l.split(' ',1)[0])
        if lead in minimal:P[lead]=list(map(int,l.split()))
print('total dense terms in minimal',sum(map(len,P.values())))
with open('/tmp/pi4_minimal_d15.txt','w') as f:
    for w in sorted(minimal):f.write(' '.join(map(str,P[w]))+'\n')
with open('/tmp/pi4_factored_d15.txt','w') as f:
    for w in leads:
        if w not in choice:p,left,right=w,1,1
        else:
            p,start,tail=choice[w];size=p.bit_length()-1
            left=w>>(size+tail);right=(1<<tail)|(w&((1<<tail)-1))
            assert p in minimal
        f.write(f'{w} {p} {left} {right}\n')
