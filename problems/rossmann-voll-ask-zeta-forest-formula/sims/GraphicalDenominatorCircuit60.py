from fractions import Fraction as F
import networkx as nx

def circuit(d):
    assert d>=2
    bits=bin(d)[2:];l=len(bits);w=bits.count('1')
    gates=[()];a=[1]
    def gate(ins):
        gates.append(tuple(ins));a.append(sum(a[i] for i in ins));return len(a)-1
    leaves=[0]
    while len(leaves)<w:
        x=leaves.pop(0);leaves.extend((gate([x]),gate([x])))
    cur=leaves[0];j=1
    for z,b in enumerate(bits[1:],1):
        last=z==l-1
        if last and b=='0':
            end=[cur,cur];break
        cur=gate([cur,cur])
        if b=='1':
            nxt=leaves[j];j+=1
            if last:
                end=[cur,nxt];break
            cur=gate([cur,nxt])
    assert j==w and sum(a[i] for i in end)==d
    assert all(1<=x<d for x in a)
    uses=[[] for _ in a];b=[0]*len(a)
    for i,ins in enumerate(gates[1:],1):
        for j in ins:uses[j].append(f'D{i}')
    for j in end:uses[j].append('E');b[j]+=1
    for i in range(len(a)-1,0,-1):
        for j in gates[i]:b[j]+=b[i]
    assert b[0]==d and len(uses[0])==2
    assert all(1<=len(u)<=2 for u in uses[1:])
    assert all(1<=x<d for x in b[1:])
    assert len(a)-1<=l+3*w-5
    return a,b,uses

def construct(d):
    a,b,uses=circuit(d);s=len(a)-1;t=2*s+1
    c={'E':F(1,d)};rows=[('s0',uses[0],None,F(1,d))]
    for i in range(1,len(a)):
        C,D=f'C{i}',f'D{i}';c[C]=1-F(b[i],d);c[D]=F(b[i],d)
        rows.append((f's{i}',[C]+uses[i],C if len(uses[i])==2 else None,F(a[i],d)))
        rows.append((f'u{i}',[C,D],None,1-F(a[i],d)))
    assert len(c)==len(rows)==t
    assert all(0<x<1 for x in c.values())
    assert all(0<p<1 and sum(c[v] for v in row)==1 for _,row,_,p in rows)
    assert all(sum(p*row.count(v) for _,row,_,p in rows)==1 for v in c)
    G=nx.Graph();profile={f'V{v}':x for v,x in c.items()};y={};high=[];low=[];inputs=set()
    def add(u,v,z,kind):
        e=tuple(sorted((u,v)));assert e not in y
        G.add_edge(*e);y[e]=z
        (high if kind=='hi' else low).append((u,v))
    for name,row,ins,p in rows:
        outs=list(row)
        if ins is not None:
            outs.remove(ins);assert ins not in outs and ins not in inputs;inputs.add(ins)
        assert len(outs)==2
        j,k=outs;A,B,X,Y=(f'{x}{name}' for x in 'ABXY')
        profile.update({A:1-c[j],B:1-c[k],X:F(1),Y:F(1)})
        add(A,X,F(1),'hi');add(B,Y,F(1),'hi')
        add(A,B,1-p,'hi' if ins is not None else 'lo')
        add(A,f'V{j}',p,'lo');add(B,f'V{k}',p,'lo')
        if ins is not None:
            add(f'V{ins}',X,(1+p)/2,'hi');add(f'V{ins}',Y,(1+p)/2,'hi')
    h=t-len(inputs)
    for v in c:
        if v not in inputs:
            Z=f'Z{v}';profile[Z]=F(1);add(f'V{v}',Z,F(1),'hi')
    assert nx.is_connected(G)
    assert len(G)==5*t+h and G.number_of_edges()==7*t-h
    assert len(G)<=6*t<=48*d.bit_length()-54
    assert all(0<=v<=1 for v in profile.values()) and all(0<=v<=1 for v in y.values())
    assert all(sum(y[tuple(sorted(e))] for e in G.edges(v))<=2 for v in G)
    assert all(profile[u]+profile[v]>1 for u,v in high) and all(profile[u]+profile[v]==1 for u,v in low)
    GH=nx.Graph();GH.add_nodes_from(G);GH.add_edges_from(high);comp=list(nx.connected_components(GH));ix={v:i for i,S in enumerate(comp) for v in S}
    for S in comp:
        assert len(S) in (2,5)
        assert sum(y[tuple(sorted(e))] for e in GH.subgraph(S).edges())==len(S)-1
    quot=nx.DiGraph();quot.add_nodes_from(range(len(comp)));Qw={}
    for u,v in low:
        e=(ix[u],ix[v]);assert e[0]!=e[1]
        quot.add_edge(*e);Qw[e]=Qw.get(e,F(0))+y[tuple(sorted((u,v)))]
    assert nx.is_directed_acyclic_graph(quot)
    assert all(sum(Qw[e] for e in quot.in_edges(v))<=1 for v in quot)
    H=G.copy();H.add_node('*');H.add_edges_from(('*',v) for v in G);bw=dict(profile,**{'*':F(0)})
    for u,v in H.edges(): H[u][v]['w']=bw[u]+bw[v]
    T=nx.maximum_spanning_tree(H,weight='w');M=sum(H[u][v]['w'] for u,v in T.edges())
    L=2*sum(profile.values())-M;U=len(G)-sum(y.values())
    assert L==U==h+s+F(1,d)
    assert L.denominator==d and all(d*v==int(d*v) for v in profile.values())
    return G,profile,y,L
if __name__=='__main__':
    ds=list(range(2,101))+[2**k+1 for k in (10,20,40,80,160)]+[2**k-1 for k in (10,20,40,80,160)]+[int('10110101'*k,2) for k in (2,4,8,16)]
    for d in ds:
        G,b,y,L=construct(d)
        if d<=10 or d in (100,1023,1025) or d.bit_length()>=40:print('d',d,'bits',d.bit_length(),'n',len(G),'L',L)
    print('PASS',len(ds),'exact logarithmic-size constructions')
