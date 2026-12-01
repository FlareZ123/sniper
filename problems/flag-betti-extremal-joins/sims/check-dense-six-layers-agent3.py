"""Independent replay for Agent 3's flag conjecture review and six-layer theorem."""
from itertools import combinations
from math import comb

def beta1(n, E):
    E = set(E)
    inds = {e:i for i,e in enumerate(sorted(E))}
    comps = n
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for a,b in E:
        x,y = root(a),root(b)
        if x != y:
            p[x] = y
            comps -= 1
    basis = {}
    for a,b,c in combinations(range(n),3):
        if (a,b) in E and (a,c) in E and (b,c) in E:
            col = (1 << inds[a,b]) ^ (1 << inds[a,c]) ^ (1 << inds[b,c])
            while col:
                j = col.bit_length()-1
                if j in basis:
                    col ^= basis[j]
                else:
                    basis[j] = col
                    break
    return len(E)-n+comps-len(basis)

def pre(a,b):
    return sum(e-min(x+y-1 for x in range(1,a+1)
                     for y in range(1,b+1) if x*y >= e)
               for e in range(1,a*b+1))

def post_relax(a,b):
    D = {(0,0):0}
    for e in range(1,comb(a,2)+comb(b,2)+1):
        nextD = {}
        for (i,j),score in D.items():
            for u,v in [(i,j),(i+1,j),(i,j+1)]:
                if u<a and v<b and u+v<=e<=comb(u+1,2)+comb(v+1,2):
                    nextD[u,v] = max(nextD.get((u,v),-1),score+(a-u-1)*(b-v-1))
        D = nextD
    return D[a-1,b-1]

def witness_order(a,b):
    A,B = [0],[a]
    out = [(0,a)]
    while len(A)<a or len(B)<b:
        if len(A)<a and (len(A)<=len(B) or len(B)==b):
            u=len(A)
            out.extend((u,v) for v in B)
            A.append(u)
        else:
            v=a+len(B)
            out.extend((u,v) for u in A)
            B.append(v)
    for i in range(1,b-1):
        out.extend((a+j,a+i) for j in range(i))
    for i in range(1,a):
        out.extend((j,i) for j in range(i))
    out.extend((a+j,a+b-1) for j in range(b-1))
    return out

THRESHOLDS = {5:7,4:13,3:17,2:21,1:25,0:29}
CAP = {5:6,4:6,3:8,2:8,1:8,0:10}

def bcap(n,d):
    return max(r for r in range(1,n) if comb(r,2)<=n+2-d)

def dense_construction(n,d):
    q,b = 2*n-d,bcap(n,d)
    if b<=CAP[d]:
        z=CAP[d]//2
        k=z+1
        H=set(combinations(range(k),2))
        H.add((k,k+1))
        H.update((u,v) for u in (k,k+1) for v in range(k+2,n))
        extra=q-len(H)
        assert extra==0 or 0<extra<=n-k-4
        H.update((k+2,v) for v in range(k+3,k+3+extra))
    else:
        k=b+1
        H=set(combinations(range(k),2))
        H.update((k,v) for v in range(k+1,n))
        extra=q-len(H)
        assert 0<=extra<=n-k-3
        H.update((k+1,v) for v in range(k+2,k+2+extra))
    assert len(H)==q
    return H

def main():
    assert (pre(5,7),post_relax(5,7))==(370,150)
    assert (pre(6,6),post_relax(6,6))==(395,124)
    order=witness_order(5,7)
    assert len(order)==len(set(order))==66
    scores=[beta1(12,order[:i]) for i in range(1,67)]
    assert (sum(scores[:35]),sum(scores[35:]),sum(scores))==(370,150,520)
    ct=0
    for d,lo in THRESHOLDS.items():
        for n in list(range(lo,lo+8))+[max(lo,35),45,55]:
            H=dense_construction(n,d)
            assert beta1(n,set(combinations(range(n),2))-H)==max(bcap(n,d),CAP[d]),(n,d)
            ct+=1
    print("Pre/post DP: 370+150 versus 395+124; 66 witness stages; dense constructions:",ct)
    # Optional independent unlabelled small graph census (not needed by the proof).
    try:
        import networkx as nx
    except ImportError:
        return
    for q,expected,count in [(7,2,4),(9,6,1)]:
        vals=[beta1(7,set(combinations(range(7),2))-
                    {tuple(sorted(e)) for e in h.edges})
              for h in nx.graph_atlas_g() if len(h)==7 and h.number_of_edges()==q]
        assert max(vals)==expected and vals.count(expected)==count
        print("Atlas q=",q,"graphs=",len(vals),"max=",max(vals),"maximizers=",count)
if __name__=="__main__":
    main()
