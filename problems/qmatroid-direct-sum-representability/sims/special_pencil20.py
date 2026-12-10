#!/usr/bin/env python3
"""Exact cubic-field checks for the distinguished E-line trace pencil (q=5)."""
from collections import Counter
from itertools import product
q=5; Q=q**3

def digs(x): return [x%q,x//q%q,x//q**2%q]
def code(v): return sum((a%q)*q**i for i,a in enumerate(v))
def add0(a,b): return code([x+y for x,y in zip(digs(a),digs(b))])
def mul0(a,b):
    z=[0]*5
    for i,x in enumerate(digs(a)):
        for j,y in enumerate(digs(b)): z[i+j]+=x*y
    for i in (4,3): # z^3=-z^2-1
        z[i-1]-=z[i]; z[i-3]-=z[i]
    return code(z[:3])
A=[[add0(a,b) for b in range(Q)] for a in range(Q)]
M=[[mul0(a,b) for b in range(Q)] for a in range(Q)]
neg=[next(b for b in range(Q) if A[a][b]==0) for a in range(Q)]
inv=[0]+[next(b for b in range(1,Q) if M[a][b]==1) for a in range(1,Q)]
def power(a,n):
    x=1
    while n:
        if n&1:x=M[x][a]
        a=M[a][a];n>>=1
    return x
fr=[power(a,q) for a in range(Q)]; tr=[A[A[a][fr[a]]][fr[fr[a]]] for a in range(Q)]
no=[power(a,q*q+q+1) for a in range(Q)]
assert set(tr)<=set(range(q)) and set(no)<=set(range(q))
pr=[0]+[min(M[a][f] for f in range(1,q)) for a in range(1,Q)]
P=[a for a in range(1,Q) if pr[a]==a]
D=[a for a in P if tr[a]==0]
assert len(P)==31 and len(D)==6
# Use the projective direction as a key in E^2, not any rank formula.
def dir2(u,v):return M[u][inv[v]] if v else Q
S={}
for x in P:
    u,v=fr[x],A[x][neg[fr[x]]]
    k=dir2(u,v);assert k not in S;S[k]=(u,v)
# The exact root condition and a separate determinant evaluation in F.
Db=[a for a in range(1,Q) if tr[a]==0]
x0=Db[0];x1=next(a for a in Db if pr[a]!=pr[x0])
roots={}
for c in range(1,Q):
    roots[c]=[]
    for e in D:
        vals=[[tr[M[M[e][x]][M[c][y]]] for y in (x0,x1)] for x in (x0,x1)]
        det=(vals[0][0]*vals[1][1]-vals[0][1]*vals[1][0])%q
        assert (det==0)==(tr[inv[M[e][c]]]==0)
        if not det:roots[c].append(e)
    assert len(roots[c])<=2
print('c lines by root count:',Counter(len(roots[c]) for c in P))
assert not roots[1]
# Invert x-x^q modulo the ground field.
f={}
for x in range(Q):
    d=A[x][neg[fr[x]]]
    if d in f: assert A[f[d]][neg[fr[x]]] in range(q)
    else: f[d]=fr[x]
assert len(f)==25
for c in range(1,Q):
    l=[tr[M[e][f[inv[M[e][c]]]]] for e in roots[c]]
    assert len(set(l))==len(l)
# Core test for every a,c (with common point 1). The opposite-Frobenius
# relative matrices, namely a=d=0 in the (x^q,x) coordinates, are separately
# recognized as a=0,c=-1. No diagonal core is compatible here.
counts=Counter(); counts_all=Counter(); excluded=Counter()
for c in range(1,Q):
  k=len(roots[c]);
  for a in range(Q):
    seen=set();compatible=True
    for y in P:
        w=A[y][neg[fr[y]]]
        u=A[y][neg[M[a][w]]];v=M[c][w]
        key=dir2(u,v)
        if key in S:
            x,z=S[key]; lam=pr[M[z][inv[v]]] if v else pr[M[x][inv[u]]]
            if lam in seen:compatible=False;break
            seen.add(lam)
    b=A[1][neg[a]];cc=A[a][neg[c]];d=A[1][A[c][neg[a]]]
    if b==cc==0: rank=6
    elif b and cc and no[cc]==no[neg[b]]:rank=8
    else:rank=9
    if rank==6: expect=no[a]!=no[d]
    elif rank==9:expect=True
    else:
        aa=M[a][inv[b]];dd=M[d][inv[cc]]
        expect=(no[aa]+no[dd]+tr[M[aa][dd]])%q!=1
    assert expect==compatible
    if not compatible:continue
    counts_all[rank,k]+=1
    if a==d==0: excluded[rank,k]+=1;continue
    counts[rank,k]+=1
print('all compatible (rank, root count):',sorted(counts_all.items()))
print('opposite excluded:',sorted(excluded.items()))
print('residual:',sorted(counts.items()),'total',sum(counts.values()))
print('compatible c in F* by roots: all nonsplit')
for rank in (8,9):
    allpairs=sum(counts[rank,k] for k in range(3))*q**5*(q-1)
    # q^3 offsets on each side, phase condition removes q^5 pairs.
    candidates=(counts[rank,1]+2*counts[rank,2])*(q*q-q)
    print('rank',rank,'phase-compatible pairs',allpairs,'constant-special-pencil pairs',candidates)

# Exterior branch: every normalized inverse matrix with conjugate diagonals
# is covered by u=1, or u=0,v=1, or u=v=0,w=1.
def det3(T):
    a,b,c=T[0];d,e,f=T[1];g,h,i=T[2]
    return (a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g))%q
