"""Exact replay of macroblock and high-rank linked-reserve covers; stdlib only."""
import base64,zlib,json,itertools as it
from pathlib import Path
D=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('high_macro26.json.zlib.b64').read_text())))
def extend(atoms,mods,b,step=1):
    m=mods+(0,)*b
    atoms=[a+(0,)*b for a in atoms]
    for j in range(b):
        for h in range(3):
            x=[0]*len(m);x[len(mods)-1]=step*h;x[len(mods)+j]=1
            atoms.extend([tuple(x),tuple(-v%k if k else -v for v,k in zip(x,m))])
    return atoms,m
def core(r,b):
    mods=(2,)*r+(3,)
    return extend(list(it.product(*map(range,mods))),mods,b)
def line():
    mods=(2,)*8+(3,)
    atoms=[]
    for j in range(4):
        for v in [(0,1),(1,0),(1,1)]:
            for h in range(3):
                atoms.append((0,)*(2*j)+v+(0,)*(6-2*j)+(h,))
    return atoms,mods
def linked(kind,b):
    if kind=='e9':mods=(2,2,2,9)
    elif kind=='e33':mods=(2,2,2,3,3)
    elif kind=='c4cube':mods=(4,4,4,3)
    else:raise ValueError(kind)
    if kind=='c4cube':
        rows=list(it.product((0,2),repeat=3))
        for i in [1,5,24,30]:
            v=(i//16,i//4%4,i%4)
            rows.extend([v,tuple(-u%4 for u in v)])
        atoms=[r+(h,) for r in rows for h in range(3)]
    else:atoms=list(it.product(*map(range,mods)))
    return extend(atoms,mods,b,3 if kind=='e9' else 1)
def check(region,profile,code):
    atoms,mods=region; N=len(atoms);ids=[ord(c)-33 for c in code]
    assert len(set(atoms))==N and sorted(ids)==list(range(N))
    z=(0,)*len(mods)
    pos=0
    for t,count in enumerate(profile):
        for _ in range(count):
            v=[atoms[i] for i in ids[pos:pos+4-t]];pos+=4-t
            leaves=v if t==2 else v[1:]
            assert all(x!=z for x in leaves)
            total=tuple(sum(x[i] for x in leaves)%m if m else sum(x[i] for x in leaves)
                        for i,m in enumerate(mods))
            assert total==(z if t==2 else v[0]),(profile,v,total)
    assert pos==N
def profiles(n,minimum_e=1,min_count=2):
    return [(e,a,(n-4*e-3*a)//2) for e in range(minimum_e,n//4+1)
            for a in range(0,(n-4*e)//3+1,2) if e+a>=min_count]
def reduction(g,b,e,a,p):
    return (g>=1 and (p>=9 or (a>=6 and e+a>=8) or
        (e>=4 and a>=2 and e+a>=7) or (e>=5 and p>=1 and e+a>=6))) or (
        3*g+b>=4 and e>=7 and e+a>=8)
def covers(region,ps,cs):
    assert len(ps)==len(cs)
    for p,c in zip(ps,cs):check(region,p,c)
    return len(ps)
count=0
assert [(r,g,b) for r,g,b,cs in D['cores']]==[(2,0,b) for b in range(4)]+[(3,0,b) for b in range(3)]
for r,g,b,cs in D['cores']:
    n=3*2**r+6*b
    ps=[(e,0,(n-4*e)//2) for e in range(1,n//4+1)] if r==2 else profiles(n)
    count+=covers(core(r,b),ps,cs)
for b in range(3):
    assert all(reduction(1,b,*p) for p in profiles(24+18+6*b))
ps=[p for p in profiles(36,0,0) if p[1]>=4]
count+=covers(line(),ps,D['line'])
check(core(2,0),(0,2,3),D['special']);count+=1
assert [k for k,_,_ in D['linked']]==['c4cube','e9','e33']
for k,cs,pure in D['linked']:
    R=linked(k,0);n=len(R[0])
    count+=covers(R,profiles(n),cs)
    check(linked(k,2),((n+12)//4,0,0),pure);count+=1
assert count==382, count
print('PASS',count,'literal packet covers and the rank-three empty g=1 terminal domains')
