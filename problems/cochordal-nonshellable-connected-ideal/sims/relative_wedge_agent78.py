from itertools import combinations

def construct():
    cycles = [[0,1,2,3,4,5], [0,6,7,8,9,10,11,12,13]]
    color = {v: i%3 for cycle in cycles for i,v in enumerate(cycle)}
    edges = [(a,b) for cycle in cycles for a,b in zip(cycle,cycle[1:]+cycle[:1])]
    H = range(3,3+len(edges))
    facets = set(combinations(H,3))
    for i,(a,b) in enumerate(edges,3): facets.add(tuple(sorted((color[a],color[b],i))))
    for v,c in color.items():
        inc = [i for i,e in enumerate(edges,3) if v in e]
        for i,j in zip(inc,inc[1:]): facets.add(tuple(sorted((c,i,j))))
    return sorted(facets),len(edges)+3

def connected(vertices, edges):
    vertices=set(vertices)
    if not vertices: return False
    s={next(iter(vertices))}
    while True:
        t=s|{v for a,b in edges for u,v in [(a,b),(b,a)] if u in s}
        if t==s: return t==vertices
        s=t

def rank_mod(columns,p):
    basis={}
    for c in columns:
        c=dict(c)
        while c:
            i=max(c); a=c[i]%p
            if not a: del c[i];continue
            if i not in basis:
                inv=pow(a,-1,p);basis[i]={j:b*inv%p for j,b in c.items() if b%p};break
            for j,b in basis[i].items():
                d=(c.get(j,0)-a*b)%p
                if d: c[j]=d
                elif j in c: del c[j]
    return len(basis)

def check():
    fs,n=construct(); E=sorted({e for f in fs for e in combinations(f,2)}); eid={e:i for i,e in enumerate(E)}
    assert connected(range(n), E)
    for v in range(n):
        le=[tuple(x for x in f if x!=v) for f in fs if v in f]
        assert connected({x for e in le for x in e},le)
    cols=[{eid[(a,b)]:1,eid[(b,c)]:1,eid[(a,c)]:-1} for a,b,c in fs]
    for p in (2,3,5,7,11): assert rank_mod(cols,p)==len(E)-n+1
    states=set(); horizontal=[]; vertical=[]
    for f in fs:
        roots=[i for i in f if i<3]; out=[i for i in f if i>=3]
        if len(roots)==1:
            i=roots[0]; a,b=out; horizontal.append(((i,a),(i,b)));states.update(horizontal[-1])
        elif len(roots)==2:
            i,j=roots; u=out[0];vertical.append(((i,u),(j,u)));states.update(vertical[-1])
    assert connected(states,horizontal+vertical)
    for i,j in combinations(range(3),2):
        omitted=[e for e in vertical if (e[0][0],e[1][0])==(i,j)]
        keep=horizontal+[e for e in vertical if e not in omitted]
        for a,b in omitted:
            reached={a}
            while True:
                nxt=reached|{v for x,y in keep for u,v in [(x,y),(y,x)] if u in reached}
                if nxt==reached: break
                reached=nxt
            assert b not in reached
    print('abstract wedge: vertices',n,'facets',len(fs),'edges',len(E),'states',len(states),'CM F2,F3,F5,F7,F11; exact relative obstruction PASS')

if __name__=='__main__': check()
