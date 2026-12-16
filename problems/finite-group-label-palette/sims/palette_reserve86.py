#!/usr/bin/env python3
"""Exact diagnostics for the disconnected-reserve transfer theorems.

No third-party packages. Analytic proofs, not these finite tests, cover all
sizes. The two parametric families are pure-negative mixed quotient models;
the literal lift independently constructs and checks {1,3} mod 8 graphs.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product, combinations
from random import Random


def row_residues(caps, parity):
    out = {0}
    for m, p in zip(caps, parity):
        out = {(a+b)%4 for a in out for b in range(p,m+1,2)}
    return out


def row_counts(caps, parity, residue):
    """Explicit count assignment with given parities and sum mod four."""
    out = list(parity)
    if sum(out)%4 == residue:
        return out
    assert (sum(out)-residue)%2 == 0
    for i, (m,p) in enumerate(zip(caps,parity)):
        if m >= p+2:
            out[i] += 2
            return out
    raise ValueError('rigid parity profile has wrong mod-four sum')


def scalar_checks():
    n = 0
    for q in range(1,6):
        for caps in product(range(1,5), repeat=q):
            for p in product(range(2),repeat=q):
                rigid = all(m <= 2 and (m != 2 or b == 1) for m,b in zip(caps,p))
                expected = {sum(p)%4} if rigid else {r for r in range(4) if (r-sum(p))%2 == 0}
                actual = row_residues(caps,p)
                assert actual == expected
                for r in actual:
                    counts = row_counts(caps,p,r)
                    assert all(0<=c<=m and c%2==b for c,m,b in zip(counts,caps,p))
                    assert sum(counts)%4==r
                n += 1
    return n


def two_counts(q,d,r,s):
    assert q>=5 and 0<d<q and d%2==(r+s)%2
    e=((d+r-s)%4)//2
    if q-d>=3:
        i=e; j=(r-i)%4
    else:
        j=(r-e)%2; i=(r-j)%4
    assert 0<=i<=d and 0<=j<=q-d and (i+j)%4==r and (d-i+j)%4==s
    return i,j


def pick(bits,k):
    result=0
    for _ in range(k):
        b=bits&-bits; assert b
        result|=b; bits^=b
    return result


def triple_rows(q,p,residues):
    """Three arbitrary row weight residues, prescribed XOR, q>=5."""
    r,s,t=residues
    assert q>=5 and p.bit_count()%2==(r+s+t)%2
    mask=(1<<q)-1
    w=next(w for w in range(32) if w.bit_count()%4==t and w!=p and w!=(p^mask))
    z=p^w
    i,j=two_counts(q,z.bit_count(),r,s)
    x=pick(z,i)|pick(mask^z,j)
    y=x^z
    assert x^y^w==p and tuple(a.bit_count()%4 for a in (x,y,w))==tuple(residues)
    return x,y,w


def triple_checks():
    n=0
    for q in range(5,257):
        for d in range(1,q):
            for r,s in product(range(4),repeat=2):
                if d%2==(r+s)%2:
                    two_counts(q,d,r,s); n+=1
    m=0
    for q in range(5,11):
        for target in range(1<<q):
            for r,s,t in product(range(4),repeat=3):
                if target.bit_count()%2==(r+s+t)%2:
                    triple_rows(q,target,(r,s,t)); m+=1
    rng=Random(8601)
    for _ in range(4096):
        q=rng.randrange(5,500); p=rng.getrandbits(q); r=rng.randrange(4); s=rng.randrange(4)
        t=rng.randrange(2)*2+(p.bit_count()-r-s)%2
        triple_rows(q,p,(r,s,t)); m+=1
    # Sharpness in the pure one-stub model: unequal residues forbid XOR zero;
    # four coordinates and arbitrarily many residue-zero rows only give 0/1111.
    for q in range(5,10):
        A=[{i for i in range(1<<q) if i.bit_count()%4==r} for r in range(4)]
        assert not A[0]&A[2]
    assert {i for i in range(16) if i.bit_count()%4==0}=={0,15}
    return n,m


def components(vertices,edges):
    adj={v:[] for v in vertices}
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    seen=set(); c=0
    for v in vertices:
        if v in seen: continue
        c+=1; seen.add(v); todo=[v]
        while todo:
            a=todo.pop()
            for b in adj[a]:
                if b not in seen: seen.add(b); todo.append(b)
    return c


def rado_checks():
    """Brute deletion choices vs cographic Rado criterion, small random graphs."""
    rng=Random(8602); n=0; pos=0; neg=0
    for _ in range(4000):
        r=rng.randrange(1,6); q=rng.randrange(1,6)
        E={(i,r+j) for i in range(r) for j in range(q) if rng.random()<0.65}
        V=tuple(range(r+q))
        if components(V,E)!=1: continue
        A=[]
        for i in range(r):
            a=sorted(e for e in E if e[0]==i and rng.random()<0.65)
            if a and rng.random()<0.75: A.append(a)
        actual=any(components(V,E-set(ch))==1 for ch in product(*A))
        pred=True
        for m in range(1<<len(A)):
            D={e for i,a in enumerate(A) if m>>i&1 for e in a}
            if len(D)+1-components(V,E-D)<m.bit_count(): pred=False; break
        assert actual==pred
        n+=1; pos+=actual; neg+=not actual
    return n,pos,neg


def parity_tree(vertices, edges, demand):
    """Solve ordinary edge XOR incidence equations; supports parallel edges."""
    assert set(vertices)==set(demand)
    p=dict(demand); adj={v:[] for v in vertices}; bits=[0]*len(edges)
    for i,(a,b) in enumerate(edges):
        assert a!=b
        adj[a].append((b,i)); adj[b].append((a,i))
    seen=set()
    for root in vertices:
        if root in seen: continue
        seen.add(root); todo=[root]; parent={root:None}; order=[]
        while todo:
            a=todo.pop(); order.append(a)
            for b,i in adj[a]:
                if b not in seen: seen.add(b); parent[b]=(a,i); todo.append(b)
        for a in reversed(order[1:]):
            b,i=parent[a]; bits[i]=p[a]; p[b]^=p[a]; p[a]=0
        assert p[root]==0, ('component parity mismatch', root)
    check=dict.fromkeys(vertices,0)
    for b,(u,v) in zip(bits,edges): check[u]^=b; check[v]^=b
    assert check==demand
    return bits


# Edge = (first root, second root, virtual flag, forbidden pair or None).
# Both endpoints have negative-gauge incidence bits summing to one.

def degrees(n,edges):
    d=[0]*n
    for u,v,_,_ in edges: d[u]+=1; d[v]+=1
    assert all(x%2 for x in d)
    return d


def full_forbidden(n, raw, cover, other_virtual=None):
    """raw edges carry flags; assign virtual forbidden pairs after degrees fixed.
    cover maps an oriented pair to the two virtual copies excluding both
    genuine-allowed high pairs; other_virtual fixes one endpoint's forbidden bit.
    """
    d=degrees(n,raw); B=[x//2%2 for x in d]; seen=defaultdict(int); out=[]
    other_virtual=other_virtual or {}
    for u,v,k,_ in raw:
        if not k: out.append((u,v,False,None)); continue
        if (u,v) in cover:
            a=seen[u,v]; seen[u,v]+=1; assert a<2
            b=a^B[u]^B[v]^1
        elif (u,v) in other_virtual:
            a,b0=other_virtual[u,v]
            if b0 is None: b=a^B[u]^B[v]^1
            else: b=b0; a=b^B[u]^B[v]^1
        else:
            a=0; b=a^B[u]^B[v]^1
        out.append((u,v,True,(a,b)))
    assert all(seen[e]==2 for e in cover)
    return out


def anchor_family(h):
    """Odd h>=5; genuine K_h,h; every reserve group size 1 or 2."""
    assert h>=5 and h%2
    W=list(range(1,h+1)); C=[[i] for i in range(h+1,2*h)]; n=2*h
    raw=[(0,w,False,None) for w in W]+[(w,c[0],False,None) for w in W for c in C]
    cover={(0,w) for w in W}
    for u,v in sorted(cover): raw.extend([(u,v,True,None)]*2)
    # Triangle and an even cycle with exactly one shared vertex; a 2-cycle
    # consists of two parallel edges. Each component index has even degree.
    cyc1=[0,1,2]; cyc2=[0]+list(range(3,len(C)))
    pairs=[(cyc[i],cyc[(i+1)%len(cyc)]) for cyc in (cyc1,cyc2) for i in range(len(cyc))]
    assert len(pairs)==h
    by_c=defaultdict(list)
    for w,(a,b) in zip(W,pairs):
        assert a!=b
        for j in (a,b):
            v=C[j][0]; raw.append((w,v,True,None)); by_c[v].append(w)
    other={}
    for v,ws in by_c.items():
        assert len(ws)>=2 and len(ws)%2==0
        for i,w in enumerate(ws): other[w,v]=(0,i%2)
    out=full_forbidden(n,raw,cover,other)
    color={0:0,**{w:1 for w in W},**{c[0]:0 for c in C}}
    return n,out,W,C,color


def triple_family(h,q):
    """Every neighbor has one incidence to each reserve, no size-2 anchor.
    Reserve components are K_3,4 with internal incompatible virtual bundles.
    """
    assert h>=5 and h%2 and q>=6 and q%2==0 and (1+h+7*q)%4==2
    W=list(range(1,h+1)); C=[list(range(h+1+7*i,h+1+7*(i+1))) for i in range(q)]
    n=1+h+7*q; raw=[(0,w,False,None) for w in W]; cover={(0,w) for w in W}
    color={0:0,**{w:1 for w in W}}
    for c in C:
        L,R=c[:3],c[3:]
        color.update({x:0 for x in L}); color.update({x:1 for x in R})
        for u in L:
            for v in R: raw.append((u,v,False,None)); cover.add((u,v))
        # Odd attachment counts 1,1,h-2 make all root degrees odd.
        for j,w in enumerate(W): raw.append((w,L[j] if j<2 else L[2],False,None))
    for u,v in sorted(cover): raw.extend([(u,v,True,None)]*2)
    out=full_forbidden(n,raw,cover)
    return n,out,W,C,color


def center_local(n,edges,W,C):
    d=degrees(n,edges); B=[x//2%2 for x in d]
    comp={u:i for i,L in enumerate(C) for u in L}; Wset=set(W)
    center=defaultdict(list); groups=defaultdict(lambda:defaultdict(list)); internal=defaultdict(list)
    for i,(u,v,k,F) in enumerate(edges):
        if u==0: assert v in Wset; center[v].append(i)
        elif u in Wset: assert v in comp; groups[u][comp[v]].append(i)
        else: assert comp[u]==comp[v]; internal[comp[u]].append(i)
    for a in range(2):
        states={0:[]}
        for w in W:
            ks=center[w]; k=len(ks); t=sum(map(len,groups[w].values())); options=[]
            assert t>=2 and k+t==d[w]
            for b in range(2):
                if any(not edges[i][2] and (a^b)==(B[0]^B[w]) for i in ks): continue
                safe=[i for i in ks if not edges[i][2] or edges[i][3]!=(a,b)]
                for j in range(min(3,len(safe))+1):
                    r=((d[w]-1)//2+2*b-k+j)%4
                    if r<=t: options.append((b,j,r,safe[:j]))
            new={}
            for x,path in states.items():
                for b,j,r,sel in options: new.setdefault((x+j)%4,path+[(b,j,r,sel)])
            states=new
        target=((d[0]+1)//2+2*a)%4
        if target in states:
            return a,states[target],center,groups,internal,d
    raise AssertionError('local A109 center DP failed')


def verify_no_usable_star(n,edges):
    d=degrees(n,edges); B=[x//2%2 for x in d]; F=defaultdict(set)
    for u,v,k,f in edges:
        fs=[f] if k else [(a,a^B[u]^B[v]) for a in range(2)]
        for a,b in fs: F[u,v].add((a,b)); F[v,u].add((b,a))
    adj=defaultdict(list)
    for u,v in F: adj[u].append(v)
    for u in range(n):
        assert all(any(all((a,b) in F[u,v] for b in range(2)) for v in adj[u]) for a in range(2))


def solve_family(model,method):
    n,edges,W,C,color=model
    a,opts,center,groups,internal,d=center_local(n,edges,W,C)
    bits={}; R={}; p={}
    for w,(b,j,r,sel) in zip(W,opts):
        for i in center[w]: bits[i]=int(i in sel)
        R[w]=r
    for c,L in enumerate(C):
        p[c]=(sum((d[u]-1)//2 for u in L)+len(internal[c])+sum(len(groups[w][c]) for w in W))%2
    assert sum(R.values())%2==sum(p.values())%2
    counts={}
    if method=='anchor':
        # Every row has two distinct size-two groups. Delete any one.
        anchors={w:next(c for c,l in groups[w].items() if len(l)==2) for w in W}
        V=[('r',w) for w in W]+[('c',c) for c in p]
        E=[(('r',w),('c',c)) for w in W for c in groups[w] if c!=anchors[w]]
        assert components(V,E)==1
        demand={**{('r',w):R[w]%2 for w in W},**{('c',c):p[c] for c in p}}
        z=parity_tree(V,E,demand)
        parity={(w,c):0 for w,c in anchors.items()}
        parity.update({(u[1],v[1]):b for (u,v),b in zip(E,z)})
        for w in W:
            order=sorted(groups[w]); caps=[len(groups[w][c]) for c in order]; pp=[parity[w,c] for c in order]
            z=row_counts(caps,pp,R[w]); counts.update({(w,c):b for c,b in zip(order,z)})
    elif method=='triple':
        assert all(len(l)==1 for w in W for l in groups[w].values())
        q=len(C); need=sum(b<<c for c,b in p.items())
        for w in W[3:]:
            z=(1<<R[w])-1; need^=z
            for c in range(q): counts[w,c]=(z>>c)&1
        z=triple_rows(q,need,tuple(R[w] for w in W[:3]))
        for w,mask in zip(W[:3],z):
            for c in range(q): counts[w,c]=(mask>>c)&1
    else: raise ValueError(method)
    for w in W:
        assert sum(counts[w,c] for c in groups[w])%4==R[w]
        for c,l in groups[w].items():
            k=counts[w,c]; assert 0<=k<=len(l)
            for j,i in enumerate(l): bits[i]=int(j<k)
    for c,L in enumerate(C):
        assert sum(counts[w,c] for w in W)%2==p[c]
        base={u:0 for u in L}
        for w in W:
            for i in groups[w][c]: base[edges[i][1]]^=1-bits[i]
        ids=internal[c]
        for i in ids: base[edges[i][1]]^=1
        E=[edges[i][:2] for i in ids]
        desired={u:((d[u]-1)//2%2)^base[u] for u in L}
        z=parity_tree(L,E,desired)
        bits.update(dict(zip(ids,z)))
    assert len(bits)==len(edges)
    red=[0]*n
    for i,(u,v,k,F) in enumerate(edges): red[u]+=bits[i]; red[v]+=1-bits[i]
    spin=[(2*r-dd)%8 for r,dd in zip(red,d)]
    f=[((s+1)//2)%2 for s in spin]; hi=[((s-(2*z-1))%8)//4 for s,z in zip(spin,f)]
    assert f==[1]+[0]*(n-1)
    for i,(u,v,k,F) in enumerate(edges):
        if f[u]==f[v]: continue
        if not k: assert (hi[u]^hi[v])!=(d[u]//2%2^d[v]//2%2)
        else: assert bits[i]==0 or (hi[u],hi[v])!=F
    verify_no_usable_star(n,edges)
    assert all(color[u]!=color[v] for u,v,k,F in edges if not k)
    return bits,red,spin


@lru_cache(None)
def branch_lift(rootW0,rootW1,terminal0,terminal1,Bx,By,extra):
    """Literal opposite-color four-interior-vertex branch lift.
    Local graph vertices x,w,z,y = 0,1,2,3. Each pair of exterior stubs is
    replaced by a 3-edge path; endpoint bits are complementary, middle bit 0.
    """
    sx=1 if Bx==1 else 3; sy=1 if By==1 else 3
    pairs=[(0,1),(2,3)]+[(0,0)]*((sx-1)//2)+[(3,3)]*((sy-1)//2)+[(1,1)]*extra
    deg=[2+sx,3+2*extra,3,2+sy]
    for mask in range(1<<(3+len(pairs))):
        path=[(mask>>j)&1 for j in range(3)]; orient=[(mask>>(j+3))&1 for j in range(len(pairs))]
        red=[terminal0,0,0,terminal1]
        for j,b in enumerate(path): red[j]+=b; red[j+1]+=b
        for (u,v),b in zip(pairs,orient): red[u]+=b; red[v]+=1-b
        weights=[(dd+2*r)%8 for dd,r in zip(deg,red)]
        if weights[0]==rootW0 or weights[3]==rootW1 or any(weights[j]==weights[j+1] for j in range(3)): continue
        return path,pairs,orient
    raise AssertionError(('branch lift failed',rootW0,rootW1,terminal0,terminal1,Bx,By,extra))


def literal_lift(model,gauged_bits,red):
    n,edges,W,C,color=model; d=degrees(n,edges); B=[dd//2%2 for dd in d]
    rootW=[(dd+2*(r if color[i]==0 else dd-r))%8 for i,(dd,r) in enumerate(zip(d,red))]
    literal=[]; col=dict(color); nextv=n; extra_edge=None
    # Compute parity before building. Stub paths add two degree-two vertices
    # each, contributing an even sum to floor(degree/2).
    total=sum(dd//2 for dd in d)
    for i,(u,v,k,F) in enumerate(edges):
        if not k: continue
        assert color[u]!=color[v]
        Bx=B[u]^F[0]; By=B[v]^F[1]
        sx=1 if Bx else 3; sy=1 if By else 3
        total+=(2+sx)//2+(2+sy)//2+2
        if extra_edge is None: extra_edge=i
    extra_edge=extra_edge if total%2==0 else None
    for i,(u,v,k,F) in enumerate(edges):
        z0=gauged_bits[i]^color[u]; z1=(1-gauged_bits[i])^color[v]
        if not k:
            assert z0==z1; literal.append((u,v,z0)); continue
        extra=int(i==extra_edge); Bx=B[u]^F[0]; By=B[v]^F[1]
        path,pairs,orient=branch_lift(rootW[u],rootW[v],z0,z1,Bx,By,extra)
        X=list(range(nextv,nextv+4)); nextv+=4
        for j,x in enumerate(X): col[x]=color[u]^1^(j%2)
        literal.append((u,X[0],z0)); literal.append((X[3],v,z1))
        for j,b in enumerate(path): literal.append((X[j],X[j+1],b))
        for (p,q),b in zip(pairs,orient):
            a,c=nextv,nextv+1; nextv+=2; col[a]=0; col[c]=1
            literal.extend([(X[p],a,b),(a,c,0),(c,X[q],1-b)])
    dd=[0]*nextv; r=[0]*nextv; seen=set()
    for u,v,b in literal:
        e=tuple(sorted((u,v))); assert u!=v and e not in seen; seen.add(e)
        dd[u]+=1; dd[v]+=1; r[u]+=b; r[v]+=b
    weights=[(d+2*x)%8 for d,x in zip(dd,r)]
    assert weights[:n]==rootW
    assert sum(d//2 for d in dd)%2==1
    assert sum(col.values())%2==0
    for u,v,_ in literal:
        assert weights[u]!=weights[v]
        if dd[u]%2==dd[v]%2: assert col[u]!=col[v]
    # Check same-parity component orders and connectivity explicitly.
    all_edges=[(u,v) for u,v,_ in literal]
    assert components(range(nextv),all_edges)==1
    adj=defaultdict(list)
    for u,v in all_edges:
        if dd[u]%2==dd[v]%2: adj[u].append(v); adj[v].append(u)
    seen=set()
    for u in range(nextv):
        if u in seen: continue
        todo=[u]; seen.add(u); count=0
        while todo:
            a=todo.pop(); count+=1
            for b in adj[a]:
                if b not in seen: seen.add(b); todo.append(b)
        assert count%2==0
    return nextv,len(literal)


def family_checks():
    result=[]
    for h in range(5,24,2):
        M=anchor_family(h); bits,r,s=solve_family(M,'anchor'); nv,ne=literal_lift(M,bits,r)
        result.append(('anchor',h,len(M[3]),M[0],len(M[1]),nv,ne))
    for h in range(5,16,2):
        for q in range(6,15,2):
            if (1+h+7*q)%4!=2: continue
            M=triple_family(h,q); bits,r,s=solve_family(M,'triple'); nv,ne=literal_lift(M,bits,r)
            result.append(('triple',h,q,M[0],len(M[1]),nv,ne))
    return result


if __name__=='__main__':
    print('row profiles:',scalar_checks())
    print('two-row count identities / triple witnesses:',triple_checks())
    print('Rado criterion trials / positive / negative:',rado_checks())
    rows=family_checks()
    for method in ('anchor','triple'):
        chosen=[r for r in rows if r[0]==method]
        print(method,'families:',len(chosen),'quotient pairs:',sum(r[4] for r in chosen),
              'literal vertices:',sum(r[5] for r in chosen),'literal edges:',sum(r[6] for r in chosen))
        print('smallest checked:',chosen[0])
    print('PASS')
