# Exact exploration and rank-252 certificate for the degree <=7 kernel.
# Requires NumPy. No randomness, integer arithmetic.
import numpy as np
N=512; I=273
A=np.arange(N,dtype=np.uint16)[:,None]; B=np.arange(N,dtype=np.uint16)[None,:]
M=np.zeros((N,N),dtype=np.uint16)
for i in range(3):
    for j in range(3):
        b=np.zeros((N,N),dtype=np.uint16)
        for k in range(3): b^=((A>>(3*i+k))&(B>>(3*k+j)))&1
        M|=b<<(3*i+j)
units=[]; inv=[]
for a in range(N):
    b=np.flatnonzero(M[a]==I)
    if len(b): units.append(a); inv.append(int(b[0]))
assert len(units)==168
conj=M[M[np.array(units)[:,None],np.arange(N)[None,:]],np.array(inv)[:,None]]
seen=np.zeros((N,N),dtype=bool); pairs=[]
for a in range(N):
    for b in range(N):
        if seen[a,b]:continue
        pairs.append((a,b));seen[conj[:,a],conj[:,b]]=True
assert seen.all() and len(pairs)==1744
print('pair orbits',len(pairs))
A,B=np.array(pairs,dtype=np.uint16).T
for d in (5,6,7):
    W=(1<<(d+1))-1
    P=np.empty((W+1,len(pairs)),dtype=np.uint16);P[1]=I
    for j in range(2,W+1): P[j]=M[P[j//2],B if j&1 else A]
    piv={}; rows=[]
    for p in range(len(pairs)):
        for k in range(9):
            z=int.from_bytes(np.packbits((P[1:,p]>>k)&1,bitorder='little').tobytes(),'little')
            while z:
                b=z.bit_length()-1
                if b not in piv:
                    piv[b]=z; rows.append((int(A[p]),int(B[p]),k)); break
                z^=piv[b]
        if len(piv)==W: break
    print('degree',d,'columns',W,'rank',len(piv))
    assert len(piv)=={5:63,6:127,7:252}[d]
    if d!=7: continue
    with open('rank7_points.txt','w') as f:
        for r in rows: print(*r,file=f)
    for f in range(W):
        if f in piv: continue
        x=1<<f
        for b,z in sorted(piv.items()):
            if (z&x).bit_count()&1: x|=1<<b
        assert all((z&x).bit_count()%2==0 for z in piv.values())
        inds=[i+1 for i in range(W) if x>>i&1]
        print('kernel basis',f,[''.join('Y' if c=='1' else 'X' for c in bin(j)[3:]) for j in inds])
