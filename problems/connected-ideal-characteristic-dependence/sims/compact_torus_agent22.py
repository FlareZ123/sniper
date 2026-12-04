from itertools import combinations

def compact(m=5):
    B=[('B',i) for i in range(m)]
    T=[('T',i) for i in range(2*m)]
    U=[('U',i) for i in range(m)]
    V=[('V',i) for i in range(m)]
    W=[('W',i) for i in range(m)]
    F=[]
    def tri(*s): F.append(tuple(sorted(s)))
    for i in range(2*m):
        j=i%m; k=(i+1)%(2*m)
        tri(T[i],T[k],B[j]);tri(T[k],B[j],B[(j+1)%m])
    for j in range(m):
        i=2*j;k=(i+2)%(2*m)
        tri(T[i],T[i+1],U[j]);tri(T[i+1],T[k],U[j]);tri(T[k],U[j],U[(j+1)%m])
    for A,C in [(U,V),(V,W),(W,B)]:
        for i in range(m):
            j=(i+1)%m
            tri(A[i],A[j],C[i]);tri(A[j],C[i],C[j])
    vertices=sorted(B+T+U+V+W)
    assert len(set(F))==len(F)
    F=set(F)
    E={tuple(sorted(e)) for f in F for e in combinations(f,2)}
    N={v:set() for v in vertices}
    for a,b in E: N[a].add(b);N[b].add(a)
    squares=[]
    for a,b in combinations(vertices,2):
        if b not in N[a]:
            for x,y in combinations(N[a]&N[b],2):
                if y not in N[x]: squares.append((a,x,b,y))
    missing_tri=[];tetra=[]
    for a,b,c in combinations(vertices,3):
        if b in N[a] and c in N[a] and c in N[b]:
            if (a,b,c) not in F: missing_tri.append((a,b,c))
            for d in N[a]&N[b]&N[c]:
                if d>c: tetra.append((a,b,c,d))
    D={f:{} for f in F}
    for f in F:
        for i in range(3):D[f][f[:i]+f[i+1:]]=(-1)**i
    rank=0
    while D:
        pivot=next(((f,e,a) for f,col in D.items() for e,a in col.items() if abs(a)==1),None)
        if pivot is None:break
        f,e,a=pivot; col=D.pop(f);rank+=1
        for g in D:
            if e in D[g]:
                s=D[g][e]*a
                for h,b in col.items():
                    D[g][h]=D[g].get(h,0)-s*b
                    if not D[g][h]:del D[g][h]
    print(m,len(vertices),len(E),len(F),'sq',len(squares),'missing triangles',len(missing_tri),'tetra',len(tetra),'unitrank',rank,'left',len(D))
    assert not squares and not missing_tri and not tetra and rank==len(F)
    assert (len(vertices),len(E),len(F))==(6*m,19*m,13*m)
    return vertices,E,F
if __name__=='__main__':
    for m in range(5,16):compact(m)
