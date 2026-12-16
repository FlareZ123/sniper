#!/usr/bin/env python3
"""Exact decision for closed half-radius covers of finite simple unit-edge graphs.
SMT-LIB/QF_LIA model, via libz3 (no Python Z3 package needed).  Each actual
interior center is vertex-near or midpoint; only one per color per edge.
A rooted test may give a vertex an external near center of color 0, distance 1,
with no vertex center or near/midpoint center inside the graph at the root.
The integer scale for offsets is R=n*c+2 (rank rounding of positive offsets).
Witness validity is checked independently by exact path lengths and intervals.
"""
import ctypes as C, re, time, sys
import networkx as nx
from itertools import combinations
from fractions import Fraction

def OR(xs):
    xs=list(xs); return '(or '+' '.join(xs)+')' if xs else 'false'
def AND(xs):
    xs=list(xs); return '(and '+' '.join(xs)+')' if xs else 'true'
def NOT(x): return f'(not {x})'
def IMP(x,y): return f'(=> {x} {y})'
def LE(x,y): return f'(<= {x} {y})'
def LT(x,y): return f'(< {x} {y})'
def EQ(x,y): return f'(= {x} {y})'

def atmost1(xs): return [NOT(AND([a,b])) for a,b in combinations(xs,2)]

class Z3:
    def __init__(self):
        z=self.z=C.CDLL('libz3.so.4')
        z.Z3_mk_config.restype=C.c_void_p
        z.Z3_mk_context.argtypes=[C.c_void_p]; z.Z3_mk_context.restype=C.c_void_p
        z.Z3_del_config.argtypes=[C.c_void_p]
        z.Z3_del_context.argtypes=[C.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]; z.Z3_eval_smtlib2_string.restype=C.c_char_p
        # Avoid default exit-on-error on attempting model of unsat etc.
        self.cb=C.CFUNCTYPE(None,C.c_void_p,C.c_int)(lambda ctx,e: None)
        z.Z3_set_error_handler.argtypes=[C.c_void_p,C.CFUNCTYPE(None,C.c_void_p,C.c_int)]
    def solve(self,formula,variables,timeout=10000):
        z=self.z; cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
        z.Z3_set_error_handler(ctx,self.cb)
        try:
            out=z.Z3_eval_smtlib2_string(ctx,(f'(set-option :timeout {timeout})\n'+formula+'\n(check-sat)').encode()).decode().strip()
            if out!='sat': return out,None
            model=z.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join(variables)+'))').encode()).decode()
            m={k:(v=='true' if v in ['true','false'] else int(v)) for k,v in re.findall(r'\(([a-zA-Z0-9_]+)\s+(true|false|\d+)\)',model)}
            if len(m)!=len(variables): raise ValueError(model)
            return out,m
        finally: z.Z3_del_context(ctx)

