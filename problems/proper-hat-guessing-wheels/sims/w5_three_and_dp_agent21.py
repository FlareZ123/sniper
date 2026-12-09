"""Exact three-color W5 strategy and projected four-color pair-conflict optimizer."""
from itertools import product, combinations
from collections import Counter, defaultdict

Q = tuple(range(8))
PHI = ((0,1,3,4,2,6,7,5), (0,1,5,4,6,7,3,2),
       (0,1,5,2,7,3,4,6), (0,1,4,2,7,6,3,5), (0,1,3,5,7,6,4,2))
LAM = (2,4,2,7,7)

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&8: a^=11
    return z
INV = {x: next(y for y in Q if mul(x,y)==1) for x in Q[1:]}

def hub_for(i,a,c,b):
    if a==b: return a^mul(LAM[i],c^a)
    return a^mul(b^a,PHI[i][mul(c^a,INV[b^a])])

def table():
    out={}
    for i,h,a,b in product(range(5),Q,Q,Q):
        if h in (a,b): continue
        choices=[c for c in Q if c not in (a,b,h) and hub_for(i,a,c,b)==h]
        assert len(choices)==1
        out[i,h,a,b]=choices[0]
    return out

def worlds():
    for w in product(Q, repeat=5):
        if all(w[i]!=w[(i+1)%5] for i in range(5)):
            yield w

def bad_hubs(w,t,high_only=False):
    return [h for h in Q if h not in w and all(
        (high_only and w[i-1]==w[(i+1)%5]) or
        t[i,h,w[i-1],w[(i+1)%5]]!=w[i] for i in range(5))]

def weights(t):
    result=defaultdict(Counter)
    for w in worlds():
        if len(set(w))!=4: continue
        lows=[i for i in range(5) if w[i-1]==w[(i+1)%5]]
        assert len(lows)==1
        i=lows[0]; a=w[i-1]; b=w[i]
        for h,k in combinations(bad_hubs(w,t,True),2):
            result[i,a][b,h,k]+=1
    return result

def low_opt(a,weight):
    """Return exact min cost, optimal g, and number of optimal maps."""
    H=tuple(x for x in Q if x!=a); n=len(H); allmask=(1<<n)-1
    bits={h:1<<j for j,h in enumerate(H)}
    old={0:(0,1,())}
    for b in H:
        allowed=allmask^bits[b]
        costs={m:sum(v for (c,h,k),v in weight.items()
                     if c==b and not (m & (bits[h]|bits[k])))
               for m in range(1<<n) if m&~allowed==0}
        new={}
        for s,(cost,count,path) in old.items():
            free=allowed&~s; m=free
            while True:
                z=s|m; val=cost+costs[m]
                if z not in new or val<new[z][0]:new[z]=(val,count,path+(m,))
                elif val==new[z][0]:new[z]=(val,new[z][1]+count,new[z][2])
                if not m:break
                m=(m-1)&free
        old=new
    val,count,parts=old[allmask]
    g={h:b for b,m in zip(H,parts) for h in H if bits[h]&m}
    assert len(g)==n and all(h!=b for h,b in g.items())
    direct=sum(v for (b,h,k),v in weight.items() if g[h]!=b and g[k]!=b)
    assert direct==val
    return val,g,count

def projected(t):
    W=weights(t); opt=dict(t); counts={}
    for i,a in product(range(5),Q):
        val,g,n=low_opt(a,W[i,a]);counts[i,a]=(val,n)
        for h,b in g.items():opt[i,h,a,a]=b
    total=sum(v for v,n in counts.values())
    direct=sum(len(bad_hubs(w,opt))*(len(bad_hubs(w,opt))-1)//2 for w in worlds() if len(set(w))==4)
    assert total==direct
    return total,counts,opt

def main():
    t=table(); assert len(t)==1960
    num=Counter(); errors=Counter(); bad_count=Counter()
    for w in worlds():
        d=len(set(w));num[d]+=1
        H=bad_hubs(w,t);errors[d]+=len(H)*(len(H)-1)//2
        if d==3:bad_count[len(H)]+=1
    assert num=={3:1680,4:8400,5:6720} and errors=={3:0,4:3248,5:784}
    assert bad_count=={1:1680}
    print('all proper rim views:',dict(num),'pair conflicts:',dict(errors),'three-color bad-set sizes:',dict(bad_count))
    total,counts,opt=projected(t)
    assert total==2016 and all(counts[i,a]==((56 if i==1 else 49),1) for i,a in product(range(5),Q))
    print('minimum four-color conflicts for fixed affine high table:',total)
    print('per vertex:',[[counts[i,a] for a in Q] for i in range(5)])
    xor=dict(t)
    for i,h,a,b in t:
        if a!=b:xor[i,h,a,b]=h^a^b
    total2,counts2,opt2=projected(xor)
    assert total2==6720 and all(v==(168,1854) for v in counts2.values())
    print('common XOR high table exact optimum:',total2,'per group:',counts2[0,0])
    return t,opt,opt2

if __name__=='__main__':main()
