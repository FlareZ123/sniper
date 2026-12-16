from itertools import combinations,product
from collections import Counter
from functools import lru_cache

# Coordinates in H path A: 0...a-1, path B: a...a+b-1.
# Full K indexes shift H by four, marks 0..3.
def bits(mask):
    while mask:
        x=mask&-mask;yield x.bit_length()-1;mask-=x

def maskset(xs):
    z=0
    for x in xs:z|=1<<x
    return z

def connected(adj,s):
    if not s:return False
    seen=s&-s;todo=seen
    while todo:
        x=todo&-todo;todo-=x
        nxt=adj[x.bit_length()-1]&s&~seen
        seen|=nxt;todo|=nxt
    return seen==s

def graph(a,b,am,bm,w3a,w3b,ar,cr):
    n=4+a+b;adj=[0]*n
    def edge(u,v):adj[u]|=1<<v;adj[v]|=1<<u
    for i in range(3):edge(i,i+1)
    for i in range(a-1):edge(4+i,5+i)
    for i in range(b-1):edge(4+a+i,5+a+i)
    for i in range(3):
        if am>>i&1:edge(i,4)
        if bm>>i&1:edge(i,4+a)
    if w3a is not None:edge(3,4+w3a)
    for i in w3b:edge(3,4+a+i)
    roots=[1|(1<<(4+ar)),8|(1<<(4+a-1))|(1<<(4+a+b-1)),1|maskset(4+a+i for i in cr)]
    # all core degrees, plus H degree contribution from roots
    if any(adj[i].bit_count()+sum(bool(r>>i&1) for r in roots)>5 for i in range(n)):return None
    return adj,roots

def generate():
    for a,b in product(range(1,5),range(2,11)):
      # all 0,1,2 neighbors at the near endpoint; both branches have at least one.
      for am,bm in product(range(1,8),repeat=2):
        if (am&1)+(bm&1)>2:continue
        for w3a in (None,0,a-1) if a>1 else (None,0):
          wa={0} if am&6 else set()
          if w3a is not None:wa.add(w3a)
          if len(wa)!=1:continue
          ar=a-1-next(iter(wa)) # far relative to root, endpoints of A
          # enumerate w3b, build W_B and use exact fan classification
          for k in range(1,4-(w3a is not None)) if not (bm&6) else range(0,4-(w3a is not None)):
            for w3b in combinations(range(b),k):
              wb=set(w3b)|({0} if bm&6 else set())
              if not wb:continue
              cs=set()
              if wb=={0,b-1}:
                cs.update((i,) for i in range(1,b-1))
                cs.update((i,i+1) for i in range(b-1))
              if (len(wb)==1 and 0<min(wb)<b-1) or (len(wb)==2 and max(wb)-min(wb)==1):
                cs.add((0,b-1))
              for cr in sorted(cs):
                anchors=sorted({0,b-1,*w3b,*cr})
                if any(j-i>3 for i,j in zip(anchors,anchors[1:])):continue
                g=graph(a,b,am,bm,w3a,w3b,ar,cr)
                if g is not None:yield (a,b,am,bm,w3a,w3b,ar,cr),g

def good(adj,roots,s):return all(s&r for r in roots) and connected(adj,s)

def small(adj,roots):
    n=len(adj)
    # every connected transversal of <=3 vertices contains a neighbor of b
    for k in range(1,4):
        for c in combinations(range(n),k):
            s=maskset(c)
            if good(adj,roots,s):return True
    return False

def coarse_disjoint(adj,roots,a,b):
    # Contract each full H component; preserves connectedness/root-hit of lifted partitions.
    blocks=[1<<i for i in range(4)]+[((1<<a)-1)<<4,((1<<b)-1)<<(4+a)]
    cadj=[0]*6;croots=[0]*3
    for i,m in enumerate(blocks):
        ne=0
        for u in bits(m):ne|=adj[u]
        for j,t in enumerate(blocks):
            if j!=i and ne&t:cadj[i]|=1<<j
        for j,r in enumerate(roots):
            if m&r:croots[j]|=1<<i
    return any(good(cadj,croots,s) and good(cadj,croots,63^s) for s in range(1,63,2))

def exact_disjoint(adj,roots):
    allm=(1<<len(adj))-1
    # any two disjoint connected transversals extend to a connected partition
    for s in range(1,allm,2):
        if good(adj,roots,s) and good(adj,roots,allm^s):return True
    return False

def rel(adj,roots):
    n=len(adj);h=n-4;allm=(1<<n)-1
    H=[[] for _ in range(4)];V=[];M=[]
    for p in range(4):
        for u,v in combinations(range(h),2):
            if good(adj,roots,allm^((1<<p)|(1<<(4+u))|(1<<(4+v)))):H[p].append((u,v))
    for p,q in combinations(range(4),2):
        for u in range(h):
            if good(adj,roots,allm^((1<<p)|(1<<q)|(1<<(4+u)))):V.append((p,q,u))
    for p,q,r in combinations(range(4),3):
        if good(adj,roots,allm^((1<<p)|(1<<q)|(1<<r))):M.append((p,q,r))
    return H,V,M

