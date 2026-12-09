#!/usr/bin/env python3
"""Independent face tracer for the hypercube cone proof (Agent 9)."""
from collections import Counter

def trace(rot):
    nxt = {(u,v):(v,rot[v][(rot[v].index(u)+1)%len(rot[v])])
           for v in rot for u in rot[v]}
    assert set(nxt)==set(nxt.values())
    seen=set(); faces=[]
    for e in nxt:
        if e in seen: continue
        start=e; f=[]
        while e not in seen:
            seen.add(e); f.append(e[0]); e=nxt[e]
        assert e==start
        faces.append(tuple(f))
    return faces

def cyc(f):
    return min(f[i:]+f[:i] for i in range(len(f)))

def check(n,rot,H,A=None,B=None,tiles=(),uv=None):
    N=1<<n
    assert set(rot)==set(range(N))
    for v,rs in rot.items():
        assert len(rs)==n and set(rs)=={v^(1<<i) for i in range(n)}
    fs=trace(rot); cs={cyc(f) for f in fs}
    assert cyc(H) in cs and set(H)==set(rot) and len(H)==N
    assert sum(len(f)-4 for f in fs if cyc(f)!=cyc(H))==4
    if A is not None:
        assert len(A)==len(B)==6 and set(A).isdisjoint(B)
        assert all(cyc(f) in cs for f in [A,B,*tiles])
        assert all(len(f)==4 for f in tiles)
        assert Counter(v for f in [A,B,*tiles] for v in f)==Counter(range(N))
        u,v=uv; assert A[(A.index(u)+3)%6]==v
        assert (H[(H.index(u)+1)%N]==v or H[(H.index(v)+1)%N]==u)
        assert all(len(f)==4 for f in fs if cyc(f) not in {cyc(H),cyc(A),cyc(B)})
    apex=N
    new={v:list(rs) for v,rs in rot.items()}
    new[apex]=list(reversed(H))
    for i,v in enumerate(H):
        rs=new[v]; pos=rs.index(H[i-1]); assert rs[(pos+1)%n]==H[(i+1)%N]
        rs.insert(pos+1,apex)
    cone=trace(new); assert sum(len(f)==3 for f in cone)==N
    V=len(new); E=sum(map(len,new.values()))//2; g=(2-V+E-len(cone))//2
    assert 2-2*g==V-E+len(cone) and g==1+(n-3)*N//8
    print(n,N,len(fs),dict(sorted(Counter(map(len,fs)).items())),g)

def double(rot,marks):
    N=len(rot); r={v:list(rs) for v,rs in rot.items()}
    r.update({v+N:[u+N for u in reversed(rs)] for v,rs in rot.items()})
    cover={}; outputs=[]
    for f,chosen in marks:
        f=tuple(f); chosen=set(chosen)
        assert len(chosen)>=2
        for i,v in enumerate(f):
            if v not in chosen: continue
            assert v not in cover; cover[v]=f
            r[v].insert(r[v].index(f[i-1])+1,v+N)
            r[v+N].insert(r[v+N].index(f[(i+1)%len(f)]+N)+1,v)
        idx=[i for i,v in enumerate(f) if v in chosen]; out=[]
        for i,j in zip(idx,idx[1:]+[idx[0]+len(f)]):
            p=tuple(f[k%len(f)] for k in range(i,j+1))
            out.append(p+tuple(v+N for v in reversed(p)))
        outputs.append(out)
    assert set(cover)==set(rot)
    actual={cyc(f) for f in trace(r)}
    assert all(cyc(f) in actual for fs in outputs for f in fs)
    return r,outputs

def main(maxn=10):
    H=(0,1,3,2,6,7,5,4)
    r={v:[H[i-1],H[(i+1)%8],next(u for u in [v^1,v^2,v^4] if u not in {H[i-1],H[(i+1)%8]})] for i,v in enumerate(H)}
    O=next(f for f in trace(r) if len(f)==8 and cyc(f)!=cyc(H)); check(3,r,H)
    r,(hs,os)=double(r,[(H,{1,3}),(O,set(O)-{1,3})])
    H=max(hs,key=len); A,B=[f for f in os if len(f)==6]; tiles=[f for f in os if set(f)==set(range(16))-set(A)-set(B)]
    assert len(tiles)==1
    uv=next((v,v+8) for v in (1,3) if v in A)
    for n in range(4,maxn+1):
        check(n,r,H,A,B,tiles,uv)
        if n==maxn: break
        N=len(r); u,v=uv
        r,fs=double(r,[(H,{u,v}),(A,set(A)-{u,v}),(B,set(B)),*((f,set(f)) for f in tiles)])
        H=max(fs[0],key=len); A,B=[f for f in fs[1] if len(f)==6]
        if u not in A:A,B=B,A
        uv=(u,u+N); tiles=[f for group in fs[2:] for f in group[::2]]

if __name__=='__main__':main()
