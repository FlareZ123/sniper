import sys,itertools,collections,subprocess
from pathlib import Path
exe=sys.argv[1] if len(sys.argv)>1 else './dirtyfour89'
T=[t for t in range(17) if t not in (0,1,4,5)]
def interp(ts,vs,t):
    n=len(ts); out=[0]*len(vs[0])
    for i in range(n):
        c=1
        for j in range(n):
            if i!=j:c=c*(t-ts[j])*pow((ts[i]-ts[j])%17,-1,17)%17
        for k,v in enumerate(vs[i]):out[k]=(out[k]+c*v)%17
    return tuple(out)
for a in (8,11,4):
    maps={}
    for t in T:
        m=collections.defaultdict(lambda: collections.defaultdict(set))
        for row in subprocess.check_output([exe,str(a),str(t)],text=True).splitlines():
            v=tuple(map(int,row.split()));assert len(v)==9
            m[v[:2]][v[2:5]].add(v[5:])
        maps[t]=m
    cs=set.intersection(*(set(maps[t]) for t in T))
    print('a',a,'quartic common',len(cs),'list',sorted(cs),flush=True)
    tries=hit5=tries6=hit6=0
    reference=False
    for c in sorted(cs):
        t1,t2=sorted(T,key=lambda t:len(maps[t][c]))[:2]
        for v1,v2 in itertools.product(maps[t1][c],maps[t2][c]):
            tries+=1
            vals={t:interp([t1,t2],[v1,v2],t) for t in T}
            if any(vals[t] not in maps[t][c] for t in T):continue
            hit5+=1
            mm={t:maps[t][c][vals[t]] for t in T}
            ts=sorted(T,key=lambda t:len(mm[t]))[:3]
            for vs in itertools.product(*(mm[t] for t in ts)):
                tries6+=1
                if all(interp(ts,vs,t) in mm[t] for t in T):
                    hit6+=1
                    if a==11 and c==(5,1) and vals[11]==(0,0,0) and vals[7]==(0,2,15) and [interp(ts,vs,t) for t in (7,10,12)]==[(0,16,2,11),(0,1,15,6),(0,1,15,6)]:
                        reference=True
    print('a',a,'tries5',tries,'hit5',hit5,'tries6',tries6,'hit6',hit6,flush=True)
    assert hit6==(289 if a==11 else 0)
    if a==11:assert reference
# Every compatible profile is the affine-shear orbit of the reference (17^2 elements).
# Recover every graph with that reference profile.
mom=[0]*17
for t in T:
    rows=subprocess.check_output([exe,'11',str(t),'graphs'],text=True).splitlines()
    assert len(rows)==1
    f=list(map(int,rows[0].split()));assert len(f)==17
    mom[t]=sum(x*pow(y,7,17) for x,y in enumerate(f))%17
print('degree 8 x*y^7',mom,'sum',sum(mom)%17)
assert sum(mom)%17==13
