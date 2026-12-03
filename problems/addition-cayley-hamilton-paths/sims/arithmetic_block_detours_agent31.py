"""Arithmetic blocks for prescribed loop endpoints in odd addition Cayley graphs."""
from four_arm_agent31 import verify


def symmetric_bits(q,L):
    assert 0<=L<=q
    fixed=[0]+([q//2] if q%2==0 else [])
    pairs=[(t,q-t) for t in range(1,(q+1)//2)]
    for f in range(len(fixed)+1):
        if 0<=L-f<=2*len(pairs) and (L-f)%2==0:
            bits=[0]*q
            for t in fixed[:f]: bits[t]=1
            for t,u in pairs[:(L-f)//2]: bits[t]=bits[u]=1
            assert sum(bits)==L and all(bits[t]==bits[-t%q] for t in range(q))
            return bits
    raise AssertionError('no symmetric bit assignment')


def construct(m,d,H,q,C):
    assert m>=3 and m%2==1 and d>=3 and d%2==1
    r=(d-1)//2; k=(m-1)//2
    assert H>=3 and q>=2 and q*(H-1)<=m<=q*H
    assert 0<=C<=r and (r-2*C-1)%q==0
    h=(H+2*C)%m
    c=symmetric_bits(q,q*H-m)
    p=[((c[0]-1)*pow(2,-1,m))%m]
    for t in range(q-1): p.append((p[-1]+H-c[t])%m)
    assert (p[-1]+H-c[-1])%m==p[0]
    X=[(pt+e)%m for pt in p for e in (0,1)]
    assert len(set(X))==2*q
    cut={frozenset((X[i],X[(1-i)%(2*q)])) for i in range(2*q)}
    assert len(cut)==q and all(len(e)==2 and sum(e)%m in (0,1) for e in cut)
    P=[0]+[z%m for t in range(1,k+1) for z in (t,-t)]
    assert cut<={frozenset((u,v)) for u,v in zip(P,P[1:])}
    arms={x:[(x,0)] for x in X}; W=dict(zip(X,X))
    for j in range(1,r+1):
        col=int(j<=C)
        starts={x:-W[x]%m for x in X}
        forbidden={(col+W[x])%m for x in X}
        for x in X:
            v=starts[x]; arms[x].append((v,j))
            while True:
                w=(1-col-v)%m; arms[x].append((w,-j))
                if w in forbidden:
                    W[x]=w; break
                v=(col-w)%m; arms[x].append((v,j))
    path=[(P[0],0)]
    for u,v in zip(P,P[1:]):
        if frozenset((u,v)) in cut:
            assert (W[u]+W[v]-h)%m==0
            path.extend(arms[u][1:]); path.extend(reversed(arms[v]))
        else: path.append((v,0))
    verify(m,d,h,path)
    return path


if __name__=='__main__':
    cases=vertices=nontrivial=index3=0
    for m in range(5,102,2):
        for H in range(3,m+1):
            for q in range(max(2,(m+H-1)//H),m//(H-1)+1):
                for d in range(3,30,2):
                    r=(d-1)//2
                    for C in range(r+1):
                        if (r-2*C-1)%q: continue
                        p=construct(m,d,H,q,C)
                        cases+=1; vertices+=len(p)
                        nontrivial+=int((H+2*C)%m>d)
                        index3+=int(d==3)
    print(f'{cases} cases, {vertices} vertices, {nontrivial} beyond h<=d, {index3} index-three; PASS')
