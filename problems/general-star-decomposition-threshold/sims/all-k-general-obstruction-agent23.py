"""Independent exact regression for the all-k obstruction (standard library)."""
def check_arithmetic(k):
    m=k*(k-1)-1
    reach=[False]*(m+k)
    reach[0]=True
    for s in range(1,len(reach)):
        reach[s]=(s>=k and reach[s-k]) or (s>=k+1 and reach[s-k-1])
    count=0
    for r in range(m+1):
        if reach[r] and reach[r+1]:
            count+=1
            assert any(not reach[r+l] for l in range(2,k))
    assert count==(k-2)*(k-1)//2
    return count

def check_graph(k):
    m=k*(k-1)-1
    vertices=[]; edges=set()
    def add_vertex():
        v=len(vertices); vertices.append(set()); return v
    def edge(a,b):
        assert a!=b and b not in vertices[a] and a not in vertices[b]
        vertices[a].add(b); vertices[b].add(a); edges.add(tuple(sorted((a,b))))
    hubs=[[] for _ in range(k)]
    for i in range(k-1):
        a,b=add_vertex(),add_vertex(); edge(a,b)
        high=[a,b]
        for l in range(2,k):
            w=add_vertex(); hubs[l].append(w); high.append(w)
        for j in range(m):
            x=add_vertex()
            for v in high: edge(x,v)
    for l in range(2,k):
        for j in range(l):
            z=add_vertex()
            for w in hubs[l]: edge(z,w)
    assert len(vertices)==(k-1)*(k*k-1)+k*(k-1)//2-1
    assert len(edges)==(k-1)*(1+k*m+k*(k-1)//2-1)
    assert min(len(vertices[a])+len(vertices[b]) for a,b in edges)==k*k
    seen={0}; stack=[0]
    while stack:
        for v in vertices[stack.pop()]:
            if v not in seen: seen.add(v); stack.append(v)
    assert len(seen)==len(vertices)
    return len(vertices),len(edges)

if __name__=='__main__':
    c=sum(check_arithmetic(k) for k in range(3,201))
    nm=[check_graph(k) for k in range(3,21)]
    assert nm[0]==(18,36)
    print('arithmetic k=3..200, consecutive scores',c)
    print('graphs k=3..20',len(nm),'largest',nm[-1])
