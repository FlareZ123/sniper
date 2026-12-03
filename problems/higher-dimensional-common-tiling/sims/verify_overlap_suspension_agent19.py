"""Exact standard-library check of Agent19's common domino suspension."""
ROWS=((0,1,3,4),(0,1,2,3,4,5),(1,2,4,5),(1,2,3,4,5,6),(2,3,5,6))
A={(x,y) for x,row in enumerate(ROWS) for y in row}
def shift(A,v):
    return {tuple(a+b for a,b in zip(p,v)) for p in A}
def dominoes(A,v):
    remaining=set(A); result=[]
    for p in sorted(A,key=lambda p:sum(a*b for a,b in zip(p,v))):
        if p not in remaining: continue
        q=tuple(a+b for a,b in zip(p,v))
        assert q in remaining,(v,p,q)
        remaining.remove(p);remaining.remove(q);result.append((p,q))
    assert not remaining and 2*len(result)==len(A)
    return result

def suspension(A,w):
    w2=tuple(2*a for a in w);w3=tuple(3*a for a in w)
    assert A and not A & shift(A,w2)
    U=A | shift(A,w2)
    V=shift(U,w)
    assert shift(A,w)<=U and shift(A,w2)<=V
    B={(*p,z) for z,C in enumerate([A,U,V,V,shift(A,w2)]) for p in C}
    assert len(B)==8*len(A)
    return B

if __name__=='__main__':
    assert len(A)==24
    for v in [(1,0),(0,1),(1,1),(0,3)]:
        assert len(dominoes(A,v))==12
    B=suspension(A,(0,3))
    counts=[len(dominoes(B,v)) for v in [(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,3,1)]]
    assert counts==[96]*5
    assert [sum(p[-1]==z for p in B) for z in range(5)]==[24,48,48,48,24]
    print('Planar base: 24 points, four 12-domino matchings PASS')
    print('3D common figure (1,3): 192 points, five 96-domino matchings PASS')