C=list(combinations(range(4),2));CI={e:i for i,e in enumerate(C)}
def test_rel(H,V,M,h):
    # Gamma edge list with projected color bit, marked graph and vertex links.
    states=set();G=[];marked=set();colors=set();links=[set() for _ in range(4)]
    def add_link(p,u,v):links[p].add((u,v))
    for p,es in enumerate(H):
        for u,v in es:
            x=p*h+u;y=p*h+v;states.update((x,y));G.append((x,y,0));marked.add(p);add_link(p,4+u,4+v)
    for p,q,u in V:
        x=p*h+u;y=q*h+u;states.update((x,y));z=1<<CI[p,q];G.append((x,y,z));marked.update((p,q));colors.add((p,q));add_link(p,q,4+u);add_link(q,p,4+u)
    for p,q,r in M:
        marked.update((p,q,r));colors.update(((p,q),(p,r),(q,r)));add_link(p,q,r);add_link(q,p,r);add_link(r,p,q)
    # compute connectivity of T and Gamma
    def components(verts,edges):
        adj={v:set() for v in verts}
        for u,v in edges:adj[u].add(v);adj[v].add(u)
        comps=[]
        while adj:
            st=next(iter(adj));todo=[st];s=set()
            while todo:
                u=todo.pop()
                if u not in adj:continue
                s.add(u);todo.extend(adj.pop(u))
            comps.append(s)
        return comps
    TC=components(marked,colors);GC=components(states,[(u,v) for u,v,c in G]);Hcontact={p*h+u for p,es in enumerate(H) for u,v in es}
    for mc in TC:
        gg=[g for g in GC if next(iter(g))//h in mc]
        if len(gg)!=1 or not (gg[0]&Hcontact):return 'incidence'
    for p in marked:
        verts={v for v in marked if tuple(sorted((v,p))) in colors}|{4+u for u in range(h) if p*h+u in states}
        if len(components(verts,links[p]))!=1:return 'link'
    # F2 color-space rank via spanning forest potentials and fundamental cycles.
    adjg={v:[] for v in states}
    for u,v,c in G:adjg[u].append((v,c));adjg[v].append((u,c))
    pot={};basis={}
    def add(z):
        while z:
            j=z.bit_length()-1
            if j in basis:z^=basis[j]
            else:basis[j]=z;return
    for u in states:
        if u in pot:continue
        pot[u]=0;todo=[u]
        while todo:
            x=todo.pop()
            for y,c in adjg[x]:
                z=pot[x]^c
                if y in pot:add(z^pot[y])
                else:pot[y]=z;todo.append(y)
    for p,q,r in M:add((1<<CI[p,q])|(1<<CI[p,r])|(1<<CI[q,r]))
    if len(basis)!=len(colors)-len(marked)+len(TC):return 'rank'
    # exact relative shelling on introduced marks, active marked colors and mixed states
    allP=maskset(marked);allC=maskset(CI[e] for e in colors);allS=maskset(states)
    triangles=[]
    for p,es in enumerate(H):
        for u,v in es:triangles.append((1<<p,0,maskset((p*h+u,p*h+v)),0,p*h+u,p*h+v))
    for p,q,u in V:triangles.append((maskset((p,q)),1<<CI[p,q],maskset((p*h+u,q*h+u)),1,p*h+u,q*h+u))
    for p,q,r in M:triangles.append((maskset((p,q,r)),maskset((CI[p,q],CI[p,r],CI[q,r])),0,2,0,0))
    def legal(P,C,S,t):
        p,c,s,ty,x,y=t;old=(P&p).bit_count();nmc=(S&s).bit_count();ncc=(C&c).bit_count()
        if ty==0:return old==0 or nmc>=1
        if ty==1:return (old==1 and nmc>=1) or (old==2 and (nmc==2 or (ncc and nmc>=1)))
        return (old==2 and ncc>=1) or (old==3 and ncc>=2)
    @lru_cache(None)
    def search(P,C,S):
        while True:
            old=(C,S)
            for t in triangles:
                p,c,s,*_=t
                if p&~P==0 and (c&~C or s&~S) and legal(P,C,S,t):C|=c;S|=s
            if (C,S)==old:break
        if (P,C,S)==(allP,allC,allS):return True
        for t in triangles:
            p,c,s,*_=t
            if p&~P and legal(P,C,S,t) and search(P|p,C|c,S|s):return True
        return False
    return 'shell' if search(0,0,0) else 'unresolved'

def main():
    c=Counter();unresolved=[]
    for params,(adj,roots) in generate():
        c['generated']+=1
        a,b,*_=params
        if small(adj,roots):c['small']+=1;continue
        if coarse_disjoint(adj,roots,a,b):c['coarse_disjoint']+=1;continue
        H,V,M=rel(adj,roots)
        out=test_rel(H,V,M,a+b);c[out]+=1
        if out=='unresolved':
            if exact_disjoint(adj,roots):c['exact_disjoint']+=1;continue
            unresolved.append(params);print('UNRESOLVED',params,flush=True)
    print(dict(c));print('residue',len(unresolved))

if __name__=='__main__':main()
