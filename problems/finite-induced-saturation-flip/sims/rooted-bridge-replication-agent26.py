from itertools import combinations

def graph(n, edges):
    E = {tuple(sorted(e)) for e in edges}
    return n,E

def path(G,X):
    n,E=G
    k=len(X)
    if k==1:return True
    d={i:0 for i in X}
    for i,j in combinations(X,2):
        if tuple(sorted((i,j))) in E:d[i]+=1;d[j]+=1
    if sorted(d.values())!=[1,1]+[2]*(k-2):return False
    seen={X[0]}; work=[X[0]]
    while work:
        x=work.pop()
        for y in X:
            if y not in seen and tuple(sorted((x,y))) in E:
                seen.add(y);work.append(y)
    return len(seen)==k

def rootpath(G,x,k):
    n,E=G
    for Y in combinations([i for i in range(n) if i!=x],k-1):
        X=(x,)+Y
        if path(G,X) and (k==1 or sum(tuple(sorted((x,j))) in E for j in Y)==1):return X
    return None

def bull(G,X):
    n,E=G
    d={i:0 for i in X}
    for i,j in combinations(X,2):
        if tuple(sorted((i,j))) in E:d[i]+=1;d[j]+=1
    if sorted(d.values())!=[1,1,2,3,3]:return False
    tri=tuple(i for i in X if d[i]>=2)
    return all(tuple(sorted(e)) in E for e in combinations(tri,2))

S5=graph(12,[(0,2),(0,3),(0,4),(0,9),(0,10),(0,6),
(1,3),(1,4),(1,7),(1,9),(1,10),(1,11),
(2,4),(2,5),(2,7),(2,10),(2,11),
(3,5),(3,7),(3,8),(3,11),
(4,7),(4,8),(4,9),
(5,7),(5,8),(5,9),(5,10),
(7,6),(8,10),(8,11),(8,6),(9,11),(9,6),(10,6),(11,6)])
pairs=list(combinations(range(6),2))
S6=graph(15,[(i,j) for i,j in combinations(range(15),2) if not set(pairs[i])&set(pairs[j])])
for t,G in [(5,S5),(6,S6)]:
    n,E=G; all_t=list(combinations(range(n),t))
    assert not any(path(G,X) for X in all_t)
    for e in combinations(range(n),2):
        E2=E^{e}
        assert any(set(e)<=set(X) and path((n,E2),X) for X in all_t),e
    for x in range(n):assert rootpath(G,x,t//2) and rootpath(G,x,t-t//2)
    print(t,'toggles',n*(n-1)//2,'root tests',2*n, 'P_(t-1)',rootpath(G,0,t-1),'bull',next(X for X in combinations(range(n),5) if bull(G,X)))
    assert rootpath(G,0,t-1)
    assert any(bull(G,X) for X in combinations(range(n),5))
