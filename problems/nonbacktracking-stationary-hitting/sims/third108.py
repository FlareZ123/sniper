#!/usr/bin/env python3
"""Third-layer recovery and exact pentagon-overlap exclusion."""
from harmonic108 import *

def mat_transpose(A):return list(map(list,zip(*A)))
def third_gate(l,a,m,edges,S,masks,opts,verbose=False):
    if len(masks)!=5 or any(k.bit_count()!=2 for k in masks):return None
    B=[[int(mask>>i&1) for mask in masks] for i in range(5)]
    Bi=invert(B)
    if Bi is None:return None
    G=mm(mm(Bi,S),mat_transpose(Bi))
    if not positive_definite(G) or any(x<0 for row in G for x in row):return False,'G'
    W=invert(G)
    if any(W[i][i]>3 or any(W[i][j]>0 for j in range(5) if i!=j) for i in range(5)):return False,'W'
    direct=[];outer=[]
    for i in range(5):
        if W[i][i]==3:
            row=[j for j in range(5) if j!=i and W[i][j]]
            if len(row)!=1 or W[i][row[0]]!=-1 or W[row[0]][row[0]]!=3:return False,'pair'
            if i<row[0]:direct.append((i,row[0]))
        else:outer.append(i)
    if not outer:return False,'odd'
    V=[[3-W[i][i] if i==j else -W[i][j] for j in outer] for i in outer]
    cls=[]
    for i in range(len(V)):
        match=next((k for k,c in enumerate(cls) if V[c[0]]==V[i]),None)
        if match is None:cls.append([i])
        else:cls[match].append(i)
    if any(len(c)>3 for c in cls):return False,'outer degree'
    W3=invert([[V[c[0]][d[0]] for d in cls] for c in cls])
    if W3 is None or any(W3[i][i]>3 or any(W3[i][j]>0 for j in range(len(cls)) if i!=j) for i in range(len(cls))):return False,'third response'
    PP,VP,E,deg,labels=boundary_data(l,a,m,edges,S)
    nmin=10+5+len(cls);rlabels=[]
    for opt in opts:
        z=[]
        for t,mask in enumerate(masks):
            i,j=neighbors(mask);z.append(2*opt[t][i]+2*opt[t][j]-m*(1-PP[i][j]))
        if any(z[i]!=z[j] for i,j in direct):continue
        fixed=list(l+a)+list(labels.values())+[v for d in opt for v in d.values()]+[z[i] for i,j in direct]+[z[i] for i in outer]
        if not any(E0+sum(x-1 for x in fixed)<=m<=2*E0-sum(2-x for x in fixed) for n in range(nmin,2*m//3+1) if n%2==0 for E0 in [3*n//2]):continue
        rlabels.append(opt)
    if not rlabels:return False,'budget'
    d0=[3-len(c) for c in cls]
    if any(sum(W3[i])!=len(c) for i,c in enumerate(cls)):raise AssertionError('row sum')
    cand=[(i,j) for i,j in combinations(range(len(cls)),2) if W3[i][j]<=-1]
    eopts=[]
    for bits in range(1<<len(cand)):
        ed=[e for k,e in enumerate(cand) if bits>>k&1];deg3=[sum(i in e for e in ed) for i in range(len(cls))]
        if any(deg3[i]>d0[i] for i in range(len(cls))):continue
        if any(3-W3[i][i]<F(d0[i]-deg3[i],3) or ((3-W3[i][i]==0)!=(d0[i]==deg3[i])) for i in range(len(cls))):continue
        S3=[[3-W3[i][i] if i==j else -W3[i][j]-int((min(i,j),max(i,j)) in ed) for j in range(len(cls))] for i in range(len(cls))]
        if not all(x>=0 for r in S3 for x in r):continue
        if any(S3[i][j]**2>S3[i][i]*S3[j][j] for i,j in combinations(range(len(cls)),2)):continue
        extra=(sum(d0[i]-deg3[i] for i in range(len(cls)))+2)//3
        ok=False
        for opt in rlabels:
            z=[2*opt[t][neighbors(mask)[0]]+2*opt[t][neighbors(mask)[1]]-m*(1-PP[neighbors(mask)[0]][neighbors(mask)[1]]) for t,mask in enumerate(masks)]
            fixed=list(l+a)+list(labels.values())+[v for d in opt for v in d.values()]+[z[i] for i,j in direct]+[z[i] for i in outer]
            if any(E0+sum(x-1 for x in fixed)<=m<=2*E0-sum(2-x for x in fixed) for n in range(nmin+extra,2*m//3+1) if n%2==0 for E0 in [3*n//2]):ok=True;break
        if ok:eopts.append(ed)
    if not eopts:return False,'third edge sets'
    if verbose:print('survivor',m, 'classes',cls, 'outer direct',eopts,'response',W3)
    return True,(cls,direct,outer,eopts,W3)

def main():
    res=run_lp();base=[];mixed=[];removed=Counter()
    for l,a,m,e,S,ms,opts in res:
        if not ms:
            assert len(e)==5 and (l,a,m) in (((1,)*5,(1,)*5,15),((2,)*5,(2,)*5,30))
            base.append(('Petersen',m));continue
        r=third_gate(l,a,m,e,S,ms,opts,True)
        if r is not None:
            if not r[0]:removed[r[1]]+=1;continue
            assert (l,a,m) in (((1,)*5,(1,)*5,30),((2,)*5,(2,)*5,60))
            cls,direct,outer,eopts,W3=r[1]
            assert cls==[[0],[1],[2],[3],[4]] and not direct and len(outer)==5
            assert eopts==[[(0,1),(0,3),(1,2),(2,4),(3,4)]]
            base.append(('dodecahedron',m));continue
        mixed.append((l,a,m,e,S,ms,opts))
    print('base graphs',base,'third-layer exclusions',dict(removed))
    assert len(base)==4 and len(mixed)==82
    # The preceding finite gate is global: every pentagon of a surviving
    # nonuniform kernel has all cycle labels 2 and a stem word from the
    # following list. An overlap at 3,4 in word 12122 produces a second
    # pentagon whose consecutive stems at v3,v4 are both 2. Hence its stem
    # word must be 12122 too, forcing the other port edges to have label 1.
    assert {a for l,a,m,e,S,ms,opts in mixed}=={(1,)*5,(1,1,2,1,2),(1,2,1,2,2)}
    final=[]
    for l,a,m,e,S,ms,opts in mixed:
        assert l==(2,)*5 and not e
        if a==(1,2,1,2,2):
            assert m in (58,59) and ms==(1,1,2,2,4,4,8,16,24)
            op=[o for o in opts if o[6][3]==1 and o[7][4]==1]
            assert op
            lp=make_lp(l,a,m,e,S,ms,op)
            cert=lp.farkas()
            assert cert and lp.verify(cert)
            print('exact overlap exclusion',m,cert)
            continue
        assert ms==(1,1,2,2,4,4,8,8,16,16)
        final.append((a,m))
    assert len(final)==80
    assert {m for a,m in final if a==(1,)*5}==set(range(48,119))
    assert {m for a,m in final if a==(1,1,2,1,2)}==set(range(66,75))
    print('final nonuniform necessary cases:',len(final))
    return final
if __name__=='__main__':main()
