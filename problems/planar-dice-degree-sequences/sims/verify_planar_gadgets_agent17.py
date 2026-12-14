#!/usr/bin/env python3
"""Standard-library-only verification of the rotation-system planar certificates.

Checks Euler sphere embeddings, triangular faces, uniform degree histograms,
and the internal-edge condition needed by the integer-lattice cone proof.
"""
import base64,collections,hashlib,json,zlib
from pathlib import Path

def read_certificate():
    b85=(Path(__file__).with_name("planar_gadget_cert.b85")).read_text().strip()
    raw=zlib.decompress(base64.b85decode(b85))
    assert hashlib.sha256(raw).hexdigest()=="42466a3cf936ed8c09bc9ed4e73f3211002964cdbebd521d5e301a7b41acd7d9"
    return json.loads(raw)

def sphere_edges(c):
    n=c["n"]; rotation=c["rot"]; assert len(rotation)==n
    edges=set();darts=set()
    for v,neighbors in enumerate(rotation):
        assert len(neighbors)==len(set(neighbors))
        for u in neighbors:
            assert isinstance(u,int) and 0<=u<n and u!=v and v in rotation[u]
            edges.add(tuple(sorted((u,v))));darts.add((v,u))
    assert len(darts)==2*len(edges)
    seen=set();facecount=0
    for dart in darts:
        if dart in seen:continue
        pos=dart;face=[]
        while pos not in seen:
            seen.add(pos);u,v=pos;face.append(u)
            a=rotation[v];pos=(v,a[(a.index(u)-1)%len(a)])
        assert pos==dart and len(face)==3
        facecount+=1
    assert seen==darts and n-len(edges)+facecount==2
    visited={0};queue=[0]
    while queue:
        for u in rotation[queue.pop()]:
            if u not in visited:visited.add(u);queue.append(u)
    assert len(visited)==n
    # A connected orientable rotation embedding with Euler 2 is a sphere.
    return n,edges

class G:
    def __init__(self):self.adj={}
    def add_vertex(self):
        v=len(self.adj);self.adj[v]=set();return v
    def add_edge(self,u,v):
        assert u!=v and v not in self.adj[u]
        self.adj[u].add(v);self.adj[v].add(u)
    def remove_edge(self,u,v):
        assert v in self.adj[u]
        self.adj[u].remove(v);self.adj[v].remove(u)
    def add_component(self,n,edges):
        base=len(self.adj)
        for _ in range(n):self.add_vertex()
        for u,v in edges:self.add_edge(base+u,base+v)
    def hist(self):return collections.Counter(map(len,self.adj.values()))
    def check(self,d,k):
        assert self.hist()=={j:k for j in range(1,d+1)},(d,self.hist())
        for j in range(2,d+1):
            # For each degree j a base edge joining two nonleaf vertices exists.
            assert any(len(neighbors)==j and any(len(self.adj[u])>=2 for u in neighbors)
                       for neighbors in self.adj.values()),(d,j)
        print("PASS",d,"faces",d,"vertices",len(self.adj),"each_degree",k)

def regular(name):
    if name=="K2":return 2,[(0,1)]
    if name=="C3":return 3,[(0,1),(1,2),(2,0)]
    if name=="prism":
        return 6,[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5)]
    if name=="octa":
        return 6,[(u,v) for u in range(6) for v in range(u+1,6)
                  if (u,v) not in [(0,3),(1,4),(2,5)]]
    raise ValueError(name)
def add_regular(g,name,n):
    for _ in range(n):g.add_component(*regular(name))

def main():
    cert=read_certificate()
    core={name:sphere_edges(data) for name,data in cert["cores"].items()}
    assert {name:n for name,(n,_) in core.items()}=={"ico":12,"g6":42,"g7":162,"g9":168}
    assert {name:len(e) for name,(_,e) in core.items()}=={"ico":30,"g6":120,"g7":480,"g9":498}
    for d in range(2,6):
        g=G();add_regular(g,"K2",30);add_regular(g,"C3",20)
        if d>=3:add_regular(g,"prism",10)
        if d>=4:add_regular(g,"octa",10)
        if d>=5:
            for _ in range(5):g.add_component(*core["ico"])
        g.check(d,60)
    g=G();add_regular(g,"K2",30);add_regular(g,"C3",20)
    add_regular(g,"prism",10);add_regular(g,"octa",10)
    for _ in range(2):g.add_component(*core["g6"])
    for _ in range(3):g.add_component(*core["ico"])
    g.check(6,60)
    g=G();g.add_component(*core["g7"])
    assert g.hist()=={5:66,6:42,7:54}
    for v in [v for v in range(162) if len(g.adj[v])==5][:12]:
        w=g.add_vertex();g.add_edge(v,w)
    add_regular(g,"K2",21);add_regular(g,"C3",18)
    add_regular(g,"prism",9);add_regular(g,"octa",9)
    g.check(7,54)
    g9=G();g9.add_component(*core["g9"])
    assert g9.hist()=={3:36,4:12,5:24,6:24,7:24,8:24,9:24}
    for v in [v for v in range(168) if len(g9.adj[v])==3][:12]:
        w=g9.add_vertex();g9.add_edge(v,w)
    add_regular(g9,"K2",6);add_regular(g9,"C3",8)
    g9.check(9,24)
    g8=G();g8.adj={v:set(a) for v,a in g9.adj.items()}
    assert len(cert["d8_deleted"])==54
    for u,v in cert["d8_deleted"]:g8.remove_edge(u,v)
    g8.check(8,27)
    print("ALL SPHERE EMBEDDINGS AND UNIFORM PLANAR GADGETS VERIFIED")

if __name__=="__main__":main()
