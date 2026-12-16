from itertools import permutations
from pathlib import Path
for i,line in enumerate(Path('link8reps.txt').read_text().splitlines(),1):
    A={sum(1<<int(c) for c in s) for s in line.split()}
    auts=[]
    for p in permutations(range(1,8)):
        pp=[0,*p]
        def f(b): return sum(1<<pp[j] for j in range(8) if b>>j&1)
        if {f(b) for b in A}==A: auts.append([f(b) for b in range(256)])
    E=[tuple(sorted(int(s,16) for s in l.split())) for l in Path(f'link9ext15-{i}.txt').read_text().splitlines()]
    seen=set();reps=[]
    for e in E:
        if e in seen: continue
        reps.append(e)
        seen.update(tuple(sorted(a[b] for b in e)) for a in auts)
    assert seen==set(E)
    Path(f'link9ext15canon-{i}.txt').write_text(''.join(' '.join(format(b,'x') for b in e)+'\n' for e in reps))
    print(i,len(auts),len(E),len(reps))
