"""Exact affine orbit reduction and enumeration of the nonzero-sx excess lifts."""
from itertools import product
from collections import Counter, defaultdict

def fw(a):
    a=list(a); s=1
    while s<len(a):
        for i in range(0,len(a),2*s):
            for j in range(i,i+s):
                a[j],a[j+s]=a[j]+a[j+s],a[j]-a[j+s]
        s*=2
    return a

def aff_maps(d):
    # Translations and elementary transvections generate AGL over F2.
    for i in range(d.bit_length()-1):
        yield [j^(1<<i) for j in range(d)]
        for k in range(d.bit_length()-1):
            if i!=k:
                yield [j^(((j>>k)&1)<<i) for j in range(d)]

def reps(d):
    seen=set(tuple(map(int,l.split())) for l in open('F44_d%d.txt'%d))
    out=[]; maps=list(aff_maps(d))
    while seen:
        a=max(seen);seen.remove(a);out.append(a);q=[a]
        for a in q:
            for p in maps:
                b=tuple(a[j] for j in p)
                if b in seen:seen.remove(b);q.append(b)
    return out

def canon_lift(a,M,P):
    # Shears R -> P, and translations in P, preserve the ordered XOR directions.
    masks=[[(z&r).bit_count()%2 ^ b for z in range(M)] for r in range(M) for b in (0,1)]
    if P==2:
        return max(tuple(a[i+M*(p^m[i])] for p in range(P) for i in range(M)) for m in masks)
    return max(tuple(a[i+M*(p^m[i]^(q[i]<<1))] for p in range(P) for i in range(M)) for m in masks for q in masks)

expected={'10':(23,12),'11':(1173,101),'ind':(544,54)}
for M in (16,8):
    P=32//M; totals=Counter();out=defaultdict(set)
    for d in (1,2,4,8,16):
        if d>M:continue
        rr=reps(d); print('ORBITS',M,d,len(rr),flush=True)
        assert len(rr)=={1:1,2:2,4:4,8:8,16:10}[d]
        for f0 in rr:
            f=f0+(0,)*(M-d)
            if max(f)<3:continue
            if P==2:
                for a0 in product(*(range(v+1) for v in f)):
                    a1=tuple(x-y for x,y in zip(f,a0));a=a0+a1
                    if max(a)<3:continue
                    high=fw(a)[M:]
                    for typ,allowed in [('10',{0,-16,16}),('11',{0,-8,8,-16,16})]:
                        if set(high)<=allowed:
                            totals[typ]+=1;out[typ].add(canon_lift(a,M,P))
            else:
                if any(v%2 for v in f):continue
                for a0 in product(*(range(v//2+1) for v in f)):
                    for a1 in product(*(range(v//2+1) for v in f)):
                        a2=tuple(v//2-x for v,x in zip(f,a0))
                        a3=tuple(v//2-x for v,x in zip(f,a1))
                        a=a0+a1+a2+a3
                        if max(a)<3:continue
                        z=fw(a)
                        if set(z[M:2*M])<={0} and set(z[2*M:3*M])<={-4,4,-12,12} and set(z[3*M:])<={0,-8,8,-16,16}:
                            totals['ind']+=1;out['ind'].add(canon_lift(a,M,P))
    for typ,rows in out.items():
        print('LIFTS',typ,totals[typ],len(rows),flush=True)
        assert (totals[typ],len(rows))==expected[typ]
        with open('F44_'+typ+'.txt','w') as f:
            for a in sorted(rows):f.write(' '.join(map(str,a))+'\n')
