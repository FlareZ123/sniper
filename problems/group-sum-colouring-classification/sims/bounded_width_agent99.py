"""Finite diagnostics for the width-preserving planar count transfer."""
from itertools import product, combinations
from fractions import Fraction
import random
import networkx as nx
from face_rails_agent99 import make_cap, faces_of_rot, simple_plane


def blocks(word):
    pending=[]; out=[]
    for i, sign in enumerate(word):
        if pending and word[pending[-1]] != sign:
            out.append((pending.pop(), i))
        elif len(pending)==2:
            out.append((*pending,i));pending=[]
        else:
            pending.append(i)
        assert len(pending)<=2 and len({word[j] for j in pending})<=1
    assert (not pending)==(sum(word)%3==0)
    return out, pending


def cutwidth(G,order):
    assert len(order)==len(G) and set(order)==set(G)
    seen=set();cross=best=0
    for v in order:
        cross += sum((1 if u not in seen else -1)*len(G[u][v]) if G.is_multigraph() else (1 if u not in seen else -1) for u in G[v])
        seen.add(v);best=max(best,cross)
    assert cross==0
    return best


def paired_order(C):
    # Lexicographic order of root-half and binary address is DFS preorder.
    return [(copy,v) for v in sorted(x[1] for x in C if x[0]==0) for copy in (0,1)]


def face_rail_width(edges,rot,lengths,caps,order):
    F, fid=faces_of_rot(edges,rot)
    B=nx.MultiGraph(); B.add_edges_from(edges)
    c=cutwidth(B,order); rank={v:i for i,v in enumerate(order)}
    H=nx.Graph(); H.add_nodes_from(('base',v) for v in order)
    slots={}; side_end={}; corridor={}
    for j,(u,v) in enumerate(edges):
        f,g=fid[2*j],fid[2*j+1]; assert f!=g
        last=('base',u); corridor[j]=[]
        for q,face in enumerate((f,g,f,g)):
            aux=[]
            for k in range(lengths(j,q)):
                b=(j,q,k); ml,mr,al,ar=[('rail',b,r) for r in range(4)]
                H.add_edges_from([(last,ml),(ml,mr),(al,ar)]);last=mr
                if aux:H.add_edge(aux[-1],al)
                aux.extend((al,ar))
                C,p,col,_=caps[(j+q)%2];cv=lambda x:('cap',b,x)
                H.add_edges_from((cv(x),cv(y)) for x,y in C.edges())
                H.add_edges_from((cv(x),y) for x,y in zip(p,(ml,mr,ar,al)))
                corridor[j].append([ml,mr,al,ar]+[cv(x) for x in paired_order(C)])
            side_end[j,q]=(aux[0],aux[-1]);slots[j,q]=face
        H.add_edge(last,('base',v))
    for i,face in enumerate(F):
        seq=[]
        for d in face:
            j=d//2;qs=[q for q in range(4) if slots[j,q]==i]
            if d%2:qs.reverse()
            for q in qs:
                ends=side_end[j,q];seq.append(ends if d%2==0 else ends[::-1])
        for a,b in zip(seq,seq[1:]+seq[:1]):H.add_edge(a[1],b[0])
    layout=[];seen=set();c0=0
    for v in order:
        layout.append(('base',v))
        for j,(a,b) in enumerate(edges):
            if v==min((a,b),key=rank.__getitem__):
                layout.extend(x for block in corridor[j] for x in block)
        seen.update(layout)
        cross=sum((a in seen)!=(b in seen) for a,b in H.edges());c0=max(c0,cross)
        assert cross<=3*c
    assert set(dict(H.degree()).values())=={3}
    K=max(cutwidth(C,paired_order(C)) for C,*_ in caps)
    final=cutwidth(H,layout);assert final<=6*c+21+6+K+6
    return len(H),c,c0,final


def main():
    tested=mixed=0
    for n in range(17):
        for word in product((-1,1),repeat=n):
            B,R=blocks(word)
            if R:continue
            assert sorted(x for b in B for x in b)==list(range(n))
            assert all((len(b)==2 and sum(word[x] for x in b)==0) or (len(b)==3 and abs(sum(word[x] for x in b))==3) for b in B)
            for a,b in combinations(B,2):
                for x,y in combinations(a,2):
                    for u,v in combinations(b,2):assert not(x<u<y<v or u<x<v<y)
            assert all(sum(b[0]<i<=b[-1] for b in B)<=2 for i in range(n+1))
            if n<=8:
                for side in product((0,1),repeat=n):
                    k=sum(side[i]!=side[i+1] for i in range(n-1))
                    assert sum(len({side[i] for i in b})>1 for b in B)<=2*k
                    mixed+=1
            tested+=1
    print('balanced boundary words',tested,'mixed-side patterns',mixed)
    for L,R in ((2,0),(3,1),(4,1),(6,2)):
        for o in (0,1):
            C,p,col,J=make_cap(L,R,o)
            cw=cutwidth(J,paired_order(J));assert cw<=4*L+20
            print('mirror-tree',L,o,len(J),cw)
    caps=[make_cap(2,0,o) for o in (0,1)]
    rng=random.Random(99)
    cases=[([(0,1)]*3,{0:[0,2,4],1:[1,5,3]})]+[simple_plane(nx.circular_ladder_graph(n)) for n in (4,6,8,12)]
    for edges,rot in cases:
        for trial in range(3):
            order=list(rot);rng.shuffle(order)
            lengths={(j,q):rng.randint(1,5) for j in range(len(edges)) for q in range(4)}
            print('face rail',face_rail_width(edges,rot,lambda j,q:lengths[j,q],caps,order))
    # Exact integer checks of the uniform margin and perturbation constants.
    for h in range(34,10001):
        s=h-34;Q=h-1;l=Fraction(h-6,h-3)
        w=Fraction(2*(9*h*h-56*h+86),(h-4)*(h-3)**2*Q)
        d=1-Fraction(3,2)*Q*w/l
        assert d>=Fraction(1,100)
        assert 100*(h**3-40*h*h+222*h-330)-(h-6)*(h-4)*(h-3)==99*s**3+6111*s*s+94362*s+2160
        assert Fraction(12,h-5)<=Fraction(15,h)<=Fraction(1,2)
    assert 36*2000**4*15**128*64<34**116
    assert 6*34000+21+6+4*90010+30<600000
    print('PASS: quantitative mixing, width, and noncrossing buffer diagnostics')


if __name__=='__main__':main()
