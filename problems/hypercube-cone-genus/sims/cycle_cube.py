#!/usr/bin/env python3
"""Rotation witnesses for cones over C_m Cartesian Q_d, even m>=4."""
from rotation import canon, faces, double
import sys

def seed(m):
    H=list(range(m))+list(range(2*m-1,m-1,-1)); R=[None]*(2*m)
    for i,v in enumerate(H):
        p,q=H[i-1],H[(i+1)%(2*m)]; off=(v//m)*m; u=v%m
        adj=[off+(u+1)%m,off+(u-1)%m,(v+m)%(2*m)]
        R[v]=[p,q,next(w for w in adj if w not in (p,q))]
    O=[0,m-1,m-2,2*m-2,2*m-1,m,m+1,1]
    squares=[[i,i+m,i+1+m,i+1] for i in range(1,m-2)]+[[0,m,2*m-1,m-1]]
    assert faces(R)=={canon(H),canon(O),*(canon(s) for s in squares)}
    return R,H,O,squares

def check(R,H,m,d,A=None,B=None,cover=(),uv=None):
    N=len(R); assert N==m*2**d
    for v,r in enumerate(R):
        x,y=v%m,v//m
        assert set(r)=={y*m+(x+1)%m,y*m+(x-1)%m,*[(y^(1<<i))*m+x for i in range(d)]}
        assert len(r)==d+2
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
    g=(2-(N+1)+(d+4)*N//2-len(Fc))//2
    assert 2*g==2-(N+1)+(d+4)*N//2-len(Fc)
    assert g==1+(d-1)*N//8
    if d>=2:
        order=[0,2,1,*range(3,d+2)]
        Q=[]
        for v in range(N):
            x,y=v%m,v//m
            nb={0:y*m+(x+(-1 if x%2 else 1))%m,1:y*m+(x+(1 if x%2 else -1))%m}
            nb.update({i+2:(y^(1<<i))*m+x for i in range(d)})
            row=[nb[c] for c in order]; Q.append(row[::-1] if (x+y.bit_count())%2 else row)
        fq=faces(Q); assert all(len(f)==4 for f in fq)
        assert 2*(1+(d-2)*N//8)==2-N+(d+2)*N//2-len(fq)
    print(m,d,N,g)

def main(m,limit):
    assert m>=4 and m%2==0 and limit>=1
    R,H,O,squares=seed(m); check(R,H,m,1)
    if limit==1: return
    N=len(R);u,v=m-1,2*m-1
    S=[s for s in squares if 2<=s[0]<=m-4 and s[0]%2==0]
    R,G=double(R,[(H,{u,v}),(O,set(O)-{u,v})]+[(s,set(s)) for s in S])
    H=next(f for f in G[0] if len(f)==2*N)
    A,B=[f for f in G[1] if len(f)==6]
    if u not in A:A,B=B,A
    cover=[f for f in G[1] if set(f)=={1,m+1,1+N,m+1+N}]+[f for side in G[2:] for f in side[::2]]
    uv=(u,u+N)
    for d in range(2,limit+1):
        check(R,H,m,d,A,B,cover,uv)
        if d==limit: break
        N=len(R);u,v=uv
        R,G=double(R,[(H,{u,v}),(A,set(A)-{u,v}),(B,set(B))]+[(C,set(C)) for C in cover])
        H=next(f for f in G[0] if len(f)==2*N)
        A,B=[f for f in G[1] if len(f)==6]
        if u not in A:A,B=B,A
        cover=[f for side in G[2:] for f in side[::2]];uv=(u,u+N)

if __name__=='__main__':
    if len(sys.argv)>1: main(int(sys.argv[1]),int(sys.argv[2]))
    else:
        for m in range(4,22,2):main(m,5)
