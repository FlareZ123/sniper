"""Independent exact replay for the 162- and 30-vertex mapping-torus witnesses."""
from itertools import combinations

def check(n, faces, expected_edges, expected_faces):
    faces={tuple(sorted(f)) for f in faces}
    assert len(faces)==expected_faces
    edges={e for f in faces for e in combinations(f,2)}
    assert len(edges)==expected_edges
    N=[set() for _ in range(n)]
    for a,b in edges:
        N[a].add(b); N[b].add(a)
    actual={(a,b,c) for a,b in edges for c in N[a]&N[b] if b<c}
    assert actual==faces
    assert not any(N[a]&N[b]&N[c] for a,b,c in faces)
    for a,b in combinations(range(n),2):
        if b not in N[a]:
            assert all(y in N[x] for x,y in combinations(N[a]&N[b],2))
    # Integer elementary row operations with unit pivots imply full rank over every field.
    row={e:{} for e in sorted(edges)}
    for j,(a,b,c) in enumerate(sorted(faces)):
        row[a,b][j]=1; row[b,c][j]=1; row[a,c][j]=-1
    rows=list(row.values()); rank=0
    for col in range(len(faces)):
        piv=next((i for i in range(rank,len(rows)) if abs(rows[i].get(col,0))==1),None)
        assert piv is not None, (rank,col)
        rows[rank],rows[piv]=rows[piv],rows[rank]
        if rows[rank][col]<0: rows[rank]={j:-v for j,v in rows[rank].items()}
        for i in range(rank+1,len(rows)):
            a=rows[i].get(col,0)
            if a:
                for j,b in rows[rank].items():
                    k=rows[i].get(j,0)-a*b
                    if k: rows[i][j]=k
                    else: rows[i].pop(j,None)
        rank+=1
    assert rank==len(faces)
    print("PASS:",n,len(edges),len(faces),"flag-no-square, unit-pivot rank",rank)

def original():
    B=lambda j:j%3
    T=lambda i:3+i%6
    U=lambda i:9+i%6
    facets=set()
    def add(a,b,c): facets.add(tuple(sorted((a,b,c))))
    for i in range(6):
        add(T(i),T(i+1),B(i)); add(T(i+1),B(i),B(i+1))
        add(T(i),T(i+1),U(i)); add(T(i+1),U(i),U(i+1))
    for j in range(3):
        add(U(2*j),U(2*j+1),B(j))
        add(U(2*j+1),U(2*j+2),B(j))
        add(U(2*j+2),B(j),B(j+1))
    old_edges=sorted({e for f in facets for e in combinations(f,2)})
    assert len(facets)==33 and len(old_edges)==48
    mid={e:i+15 for i,e in enumerate(old_edges)}
    M=lambda a,b:mid[tuple(sorted((a,b)))]
    faces=set()
    for k,(a,b,c) in enumerate(sorted(facets)):
        ring=[M(c,a),a,M(a,b),b,M(b,c),c]
        inner=[63+3*k+i for i in range(3)]
        faces.add(tuple(inner))
        for i in range(3):
            for f in [(ring[2*i],ring[2*i+1],inner[i]),
                      (ring[2*i+1],ring[(2*i+2)%6],inner[i]),
                      (ring[(2*i+2)%6],inner[i],inner[(i+1)%3])]:
                faces.add(tuple(sorted(f)))
    check(162,faces,492,330)

def smaller():
    sizes=[5,10,5,5,5]; off=[0,5,15,20,25]
    def v(l,i): return off[l]+i%sizes[l]
    B,A,C,D,E=[lambda i,l=l:v(l,i) for l in range(5)]
    T=[]
    for i in range(10):
        T += [(A(i),A(i+1),B(i+1)),(A(i),B(i+1),B(i))]
    for j in range(5):
        T += [(A(2*j),A(2*j+1),C(j)),(A(2*j+1),A(2*j+2),C(j)),
              (A(2*j+2),C(j+1),C(j))]
    for X,Y in [(C,D),(D,E),(E,B)]:
        for i in range(5):
            T += [(X(i),X(i+1),Y(i+1)),(X(i),Y(i+1),Y(i))]
    check(30,T,95,65)

if __name__=="__main__":
    original()
    smaller()
