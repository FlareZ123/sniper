"""Exact scalar pruning and explicit simultaneous face-cap witness, M=1089.
The witness is NOT a zero. All computations are integer / finite-field exact.
"""
from itertools import combinations,combinations_with_replacement,product
M=1089
RS=(726,242,110,10,330,30)
LW=(121,121,39,40,42)


def scalar_prune():
    expected=[(0,0,0,0),(30,26,24,22),(50,42,36,18),
              (70,60,44,34),(44,26,22,14)]
    for d in range(1,6):
        c=[0]*4;profiles=set()
        for ms in combinations(range(1,6),d):
            for ls in combinations_with_replacement(range(1,5),d):
                for ss in product(range(2),repeat=d):
                    bs=[pow(20,(9*(l-s)-121*m)%20,41) for l,s,m in zip(ls,ss,ms)]
                    if any(b in (1,40) for b in bs):continue
                    val=1
                    for b in bs:val=val*(1+b)*pow(1-b,-1,41)%41
                    if val!=(-1)**(1+sum(ss))%41:continue
                    c[0]+=1
                    tails=[m+(1 if l==1 else 2) if s==0 else 9-m-(1 if l==1 else 2)
                           for m,l,s in zip(ms,ls,ss) if l in (1,4)]
                    if 6 in tails:continue
                    c[1]+=1
                    if sum(t%2==0 for t in tails)>1:continue
                    c[2]+=1;profiles.add(ms)
                    if any(t%2==0 for t in tails):continue
                    c[3]+=1
        assert tuple(c)==expected[d-1]
        if d==3:assert sorted(profiles)==[(1,2,3),(1,2,4),(1,2,5),(1,3,5),(1,4,5),(2,4,5),(3,4,5)]
        print('scalar',d,c,sorted(profiles))


def root_data(w,edges):
    a=[[] for _ in w];out=[0]*len(w)
    for u,v in edges:a[u].append((v,1));a[v].append((u,0));out[u]+=1
    p=[-1]*len(w);order=[0];forward={}
    for u in order:
        for v,f in a[u]:
            if v!=p[u]:p[v]=u;order.append(v);forward[v]=f
    assert len(order)==len(w)==len(edges)+1
    return a,out,p,order,forward


def face(w,edges,R):
    """A4's exact fixed-tree max-plus face recurrence, restated for every R.
    F[v][r] counts closed positive blocks, with open positive root residue r.
    Z[v] counts closed positive blocks for a zero root.
    """
    a,out,p,order,_=root_data(w,edges)
    F=[None]*len(w);Z=[0]*len(w);neg=-100000
    for u in order[::-1]:
        d={(w[u]+M*(1-out[u]))%R:0};z=0
        for v,f in a[u]:
            if p[v]!=u:continue
            g=F[v];q=Z[v];z+=q if f else max(q,g.get(0,neg)+1)
            nd={}
            for i,b in d.items():
                if f:nd[i]=max(nd.get(i,neg),b+q)
                if 0 in g:nd[i]=max(nd.get(i,neg),b+g[0]+1)
                for j,c in g.items():
                    ij=(i+j)%R;nd[ij]=max(nd.get(ij,neg),b+c)
            d=nd
        F[u]=d;Z[u]=z
    return max(Z[0],F[0].get(0,neg)+1)


def witness():
    internal=[15,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,5,1,11,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,2,9,2,9,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,10,1,9,11,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,10,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,1,9,13,9]
    bits='101010101010101010101010101010101010101010101010101010101010101010101101010101010101010101010101010101010101010101010101010101010101010'
    parents=[68,70,0,113,135];k=len(internal);w=internal+list(LW)
    assert k==136 and len(bits)==k-1 and sum(internal)==726
    edges=[(i,i+1) if b=='1' else (i+1,i) for i,b in enumerate(bits)]
    edges.extend((p,k+i) for i,p in enumerate(parents))
    leaves=set(range(k,k+5));a,out,p,order,forward=root_data(w,edges)
    assert {i for i in range(len(w)) if len(a[i])==1}==leaves
    assert all(out[i]==0 for i in leaves) and sum(w)==M
    W=w[:];E=[w[i]+M*(1-out[i]) if i not in leaves else 0 for i in range(len(w))]
    for v in order[:0:-1]:W[p[v]]+=W[v];E[p[v]]+=E[v]
    assert E[0]==-3630
    vals={}
    for R in RS:
        g=face(w,edges,R)
        if R in (726,242):
            ec=sum((M-W[v] if forward[v] else W[v])%R==0 for v in order[1:]);d=g-1
        else:
            # R divides E(J), so internal cut divisibility ignores which side is tail.
            ec=sum(E[v]%R==0 for v in order[1:] if v not in leaves and p[v] not in leaves)
            ec+=sum((M+w[v])%R==0 for v in leaves if w[v]!=121 or R in (330,30));d=g
        vals[R]=(g,ec,d-ec)
    assert vals=={726:(2,0,1),242:(7,2,4),110:(7,0,7),10:(120,2,118),330:(6,0,6),30:(63,2,61)}
    score=(2*vals[726][2]+vals[242][2],10*vals[110][2]+vals[10][2],10*vals[330][2]+vals[30][2])
    assert score==(6,188,121)
    ms=[sum(internal[:parents[0]+1]),sum(internal[:parents[1]])]
    assert ms==[362,364] and bits[68:70]=='11'
    assert (2*M-ms[0]+2*M-ms[1])%2420==1210
    # Unique next maximal-component extension: left terminal fork of mass16;
    # right alternative has mass22; other leaf parents are junctions.
    assert internal[0]+internal[1]==16 and bits[:2]=='10'
    assert internal[-2]+internal[-1]==22 and bits[-2:]=='10'
    print('face witness',vals,'scores',score,'connector',ms,'simple extension',16)


if __name__=='__main__':scalar_prune();witness();print('PASS')
