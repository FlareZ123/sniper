#!/usr/bin/env python3
"""A117, exact literal 70-vertex Fano Hodge pairs, standard library only.
Build both abstract covers, check signed boundaries and transposes, and
independently compute their *integral* H1 from a spanning tree and Smith forms.
No numerical spectrum calculation, or homology inference from mod-p ranks.
"""
from collections import deque
from itertools import product

N=7
I=tuple(range(N)); II=(I,I)
A=((0,3,4,5,6,1,2),(0,5,6,1,2,3,4))
B=((0,5,6,2,1,4,3),(6,3,2,5,0,1,4))
T=((1,3,5,2,0,6,4),(2,3,6,0,1,4,5))
P={'a':A,'b':B,'t':T,'x':II}
COLUMNS={'a':(1,4,6),'b':(1,6,3),'t':(2,4,3)}
TREE=[(0,2),(0,3),(0,1),(1,4)]
LOOPS={'a':(0,2,4,1,0),'b':(0,2,1,0),'t':(0,2,3,0),'x':(0,3,4,1,0)}
NON_TREE={'a':(2,4),'b':(2,1),'t':(2,3),'x':(3,4)}
WORD='xaxAbxB'
F=(0,3,4,1,0,2,4,1,0,3,4,2,1,0,3,4,1,2)
CUTS=(1,4,7,11,15,19)

def comp(a,b):return tuple(a[b[i]]for i in I)
def inv(a):return tuple(a.index(i)for i in I)
def pcomp(a,b):return tuple(comp(p,q)for p,q in zip(a,b))
def pinv(a):return tuple(map(inv,a))
def dot(i,j):return ((i+1)&(j+1)).bit_count()%2

def mat_apply(cols,v):
    z=0
    for k,c in enumerate(cols):
        if v>>k&1:z^=c
    return z

def incidence(i,j):return int(dot(i,j)==0)

def check_pair(p):
    a,b=p
    assert set(a)==set(b)==set(I)
    assert all(incidence(b[i],a[j])==incidence(i,j) for i,j in product(I,repeat=2))
    assert all(incidence(i,a[j])==incidence(inv(b)[i],j) for i,j in product(I,repeat=2))

def check_actions():
    for key in ('a','b','t'):
        a,b=P[key]
        assert a==tuple(mat_apply(COLUMNS[key],j+1)-1 for j in I)
        assert all(dot(b[i],a[j])==dot(i,j) for i,j in product(I,repeat=2))
        check_pair(P[key]);check_pair(pinv(P[key]))
    assert all(sum(incidence(k,i)*incidence(k,j) for k in I)==(3 if i==j else 1)for i,j in product(I,repeat=2))
    for side in (0,1):
        z=0;orbit=[]
        for _ in I:orbit.append(z);z=T[side][z]
        assert set(orbit)==set(I) and z==0
    print('PASS point/line actions, transitive t, invertible incidence Gram 2I+J, all generator intertwiners')

