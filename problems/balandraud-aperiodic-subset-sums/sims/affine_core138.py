"""Exact finite diagnostics for affine-component deletion; proof is separate."""
from itertools import product, combinations
from collections import defaultdict

def add(x,y,mods): return tuple((a+b)%m for a,b,m in zip(x,y,mods))
def sub(x,y,mods): return tuple((a-b)%m for a,b,m in zip(x,y,mods))
def double(x,mods): return add(x,x,mods)
def relation_length(S,mods):
    z=(0,)*len(mods); dp={z:0}
    for x in S:
        out=dp.copy()
        for y,k in dp.items():
            for v in (add(x,y,mods),sub(y,x,mods)):
                out[v]=min(out.get(v,len(S)+1),k+1)
        dp=out
    return min((k for y,k in dp.items() if y!=z and double(y,mods)==z),default=len(S)+1)

def check(S,mods,H,d):
    z=(0,)*len(mods); classes=defaultdict(list)
    for x in (z,)+S:
        key=min(add(double(x,mods),h,mods) for h in H)
        classes[key].append(x)
    cols=[]; deletion=0
    for C in classes.values():
        deletion+=len(C)-1
        cols.extend(double(sub(x,C[0],mods),mods) for x in C[1:])
    assert deletion<=d
    sums={z}
    for c in cols:
        assert c!=z and c not in sums
        sums |= {add(c,s,mods) for s in sums}
    core=tuple(C[0] for C in classes.values() if C[0]!=z)
    assert len(S)-len(core)==deletion
    assert all(double(x,mods) not in H for x in core)
    assert all(double(sub(x,y,mods),mods) not in H for x,y in combinations(core,2))
    return deletion

def small_groups():
    tested=accepted=0
    maxima={}
    for mods in [(4,),(8,),(4,2),(4,4),(8,2),(6,2),(4,3)]:
        G=tuple(product(*(range(m) for m in mods))); z=G[0]
        T=tuple(x for x in G if double(x,mods)==z); twoG=set(double(x,mods) for x in G)
        Hs=[frozenset([z])]
        for t in T:
            Hs+=list({H|frozenset(add(t,x,mods) for x in H) for H in Hs} - set(Hs))
        for k in range(min(6,len(G)-1)+1):
            for S in combinations(G[1:],k):
                b=relation_length(S,mods); tested+=1
                for H in Hs:
                    d=(len(H & twoG)).bit_length()-1
                    if b>min(k,2*(d+1)):
                        accepted+=1
                        delta=check(S,mods,H,d)
                        maxima[mods,d]=max(maxima.get((mods,d),0),delta)
    print('small groups: sets',tested,'eligible H-tests',accepted,'maxima',maxima)

def marker_example(d,circuit=False):
    n=d+int(circuit); mods=(4,)*d+(5,)*n; z=(0,)*len(mods)
    S=[]
    for i in range(n):
        x=tuple(int(j==d+i) for j in range(len(mods)))
        f=tuple(int(j==i or (circuit and i==d and j<d)) for j in range(len(mods))) if i<d else (1,)*d+(0,)*n
        S.extend((x,add(x,f,mods)))
    H=tuple(t+(0,)*n for t in product((0,2),repeat=d))
    shortest=2*n+1
    for signs in product((-1,0,1),repeat=n):
        v=tuple(sum(signs[i]*(int(i==j) if i<d else 1) for i in range(n))%4 for j in range(d))+(0,)*n
        if v!=z and v in H: shortest=min(shortest,2*sum(s!=0 for s in signs))
    assert shortest==2*n if circuit else shortest==2*n+1
    if not circuit: assert check(tuple(S),mods,H,d)==d
    else:
        assert len({min(add(double(x,mods),h,mods) for h in H) for x in S})==n
    return shortest

if __name__=='__main__':
    small_groups()
    for d in range(1,7):
        print('d',d,'sharp deletion sentinel',marker_example(d),'sharp relation budget',marker_example(d,True))