def build(G,c=3,root=None,one_support=False,no_vertex=False,forced_vertex=None):
    assert sorted(G)==list(range(len(G))) and nx.number_of_selfloops(G)==0
    n=len(G); R=n*c+2; P=list(range(c)); E=[tuple(sorted(e)) for e in G.edges()]; E=sorted(E)
    near=lambda u,v,i:f'x_{u}_{v}_{i}'
    off=lambda u,v,i:f'r_{u}_{v}_{i}'
    mid=lambda u,v,i:f'z_{min(u,v)}_{max(u,v)}_{i}'
    vertex=lambda u,i:f'y_{u}_{i}'
    d=lambda u:f'd_{u}'
    # all graph center variables; each tuple is (selection, rank or constant)
    cent={u:[] for u in G}; sel=[]; ranks=[]; assertions=[]
    for u in G:
        for i in P:
            y=vertex(u,i); sel.append(y); cent[u].append((y,'0'))
        # redundant vertex centers at the same vertex can always be deleted
        assertions+=atmost1(vertex(u,i) for i in P)
        if no_vertex: assertions.extend(NOT(vertex(u,i)) for i in P)
        if forced_vertex==u: assertions.append(OR(vertex(u,i) for i in P))
    for u,v in E:
        for i in P:
            a,b,z=near(u,v,i),near(v,u,i),mid(u,v,i)
            sel.extend([a,b,z]); ranks.extend([off(u,v,i),off(v,u,i)])
            cent[u].extend([(a,off(u,v,i)),(z,str(R))]); cent[v].extend([(b,off(v,u,i)),(z,str(R))])
            assertions+=atmost1([a,b,z])
            assertions.append(NOT(AND([vertex(u,i),vertex(v,i)])))
            for w in [u,v]:
                assertions += [IMP(vertex(w,i),NOT(x)) for x in [a,b,z]]
        if one_support:
            assertions+=atmost1(s for i in P for s in [near(u,v,i),near(v,u,i),mid(u,v,i)])
    for u in G:
        for i in P:
            # At most one center of a given color within half a unit of a vertex.
            assertions+=atmost1([vertex(u,i)]+[near(u,v,i) for v in G[u]]+[mid(u,v,i) for v in G[u]])
            # Distinct near/far same-color centers meeting at u.
            for v in G[u]:
                for w in G[u]:
                    if v==w: continue
                    assertions.append(IMP(AND([near(v,u,i),near(u,w,i)]),LT(off(v,u,i),off(u,w,i))))
        if root==u:
            assertions.extend(NOT(s) for s,r in cent[u])
            # External color-0 center distance 1; same-color incoming far center
            # would need rank < 1 and thus cannot occur on the rounded grid.
            assertions.extend(NOT(near(v,u,0)) for v in G[u])
            assertions.extend(NOT(vertex(v,0)) for v in [] ) # no conflict: full edge plus 1
            assertions.append(EQ(d(u),'1'))
        else:
            assertions.append(OR(AND([s,EQ(d(u),r)]) for s,r in cent[u]))
            # d can be any active near-center distance; no min constraint required.
    for u,v in E:
        # Either both endpoints have vertex centers, some midpoint center,
        # or a support arc whose rank reaches the chosen near-center at head.
        assertions.append(OR([AND([OR(vertex(u,i) for i in P),OR(vertex(v,i) for i in P)])]+
            [mid(u,v,i) for i in P]+
            [AND([near(u,v,i),LE(d(v),off(u,v,i))]) for i in P]+
            [AND([near(v,u,i),LE(d(u),off(v,u,i))]) for i in P]))
    # Color symmetry at an ordinary root vertex: force one near color 0 at vertex 0.
    if n and root is None:
        assertions.append(OR([vertex(0,0)]+[near(0,v,0) for v in G[0]]+[mid(0,v,0) for v in G[0]]))
    decl='\n'.join(f'(declare-const {x} Bool)' for x in sel)+'\n'+'\n'.join(f'(declare-const {x} Int)' for x in ranks+[d(u) for u in G])
    assertions += [AND([LE(1,x),LT(x,R)]) for x in ranks]
    return decl+'\n'+'\n'.join(f'(assert {x})' for x in assertions),sel+ranks+[d(u) for u in G],R,E

