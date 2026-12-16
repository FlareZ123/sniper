#!/usr/bin/env python3
"""Exact witnesses and small palette enumeration for oriented triangular necklaces."""
from itertools import combinations
from math import comb

def sigs(h,alpha,beta,c,x,y,z):
    return tuple(sum(1<<j for j in set(s)) for s in [(alpha,c,x),(beta,c,y),(beta,c,z),(c,x,y,z)])

def check(h, blocks, alpha=0, beta=1):
    # Literal graph on two globals, k centers and three petals per block.
    G=[set() for _ in range(2+4*len(blocks))]; col=[alpha,beta]
    for i,(c,x,y,z) in enumerate(blocks):
        w=2+4*i
        col += [c,x,y,z]
        for p,g in [(w+1,0),(w+2,1),(w+3,1)]:
            G[g].add(p); G[p].add(g); G[w].add(p); G[p].add(w)
    assert len(col)==len(G)
    assert all(0<=c<h for c in col)
    assert all(col[v]!=col[u] for v in range(len(G)) for u in G[v])
    ss=[frozenset(col[u] for u in G[v]|{v}) for v in range(len(G))]
    assert len(set(ss))==len(ss),(h,blocks,ss)
    return len(ss)

def brute(h,k):
    alpha=0
    for beta in (0,1):
        P=[]
        for c in range(h):
            for x in range(h):
                if x in (alpha,c):continue
                for y,z in combinations([u for u in range(h) if u not in (beta,c)],2):
                    ss=sigs(h,alpha,beta,c,x,y,z)
                    if len(set(ss))<4:continue
                    P.append(((c,x,y,z),sum(1<<s for s in ss),1<<x,(1<<y)|(1<<z)))
        def search(i,chosen,S,A,B):
            if len(chosen)==k:
                s=A|1<<alpha;t=B|1<<beta
                if s!=t and not ((S>>s)&1 or (S>>t)&1):
                    return [P[i][0] for i in chosen]
                return None
            for j in range(i,len(P)):
                _,Q,C,D=P[j]
                if not S&Q:
                    r=search(j+1,chosen+[j],S|Q,A|C,B|D)
                    if r is not None:return r
            return None
        r=search(0,[],0,0,0)
        if r is not None:
            check(h,r,alpha,beta)
            return beta,r
    return None


def parity_orientation(q, target, forced=()):
    """Orient K_q with prescribed outdegree parities; forced arc complement connected."""
    V=set(range(q)); forced=set(forced)
    assert all(a in V and b in V and a!=b and (b,a) not in forced for a,b in forced)
    out=[set() for _ in V];free=[set() for _ in V]
    for a,b in combinations(sorted(V),2):
        if (b,a) in forced:out[b].add(a)
        else:out[a].add(b)
        if (a,b) not in forced and (b,a) not in forced:
            free[a].add(b);free[b].add(a)
    parent={0:None};order=[0]
    for u in order:
        for v in sorted(free[u]):
            if v not in parent:parent[v]=u;order.append(v)
    assert len(order)==q
    for u in reversed(order[1:]):
        if len(out[u])%2 != (u in target):
            v=parent[u]
            if v in out[u]:out[u].remove(v);out[v].add(u)
            else:out[v].remove(u);out[u].add(v)
    assert all(len(out[u])%2==(u in target) for u in V)
    assert all(b in out[a] for a,b in forced)
    return out

def maximum_blocks(h):
    """For h>=7 return a full optimum witness, beta-centered blocks first."""
    assert h>=7
    q=h-2; E=comb(q,2); t=(q+1)//2
    # 0,1 special; ordinary indices shifted by two in witness.
    # Use -2 for alpha within the unshifted ordinary notation.
    pairs=list(range(q))+([-2] if q%2 else [])
    assert len(pairs)==2*t
    beta_blocks=[];markers=set()
    for i in range(t):
        u,v=pairs[2*i:2*i+2]
        a=min(set(range(q))-markers-{u,v})
        markers.add(a)
        beta_blocks.append((1,a+2,u+2,v+2))
    R=sorted(set(range(q))-markers); C=sorted(markers)
    mixed=[];force=();target=set()
    if E%2:
        assert len(R)%2==1
        c=R.pop(); x,y,z=[v for v in range(q) if v!=c][:3]
        force=((c,x),(c,y),(c,z)); target={c}
    else:
        assert len(R)%2==0
    out=parity_orientation(q,target,force)
    normal=[]
    if force:
        out[c].difference_update((x,y,z))
        # Reserve c->y for mixed A signature; paired normal A uses c->z.
        normal.append((c+2,z+2,y+2,z+2))
        mixed=[(c+2,y+2,0,x+2)]
    for i in range(q):
        D=sorted(out[i]);assert len(D)%2==0
        for j in range(0,len(D),2):
            u,v=D[j:j+2]
            normal.append((i+2,u+2,u+2,v+2))
    alpha_blocks=[(0,C[j//2]+2,R[j]+2,R[j+1]+2) for j in range(0,len(R),2)]
    ans=beta_blocks+alpha_blocks+normal+mixed
    assert len(ans)==(h-1)**2//4
    check(h,ans)
    return ans

SMALL={3:(5,1,[(0,1,2,3),(1,4,2,3),(4,2,2,3)]),
       4:(6,0,[(0,1,2,3),(1,2,3,4),(2,3,4,5),(5,4,1,3)]),
       5:(6,1,[(0,1,2,3),(0,2,4,5),(2,3,3,4),(3,4,4,5),(5,2,2,4)]),
       6:(6,1,[(0,1,2,3),(1,4,2,5),(1,5,3,4),(2,3,3,4),(3,4,4,5),(5,2,2,4)])}

def witness(k):
    if k in SMALL:return SMALL[k]
    assert k>=7
    from math import isqrt
    r=isqrt(4*k);h=1+r+(r*r<4*k)
    return h,1,maximum_blocks(h)[:k]

def test():
    assert brute(5,4) is None
    assert brute(5,3) is not None
    count=0;vertices=0
    for h in range(7,101):
        B=maximum_blocks(h)
        # Full optimum and all truncation sizes for small palettes;
        # representative edge cases for large ones.
        sizes=range(3,len(B)+1) if h<=18 else sorted({3,4,(h-1)//2,(h-1)//2+1,len(B)//2,len(B)-1,len(B)})
        for k in sizes:
            if k>=3:vertices+=check(h,B[:k]);count+=1
    for k in range(3,2001):
        h,beta,B=witness(k);vertices+=check(h,B,beta=beta);count+=1
    print('Constructed',count,'literal witnesses,',vertices,'distinct neighborhood signatures checked.')
    print('Small exhaustive obstruction: h=5,k=4 impossible; h=5,k=3 possible.')

if __name__=='__main__':test()
