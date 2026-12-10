#!/usr/bin/env python3
"""Finite diagnostics for the paired-marker construction; not its analytic proof.
Run from sims with --counts TABLE EVALUATOR to reproduce all finite-order counts
using cube_lattices_agent99.cpp full and cube_two_sum_counts_agent99.cpp.
"""
import argparse
from itertools import product, combinations
from fractions import Fraction as F
from random import Random
import subprocess, re
import networkx as nx

# Complete list of nonsingleton type orders h<34, with one prime per order.
SMALL={
 4:(5,[(4,),(2,2)],[324385728,325184736]),
 8:(5,[(8,),(4,2),(2,2,2)],[7892622197352585648,7892618619944127632,7892611419612104976]),
 9:(5,[(9,),(3,3)],[282615945622679183328,282615945864178034736]),
 12:(3,[(4,3),(2,2,3)],[1226000249711668193746592,1226000251243837342959072]),
 16:(23,[(16,),(8,2),(4,4),(4,2,2),(2,2,2,2)],[3583803180378297372798513872,3583803183435831096706239984,3583803183435830250725500848,3583803189550273097715064752,3583803201776656996309836720]),
 18:(5,[(2,9),(2,3,3)],[86218614364511717999415125344,86218614364520410147084672960]),
 20:(7,[(4,5),(2,2,5)],[1431810548509628658597455011136,1431810548795331904330900432736]),
 24:(5,[(8,3),(4,2,3),(2,2,2,3)],[173028228136567838508610574113392,173028228145832920740347648991664,173028228164362988840732995559536]),
 25:(3,[(25,),(5,5)],[500957846486523528027213346863856,500957846486523528027339319431696]),
 27:(5,[(27,),(9,3),(3,3,3)],[3682701236135237756690217739546584,3682701236135239903753287207451848,3682701236135246344942495616644536]),
 28:(7,[(4,7),(2,2,7)],[9415120246703998330437254643237600,9415120246862821141173559812742080]),
 32:(19,[(32,),(16,2),(8,4),(8,2,2),(4,4,2),(4,2,2,2),(2,2,2,2,2)],[289646098937651723452870333189397520,289646098939413889953036243249728688,289646098939413889951855948032765296,289646098942938219925320344798569584,289646098942938219922959755570384880,289646098949986867757697245451084272,289646098964084114978403575706359280]),
}

def parts(n,m):
    if n==0:yield ();return
    for a in range(min(n,m),1-1,-1):
        for p in parts(n-a,a):yield (a,)+p

def types(h):
    f=[]; p=2
    while p<=h:
        a=0
        while h%p==0:h//=p;a+=1
        if a:f.append((p,a))
        p+=1
    return {tuple(p**a for (p,e),aa in zip(f,ps) for a in aa) for ps in product(*(list(parts(e,e)) for p,e in f))}

def check_small(counts=None):
    num=pair=0
    for h in range(1,34):
        ts=types(h)
        if len(ts)==1: assert h not in SMALL;continue
        p,fs,vals=SMALL[h];assert set(fs)==ts and len(vals)==len(fs)
        assert p>=3 and all(p%d for d in range(2,int(p**0.5)+1))
        assert len({v%p for v in vals})==len(vals)
        if counts:
            table,exe=counts
            for fac,v in zip(fs,vals):
                out=subprocess.check_output([exe,table,*map(str,fac)],text=True)
                assert int(re.search(r'two_sum=(\d+)',out)[1])==v
        num+=len(vals);pair+=len(vals)*(len(vals)-1)//2
        print('order',h,'prime',p,'residues',[v%p for v in vals])
    assert num==35 and pair==47
    return num,pair

def cube():
    return nx.Graph((u,u^v) for u in range(8) for v in (1,2,4) if u<(u^v))

# The cube cap D: order input1,input2,output2,output1 = 0,1,3,2.
def cube_cap():
    D=cube();D.remove_edges_from([(0,1),(2,3)])
    straight=[[0,4,5,7,6,2],[1,3]]
    # Both paths in the Ham cycle 0-1-3-2-6-7-5-4-0, with marks cut.
    turn=[[0,4,5,1],[2,6,7,3]]
    top=next([list(p)] for p in nx.all_simple_paths(D,0,1) if len(p)==8)
    verify_paths(D,straight,(0,1),(2,3),'straight')
    verify_paths(D,turn,(0,1),(2,3),'turn')
    assert set(top[0])==set(D)
    return D,(0,1),(2,3),straight,turn,top

def verify_paths(G,paths,L,R,mode):
    assert sorted(x for p in paths for x in p)==sorted(G.nodes())
    assert all(G.has_edge(a,b) for p in paths for a,b in zip(p,p[1:]))
    ends={frozenset((p[0],p[-1])) for p in paths}
    target={frozenset((L[i],R[i])) for i in range(2)} if mode=='straight' else {frozenset(L),frozenset(R)}
    assert ends==target

