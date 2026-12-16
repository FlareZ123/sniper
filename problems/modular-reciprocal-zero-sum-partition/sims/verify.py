# Run after scan build, scan small, and optionally the four seven batches.
from pathlib import Path
from collections import Counter
import glob
M=10567**3
U=set(range(3697,4326))
inv={x:pow(x,-1,M) for x in U}
assert sum(inv.values())%M==0
twos={3709,3737,3751,3760,3771,3773,3774,3778,3784,3802,3809,3811,3882,3919,3925,3942,3959,3962,4002,4010,4023,4054,4069,4079,4086,4090,4094,4130,4164,4177,4262}
ones={3776,3782,3913,4095,4197}
assert not twos&ones
w={x:2*(x in twos)+(x in ones) for x in U}
assert sum(w.values())==67
def read(p):
    rows=[]
    for line in Path(p).read_text().splitlines():
        k,*e=map(int,line.split())
        assert len(e)==k and e==sorted(set(e)) and set(e)<=U
        assert sum(inv[x] for x in e)%M==0
        rows.append(tuple(e))
    assert len(rows)==len(set(rows))
    return rows
S=read("short.txt")
assert Counter(map(len,S))=={5:1,6:76}
for e in S:
    assert sum(w[x] for x in e)>=2*(7-len(e))
assert (2*len(U)+sum(w.values()))//14==94
print("exact cover: total doubled weight 67; upper bound 94")
files=sorted(glob.glob("seven-*.txt"))
if files:
    E=[e for p in files for e in read(p)]
    assert len(E)==len(set(E))==6304 and all(len(e)==7 for e in E)
    print("seven-subset census: 6304")
