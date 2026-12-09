"""Construct a strict limited augmentation attaining the general bound for m>=30."""
from itertools import combinations

def build(m):
    k,r=divmod(m+2,8)
    assert k>=4 or (k==3 and r%2==0)
    a=2*k
    sA=k-3-(r%2);sB=k-3+(r%2)
    b=3*k-1+(r+1)//2;c=3*k-1+r//2
    S,T,U=15,22,25
    base=[];occ=[];types=[]
    def row(B,O):base.append(B);occ.append(O);types.append(O)
    for j,l in combinations(range(4),2):row((1<<j)|(1<<l),S)
    for _ in range(sA):row(1,S)
    for _ in range(sB):row(2,S)
    for j in [1,2]:row((1<<j)|16,T)
    for _ in range(b-2):row(2,T)
    for j in [0,3]:row((1<<j)|16,U)
    for _ in range(c-2):row(1,U)
    assert len(base)==m and len([x for x in types if x==S])==a
    def cells(O,C):return [5*i+j for i,(B,X) in enumerate(zip(base,occ)) if X==O for j in C if (X>>j&1) and not(B>>j&1)]
    SA,SB=cells(S,[0,3]),cells(S,[1,2]);T4,U4=cells(T,[4]),cells(U,[4]);TB,UA=cells(T,[1,2]),cells(U,[0,3]);E=[]
    assert len(SA)<=len(T4) and len(SB)<=len(U4)
    E.extend(zip(SA,T4));E.extend(zip(SB,U4));T4=T4[len(SA):];U4=U4[len(SB):]
    assert len(T4)<=len(UA) and len(U4)<=len(TB)
    E.extend(zip(T4,UA));E.extend(zip(TB,U4));UA=UA[len(T4):];TB=TB[len(U4):]
    assert len(TB)==len(UA);E.extend(zip(TB,UA))
    return base,occ,E

def verify(m):
    base,occ,E=build(m);H={5*i+j for i,(B,S) in enumerate(zip(base,occ)) for j in range(5) if S>>j&1 and not B>>j&1}
    assert sum(x.bit_count() for x in base)==m+10
    assert all((a&b).bit_count()<=1 for a,b in combinations(base,2))
    A=[x for p in E for x in p];assert len(A)==len(set(A)) and set(A)==H
    assert len(E)==m-5+(m+2)//8
    for a,b in E:
        i,j=divmod(a,5);p,q=divmod(b,5)
        assert i!=p and j!=q
        assert not(occ[i]>>q&1 and occ[p]>>j&1)
        for l in range(5):
            if l in (j,q) or not (occ[i]>>l&1 and occ[p]>>l&1):continue
            mask=(1<<j)|(1<<q)|(1<<l)
            assert all(k in (i,p) or X&mask!=mask for k,X in enumerate(occ))
    return len(E)

if __name__=='__main__':
    for m in [22,24,26,28,*range(30,201)]:verify(m)
    print('verified explicit witness for 22,24,26,28 and every 30..200')
