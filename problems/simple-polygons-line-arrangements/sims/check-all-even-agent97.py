"""All even orders, using two constant-block templates and strip composition."""
from itertools import combinations

PATTERNS = {
    0: ("1100000", (11,10,5,4,3,2,8,13,6,12,1,0,9,7)),
    1: ("00000011", (7,5,8,15,14,1,9,0,2,6,13,12,11,10,4,3)),
}
SMALL = {
4: ("10",(3,2,1,0)),
6: ("011",(1,0,3,2,5,4)),
8: ("1110",(1,0,7,4,3,6,5,2)),
10: ("00001",(2,3,0,1,9,8,7,6,5,4)),
12: ("111111",(5,3,8,1,9,0,10,11,2,4,6,7)),
14: ("0011111",(1,0,11,6,8,7,3,5,4,10,9,2,13,12)),
16: ("11110111",(7,3,6,1,10,12,2,0,9,8,4,14,5,15,11,13)),
18: ("111111111",(11,2,1,5,8,3,7,6,4,17,16,0,15,14,13,12,10,9)),
}
def expand(m):
    b,match=PATTERNS[m%2]
    k=len(b); n=2*m
    assert m>=k and len(match)==2*k
    f=lambda i:i%k+(m if i>=k else 0)
    out=[(i+m)%n for i in range(n)]
    for i,j in enumerate(match):out[f(i)]=f(j)
    return b+"0"*(m-k),out

def orders(n,b):
    m=n//2
    assert len(b)==m
    out=[]
    for i in range(n):
        base=[(i+d)%n for d in range(1-m,m) if d]
        j=(i+m)%n
        out.append([j]+base if int(b[i%m])^(i>=m) else base+[j])
    return out

def collapse(edges,terminals):
    """Graph degree two except specified terminals of degree one."""
    adj={}
    for x,y in edges:
        assert x!=y
        adj.setdefault(x,[]).append(y);adj.setdefault(y,[]).append(x)
    assert terminals<=set(adj)
    assert all(len(v)==(1 if u in terminals else 2) for u,v in adj.items())
    seen=set(); pairs=[];sizes=[]
    for u in adj:
        if u in seen:continue
        comp={u}; todo=[u]
        while todo:
            for v in adj[todo.pop()]:
                if v not in comp:comp.add(v);todo.append(v)
        seen|=comp
        ends=sorted(comp&terminals)
        if ends:
            assert len(ends)==2
            pairs.append(tuple(ends))
        else:sizes.append(len(comp))
    return tuple(sorted(pairs)),sorted(sizes)

def check_full(m,b,match):
    n=2*m
    assert len(match)==n and all(0<=j<n and j!=i and match[j]==i for i,j in enumerate(match))
    o=orders(n,b); edges=[]
    key=lambda i,j:tuple(sorted((i,j)))
    for i,row in enumerate(o):
        j=match[i]
        assert not(row.index(j)%2 and o[j].index(i)%2)
        r=[x for x in row if x!=j]
        edges.extend((key(i,a),key(i,c)) for a,c in zip(r[::2],r[1::2]))
    expected={(i,j) for i,j in combinations(range(n),2) if match[i]!=j}
    assert {u for e in edges for u in e}==expected
    _,sizes=collapse(edges,set())
    assert sizes==[n*(n-2)//2],(m,sizes)

def layer(par):
    b,_=PATTERNS[par];k=len(b)
    m=4*k+par;n=2*m
    b,match=expand(m);o=orders(n,b)
    a=k+1
    if a%2!=par:a+=1
    assert k<=a<=m-k-1
    ireal=lambda i:i%k+(m if i>=k else 0)
    # A port is (block line, sign, 0=lower-distance or 1=upper-distance).
    cut_order=([(i,1) for i in range(k)]
               +[(i,-1) for i in range(k,2*k)]
               +[(i,1) for i in range(k,2*k)]
               +[(i,-1) for i in range(k)])
    before=lambda x:x+(0 if x[1]==1 else 1,)
    after=lambda x:x+(1 if x[1]==1 else 0,)
    edges=[(after(x),before(y)) for x,y in zip(cut_order,cut_order[1:]+cut_order[:1])]
    shifted=[]
    for i in range(2*k):
        j=ireal(i);r=[x for x in o[j] if x!=match[j]]
        for s in (1,-1):
            u,v=(j+s*a)%n,(j+s*(a+1))%n
            if r.index(u)//2==r.index(v)//2:
                edges.append(((i,s,0),(i,s,1)))
            else:shifted.append((i,s))
    terminals={(i,s,t) for i,s in shifted for t in (0,1)}
    state,loops=collapse(edges,terminals)
    assert not loops
    return shifted,state

def compose(shifted,p,q):
    edges=[((j,)+x,(j,)+y) for j,r in enumerate((p,q)) for x,y in r]
    edges.extend(((0,i,s,1),(1,i,s,0)) for i,s in shifted)
    terminals={(t,i,s,t) for i,s in shifted for t in (0,1)}
    state,loops=collapse(edges,terminals)
    assert not loops
    return tuple(sorted(tuple(sorted((x[1:],y[1:]))) for x,y in state))

def main():
    for n,(b,match) in SMALL.items():check_full(n//2,b,match)
    for par in (0,1):
        first=16 if par==0 else 19
        # All positive m below first are checked above or here.
        for m in range(10+par,first+15,2):
            check_full(m,*expand(m))
        shifted,L=layer(par)
        powers={1:L}
        for h in range(2,9):powers[h]=compose(shifted,powers[h-1],L)
        assert powers[6]==powers[8]
        print("parity",par,"finite m checked to",first+14,
              "middle terminals",2*len(shifted),"period 2 from power 6")
    print("ALL CHECKS PASS")
if __name__=="__main__":main()
