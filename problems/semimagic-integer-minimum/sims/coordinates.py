"""Check all saturation certificates, orbit grouping, both witnesses, projected normals.
Usage: python3 coordinates.py lattice.txt > repeat_norms.txt
Only Python standard library. The rank-nine DFS establishes completeness.
"""
import itertools as I, math, sys, collections
ps=list(I.permutations(range(4)))
P=[tuple(int(p[i]==j) for i in range(3) for j in range(3))+(1,) for p in ps]
def norm(a):
    d=math.gcd(*a)
    assert d
    a=tuple(x//d for x in a)
    return a if next(x for x in a if x)>0 else tuple(-x for x in a)
def det(M):
    M=[list(r) for r in M];n=len(M);d=1;sign=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if M[i][k]),None)
        if p is None:return 0
        if p!=k:M[k],M[p]=M[p],M[k];sign=-sign
        v=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q,r=divmod(v*M[i][j]-M[i][k]*M[k][j],d)
                assert r==0
                M[i][j]=q
            M[i][k]=0
        d=v
    return sign*M[-1][-1]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
assert det([P[i] for i in [0,1,2,3,4,6,8,9,12,18]])==1
N=set()
for line in open(sys.argv[1]):
    a=list(map(int,line.split()));n=tuple(a[:10]);idx=a[10];ids=a[11:]
    assert n==norm(n) and n not in N and idx==1 and len(ids)==len(set(ids))==9
    f=next(j for j in range(10) if n[j])
    assert all(dot(n,P[i])==0 for i in ids)
    assert abs(det([P[i][:f]+P[i][f+1:] for i in ids]))==abs(n[f])
    N.add(n)
assert len(N)==7813
assert collections.Counter(max(map(abs,n)) for n in N)=={1:1713,2:4228,3:1458,4:414}
def check(A):
    s=sum(A[:4]);assert all(sum(A[i*4:i*4+4])==sum(A[i::4])==s for i in range(4))
    x=tuple(A[4*i+j] for i in range(3) for j in range(3))+(s,)
    assert max(map(abs,A))==48
    v=[abs(dot(n,x)) for n in N]
    assert min(v)>0
    return s,min(v),max(v)
print("Witnesses:",check([43,-30,-44,37]*2+[-37,20,48,-25,-43,46,46,-43]),check([-48,-21,31,34]*2+[46,-4,-20,-26,46,42,-46,-46]),file=sys.stderr)
def coord(C):
    return norm(tuple(C[4*i+j]-C[4*i+3]-C[12+j]+C[15] for i in range(3) for j in range(3))+(sum(C[4*i+3] for i in range(3))+sum(C[12+j] for j in range(3))-2*C[15],))
def full(n):
    C=[0]*16
    for i in range(3):
        for j in range(3):C[4*i+j]=n[3*i+j]
    for j in range(4):C[j]+=n[9]
    return C
left=set(N);orbits=[]
while left:
    C=full(min(left))
    O={coord([C[4*(q[j] if tr else p[i])+(p[i] if tr else q[j])] for i in range(4) for j in range(4)]) for tr in (0,1) for p in ps for q in ps}
    assert O<=left
    left-=O;orbits.append(len(O))
assert len(orbits)==23 and sum(orbits)==7813
R={norm((n[0]+n[3]+n[9],n[1]+n[4]+n[9],n[2]+n[5]+n[9],n[9],n[6],n[7],n[8])) for n in N}
assert len(R)==3000
assert collections.Counter(max(i for i,v in enumerate(r) if v) for r in R if any(r[4:]))=={4:128,5:544,6:2303}
print("7813 saturated hyperplanes, 23 orbits, 3000 repeated-row forms PASS",file=sys.stderr)
for r in sorted(R):print(*r)