def copy_into(G,D):
    start=len(G);names={v:i+start for i,v in enumerate(D.nodes())}
    G.add_nodes_from(names.values());G.add_edges_from((names[u],names[v]) for u,v in D.edges());return names

def add_path_edges(H,p):H.add_edges_from(zip(p,p[1:]))

def chain(G,caplist,L,R,mode=None,H=None):
    # Each tuple is cap, inpair, outpair, straight/turn/top paths.
    prev=L; rec=[]
    for cap in caplist:
        D,l,r,ss,tt,top=cap;n=copy_into(G,D);ll=tuple(n[v] for v in l);rr=tuple(n[v] for v in r)
        G.add_edges_from(zip(prev,ll));rec.append((prev,ll,rr,n,ss,tt,top));prev=rr
    G.add_edges_from(zip(prev,R))
    if H is not None:
        if mode=='top':
            # Both rails of the cap-chain are used until the final return path.
            for i,(before,ll,rr,n,ss,tt,top) in enumerate(rec):
                H.add_edges_from(zip(before,ll))
                paths=top if i==len(rec)-1 else ss
                for p in paths:add_path_edges(H,[n[v] for v in p])
        else:
            for i,(before,ll,rr,n,ss,tt,top) in enumerate(rec):
                H.add_edges_from(zip(before,ll))
                paths=tt if mode=='turn' and i==len(rec)//2 else ss
                for p in paths:add_path_edges(H,[n[v] for v in p])
            H.add_edges_from(zip(prev,R))
    return rec

def make_core(G,base,edges,k,cap,ham=None,H=None):
    # Both chosen edges lie on a base Hamiltonian cycle in planar tests.
    bm=copy_into(G,base);uv=[(bm[u],bm[v]) for u,v in edges];G.remove_edges_from(uv)
    if H is not None:
        add_path_edges(H,[bm[v] for v in ham]+[bm[ham[0]]]);H.remove_edges_from(uv)
    prev=tuple(u for u,v in uv);end=tuple(v for u,v in uv)
    for j in range(k+1):
        a,b,c,d=range(len(G),len(G)+4); G.add_nodes_from((a,b,c,d))
        # top horizontal a-b, bottom horizontal c-d; rails go left-right.
        G.add_edges_from(zip(prev,(a,c)));G.add_edges_from([(a,b),(c,d)])
        if H is not None:H.add_edges_from(zip(prev,(a,c)))
        if j==0:
            L=(a,b);R=(c,d)
            # marked cap is absent, and the two horizontal edges are omitted
            # from the two spanning path system.
        else:
            chain(G,[cap]*(1+(j%3)),(a,b),(c,d),'top',H)
            if H is not None:H.add_edge(c,d)
        prev=(b,d)
    G.add_edges_from(zip(prev,end))
    if H is not None:H.add_edges_from(zip(prev,end))
    return L,R

def cut_signature_check(G):
    # An edge subset is a cut iff its parity is even on every fundamental cycle.
    E=list(G.edges()); idx={frozenset(e):i for i,e in enumerate(E)}
    tree=nx.minimum_spanning_tree(G); sig=[0]*len(E); k=0
    for u,v in E:
        if tree.has_edge(u,v):continue
        path=nx.shortest_path(tree,u,v);ids=[idx[frozenset((u,v))]]+[idx[frozenset(e)] for e in zip(path,path[1:])]
        for i in ids:sig[i]^=1<<k
        k+=1
    assert all(sig) and len(set(sig))==len(E)
    table={s:i for i,s in enumerate(sig)};n3=0
    for i,j in combinations(range(len(E)),2):
        k=table.get(sig[i]^sig[j],-1)
        if k>j:
            assert set(E[i])&set(E[j])&set(E[k]),(E[i],E[j],E[k])
            n3+=1
    assert n3==len(G)
    return n3

def planar_tests():
    D=cube_cap();ham=[0,1,3,2,6,7,5,4];cases=verts=cuts=0
    for r,k,s in product((1,2,3,5),(0,1,2),(1,2)):
        G=nx.Graph();H=nx.Graph();ports=[]
        for i in range(r):ports.append(make_core(G,cube(),[(0,1),(2,3)],k,D,ham,H))
        for i in range(r):chain(G,[D]*(2*s+1),ports[i][0],ports[(i+1)%r][1],'turn' if i==0 else 'straight',H)
        assert nx.is_connected(G) and nx.is_bipartite(G) and nx.check_planarity(G)[0]
        assert all(d==3 for _,d in G.degree())
        assert set(H)==set(G) and nx.is_connected(H) and all(d==2 for _,d in H.degree())
        assert all(G.has_edge(u,v) for u,v in H.edges())
        cuts+=cut_signature_check(G);cases+=1;verts+=len(G)
    return cases,verts,cuts

