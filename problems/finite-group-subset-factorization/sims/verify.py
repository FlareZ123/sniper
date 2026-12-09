"""Direct exact verification of even-field PSL2 two-subset factorizations.
Usage: python verify.py certificates-32.json [more certificate files]
"""
import json, math, sys

def verify(bundle):
    q=bundle['q']; poly=bundle['polynomial']; assert q>=4 and q&(q-1)==0
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            b>>=1; a<<=1
            if a&q:a^=poly
        return c
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    assert all(1 in M[a] for a in range(1,q))
    def times(A,B):
        a,b,c,d=A; e,f,g,h=B
        return M[a][e]^M[b][g],M[a][f]^M[b][h],M[c][e]^M[d][g],M[c][f]^M[d][h]
    def det(A):
        a,b,c,d=A;return M[a][d]^M[b][c]
    I=(1,0,0,1); J=(0,1,1,0)
    t=bundle['splitgen'];assert 0<t<q
    T=(t,0,0,M[t].index(1)); S=(0,1,1,bundle['nonsplit_trace'])
    def powers(x,n):
        r=[I]
        for _ in range(n-1):r.append(times(r[-1],x))
        assert len(set(r))==n and times(r[-1],x)==I
        return r
    TS=powers(T,q-1); SS=powers(S,q+1)
    def subgroup(desc):
        typ,i,d=desc
        full=SS if typ=='S' else TS
        assert len(full)%d==0
        C=full[::len(full)//d]
        if typ=='B':
            assert 0<=i<=q.bit_length()-1
            U={0}
            if i:
                for x in range(1,q):
                    if x in U:continue
                    orbit={M[x][z[0]] for z in C}|{0}
                    W={0}
                    for y in orbit:W|={z^y for z in W}
                    U={x^y for x in U for y in W}
                    if len(U)>=2**i:break
            assert len(U)==2**i
            H={times((1,u,0,1),c) for u in U for c in C}
        else:
            assert typ in ('S','T') and i in (0,1)
            H=set(C)
            if i:H|={times(c,J) for c in C}
        assert len(H)==(2**i)*d and I in H
        assert all(det(h)==1 for h in H)
        assert all(times(x,y) in H for x in H for y in H)
        return H
    def decode(z):
        assert 0<=z<q**4
        d=z%q;z//=q;c=z%q;z//=q;b=z%q;a=z//q
        return (a,b,c,d)
    n=q*(q*q-1)
    covered=set()
    for C in bundle['certificates']:
        a,b=C['a'],C['b']; assert a*b==n and a<=b and a not in covered
        H,K=subgroup(C['H']),subgroup(C['K'])
        X,Y=list(map(decode,C['A0'])),list(map(decode,C['B0']))
        assert all(det(x)==1 for x in X+Y)
        A={times(h,x) for h in H for x in X};B={times(y,k) for y in Y for k in K}
        assert (len(A),len(B))==((b,a) if C['swap'] else (a,b))
        products={times(x,y) for x in A for y in B}
        assert len(products)==n and all(det(x)==1 for x in products)
        covered.add(a)
        print(f'q={q}: verified {a} x {b}, |H|={len(H)}, |K|={len(K)}')
    orders=[q*(q-1),2*(q-1),2*(q+1)]+bundle.get('extra_known_subgroup_orders',[])
    residual={a for a in range(2,math.isqrt(n)+1) if n%a==0 and not any(h%a==0 or h%(n//a)==0 for h in orders)}
    missing=residual-covered
    print(f'q={q}, residual={sorted(residual)}, verified={len(covered)}, missing={sorted(missing)}')
    return not missing

if __name__=='__main__':
    ok=True
    for p in sys.argv[1:]:ok=verify(json.load(open(p))) and ok
    sys.exit(0 if ok else 1)
