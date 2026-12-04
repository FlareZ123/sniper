#!/usr/bin/env python3
"""Independent all-integer checker: original 162-vertex and direct 30-vertex DRS witnesses."""
from itertools import combinations

def original_faces():
    B=[('b',j) for j in range(3)]
    T=[('t',i) for i in range(6)]
    U=[('u',i) for i in range(6)]
    F=[]
    for i in range(6):
        j=i%3;k=(i+1)%6
        F.extend([(T[i],T[k],B[j]),(T[k],B[j],B[(j+1)%3]),
                  (T[i],T[k],U[i]),(T[k],U[i],U[k])])
    for j in range(3):
        i=2*j;k=(i+2)%6
        F.extend([(U[i],U[i+1],B[j]),(U[i+1],U[k],B[j]),(U[k],B[j],B[(j+1)%3])])
    return {tuple(sorted(t)) for t in F}

def subdivide(F):
    S=set()
    for f in sorted(F):
        v,w,z=f
        b=[('e',tuple(sorted((z,v)))),('v',v),
           ('e',tuple(sorted((v,w)))),('v',w),
           ('e',tuple(sorted((w,z)))),('v',z)]
        d=[('d',(f,i)) for i in range(3)]
        S.add(tuple(d))
        for i in range(3):
            S.update(tuple(sorted(t)) for t in [
                (b[2*i],b[2*i+1],d[i]),(b[2*i+1],b[(2*i+2)%6],d[i]),
                (b[(2*i+2)%6],d[i],d[(i+1)%3])])
    return {tuple(sorted(t)) for t in S}

def direct_faces():
    B=[('b',j) for j in range(5)]
    A=[('a',i) for i in range(10)]
    C=[('c',j) for j in range(5)]
    D=[('d',j) for j in range(5)]
    E=[('e',j) for j in range(5)]
    F=[]
    for i in range(10):
        F.extend([(A[i],A[(i+1)%10],B[(i+1)%5]),(A[i],B[i%5],B[(i+1)%5])])
    for j in range(5):
        for h in range(2):
            i=(2*j+h)%10
            F.append((C[j],A[i],A[(i+1)%10]))
        F.append((C[j],C[(j+1)%5],A[(2*j+2)%10]))
    for X,Y in [(C,D),(D,E),(E,B)]:
        for i in range(5):
            j=(i+1)%5
            F.extend([(X[i],X[j],Y[j]),(X[i],Y[i],Y[j])])
    return {tuple(sorted(t)) for t in F}

def checks(F):
    F=sorted(tuple(sorted(t)) for t in F)
    H={}
    for t in F:
        for a,b in combinations(t,2):
            H.setdefault(a,set()).add(b);H.setdefault(b,set()).add(a)
    V=sorted(H)
    E=[(a,b) for a,b in combinations(V,2) if b in H[a]]
    assert {tuple(sorted((a,b,c))) for a,b in E for c in H[a]&H[b]}==set(F)
    assert all(not(H[a]&H[b]&H[c]) for a,b,c in F)
    assert all(d in H[c] for a,b in combinations(V,2) if b not in H[a]
               for c,d in combinations(H[a]&H[b],2))
    M={e:{} for e in E}
    for j,(a,b,c) in enumerate(F):
        for e,v in [((b,c),1),((a,c),-1),((a,b),1)]:
            M[e][j]=v
    # Fixed lexicographic column order. Unimodular row operations over Z:
    # each pivot +/-1 proves that column independence holds over every field.
    for j in range(len(F)):
        e=next(e for e,row in M.items() if abs(row.get(j,0))==1)
        p=M.pop(e);sign=p[j]
        for row in M.values():
            k=row.get(j,0)*sign
            if k:
                for c,v in p.items():
                    val=row.get(c,0)-k*v
                    if val:row[c]=val
                    else:row.pop(c,None)
        assert all(j not in row for row in M.values())
    return len(V),len(E),len(F)

if __name__=='__main__':
    a=checks(subdivide(original_faces()))
    b=checks(direct_faces())
    assert a==(162,492,330)
    assert b==(30,95,65)
    print("Agent37 independent",a,"330 integer unit pivots PASS")
    print("Agent5 direct",b,"65 integer unit pivots PASS")