basis=(1,5,25)
exterior=[]; exttested=0; kernel_hist=Counter()
for u,v,w in [(1,v,w) for v in range(Q) for w in range(Q)]+[(0,1,w) for w in range(Q)]+[(0,0,1)]:
    dd=A[M[u][fr[u]]][neg[M[v][w]]]
    if not dd:continue
    exttested+=1
    di=inv[dd]
    # B is the inverse of [[u,v],[w,u^q]].
    a,b,c,d=(M[di][x] for x in (fr[u],neg[v],neg[w],u))
    # Direct F-bilinear matrix evaluations in the basis 1,z,z^2.
    coeff=[[A[A[M[a][M[x][y]]][M[b][M[x][fr[y]]]]]
              [A[M[c][M[fr[x]][y]]][M[d][M[fr[x]][fr[y]]]]]
              for y in basis] for x in basis]
    zero=all(det3([[tr[M[e][z]] for z in row] for row in coeff])==0 for e in D)
    form=(no[u]+no[v]+no[w]-tr[M[u][fr[M[v][w]]]])%q==0
    assert form==zero
    if not zero:continue
    ker=[x for x in P if A[A[M[u][x]][M[v][fr[x]]]][M[fr[fr[w]]][fr[fr[x]]]]==0]
    assert len(ker)==1
    kernel_hist[ker[0]]+=1;exterior.append((u,v,w))
assert len(exterior)==3720 and set(kernel_hist.values())=={120} and len(kernel_hist)==31
print('exterior normalized invertible tested',exttested,'zero determinant',len(exterior),'kernel histogram',Counter(kernel_hist.values()))

# Complete lift-level replay on one representative of every root type,
# in two choices of the relative-cubic coefficients (not a field census).
def Svec(x):return fr[x],A[x][neg[fr[x]]]
def Tvec(y,a,c):
    w=A[y][neg[fr[y]]]
    return A[y][neg[M[a][w]]],M[c][w]
def sum2(s,t):return A[s[0]][t[0]],A[s[1]][t[1]]
def diff2(s,t):return A[s[0]][neg[t[0]]],A[s[1]][neg[t[1]]]
Sv=[Svec(x) for x in range(Q)]
for nr in (0,1,2):
    c=next(c for c in range(1,Q) if len(roots[c])==nr and (nr or c==1))
    a=next(a for a in range(Q) if len({sum2(s,Tvec(y,a,c)) for s in Sv for y in range(Q)})==q**5)
    Tv=[Tvec(y,a,c) for y in range(Q)]
    ST={sum2(s,t) for s in Sv for t in Tv}
    assert len(ST)==q**5
    sp=[(f[x0],x0),(f[x1],x1)]
    tp=[(A[f[x]][M[A[1][neg[a]]][x]],M[c][x]) for x in (x0,x1)]
    LA=[(s,r) for s in range(0,Q,q) for r in range(q)]
    LB=[(s,M[c][r]) for s in range(0,Q,q) for r in range(q)]
    assert len({sum2(s,t) for s in LA for t in Sv})==Q**2
    assert len({sum2(s,t) for s in LB for t in Tv})==Q**2
    for t1,t2 in ((0,0),(37,91)):
        tot=good=0
        for sa,ra in LA:
          for sb,rb in LB:
            R=A[ra][t2];Rp=A[rb][t2]
            z=A[A[t1][sa]][A[sb][M[R][Rp]]]
            def mat(e):
                P0=[[tr[M[e][M[x[1]][y[1]]]] for y in tp] for x in sp]
                F0=[tr[M[e][A[x[0]][M[Rp][x[1]]]]] for x in sp]
                G0=[tr[M[e][A[y[0]][M[R][y[1]]]]] for y in tp]
                return [P0[0]+[F0[0]],P0[1]+[F0[1]],G0+[tr[M[e][z]]]]
            if all(det3(mat(e))==0 for e in D):
                tot+=1
                if diff2((sb,rb),(sa,ra)) not in ST:good+=1
        expected=0 if nr==0 else nr*q*q
        assert tot==expected and good==nr*(q*q-q)
        print('common-core replay roots',nr,'a,c',a,c,'t1,t2',t1,t2,'all',tot,'phase-compatible',good)