def bridged_cap():
    # Restored 3-edge-connected graph: 3-sum of two cubes at deleted vertices.
    J=nx.Graph();A=cube();A.remove_node(0);J.add_edges_from(A.edges());J.add_edges_from((u+8,v+8) for u,v in A.edges())
    # Flip the second bipartition when joining.
    J.add_edges_from((u,u+8) for u in (1,2,4));assert nx.edge_connectivity(J)==3 and nx.is_bipartite(J)
    C=J.copy();C.remove_edges_from([(1,9),(2,10)]);assert nx.is_connected(C) and list(nx.bridges(C))
    # Adjust port order so output colors are opposite the input colors.
    return C,(1,9),(10,2),None,None,None

def nonplanar_tests():
    cases=verts=0
    cap=bridged_cap()
    for r,k,s in product((1,2,4),(0,1,2),(1,3)):
        G=nx.Graph();ports=[]
        for i in range(r):ports.append(make_core(G,cube(),[(0,1),(2,3)],k,cap))
        for i in range(r):chain(G,[cap]*s,ports[i][0],ports[(i+1)%r][1])
        assert nx.is_bipartite(G) and nx.is_connected(G)
        assert all(d==3 for _,d in G.degree()) and nx.edge_connectivity(G)==3 and nx.node_connectivity(G)==3
        cases+=1;verts+=len(G)
    return cases,verts

def small_cover_tests():
    B=nx.Graph();A=cube();A.remove_edge(0,1)
    B.add_edges_from(A.edges());B.add_edges_from((u+8,v+8) for u,v in A.edges());B.add_edges_from([(0,9),(1,8)])
    ham=[0,2,3,7,6,4,5,1,8,10,14,12,13,15,11,9,0]
    voltage={(2,3):1,(10,11):-1,(3,2):-1,(11,10):1}
    nv=0
    for p in sorted({p for p,_,_ in SMALL.values()}):
        G=nx.Graph();G.add_edges_from(((u,i),(v,(i+voltage.get((u,v),0))%p)) for u,v in B.edges() for i in range(p))
        assert len(G)==16*p and nx.is_bipartite(G) and nx.is_connected(G) and nx.check_planarity(G)[0]
        assert all(d==3 for _,d in G.degree());cut_signature_check(G)
        H=nx.Graph();i=0
        for _ in range(p):
            for u,v in zip(ham,ham[1:]):
                j=(i+voltage.get((u,v),0))%p;H.add_edge((u,i),(v,j));i=j
        assert i==0 and set(H)==set(G) and all(d==2 for _,d in H.degree()) and nx.is_connected(H)
        assert all(G.has_edge(u,v) for u,v in H.edges());nv+=len(G)
    return len({p for p,_,_ in SMALL.values()}),nv


def check_four_length():
    rng=Random(99);count=0
    for _ in range(2000):
        x,y,z=[F(rng.randrange(-100000,100001),rng.randrange(1,1000)) for i in range(3)]
        w1=x+2*y+z;w2=x+4*y+z;w3=x+3*y+2*z;w4=x+6*y+2*z
        assert 4*w1-2*w2-2*w3+w4==x
        assert 9*max(abs(w) for w in (w1,w2,w3,w4))>=abs(x);count+=1
    return count

def test_bridge_pattern():
    # Exhaust all side colors for the ports of two/three abstract caps; each
    # component's internal cut has minimum 0 if mono, max(1,3-mixed) if split.
    states=list(product((0,1),repeat=4));cases=0
    def cost(s):return 0 if len(set(s))==1 else 3-(s[0]!=s[1])-(s[2]!=s[3])
    for m in (1,2,3):
        for ss in product(states,repeat=m):
            if all(not any(s) for s in ss):continue
            c=sum(map(cost,ss))+sum(ss[0][:2])+sum(ss[-1][2:])
            c+=sum(sum(a!=b for a,b in zip(s[2:],t[:2])) for s,t in zip(ss,ss[1:]))
            assert c>=3;cases+=1
    return cases

if __name__=='__main__':
    pa=argparse.ArgumentParser();pa.add_argument('--counts',nargs=2);args=pa.parse_args()
    print('small types/pairs',check_small(args.counts))
    print('finite-order planar cyclic lifts',small_cover_tests())
    print('four-length exact checks',check_four_length())
    print('abstract cap-chain cut checks',test_bridge_pattern())
    print('planar Hamiltonian/cyclic4 rings',planar_tests())
    print('rings with internally bridged caps',nonplanar_tests())
