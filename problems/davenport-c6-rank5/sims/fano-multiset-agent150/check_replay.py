"""Check every input orbit appears exactly once, with zero arc/joint survivors."""
import sys,collections
want=collections.Counter(tuple(map(int,line.split())) for line in open(sys.argv[1]) if line.strip())
got=collections.Counter(); totals=collections.Counter()
for path in sys.argv[2:]:
    for line in open(path):
        assert not line.startswith('ATOM'),line
        if not line.startswith('ORBIT '): continue
        a=line.split(); got[tuple(map(int,a[1:10]))]+=1
        row={a[i]:int(a[i+1]) for i in range(10,28,2)}
        assert row['single']==row['outer'] and row['arc']==row['joint']==row['nodes']==0,row
        totals.update(row)
assert got==want,(got-want,want-got)
print('PASS',sum(got.values()),dict(sorted(totals.items())))
