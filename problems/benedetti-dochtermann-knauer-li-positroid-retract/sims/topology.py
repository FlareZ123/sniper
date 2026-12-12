"""Exact order-complex Betti numbers and explicit independent cycle lifts (F2)."""
from check import generate
from itertools import combinations
import sys
def rank_gf2(columns):
    p={}
    for x in columns:
        while x:
            h=x.bit_length()-1
            if h in p:x^=p[h]
            else:p[h]=x;break
    return len(p)
def complex_betti(rs,n,kind):
    R=[x for x in rs if (kind=='O' or x[3]) and 0<x[0][0].bit_count()<n]
    R.sort(key=lambda x:x[0][0].bit_count());N=len(R)
    adj=[[j for j in range(i+1,N) if R[i][-1]&~R[j][-1]==0] for i in range(N)]
    levels=[[(i,) for i in range(N)]]
    for k in range(1,n):
        L=[c+(j,) for c in levels[-1] for j in adj[c[-1]]]
        if not L:break
        levels.append(L)
    ranks=[1] if N else [0]
    for k in range(1,len(levels)):
        idx={s:i for i,s in enumerate(levels[k-1])}
        ranks.append(rank_gf2(sum(1<<idx[s[:j]+s[j+1:]] for j in range(k+1)) for s in levels[k]))
    ranks.append(0)
    return N,list(map(len,levels)),[len(s)-ranks[k]-ranks[k+1] for k,s in enumerate(levels)]
X=(1,4);Y=(3,6);B=(1,2,4);U=(3,5,6);C=(3,5);E=(5,);A1=(1,);A2=(2,);D=(3,)
cycles=[(X,U,B,C,A1,E),(Y,B,U,(2,4),(6,),A2),(X,Y,A2,D,A1,E)]
def edges(cycle):
    return {tuple(sorted((a,b),key=lambda x:x[0].bit_count())) for a,b in zip(cycle,cycle[1:]+cycle[:1])}
def lift(T,cycle,n):
    def remap(b):return sum(1<<T[i] for i in range(3) if b>>i&1)
    K={tuple(tuple(sorted(remap(b) for b in a)) for a in c) for c in edges(cycle)}
    ground=sum(1<<i for i in T)
    for i in range(n):
        if i in T:continue
        out=set()
        for chain in K:
            full=((0,),)+chain+((ground,),)
            for j in range(len(full)):
                c=full[:j+1]+tuple(tuple(b|(1<<i) for b in a) for a in full[j:])
                out.add(c[1:-1])
        K=out;ground|=1<<i
    return K
def test_lifts(rs,n):
    lookup={tuple(sorted(x[0])):x for x in rs};basis={k:x[3] for k,x in lookup.items()};inc={k:x[-1] for k,x in lookup.items()}
    K=[]
    for T in combinations(range(n),3):
        for c in cycles[:2]:K.append(lift(T,c,n))
    for a,c in combinations(range(n),2):
        if c>=a+2:K.append(lift((a,a+1,c),cycles[2],n))
    piv={};coords={}
    for chain_set in K:
        bd=set();extra=0
        for chain in chain_set:
            assert all(x in lookup for x in chain)
            assert all(inc[x]&~inc[y]==0 for x,y in zip(chain,chain[1:]))
            for i in range(len(chain)):
                f=chain[:i]+chain[i+1:]
                bd.symmetric_difference_update([f])
            if not all(basis[x] for x in chain):
                j=coords.setdefault(chain,len(coords));extra^=1<<j
        assert not bd
        while extra:
            h=extra.bit_length()-1
            if h in piv:extra^=piv[h]
            else:piv[h]=extra;break
        assert extra,'dependent modulo LPM chains'
    print(n,'independent lifted cycles modulo LPM',len(piv),'outside top simplices',len(coords),flush=True)
if __name__=='__main__':
    for n in range(2,int(sys.argv[1] if len(sys.argv)>1 else 5)+1):
        rs=generate(n)
        for kind in ('P','O'):print(n,kind,complex_betti(rs,n,kind),flush=True)
        if n>=3:test_lifts(rs,n)
