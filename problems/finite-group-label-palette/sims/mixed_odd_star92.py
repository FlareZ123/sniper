from itertools import product
from collections import Counter

def profiles(a):
    vectors=tuple(v for v in product(*(range(d+1) for d in a)) if sum(v)>=2)
    def go(rem,lo,cols):
        if not any(rem):
            yield tuple(cols);return
        for i in range(lo,len(vectors)):
            v=vectors[i]
            if all(x<=y for x,y in zip(v,rem)):
                yield from go(tuple(y-x for x,y in zip(v,rem)),i,cols+[v])
    return go(tuple(a),0,[])

def valid(cols,lam=2):
    k=len(cols[0]); n=1+k+len(cols)
    ed=[(0,j+1,1) for j in range(k)]
    ed += [(j+1,k+1+i,m) for i,col in enumerate(cols) for j,m in enumerate(col) if m]
    for mask in range(1,1<<(n-1)):
        mask <<=1
        if sum(m for u,v,m in ed if ((mask>>u)^(mask>>v))&1)<lam:return False
    return True

def row_masks(cols,i,r):
    res=set()
    for b in product(*(range(c[i]+1) for c in cols)):
        if sum(b)==r:res.add(sum((x&1)<<j for j,x in enumerate(b)))
    return res

def attainable(cols,ds):
    k=len(ds); assert k==3
    rm={(i,r):row_masks(cols,i,r) for i,d in enumerate(ds) for r in range(d)}
    out=set()
    for bits in product((0,1), repeat=3):
        R=sum(bits)
        if R%2!=1:continue
        w=(3+2*R)%8; ss={0}
        for i,(b,d) in enumerate(zip(bits,ds)):
            choices=set()
            for r in range(d):
                if (b+r)%2!=(d//2)%2 or (d+2*(b+r))%8==w:continue
                choices|=rm[i,r]
            ss={u^v for u in ss for v in choices}
        out|=ss
    return out

def branch_bad(cols,m):
    def branch(i):
        xs=[(j,c) for j,c in enumerate(cols) if c[i]]
        return (all(c[3-i]==0 for _,c in xs)
            and sum(c[0] for _,c in xs)==1
            and (len(xs)==1 or (len(xs)==2 and any(c[0]==1 and c[i] in (1,2) for _,c in xs)))
            and sum((m>>j)&1 for j,_ in xs)%2==0)
    return branch(1) and branch(2)

def run(t):
    ds=(3,)*(3-t)+(5,)*t; a=tuple(d-1 for d in ds)
    cnt=Counter(); fails=[]
    for cols in profiles(a):
        cnt['profiles']+=1
        if not valid(cols):continue
        cnt['valid']+=1
        allm={m for m in range(1<<len(cols)) if m.bit_count()%2==(1+sum(d//2%2 for d in ds))%2}
        got=attainable(cols,ds)
        assert got<=allm
        cnt['masks']+=len(allm)
        if t==2:
            assert allm-got == {m for m in range(1<<len(cols)) if branch_bad(cols,m)}
        if allm-got:
            cnt['failed_profiles']+=1;cnt['failed_masks']+=len(allm-got)
            fails.append((cols,tuple(sorted(allm-got))))
    print(t,dict(cnt),flush=True)
    expected={1:(57,39,129,25,41),2:(238,188,955,9,25),3:(1148,1008,7777,0,0)}[t]
    assert tuple(cnt[k] for k in ('profiles','valid','masks','failed_profiles','failed_masks'))==expected
    if t==2:
        for f in fails:print(f)
    return fails

if __name__=='__main__':
    for t in range(1,4):run(t)
