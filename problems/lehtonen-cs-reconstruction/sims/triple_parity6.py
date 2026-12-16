"""Finite parity-stratum graphs for same-pair triple-replacement overlaps."""
from pair_replacement_cert6 import comps, assignments
from pair_boundary6 import triple_profiles


def graph(v,p,r,E):
    B=[3]*r+[2]*(p-r)
    T=sum(B)+2*E; W=sum(a for a,b in v); C=T-W
    assert C>=0
    V=[tuple(b+2*x for b,x in zip(B,c)) for c in comps(E,p)]
    I={x:i for i,x in enumerate(V)}; par=list(range(len(V))); rem=len(V)
    def root(x):
        while par[x]!=x:
            par[x]=par[par[x]]; x=par[x]
        return x
    def join(a,b):
        nonlocal rem
        a,b=root(a),root(b)
        if a!=b: par[a]=b; rem-=1
    if rem==1:return 0
    keys={}
    for w in assignments(len(v),p):
        X=[0]*p; Y=[0]*p; pos=[-1]*p
        for i,(l,(a,b)) in enumerate(zip(w,v)):
            X[l]+=a; Y[l]+=b
            if b==1:pos[l]=i
        mins=[max(0,b-x) for b,x in zip(B,X)]
        for l in range(p):
            if (X[l]+mins[l]-B[l])%2:mins[l]+=1
        c=C-sum(mins)
        if c<0 or c%2:continue
        XX=[x+u for x,u in zip(X,mins)]; YY=[y+u for y,u in zip(Y,mins)]
        for z in comps(c//2,p):
            M=tuple(x+2*u for x,u in zip(XX,z)); N=tuple(y+2*u for y,u in zip(YY,z))
            K=(N,tuple(pos[l] if b==1 else -1 for l,b in enumerate(N)))
            assert all(b!=1 or pos[l]>=0 for l,b in enumerate(N))
            i=I[M]; old=keys.setdefault(K,i); join(i,old)
            if rem==1:return len(V)-1
    raise AssertionError((v,p,r,E,rem))


def run():
    cases=edges=0
    for v in sorted(set(triple_profiles())):
        for p in range(2,7):
            for r in range(p+1):
                for E in range(1,7):
                    T=2*p+r+2*E
                    if T<12 or (E==1 and r<2) or (E>2 and T>13):continue
                    cases+=1; edges+=graph(v,p,r,E)
    print('parity graph cores',cases,'tree edges',edges,'PASS')


if __name__=='__main__':run()
