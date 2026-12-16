# Input dom8.out or dom9.out from sparse_color_census_agent11.cpp.
# No all-interior solutions occur at these sizes; the census proves this separately.
import itertools as I,sys
P=list(I.permutations(range(5)))
W=sorted({v for p in P for v in zip((5,)+p[:-1],p,p[1:]+(5,))})
ix={v:i for i,v in enumerate(W)};acts=[]
for p in P:
    for r in (0,1):
        acts.append([ix[tuple(p[x] if x<5 else 5 for x in (v[::-1] if r else v))] for v in W])
k=int(sys.argv[1])
rows=[tuple(sorted(map(int,l.strip().strip(',').split(',')))) for l in open(f'dom{k}.out') if l[0].isdigit()]
sets=set(rows);assert len(sets)==len(rows)
orig=len(sets);reps=[];norm=ix[5,0,1]
print('normalized',orig,flush=True)
while sets:
    s=sets.pop()
    orbit={tuple(sorted(a[x] for x in s)) for a in acts}
    reps.append(min(orbit))
    expected={x for x in orbit if norm in x}
    assert s in expected and expected-{s}<=sets
    sets-=expected-{s}
print('orbits',len(reps),flush=True)
if k in (8,9):
    assert (orig,len(reps))==({8:(120,4),9:(98664,2845)}[k])
with open(f'dom{k}_reps.txt','w') as f:
    for s in sorted(reps):print(*s,file=f)