def validate(G,balls,R,root=None):
    # Ball = (color,u,v,t), where u=v,t=0 for vertex; or from u on uv.
    # For rooted boundary add external stub to new vertex and ball at offset 1
    # (test only original vertices and edges, not external stub coverage).
    E=list(G.edges()); V=list(G); H=G.copy()
    if root is not None:
        H.add_edge(root,len(G)); balls=balls+[(0,root,len(G),1)]
    D=dict(nx.all_pairs_shortest_path_length(H)); inf=10**9
    def ends(p):
        _,u,v,t=p
        return [(u,0)] if u==v else [(u,t),(v,2*R-t)]
    def dist(p,q):
        _,u,v,t=p; _,a,b,s=q
        z=min(x+y+2*R*D.get(i,{}).get(j,inf) for i,x in ends(p) for j,y in ends(q))
        if (u,v)==(a,b): z=min(z,abs(t-s))
        if (u,v)==(b,a): z=min(z,abs(t-(2*R-s)))
        return z
    for p,q in combinations(balls,2):
        if p[0]==q[0] and dist(p,q)<=2*R: return False,('separation',p,q,dist(p,q))
    for v in V:
        if not any(dist((0,v,v,0),b)<=R for b in balls): return False,('vertex',v)
    for u,v in E:
        spans=[]
        for b in balls:
            _,a,h,t=b
            for w,fromu in [(u,True),(v,False)]:
                dw=dist((0,w,w,0),b)
                if dw<=R: spans.append((0,R-dw) if fromu else (2*R-R+dw,2*R))
            if (a,h)==(u,v): spans.append((max(0,t-R),min(2*R,t+R)))
            elif (a,h)==(v,u): spans.append((max(0,2*R-t-R),min(2*R,2*R-t+R)))
        reach=0
        for l,r in sorted(spans):
            if l>reach: return False,('edge gap',u,v,reach,l)
            reach=max(reach,r)
        if reach<2*R: return False,('edge gap end',u,v,reach)
    return True,None

def solve(G,c=3,root=None,one_support=False,no_vertex=False,forced_vertex=None,timeout=10000,z=None):
    G=nx.convert_node_labels_to_integers(G,ordering='sorted')
    s,vars,R,E=build(G,c,root,one_support,no_vertex,forced_vertex)
    if z is None:z=Z3()
    start=time.monotonic(); out,m=z.solve(s,vars,timeout)
    balls=[]
    if out=='sat':
        for u in G:
            for i in range(c):
                if m[f'y_{u}_{i}']: balls.append((i,u,u,0))
        for u,v in E:
            for i in range(c):
                if m[f'z_{u}_{v}_{i}']:balls.append((i,u,v,R))
                if m[f'x_{u}_{v}_{i}']:balls.append((i,u,v,m[f'r_{u}_{v}_{i}']))
                if m[f'x_{v}_{u}_{i}']:balls.append((i,v,u,m[f'r_{v}_{u}_{i}']))
        ok,why=validate(G,balls,R,root)
        assert ok,why
    return out,balls,R,time.monotonic()-start

def stacked(n,seed=0):
    import random
    r=random.Random(seed); G=nx.complete_graph(4); F=[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]
    for v in range(4,n):
        a,b,c=F.pop(r.randrange(len(F))); G.add_edges_from([(v,a),(v,b),(v,c)]); F.extend([(v,a,b),(v,b,c),(v,c,a)])
    return G

def flip(G,seed=0,steps=100):
    import random
    r=random.Random(seed); G=G.copy()
    for _ in range(steps):
        _,P=nx.check_planarity(G); u,v=r.choice(list(G.edges()))
        a=P[u][v]['cw']; b=P[v][u]['cw']
        if a==b or G.has_edge(a,b):continue
        G.remove_edge(u,v);G.add_edge(a,b)
        assert nx.check_planarity(G)[0]
    return G

if __name__=='__main__':
    z=Z3()
    for name,G in [('K4',nx.complete_graph(4)),('bipyramid',nx.complete_graph(5)),('K6',nx.complete_graph(6)),('K7',nx.complete_graph(7)),('octahedron',nx.octahedral_graph()),('icosahedron',nx.icosahedral_graph()),('stacked8',stacked(8)),('flip15',flip(stacked(15),42))]:
        if name=='bipyramid':G.remove_edge(3,4)
        for root in [None,0]:
            res=solve(G,3,root,timeout=20000,z=z)
            print(name,len(G),len(G.edges()),'root',root,res[0],len(res[1]),round(res[3],3),flush=True)