def smith(M):
    """Integer elementary row/column operations; return diagonal.
    Euclidean reduction and pivot-divisibility test; rectangular matrices.
    No division except exact integer quotient in adding a multiple of a row/column.
    """
    M=[r[:] for r in M];n=len(M);m=len(M[0]);out=[]
    def rs(i,j):
        if i!=j:M[i],M[j]=M[j],M[i]
    def cs(i,j):
        if i!=j:
            for r in M:r[i],r[j]=r[j],r[i]
    def ra(i,j,c):
        if c:M[i]=[x+c*y for x,y in zip(M[i],M[j])]
    def ca(i,j,c):
        if c:
            for r in M:r[i]+=c*r[j]
    for k in range(min(n,m)):
        nz=None
        # Any unit is optimal; otherwise use smallest nonzero magnitude.
        for i in range(k,n):
            for j in range(k,m):
                v=abs(M[i][j])
                if v and (nz is None or v<nz[0]):nz=(v,i,j)
                if v==1:break
            if nz and nz[0]==1:break
        if nz is None:break
        _,i,j=nz;rs(k,i);cs(k,j)
        while True:
            for i in range(k+1,n):
                if M[i][k]:
                    ra(i,k,-(M[i][k]//M[k][k]))
                    if M[i][k]:rs(i,k);break
            else:
                for j in range(k+1,m):
                    if M[k][j]:
                        ca(j,k,-(M[k][j]//M[k][k]))
                        if M[k][j]:cs(j,k);break
                else:
                    bad=next(((i,j)for i in range(k+1,n)for j in range(k+1,m)if M[i][j]%M[k][k]),None) if abs(M[k][k])!=1 else None
                    if bad is None:break
                    ra(k,bad[0],1)
            continue
        if M[k][k]<0:M[k]=[-x for x in M[k]]
        out.append(M[k][k])
    assert all(M[i][j]==(out[i] if i==j and i<len(out) else 0)for i in range(n)for j in range(m))
    assert all(out[i+1]%out[i]==0 for i in range(len(out)-1))
    return out

def check_relator():
    path=[]
    for l in WORD:
        p=LOOPS[l.lower()]
        if l.isupper():p=p[::-1]
        for a,b in zip(p,p[1:]):
            if path and path[-1]==(b,a):path.pop()
            else:path.append((a,b))
    while path[0]==path[-1][::-1]:path=path[1:-1]
    assert tuple(a for a,b in path)==F and tuple(b for a,b in path)==F[1:]+F[:1]
    for side in (0,1):
        R=[[0]*N for _ in I]
        for start in I:
            i=start;counts={}
            for c in WORD:
                p=P[c.lower()][side];j=(p if c.islower() else inv(p))[i]
                if c=='x':R[i][start]+=1
                else:
                    k=(c.lower(),i if c.islower() else j)
                    counts[k]=counts.get(k,0)+(1 if c.islower() else -1)
                i=j
            assert i==start and not any(counts.values())
        assert R==[[int(i==j)+int(A[side][j]==i)+int(B[side][j]==i)for j in I]for i in I]
        d=smith(R);assert d==([1,1,1,1,3] if side==0 else [1,1,1,2,6])
        print(f'PASS side {side} lifted single relator signed non-x cancellation and exact Smith diagonal {d}+2 zeros')

def build_base():
    lab={};tris=set()
    def edge(u,v,p):
        assert u!=v
        if (u,v)in lab:assert lab[u,v]==p
        else:lab[u,v]=p;lab[v,u]=pinv(p)
    def tri(u,v,w):
        f=tuple(sorted((u,v,w)));assert len(set(f))==3 and f not in tris
        tris.add(f)
    for u,v in TREE:edge(u,v,II)
    for key,(u,v)in NON_TREE.items():edge(u,v,P[key])
    assert len(lab)==16
    for key,l in LOOPS.items():
        q=II
        for u,v in zip(l,l[1:]):q=pcomp(lab[u,v],q)
        assert q==P[key]
    # Prefix products starting at the first sector. All private top labels
    # use the same initial sheet; radial label is the prefix to its endpoint.
    m=len(F);k=len(CUTS)-1;assert k==5 and CUTS[-1]-CUTS[0]==m
    pref={CUTS[0]:II}
    for j in range(CUTS[0],CUTS[-1]):pref[j+1]=pcomp(lab[F[j%m],F[(j+1)%m]],pref[j])
    assert pref[CUTS[-1]]==II
    for i,(l,r)in enumerate(zip(CUTS,CUTS[1:])):
        verts=tuple(F[j%m] for j in range(l,r+1));assert len(set(verts))==len(verts)
        v=5+i;w=5+(i+1)%k
        for j in range(l,r+1):edge(v,F[j%m],pref[j])
        for j in range(l,r):tri(v,F[j%m],F[(j+1)%m])
        edge(v,w,II);tri(v,w,F[r%m])
    # Private top pentagon fan fill, no extra vertex.
    for i in range(1,k-1):
        edge(5,5+i,II);edge(5,6+i,II);tri(5,5+i,6+i)
    E=sorted((u,v)for u,v in lab if u<v);F2=sorted(tris)
    assert (10,len(E),len(F2))==(10,38,26)
    for a,b,c in F2:assert pcomp(lab[b,c],lab[a,b])==lab[a,c]
    print('PASS base (10,38,26), five simple sectors, exact triangle voltage flatness')
    return E,F2,lab

def lift(base,side):
    E,F,lab=base
    e=[(N*a+i,N*b+lab[a,b][side][i])for a,b in E for i in I]
    f=[(N*a+i,N*b+lab[a,b][side][i],N*c+lab[a,c][side][i])for a,b,c in F for i in I]
    assert len(e)==len(set(e))==266 and len(f)==len(set(f))==182
    assert all(v in range(70)for r in e+f for v in r)
    ei={z:i for i,z in enumerate(e)}
    # Actual spanning tree of full lifted 1-skeleton. Projection of an
    # integral cycle onto non-tree edges is an integral lattice isomorphism.
    adj=[[]for _ in range(70)]
    for n,(a,b)in enumerate(e):adj[a].append((b,n));adj[b].append((a,n))
    seen={0};q=deque([0]);tree=set()
    while q:
        for y,n in adj[q.popleft()]:
            if y not in seen:seen.add(y);q.append(y);tree.add(n)
    assert len(seen)==70 and len(tree)==69
    rest={n:j for j,n in enumerate(i for i in range(len(e))if i not in tree)}
    assert len(rest)==197
    matrix=[[0]*len(f)for _ in rest]
    for j,(a,b,c)in enumerate(f):
        for z,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
            n=ei[z]
            if n in rest:matrix[rest[n]][j]+=sgn
    d=smith(matrix)
    expected=[1]*179+[3] if side==0 else [1]*178+[2,6]
    assert d==expected
    print(f'PASS side {side} actual faces (70,266,182), connected, full integral cycle matrix 197x182, rank {len(d)}, free rank {197-len(d)}, torsion {[x for x in d if x>1]}')
    return [[(v,)for v in range(70)],e,f]

def check_boundary(base,covers):
    E,F,lab=base;S=[[(i,)for i in range(10)],E,F];count=0
    for k in (1,2):
        ids={s:i for i,s in enumerate(S[k-1])}
        for j,s in enumerate(S[k]):
            for h in range(k+1):
                f=s[:h]+s[h+1:];idx=ids[f];p=lab[s[0],s[1]]if h==0 else II
                check_pair(p);check_pair(pinv(p))
                for side in (0,1):
                    for i in I:
                        q=covers[side][k][N*j+i]
                        assert q[:h]+q[h+1:]==covers[side][k-1][N*idx+p[side][i]]
                count+=1
    assert count==154
    print('PASS all 154 signed base incidence blocks and transposed blocks; exact all-degree similarity')

if __name__=='__main__':
    check_actions();check_relator();base=build_base();covers=[lift(base,s)for s in (0,1)];check_boundary(base,covers)
