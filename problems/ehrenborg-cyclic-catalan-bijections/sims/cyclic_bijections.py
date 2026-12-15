"""Direct inverse checks for the two EKS cyclic-composition bijections."""
from itertools import combinations, product
from math import comb
from functools import lru_cache

@lru_cache(None)
def dyck(m):
    if m == 0: return ((),)
    return tuple((1,)+u+(-1,)+v for i in range(m) for u in dyck(i) for v in dyck(m-1-i))

def blocks(d, cuts):
    """Cuts are labels of first vertices of the blocks."""
    cuts=tuple(sorted(cuts))
    return [tuple(i%d for i in range(a,b)) for a,b in zip(cuts,cuts[1:]+(cuts[0]+d,))]

PAIRS={(1,1):'U',(-1,-1):'D',(1,-1):'a',(-1,1):'b'}
INV={v:k for k,v in PAIRS.items()}
STEP={'U':1,'D':-1,'a':0,'b':0}

def encode33(w):
    d=len(w)//2
    M=tuple(PAIRS[w[i:i+2]] for i in range(0,len(w),2))
    h=[0]
    for x in M:h.append(h[-1]+STEP[x])
    assert h[-1]==0
    cuts=tuple(i for i in range(d) if h[i]==min(h))
    out=[]
    for B in blocks(d,cuts):
        x=tuple(M[i] for i in B)
        if len(B)==1:
            assert x[0] in 'ab';out.append((x[0],))
        else:
            assert x[0]=='U' and x[-1]=='D'
            z=(1,)+tuple(y for s in x[1:-1] for y in INV[s])+(-1,)
            assert z in dyck(len(B)-1);out.append(z)
    return cuts,tuple(out)

def decode33(d,key):
    cuts,out=key;M=[None]*d
    for B,z in zip(blocks(d,cuts),out):
        if len(B)==1:x=z
        else:x=('U',)+tuple(PAIRS[z[i:i+2]] for i in range(1,len(z)-1,2))+('D',)
        assert len(B)==len(x)
        for i,s in zip(B,x):M[i]=s
    return tuple(y for s in M for y in INV[s])

def encode34(gaps):
    d=len(gaps);w=[]
    for i,g in enumerate(gaps):w.append((1,i));w.extend([(-1,None)]*g)
    L=len(w);k=2*d-L;assert k>=1
    unmatched=[]
    for i,(s,label) in enumerate(w):
        if s!=1:continue
        h=0
        for j in range(L):
            h+=w[(i+j)%L][0]
            if h==0:break
        else:unmatched.append((label,i))
    assert len(unmatched)==k
    cuts=tuple(label for label,i in unmatched);starts=tuple(i for label,i in unmatched)
    out=[]
    for i,j in zip(starts,starts[1:]+(starts[0]+L,)):
        z=tuple(w[t%L][0] for t in range(i+1,j))
        assert z in dyck(len(z)//2);out.append(z)
    return cuts,tuple(out)

def decode34(d,key):
    cuts,out=key;g=[None]*d
    for B,z in zip(blocks(d,cuts),out):
        w=(1,)+z
        q=-1
        for s in w:
            if s==1:q+=1;g[B[q]]=0
            else:g[B[q]]+=1
        assert q+1==len(B)
    assert None not in g
    return tuple(g)

def comps(n,d):
    if d==1:yield (n,);return
    for x in range(n+1):
        for t in comps(n-x,d-1):yield (x,)+t

if __name__=='__main__':
    for d in range(1,10):
        seen=set()
        for ones in combinations(range(2*d),d):
            S=set(ones);w=tuple(1 if i in S else -1 for i in range(2*d))
            key=encode33(w);assert decode33(d,key)==w;seen.add(key)
        total=0
        for k in range(1,d+1):
            for cut in combinations(range(d),k):
                opts=[(('a',),('b',)) if len(B)==1 else dyck(len(B)-1) for B in blocks(d,cut)]
                for out in product(*opts):assert (cut,out) in seen;total+=1
        assert total==len(seen)==comb(2*d,d)
        for k in range(1,d+1):
            seen=set()
            for gaps in comps(d-k,d):
                key=encode34(gaps);assert decode34(d,key)==gaps;seen.add(key)
            total=0
            for cut in combinations(range(d),k):
                for out in product(*(dyck(len(B)-1) for B in blocks(d,cut))):
                    assert (cut,out) in seen;total+=1
            assert total==len(seen)==comb(2*d-k-1,d-1)
        print('d',d,'both inverse bijections exhaustive PASS',flush=True)
