"""Exact integer witness: a 30 x 30 ternary orthogonal matrix with all-one row."""
from itertools import combinations
E=list(combinations(range(6),2))
MASKS=[(1816,22531,2156,4867),(9336,19077,4880,10372),(1412,20513,9098,17524),(16682,3217,8486,2641),(6308,17985,17164,12434),(16594,6409,25121,6466),(17076,11337,4178,9221),(8888,17734,9346,6184),(2760,13345,5396,24650)]
def dec(p,n):
    assert p&n==0 and 0<=p<2**15 and 0<=n<2**15
    return [(p>>i&1)-(n>>i&1) for i in range(15)]
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def chi(a):
    a%=11
    return 0 if a==0 else (1 if a in {1,3,4,5,9} else -1)
def make():
    H=[[1]*12]+[[1]+[-1 if i==j else chi(i-j) for j in range(11)] for i in range(11)]
    assert all(dot(x,y)==(12 if i==j else 0) for i,x in enumerate(H) for j,y in enumerate(H))
    perm=sorted(range(12),key=lambda j:-H[1][j]); H=[[x[j] for j in perm] for x in H]
    assert H[1]==[1]*6+[-1]*6
    A=[[1]*30,[1]*15+[-1]*15]
    for r in H[2:]:
        assert sum(r[:6])==sum(r[6:])==0
        A.append([(r[i]+r[j])//2 for i,j in E]+[(r[i+6]+r[j+6])//2 for i,j in E])
    for p,n,q,m in MASKS:
        x,y=dec(p,n),dec(q,m)
        assert all(sum(x[i] for i,e in enumerate(E) if a in e)==0 for a in range(6))
        assert all(sum(y[i] for i,e in enumerate(E) if a in e)==0 for a in range(6))
        A.extend([x+y,[-b for b in y]+x])
    return A
if __name__=='__main__':
    A=make()
    assert len(A)==30 and all(len(r)==30 and all(x in {-1,0,1} for x in r) for r in A)
    assert A[0]==[1]*30
    D=[30]*2+[12]*10+[20]*18
    assert all(dot(x,y)==(D[i] if i==j else 0) for i,x in enumerate(A) for j,y in enumerate(A))
    print('EXACT PASS: 30 x 30, all-one first row, row Gram diag:',D)
    for x in A: print(' '.join(map(str,x)))
