"""Replay selected complete genus rows, with exact finite interval ledger."""
import pathlib,math,sys,subprocess
P=pathlib.Path(__file__).resolve().parent
rows={int(z[0]):tuple(map(int,z[1:])) for z in (line.split() for line in (P/'ordinarization-eight-counts.tsv').read_text().splitlines()[1:])}
assert set(rows)==set(range(1,98))
assert sum(v[2]+v[3] for v in rows.values())==5574584825
for g,(lo,hi,gen,non) in rows.items():
    assert gen==math.comb((g+1)//2,8) and lo<=hi
    if g>=2:assert lo>=rows[g-1][1]
    if g>=23:assert lo>rows[g-1][1]
assert [g for g in range(1,97) if rows[g+1][0]==rows[g][1]]==list(range(1,15))+[16,18,20]
if len(sys.argv)==1:print('PASS complete pinned ledger, 96 comparisons')
else:
    binary,lo,hi=sys.argv[1],int(sys.argv[2]),int(sys.argv[3])
    for g in range(lo,hi+1):
        mode='exact' if g<=26 else 'interval'
        out=subprocess.check_output([binary,str(g),str(g),mode],text=True).split()
        assert int(out[0])==g and tuple(map(int,out[1:5]))==rows[g],(g,out,rows[g])
        print('PASS row',g,rows[g],flush=True)
