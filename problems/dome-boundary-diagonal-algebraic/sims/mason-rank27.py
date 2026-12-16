#!/usr/bin/env python3
"""Exact independent rank certificate for the canonical Mason framework.
No third-party dependencies. Evaluate at both roots of T^4-2 in F_7.
Each nonzero determinant proves a nonzero real determinant by reduction.
"""
from itertools import product, combinations

P=7

def model(t, bits):
    assert pow(t,4,P)==2
    h=pow(t*t,-1,P); v=pow(t,-1,P); half=pow(2,-1,P)
    base=[((2*x-1)*half%P,(2*y-1)*half%P,z)
          for x,y,z in product(range(2),repeat=3)]
    vertices=list(base)
    faces=[]
    k=0
    for axis in range(3):
        for side in (-1,1):
            if axis==2 and side==-1: continue
            coord=side*half%P if axis<2 else 1
            inds=[i for i in range(8) if base[i][axis]==coord]
            a=len(vertices)
            q=[sum(base[i][c] for i in inds)*pow(4,-1,P)%P for c in range(3)]
            q[axis]=(q[axis]+bits[k]*side*h)%P
            k+=1
            vertices.append(tuple(q))
            for i,j in combinations(inds,2):
                if sum((base[i][c]-base[j][c])**2 for c in range(3))%P==1:
                    faces.append((a,i,j))
    bottom=[0,4,6,2]
    for b in range(4):
        i,j=bottom[b],bottom[(b+1)%4]
        vertices.append(tuple((base[i][c]+base[j][c])*h%P for c in range(2))+(-v%P,))
        a=13+b
        faces.extend([(i,j,a),(j,a,13+(b+1)%4),(17,a,13+(b+1)%4)])
    vertices.append((0,0,(-v-bits[-1]*h)%P))
    E=sorted({tuple(sorted(e)) for f in faces for e in combinations(f,2)})
    assert len(vertices)==18 and len(faces)==32 and len(E)==48
    assert all(sum((vertices[i][c]-vertices[j][c])**2 for c in range(3))%P==1 for i,j in E)
    fixed=faces[0]
    free=[(i,c) for i in range(18) if i not in fixed for c in range(3)]
    E=[(i,j) for i,j in E if not(i in fixed and j in fixed)]
    M=[[((vertices[i][c]-vertices[j][c])*(int(q==i)-int(q==j)))%P
        for q,c in free] for i,j in E]
    assert len(M)==45 and all(len(row)==45 for row in M)
    return M

def determinant(M):
    M=[row[:] for row in M]; n=len(M); det=1
    for j in range(n):
        k=next((k for k in range(j,n) if M[k][j]%P),None)
        if k is None: return 0
        if k!=j: M[k],M[j]=M[j],M[k]; det=-det
        pivot=M[j][j]%P
        det=det*pivot%P
        inv=pow(pivot,-1,P)
        for i in range(j+1,n):
            c=M[i][j]*inv%P
            if c:
                for l in range(j,n): M[i][l]=(M[i][l]-c*M[j][l])%P
    return det%P

def main():
    certified=[0,0]
    for b in product((-1,1),repeat=6):
        ds=[determinant(model(t,b)) for t in (2,5)]
        assert any(ds),(b,ds)
        certified[0]+=bool(ds[0]); certified[1]+=bool(ds[1])
    print("All 64 apex signs certified; nonzero determinants by root:",certified)
    print("All-outward determinant residues:",[determinant(model(t,(1,)*6)) for t in (2,5)])

if __name__=="__main__": main()
