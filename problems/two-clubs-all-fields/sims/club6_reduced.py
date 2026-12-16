import itertools as it
import numpy as np
import sys

def rank_solve(M, q, n):
    M = [[int(v)%q for v in row] for row in M]
    r=0
    for c in range(n):
        p=next((i for i in range(r,len(M)) if M[i][c]),None)
        if p is None: return None
        M[r],M[p]=M[p],M[r]
        z=pow(M[r][c],-1,q);M[r]=[(v*z)%q for v in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]:
                z=M[i][c];M[i]=[(a-z*b)%q for a,b in zip(M[i],M[r])]
        r+=1
    if any(row[-1] for row in M[n:]):return None
    return tuple(row[-1] for row in M[:n])

def make_A(H,q):
    a,b,c,d=H
    L=np.array([[-c*c,a*c,-a*a-a*d+b*c],[-c*d,a*d,-a*b],[-a*d+b*c-d*d,b*d,-b*b]],dtype='int64')%q
    A=np.zeros((4,4),dtype='int64')
    for i in range(3):
        for j in range(3): A[i+1,j]= (A[i,j+1]-L[i,j])%q
    return A

def rref2(q):
    for i,j in it.combinations(range(4),2):
        frees=[(0,k) for k in range(i+1,4) if k!=j]+[(1,k) for k in range(j+1,4)]
        for vals in it.product(range(q),repeat=len(frees)):
            X=np.zeros((2,4),dtype='int64');X[0,i]=X[1,j]=1
            for (r,c),v in zip(frees,vals):X[r,c]=v
            yield X

def moment_points(H,q):
    A=make_A(H,q)
    pts=[]; iso=0; exc=0
    for X in rref2(q):
        x,y=X
        if int(x@(A-A.T)@y)%q:continue
        iso+=1
        M=[]
        for z in X:
            for j in range(4):
                row=[0]*8
                for i in range(4):row[i+j]=int(z[i])
                row[-1]=-int(z@A[:,j]);M.append(row)
        h=rank_solve(M,q,7)
        if h is None:exc+=1
        else:pts.append(h)
    assert len(set(pts))==len(pts)
    print('H',H,'q',q,'iso',iso,'moment points',len(pts),'non-generic',exc,flush=True)
    return np.array(pts,dtype='int64')

def probe(q,H):
    S=moment_points(H,q)
    # all monic sextics, stop only after full test. Collect all missing-value cases.
    Ps=np.array(list(it.product(range(q),repeat=6)),dtype='int64')
    bad=[]
    for k in range(0,len(Ps),max(1,1000000//len(S))):
        p=Ps[k:k+max(1,1000000//len(S))]
        vals=(p@S[:,:6].T+S[:,6])%q
        hit=np.array([(vals==i).any(axis=1) for i in range(q)]).T
        for i,row in enumerate(hit):
            if not row.all():bad.append((tuple(p[i]),tuple(np.where(~row)[0])))
    print('bad monic sextics',len(bad),'examples',bad[:20],flush=True)
    return bad
if __name__=='__main__':
 q=int(sys.argv[1]);H=tuple(map(int,sys.argv[2:6]));probe(q,H)
