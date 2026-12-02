#!/usr/bin/env python3
"""Exact GF(2) symmetric sign-lift space of an involution quotient.
Example: python polarity_quotient_lifts_agent3.py 3 5 7 --kind both
For odd prime r, works over F_(r^2) = F_r[t]/(t^2-delta).
"""
import argparse, collections, json, time
import numpy as np


def chart(r, kind, verify_determinant=False):
    q = r*r
    delta = next(x for x in range(2,r) if pow(x,(r-1)//2,r) == r-1)
    nums = np.arange(q, dtype=np.int64)
    a,b = nums%r,nums//r
    add=((a[:,None]+a)%r)+r*((b[:,None]+b)%r)
    mul=((a[:,None]*a+delta*b[:,None]*b)%r)+r*((a[:,None]*b+b[:,None]*a)%r)
    conj=a+r*((-b)%r)
    inv=np.zeros(q,dtype=np.int64)
    for i in range(1,q): inv[i]=np.flatnonzero(mul[i]==1)[0]
    pts=np.array([(1,x,y) for x in range(q) for y in range(q)]+[(0,1,y) for y in range(q)]+[(0,0,1)],dtype=np.int64)
    def normalize(x):
        fst=x[np.arange(len(x)),np.argmax(x!=0,axis=1)]
        return mul[x, inv[fst,None]]
    if kind=='baer': image=conj[pts]
    elif kind=='homology':
        image=pts.copy(); image[:,0]=mul[r-1,image[:,0]]; image=normalize(image)
    else: raise ValueError(kind)
    def code(x): return x[:,0]*q*q+x[:,1]*q+x[:,2]
    ix={int(c):i for i,c in enumerate(code(pts))}
    tau=np.array([ix[int(c)] for c in code(image)])
    assert np.array_equal(tau[tau],np.arange(len(pts)))
    reps=np.flatnonzero(np.arange(len(pts))<tau)
    fixed=np.flatnonzero(np.arange(len(pts))==tau)
    def orth(X,Y):
        z=mul[X[:,None,0],Y[None,:,0]]
        for k in (1,2): z=add[z,mul[X[:,None,k],Y[None,:,k]]]
        return z==0
    D=orth(pts[reps],pts[reps]); E=orth(pts[reps],pts[tau[reps]])
    assert not np.any(D&E)
    H=D|E; assert np.array_equal(H,H.T) and np.array_equal(D,D.T)
    assert np.all(H.sum(axis=1)==q)
    R=orth(pts[reps],pts[fixed]); assert np.all(R.sum(axis=1)==1)
    colors=np.argmax(R,axis=1)
    adj=[np.flatnonzero(row).tolist() for row in H]
    loops=np.flatnonzero(np.diag(H)).tolist()
    signs=np.diag(D)
    fixed_abs=int(np.trace(orth(pts[fixed],pts[fixed])))
    a0=fixed_abs+2*int(np.sum(signs)); a1=fixed_abs+2*(len(loops)-int(np.sum(signs)))
    assert a0==q+1
    if kind=='baer': assert a1==r**3+1
    if kind=='homology': assert a1==q+1
    if verify_determinant and kind=='baer':
        normals=np.cross(pts[reps]%r,pts[reps]//r)%r
        det=normals@normals.T%r
        assert np.all(det[H]!=0)
        ns=np.array([i!=0 and pow(i,(r-1)//2,r)==r-1 for i in range(r)])
        flip=ns[det] ^ ((r%4==3)&~D)
        switched=(D^flip)&H
        S=2*switched.astype(np.int64)-H.astype(np.int64)
        for i,row in enumerate(adj):
            v=S[i,row]@S[row,:]
            assert v[i]==q and np.count_nonzero(v)==1,(r,i)
        a2=fixed_abs+2*int(np.trace(switched));a3=a0+a1-a2
        assert sorted([a0,a1,a2,a3])==[q+1,(r**3+r+2)//2,(r**3+2*q-r+2)//2,r**3+1]
        print(r, 'determinant-switch counts',sorted([a0,a1,a2,a3]),flush=True)
    return adj,colors,loops,signs,fixed_abs,a0,a1,len(fixed)


def triangle_classes(adj,loops,signs):
    n=len(adj); A=[set(x) for x in adj]
    nodes={}; parent=[]; size=[]
    def node(key):
        if key not in nodes: nodes[key]=len(parent);parent.append(len(parent));size.append(1)
        return nodes[key]
    def root(x):
        while parent[x]!=x:parent[x]=parent[parent[x]];x=parent[x]
        return x
    def merge(a,b):
        a,b=root(a),root(b)
        if a==b:return
        if size[a]<size[b]:a,b=b,a
        parent[b]=a;size[a]+=size[b]
    def tri(a,b,c):
        if c==a:return (a,)
        if c==b:return (b,)
        return tuple(sorted((a,b,c)))
    for i in loops:node((i,))
    for i in range(n):
        for j in adj[i]:
            if i>=j:continue
            cs=A[i]&A[j]
            if not cs:continue
            assert len(cs)==2
            u,v=cs
            merge(node(tri(i,j,u)),node(tri(i,j,v)))
    groups=collections.defaultdict(list)
    for i in loops:groups[root(node((i,)))].append(i)
    return dict(triangle_classes=len({root(i) for i in range(len(parent))}),
                loop_triangle_classes=sorted(((len(v),int(sum(signs[i] for i in v))) for v in groups.values()),reverse=True))


def loop_parity_nullity(adj, loops, component=None):
    if component is None:
        component={x:i for i,x in enumerate(loops)}
    k=len(set(component.values()))
    piv={}
    for i,row in enumerate(adj):
        x=0
        for j in row:
            if j in component:
                x ^= 1 << component[j]
        if i in component:
            x ^= 1 << component[i]
        while x:
            p=x.bit_length()-1
            if p in piv:
                x ^= piv[p]
            else:
                piv[p]=x
                break
    return k-len(piv)


def analyze(r,kind,skip_elimination=False,verify_determinant=False):
    start=time.monotonic()
    adj,colors,loops,signs,fixed_abs,a0,a1,nfixed=chart(r,kind,verify_determinant)
    n=len(adj); loopset=set(loops)
    unseen=loopset.copy(); comps=[]
    while unseen:
        todo=[unseen.pop()]; comp=[]
        while todo:
            u=todo.pop(); comp.append(u)
            for v in adj[u]:
                if v in unseen: unseen.remove(v); todo.append(v)
        comps.append(comp)
    out=dict(r=r,kind=kind,n_orbits=n,n_fixed=nfixed,loops=len(loops),a_original=a0,a_twist=a1,loop_components=len(comps),loop_component_sizes=sorted(map(len,comps),reverse=True)[:30])
    comp={i:k for k,c in enumerate(comps) for i in c}
    out.update(loop_parity_nullity=loop_parity_nullity(adj,loops),
               collapsed_loop_parity_nullity=loop_parity_nullity(adj,loops,comp))
    if skip_elimination: return out
    out.update(triangle_classes(adj,loops,signs))
    # Gauge fix a spanning forest: flip at a vertex relabels its two points.
    visited=set(); tree=set()
    for root in range(n):
        if root in visited:continue
        todo=[root];visited.add(root)
        while todo:
            i=todo.pop()
            for j in adj[i]:
                if j not in visited:
                    tree.add((min(i,j),max(i,j)));visited.add(j);todo.append(j)
    edges={}
    for i in range(n):
        for j in adj[i]:
            if i<=j and (i,j) not in tree:edges[i,j]=len(edges)
    m=len(edges); piv={}; equations=0
    def edge(i,j):return edges.get((min(i,j),max(i,j)),-1)
    def bit(i,j):
        k=edge(i,j);return 0 if k<0 else 1<<k
    for i in range(n):
        prev={}; done=set()
        for k in adj[i]:
            bi=bit(i,k)
            for j in adj[k]:
                if j<=i:continue
                if j not in prev:
                    assert j not in done
                    prev[j]=k;continue
                l=prev.pop(j);done.add(j)
                assert colors[i]!=colors[j]
                # The two signed products must be opposite; homogeneous difference is zero.
                x=bi^bit(k,j)^bit(i,l)^bit(l,j);equations+=1
                while x:
                    p=x.bit_length()-1
                    if p in piv:x^=piv[p]
                    else:piv[p]=x;break
        assert not prev
        assert len(done)==sum(colors[i]!=colors[j] for j in range(i+1,n))
    # Each edge-flip variable as a linear functional of the free variables.
    forms=[]; free=0
    for i in range(m):
        if i not in piv:
            forms.append(1<<free);free+=1
        else:
            x=piv[i]^(1<<i);v=0
            while x:
                k=x.bit_length()-1;x^=1<<k;v^=forms[k]
            forms.append(v)
    ls=[forms[edge(i,i)] for i in loops]
    basis={}
    for x in ls:
        while x:
            p=x.bit_length()-1
            if p in basis:x^=basis[p]
            else:basis[p]=x;break
    out.update(edge_vars=m,rank=len(piv),free_dim=free,loop_rank=len(basis),equations=equations)
    # Enumerate image on loops, not full kernel. Pivot columns span the image.
    if len(basis)<=20:
        cols=[sum(((x>>k)&1)<<i for i,x in enumerate(ls)) for k in basis]
        v0=sum(int(signs[i])<<j for j,i in enumerate(loops))
        patterns=[0]
        for v in cols:patterns += [x^v for x in patterns]
        assert len(set(patterns))==1<<len(basis)
        counts={}
        for x in patterns:
            a=fixed_abs+2*(v0^x).bit_count();counts[a]=counts.get(a,0)+1
            assert a>=r*r+1 and (a-r*r-1)%(2*r)==0
        out['absolute_counts']={str(a):counts[a] for a in sorted(counts)}
    out['seconds']=round(time.monotonic()-start,3)
    return out


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('r',nargs='+',type=int);p.add_argument('--kind',choices=['baer','homology','both'],default='both');p.add_argument('--skip-elimination',action='store_true');p.add_argument('--determinant',action='store_true');a=p.parse_args()
    for r in a.r:
        if r<3 or r%2==0 or any(r%d==0 for d in range(3,int(r**0.5)+1,2)):p.error('r must be an odd prime')
        for kind in (['baer','homology'] if a.kind=='both' else [a.kind]):
            print(json.dumps(analyze(r,kind,a.skip_elimination,a.determinant)),flush=True)
