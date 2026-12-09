"""Direct exact certificate checker for even-field PSL2, no search code used."""
import json,sys,gzip

def verify(bundle):
    q=bundle['q'];s=q.bit_length()-1;poly=bundle['polynomial'];m=q-1
    assert q==1<<s
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            b>>=1;a<<=1
            if a&q:a^=poly
        return c
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    assert all(1 in M[a] for a in range(1,q))
    inv=[0]+[M[a].index(1) for a in range(1,q)]
    I=(1,0,0,1);J=(0,1,1,0)
    def prod(A,B):
        a,b,c,d=A;e,f,g,h=B
        return M[a][e]^M[b][g],M[a][f]^M[b][h],M[c][e]^M[d][g],M[c][f]^M[d][h]
    def det(A):
        a,b,c,d=A;return M[a][d]^M[b][c]
    def powers(x,n):
        r=[I]
        for _ in range(n-1):r.append(prod(r[-1],x))
        assert len(set(r))==n and prod(r[-1],x)==I
        return r
    g=bundle['splitgen'];T=powers((g,0,0,inv[g]),q-1);S=powers((0,1,1,bundle['nonsplit_trace']),q+1)
    def subgroup(desc):
        typ,i,d=desc
        if typ=='F':
            f=1<<i;F={0,1};z=1
            for _ in range(f-1):z=M[z][T[(q-1)//(f-1)][0]];F.add(z)
            assert len(F)==f and all(a^b in F and M[a][b] in F for a in F for b in F)
            H={(a,b,c,e) for a in F for b in F for c in F for e in F if det((a,b,c,e))==1}
            assert len(H)==f*(f*f-1)
        else:
            full=S if typ=='S' else T;assert len(full)%d==0
            C=full[::len(full)//d]
            if typ=='B':
                W={0}
                for x in range(1,q):
                    if len(W)>=2**i:break
                    if x in W:continue
                    for t in C:
                        y=M[x][t[0]]
                        W|={u^y for u in W}
                assert len(W)==2**i
                H={prod((1,u,0,1),t) for u in W for t in C}
            else:
                assert typ in ('S','T') and i in (0,1)
                H=set(C)
                if i:H|={prod(c,J) for c in C}
            assert len(H)==(2**i)*d
        assert I in H and all(det(x)==1 for x in H)
        assert all(prod(x,y) in H for x in H for y in H)
        return H
    def decode(z):
        assert 0<=z<q**4
        return ((z>>(3*s)),(z>>(2*s))&m,(z>>s)&m,z&m)
    n=q*(q*q-1);covered=set()
    for C in bundle['certificates']:
        a,b=C['a'],C['b'];assert a*b==n and a<=b and a not in covered
        H,K=subgroup(C['H']),subgroup(C['K'])
        X,Y=list(map(decode,C['A0'])),list(map(decode,C['B0']))
        assert all(det(x)==1 for x in X+Y)
        A={prod(h,x) for h in H for x in X};B={prod(y,k) for y in Y for k in K}
        assert (len(A),len(B))==((b,a) if C['swap'] else (a,b))
        seen=bytearray(n);count=0
        for x in A:
            for y in B:
                u,v,w,z=prod(x,y)
                assert M[u][z]^M[v][w]==1
                j=(u*q+w-1)*q+(M[v][inv[u]] if u else M[z][inv[w]])
                assert not seen[j];seen[j]=1;count+=1
        assert count==n and all(seen)
        covered.add(a);print(q,a,b,'verified',count,flush=True)
    return covered
if __name__=='__main__':
    for f in sys.argv[1:]:
        with (gzip.open(f,'rt') if f.endswith('.gz') else open(f)) as inp:verify(json.load(inp))
