"""Deterministic replay of the k*2^k conditional-XOR phase patch."""

def patch(k):
    m=1<<k
    missing=m//2-1
    initial=[((missing+j)%m,0) for j in range(1,m)]
    state=initial[:]
    perm=list(range(m))
    phase=0
    out=[]
    def advance(count, mark):
        nonlocal missing,state
        for _ in range(count):
            x=perm[missing]
            z=int(mark(missing))
            g=(x^(phase if z else 0),z)
            window=state+[g]
            assert sorted(u^(phase if b else 0) for u,b in window)==list(range(m))
            out.append((phase,g))
            state=window[1:]
            missing=(missing+1)%m
    for j in range(k-1,-1,-1):
        mask=(1<<j)-1
        mark=lambda i:(i&mask)==mask
        advance(m-(1<<j),mark)
        assert all(z==mark((missing+i)%m) for i,(_,z) in enumerate(state,1))
        phase^=1<<j
        perm=[x^((1<<j) if mark(i) else 0) for i,x in enumerate(perm)]
        assert [u^(phase if z else 0) for u,z in state]==[perm[(missing+i)%m] for i in range(1,m)]
    advance(m-1,lambda i:False)
    assert len(out)==k*m and missing==m//2-1
    assert state==[((missing+i+1)%m,0) for i in range(1,m)]
    assert perm==[(i+1)%m for i in range(m)]
    return initial,out

if __name__=='__main__':
    for k in range(1,11):
        initial,out=patch(k)
        m=1<<k
        Q=len(out)+m-1
        g=[x for _,x in out]
        missing=m//2-1
        for h in range(len(out),Q):g.append(((missing+h+1)%m,0))
        assert g[-(m-1):]==initial
        for h in range(Q):
            v=out[h][0] if h<len(out) else (h*17)%m
            assert sorted(g[(h-j)%Q][0]^(v if g[(h-j)%Q][1] else 0) for j in range(m))==list(range(m))
        print(k,m,len(out),'PASS')
