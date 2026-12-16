"""Exact zero-singleton rank-seven reduction; run after the quadratic census."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter, defaultdict
from pathlib import Path
import sys
from importlib.util import spec_from_file_location, module_from_spec
spec=spec_from_file_location("rank6",Path(__file__).with_name("mass77-zero-singleton-rank6-agent18.py"))
old=module_from_spec(spec);spec.loader.exec_module(old)
Y=[sum(((x>>i)&1)<<x for x in range(64)) for i in range(6)]
P=0
for y in Y:P^=y
E=old.EDGES; MASK=old.MASK; TRIP=list(combinations(range(9),3))
CUT=old.CUT; SW=old.SW
forms=[]
for b in product((0,1,-1),repeat=7):
    if next((x for x in b if x),0)!=1:continue
    one=two=0
    for x in range(64):
        a=(b[0]+sum(b[i+1]*(-1 if x>>i&1 else 1) for i in range(6)))%3
        if a==1:one|=1<<x
        elif a==2:two|=1<<x
    forms.append((one|two,two,b))
assert len(forms)==1093
stat=defaultdict(Counter); allwords=defaultdict(set); rawwords=defaultdict(set)
for line in Path(sys.argv[1]).read_text().splitlines():
    h,c,o,t=line.split(); h,c=int(h),int(c);o,t=int(o,16),int(t,16)
    S=o|t;p=S.bit_count();kmax=old.kmax(p);st=stat[p];st['quadratics']+=1
    assert not o&t and 20<=p<=23
    fs=[(n,b) for s,n,b in forms if s&S==S]
    assert len(fs)==21
    for (a,ac),(b,bc) in combinations_with_replacement(fs,2):
        st['pairs']+=1
        wneg=(t^a^b)&S
        def moment(m):return (p-2*(wneg^(m&S)).bit_count())%3
        if moment(0):continue
        zr=P^a^b
        Z=[y^zr for y in Y]+[zr,a^zr,b^zr]
        if any(moment(z) for z in Z):continue
        if any(moment(Z[i]^Z[j]^Z[k]) for i,j,k in TRIP):continue
        st['moments']+=1
        ar=[moment(Z[i]^(Z[j] if j!=9 else 0)) for i,j in E]
        nz=sum((v!=0)<<j for j,v in enumerate(ar));ng=sum((v==2)<<j for j,v in enumerate(ar))
        s=nz.bit_count()
        if 45-s>kmax:continue
        st['budget0']+=1
        w=tuple(sorted((sum(((z>>x)&1)<<i for i,z in enumerate(Z)),2 if wneg>>x&1 else 1) for x in range(64) if S>>x&1))
        assert all(z.bit_count()%2==0 for z,v in w) and len({z for z,v in w})==p
        assert [old.res(w,m) for m in MASK]==ar
        if w in rawwords[p]:continue
        rawwords[p].add(w)
        for sign in (1,2):
            w1=[(z,v*sign%3) for z,v in w];h1=sum(v==1 for z,v in w1);h3=(75-2*p+h1)//3
            if (75-2*p+h1)%3 or h3<0 or h1+h3<21:continue
            for shift,sw in zip(CUT,SW):
                neg=(ng if sign==1 else ng^nz)^(nz&sw)
                if 45-s+3*neg.bit_count()>kmax:continue
                allwords[p].add(tuple(sorted((z^shift,v) for z,v in w1)))
expected={20:(1601,369831,230067,108126,39962,719),21:(24,5544,2262,2262,1180,1288),22:(568,131208,60804,108,55,2)}
assert set(stat)==set(expected)
for p,st in sorted(stat.items()):
    counts=tuple(st[k] for k in ('quadratics','pairs','moments','budget0'))+(len(rawwords[p]),len(allwords[p]))
    print('words',p,*counts)
    assert counts==expected[p]
    # The rank6 lift function is unchanged except its final count assertion.
    # Run an equivalent local lift routine below, avoiding that rank6-specific assertion.
def lift(p, words):
    stat=Counter()
    for w in sorted(words):
        a=[old.res(w,m) for m in MASK]
        u=[1 if x==0 else 0 if x==1 else -1 for x in a]
        k0=sum(map(old.cost,u));U=sum(u);par=0
        for (i,j),x in zip(E,u):
            if x%2:par^=(1<<i)|(1<<j)
        r=[0]*256
        for z,v in w:r[old.IX[z]]=v
        rr=[sum(r[j] for j in n) for n in old.NEI]
        choices=[]
        for j,((i,k),x,aa) in enumerate(zip(E,u,a)):
            alt=[(y,old.cost(y)-old.cost(x)) for y in range(-5,6)
                 if y!=x and (1-y)%3==aa and 0<old.cost(y)-old.cost(x)<=old.kmax(p)-k0]
            if alt:choices.append((j,(1<<i)|(1<<k),alt))
        def dfs(j,K,par,U):
            stat['arrays']+=1
            if K%4==1 and U%4==1 and U>=5 and par in (0,1023):
                stat['spectral']+=1
                nums=[33-sum((1-4*v)*cc for v,cc in zip(u,ch)) for ch in old.CH]
                if all(x>=8 and x%16==8 for x in nums):
                    stat['tpositive']+=1
                    b=[v//8-rn-2*ri for v,rn,ri in zip(nums,rr,r)]
                    assert all(x%3==0 for x in b)
                    if min(b)>=0:stat['bpositive']+=1;print('SURVIVOR',p,w,u)
            for i in range(j,len(choices)):
                ei,bit,alt=choices[i];orig=u[ei]
                for y,inc in alt:
                    if K+inc<=old.kmax(p):
                        u[ei]=y;dfs(i+1,K+inc,par^(bit if (y-orig)&1 else 0),U+y-orig)
                u[ei]=orig
        dfs(0,k0,par,U)
    counts=tuple(stat[k] for k in ('arrays','spectral','tpositive','bpositive'))
    print('lift',p,*counts)
    assert counts=={20:(719,719,719,0),21:(13348,1088,0,0),22:(2,0,0,0)}[p]
for p in (20,21,22):lift(p,allwords[p])
print('PASS: zero-singleton rank seven excluded')
