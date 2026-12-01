"""Exact label replay for the multiplicative split-torus grid (standard library)."""
def field(p,poly):
    n=len(poly)-1;q=p**n
    def digits(x):
        a=[]
        for _ in range(n):a.append(x%p);x//=p
        return a
    D=[digits(x) for x in range(q)]
    def enc(a):return sum(x*p**i for i,x in enumerate(a))
    A=[[enc([(x+y)%p for x,y in zip(a,b)]) for b in D] for a in D]
    N=[next(y for y in range(q) if A[x][y]==0) for x in range(q)]
    def mul(a,b):
        c=[0]*(2*n-1)
        for i,x in enumerate(D[a]):
            for j,y in enumerate(D[b]):c[i+j]=(c[i+j]+x*y)%p
        for k in range(2*n-2,n-1,-1):
            z=c[k]
            for j in range(n):c[k-n+j]=(c[k-n+j]-z*poly[j])%p
        return enc(c[:n])
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    assert all(1 in M[a] for a in range(1,q))
    inv=[0]+[M[a].index(1) for a in range(1,q)]
    def pw(x,n):
        z=1
        while n:
            if n&1:z=M[z][x]
            x=M[x][x];n>>=1
        return z
    g=next(x for x in range(1,q) if len({pw(x,i) for i in range(q-1)})==q-1)
    return q,A,N,M,inv,pw,g

def check(p,poly):
    q,A,N,M,inv,pw,g=field(p,poly)
    zs={M[z][A[z][N[1]]]:z for z in range(q)}
    c=next(c for c in range(1,q) if M[M[c][c]][inv[g]] in zs)
    z=zs[M[M[c][c]][inv[g]]]
    out=[]
    for d in range(2,q):
        if (q+1)%d or (p!=2 and d%2 and (q+1)//d!=2):continue
        e=(q+1)//d
        X=[]
        for i in range(d):
            t=M[c][pw(g,i)]
            if i<d-2:
                u=M[c][pw(g,q-2-i)]
                b=M[A[z][N[1]]][inv[t]]
                w=z
                assert M[b][w]==u
            elif i==d-2:b,w=0,1
            else:b,w=N[inv[t]],0
            assert A[w][N[M[t][b]]]==1
            X.append((1,b,t,w))
        Y=[]
        for j in range(e-1):
            r=next(r for r in range(1,q) if M[r][r]==pw(g,j*d))
            Y.append((r,0))
        Y.append((0,1))
        lab=[]
        for a,b,t,w in X:
            for x,y in Y:
                v=A[M[a][x]][M[b][y]];s=A[M[t][x]][M[w][y]]
                lab.append(M[v][s] if v and s else 'x-axis' if s==0 else 'y-axis')
        assert len(lab)==q+1==len(set(lab)) and set(lab)==set(range(1,q))|{'x-axis','y-axis'}
        out.append(d)
    print(f'q={q}: all d={out} passed')
    return len(out)
fields=[(2,[1,1,1]),(2,[1,1,0,1]),(2,[1,1,0,0,1]),(2,[1,0,1,0,0,1]),(2,[1,1,0,0,0,0,1]),(2,[1,1,0,0,0,0,0,1]),(2,[1,1,0,1,1,0,0,0,1]),(3,[1,0,1]),(3,[1,2,0,1]),(3,[2,1,0,0,1]),(5,[2,0,1]),(7,[1,0,1]),(11,[1,0,1]),(13,[2,0,1])]
if __name__=='__main__':print('Total',sum(check(p,f) for p,f in fields))
