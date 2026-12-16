"""Independent exact sanity check of the one-crossing classification for m<=7.
Enumerate one representative of each odd relative cycle type and every left
permutation P, checking all ordered crossing inputs simultaneously.
"""
from itertools import permutations
from collections import Counter

def parts(n,lo=1):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for p in parts(n-i,i):
            yield (i,)+p

def data(p):
    seen=set(); at=[0]*len(p); ls=[]
    for i in range(len(p)):
        if i in seen: continue
        cyc=[]; j=i
        while j not in seen:
            seen.add(j);cyc.append(j);j=p[j]
        for z in cyc: at[z]=len(cyc)
        ls.append(len(cyc))
    return at,ls

def xor_set(vals):
    s=set()
    for v in vals:
        if v in s:s.remove(v)
        else:s.add(v)
    return s

def check(m):
    types=0; pairs=0; excluded=0
    for ps in parts(m):
        if (m-len(ps))%2!=1:continue
        r=[]; active=[]; st=0
        for l in ps:
            r.extend(st+(i+1)%l for i in range(l))
            if l>1:active.append(tuple(range(st,st+l)))
            st+=l
        bad=set()
        if len(active)==1:
            c=active[0]; l=len(c)
            if l==2: bad={(a,b) for a in c for b in c}
            if l==4: bad={(a,c[(i+j)%4]) for i,a in enumerate(c) for j in (1,2)}
        seen=set()
        for p in permutations(range(m)):
            q=tuple(p[r[i]] for i in range(m))
            pa,pl=data(p);qa,ql=data(q)
            par=xor_set(pl+ql)
            for a in range(m):
                for b in range(m):
                    if xor_set((pa[a],qa[b],pa[a]+qa[b]))==par:
                        seen.add((a,b))
        assert seen=={(a,b) for a in range(m) for b in range(m)}-bad,(m,ps,seen,bad)
        types+=1;pairs+=m*m;excluded+=len(bad)
    return types,pairs,excluded

if __name__=='__main__':
    for m in range(1,8):print(m,*check(m))
