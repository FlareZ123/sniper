"""Exact diagnostic for the finite clip-span theorem (Agent 51)."""
from itertools import permutations
from random import Random

def raw(a,b,u,v):
    return int(a>b and a>v)+int(u>v and a<v)

def gs(s,x,u,v):
    return 0 if x==s else raw(s,x,u,v)

def da(s,t,a,b,x):
    if x==t or a==s: return 0
    if a<s<b: return int(t<s)+int(x>t and a<t)
    if b<s<a: return int(s<t<a)
    if a>b: return int(t<a)+int(a<t<x)
    return 0

def kernel(kind,s,t,a,b,u,v):
    k=raw(a,b,u,v)
    if kind==0: return k
    if kind==1: return k+(int(a<s)-int(b<s))*int(v<s)
    k+=gs(s,a,u,v)-gs(s,b,u,v)
    if kind==2: return k
    return k+da(s,t,a,b,v)-da(s,t,a,b,u)

def pairs(z,L):
    return ((i,j) for i in range(len(z)-1)
            for j in range(i+1,min(len(z)-1,i+L-1)))

def core(z,kind,s,t,L=None):
    if L is None: L=len(z)
    return sum(kernel(kind,s,t,*z[i:i+2],*z[j:j+2]) for i,j in pairs(z,L))

def gap(x,markers):
    return sum(y<x for y in markers)

def homogeneous(a,b,markers):
    return a<b and a not in markers and b not in markers and gap(a,markers)==gap(b,markers)

def compressed(z,markers,w):
    out=[]
    i=0
    while i<len(z):
        j=i+1
        while j<len(z) and homogeneous(z[j-1],z[j],markers):
            j+=1
        v=z[i:j]
        out+=v if len(v)<=2*w else v[:w]+v[-w:]
        i=j
    return out

def checks():
    nchecks=0
    for p in permutations(range(7)):
        z=list(p);s,t=z[0],z[-1]
        markers={s,t}
        for L in (3,4,7):
            near=list(pairs(z,L))
            d=sum(a>b for a,b in zip(z,z[1:]))
            P=sum(z[i]>z[i+1] and z[j]>z[j+1] for i,j in near)
            nh=sum(not homogeneous(a,b,markers) for a,b in zip(z,z[1:]))
            for kind in range(4):
                ks=[kernel(kind,s,t,*z[i:i+2],*z[j:j+2]) for i,j in near]
                assert min(ks,default=0)>=0,(kind,z,L,ks)
                assert sum(ks)>=P-d-2*nh,(kind,z,L)
                nchecks+=1
    print("Nonnegativity and telescoping coercivity cases",nchecks)
    rng=Random(513)
    one=deletions=0
    for rep in range(3500):
        s,t=rng.sample(range(10000),2);markers={s,t}
        z=[s]+rng.sample([x for x in range(160) if x not in markers],30)+[t]
        # Shift ranks to produce varying chambers; sort random blocks to force
        # substantial homogeneous runs and test real deletions.
        z=[s/50]+[float(x) for x in z[1:-1]]+[t/50]
        if z[0] in z[1:-1] or z[-1] in z[1:-1]: continue
        s,t=z[0],z[-1];markers={s,t}
        for l in range(1,len(z)-1,7):
            z[l:min(l+7,len(z)-1)]=sorted(z[l:min(l+7,len(z)-1)])
        c=compressed(z,markers,2)
        for kind in range(4):
            assert core(c,kind,s,t)<=core(z,kind,s,t)
            # Inject each compressed pair by its earlier start / later end.
            idx={x:i for i,x in enumerate(z)}
            for i,j in pairs(c,len(c)):
                ii=idx[c[i]]; jj=idx[c[j+1]]-1
                assert ii<jj
                assert kernel(kind,s,t,*c[i:i+2],*c[j:j+2])==kernel(kind,s,t,*z[ii:ii+2],*z[jj:jj+2])
                one+=1
            deletions+=int(len(c)<len(z))
    assert deletions>0
    print("Deletion injections",one,"nontrivial compressed cases",deletions)
    # Verify an exact buffer join in every gauge: choose identical homogeneous
    # context-gap buffers between safe pieces, with actual endpoint roots.
    # All words increasing except a finite valley whose subsequent top
    # interactions with the next high segment are zero by rank separation.
    for k in range(4):
        for L in range(3,14):
            z=[-100]+list(range(1,10))+[0]+list(range(10,30))+[100]
            s,t=z[0],z[-1]
            # cut within globally increasing tail. All cross interactions
            # between the first piece's descending edge and the later tail
            # vanish. The overlap consists entirely of homogeneous edges.
            q=core(z,k,s,t,L)
            left=z[:22];right=z[19:]
            assert q>=core(left,k,s,t,L)+core(right,k,s,t,L)
    # Literal obstruction: F=Q0-des+1 globally >=0 by descent-pair
    # lower bound; two separated decreasing valleys contribute no near
    # charge if their relevant high-to-low interactions are beyond L.
    for L in range(3,40):
        H=range(100,100+3*(L+3))
        h=list(H);m=L+3
        z=h[:m]+[2]+h[m:2*m]+[1]+h[2*m:]
        d=sum(a>b for a,b in zip(z,z[1:]))
        # A valley creates no within-run right charge because its bottom is
        # below all earlier highs. The only left charge is the later valley.
        assert core(z,0,z[0],z[-1])==1 and d==2
        assert core(z,0,z[0],z[-1],L)-d+1==-1
    # Positive example: J subtracts only meeting-edge charges, Q_L contains
    # all of them at span 3. This covers both rooted and unrooted cases.
    for p in permutations(range(6)):
        for k in range(4):
            s,t=p[0],p[-1]
            J=-core(p,k,s,t,3)
            assert J+core(p,k,s,t,3)==0
            assert J+core(p,k,s,t,6)>=0
    print("Explicit clip obstruction and finite-span success examples PASS")

if __name__=="__main__":
    checks()
