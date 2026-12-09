#!/usr/bin/env python3
"""Construct/check explicit rotation systems for the cone over Q_n."""
import sys

def canon(f):
    k=f.index(min(f)); return tuple(f[k:]+f[:k])

def faces(R):
    succ={(v,u): r[(i+1)%len(r)] for v,r in enumerate(R) for i,u in enumerate(r)}
    unseen={(u,v) for v,r in enumerate(R) for u in r}; out=set()
    while unseen:
        start=min(unseen); u,v=start; f=[]
        while True:
            unseen.remove((u,v)); f.append(u); u,v=v,succ[v,u]
            if (u,v)==start: break
        out.add(canon(f))
    return out

def seed():
    H=[0,1,3,2,6,7,5,4]; R=[None]*8
    for i,v in enumerate(H):
        p,q=H[i-1],H[(i+1)%8]
        R[v]=[p,q,next(w for w in (v^1,v^2,v^4) if w not in (p,q))]
    O=[0,2,3,7,6,4,5,1]
    assert faces(R)=={canon(H),canon(O),(0,4,6,2),(1,5,7,3)}
    return R,H,O

def double(R, selections):
    N=len(R); T=[r.copy() for r in R]+[[x+N for x in reversed(r)] for r in R]
    used=set(); groups=[]
    for F,S in selections:
        S=set(S); assert S and not used&S and S<=set(F); used|=S
        ix=[i for i,v in enumerate(F) if v in S]
        for i in ix:
            v=F[i]; p=F[i-1]; q=F[(i+1)%len(F)]
            T[v].insert(T[v].index(p)+1,v+N)
            T[v+N].insert(T[v+N].index(q+N)+1,v)
        sides=[]
        for j,i in enumerate(ix):
            k=ix[(j+1)%len(ix)]; d=(k-i)%len(F) or len(F)
            P=[F[(i+t)%len(F)] for t in range(d+1)]
            sides.append(P+[v+N for v in reversed(P)])
        groups.append(sides)
    assert used==set(range(N))
    return T,groups

def check(R,H,A=None,B=None,cover=(),uv=None):
    N=len(R); n=N.bit_length()-1
    assert N==2**n
    for v,r in enumerate(R): assert set(r)=={v^(1<<i) for i in range(n)} and len(r)==n
    F=faces(R); assert len(H)==N and len(set(H))==N and canon(H) in F
    if A is not None:
        assert len(A)==len(B)==6 and canon(A) in F and canon(B) in F
        pieces=[A,B,*cover]; assert sum(map(len,pieces))==N and len(set().union(*map(set,pieces)))==N
        assert all(len(C)==4 and canon(C) in F for C in cover)
        u,v=uv; assert (A.index(u)-A.index(v))%6==3
        assert (H.index(u)-H.index(v))%N in (1,N-1)
        exceptional={canon(H),canon(A),canon(B)}
        assert all(len(f)==4 for f in F-exceptional)
    T=[r.copy() for r in R]+[list(reversed(H))]
    for i,v in enumerate(H): T[v].insert(T[v].index(H[i-1])+1,N)
    Fc=faces(T); assert sum(len(f)==3 for f in Fc)==N
    assert all(len(f)==3 or N not in f for f in Fc)
    g=(2-(N+1)+(n+2)*N//2-len(Fc))//2
    assert 2*g==2-(N+1)+(n+2)*N//2-len(Fc)
    assert g==1+(n-3)*N//8
    print(f'n={n} N={N} cube_faces={len(F)} cone_faces={len(Fc)} genus={g}')

def main(limit):
    R,H,O=seed(); check(R,H)
    if limit==3: return
    R,groups=double(R,[(H,{1,3}),(O,set(O)-{1,3})])
    H=next(f for f in groups[0] if len(f)==16)
    A,B=[f for f in groups[1] if len(f)==6]
    if 1 not in A: A,B=B,A
    cover=[f for f in groups[1] if set(f)=={4,6,12,14}]
    uv=(1,9)
    for n in range(4,limit+1):
        check(R,H,A,B,cover,uv)
        if n==limit: break
        N=len(R); u,v=uv
        R,G=double(R,[(H,{u,v}),(A,set(A)-{u,v}),(B,set(B))]+[(C,set(C)) for C in cover])
        H=next(f for f in G[0] if len(f)==2*N)
        A,B=[f for f in G[1] if len(f)==6]
        if u not in A: A,B=B,A
        cover=[f for side in G[2:] for f in side[::2]]
        uv=(u,u+N)

if __name__=='__main__': main(int(sys.argv[1]) if len(sys.argv)>1 else 10)
