import itertools, collections, sys
Q=127

def mul(x,y):
    z=0
    while y:
        if y&1:z^=x
        y>>=1;x<<=1
        if x&128:x^=131
    return z
powers=[1]
for _ in range(126): powers.append(mul(powers[-1],2))
assert len(set(powers))==127 and mul(powers[-1],2)==1
reps=[i for i in range(1,127) if i==min(i*2**j%127 for j in range(7))]
assert len(reps)==18
cs=[]
for p in itertools.permutations(range(1,8)):
    if p[:2]!=(1,2):continue
    j=next(j for j,v in enumerate(p) if v not in (1,2,3))
    if p[j]!=4:continue
    cs.append((0,)+p)
assert len(cs)==30
ct=[]
for c in cs:
    t=[0]*256
    for k in range(1,256):t[k]=t[k&(k-1)]^c[(k&-k).bit_length()-1]
    ct.append(t)

def symbolic(rows, n=14):
    a={};constraints=set()
    for mask,rhs in rows:
        while mask:
            j=mask.bit_length()-1
            if j in a:
                m,v=a[j];mask^=m;rhs^=v
            else:
                a[j]=(mask,rhs);break
        else:
            if rhs:constraints.add(rhs)
    x=[0]*n
    free=[j for j in range(n) if j not in a]
    for j in sorted(a):
        mask,rhs=a[j]
        for k in range(j):
            if mask>>k&1:rhs^=x[k]
        x[j]=rhs
    hs=[]
    for f in free:
        v=1<<f
        for j in sorted(a):
            if (a[j][0]&v).bit_count()%2:v^=1<<j
        hs.append(v)
    return x,hs,constraints

def project(x,cols):
    z=0
    while x:
        j=(x&-x).bit_length()-1;z^=cols[j];x&=x-1
    return z

ps=collections.defaultdict(dict);d=None
for l in open(sys.argv[1]):
    z=l.split()
    if z[0]=='CUBE':d=tuple(map(int,z[2:]));J=tuple(sorted(sum(d[i] for i in range(3) if k>>i&1)%127 for k in range(8)))
    elif z[0]=='PACK':
        S=tuple(map(int,z[1:z.index('R')]));R=tuple(map(int,z[z.index('R')+1:]))
        assert len(set((s+j)%127 for s in S for j in J))==120
        assert set(R)==set(range(127))-{(s+j)%127 for s in S for j in J}
        r,y=min((tuple(sorted((x-y)%127 for x in R)),y) for y in R)
        ps[d][r]=tuple((s-y)%127 for s in S)
    elif z[0]=='END':assert int(z[4])==0
print('PACKING ORBITS',len(ps),sum(map(len,ps.values())),flush=True)
hist=collections.Counter();systems=solutions=surj=0;packnum=0
for d, packs in sorted(ps.items()):
    J=tuple(sorted(sum(d[i] for i in range(3) if k>>i&1)%127 for k in range(8)))
    for R,S in sorted(packs.items()):
        packnum+=1
        rows=[]
        for h in range(127):
            rr=[i for i,r in enumerate(R) if (h-r)%127 in J]
            jj=[J.index((h-R[i])%127) for i in rr]
            if rr:rows.append((h,rr,jj))
        for g in reps:
            L=[powers[g*h%127] for h in range(127)]
            eq=[]
            for h,rr,jj in rows:
                mask=sum(1<<i for i in rr)
                if len(rr)%2:mask|=L[h]<<7
                rhs=sum(1<<j for j in jj)
                eq.append((mask,rhs))
            x,basis,con=symbolic(eq)
            for c,t in zip(cs,ct):
                systems+=1
                if any(t[k] for k in con):hist[-1]+=1;continue
                hist[len(basis)]+=1
                xv=[t[k] for k in x]
                for vals in itertools.product(range(8),repeat=len(basis)):
                    v=xv[:]
                    for b,w in zip(basis,vals):
                        for i in range(14):
                            if b>>i&1:v[i]^=w
                    solutions+=1
                    if len({project(t,v[7:]) for t in range(128)})!=8:continue
                    surj+=1
                    if all({v[i]^project(L[h],v[7:]) for i in rr}=={c[j] for j in jj} for h,rr,jj in rows):
                        print('FOUND',d,J,S,R,g,c,v,flush=True)
                        raise SystemExit(0)
        if packnum%100==0:print('pack',packnum,'systems',systems,'hist',dict(hist),'solutions',solutions,'surj',surj,flush=True)
print('END',systems,dict(hist),solutions,surj)
