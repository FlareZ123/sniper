"""Universal fixed-boundary rigidity and bidirectional narrow-MAK classification.
Requires boundary_rotation32.py and boundary_census32.cpp. Exact arithmetic only.
"""
from boundary_rotation32 import *
from itertools import product
import collections

SWAP=(2,(3,1,2,0))

def affine(D):
    R,piv=sp.Matrix(D).rref();assert 34 not in piv
    free=[j for j in range(34) if j not in piv];K=sp.zeros(34,len(free));v=sp.zeros(34,1)
    for i,j in enumerate(free):K[j,i]=1
    for i,j in enumerate(piv):v[j]=-R[i,34];K[j,:]=-R[i,free]
    return K,v

def evaluate(K,v,n):
    Wn=W(n);A=sp.Matrix(Wn[:,P]);return A*K,sp.Matrix(Wn[:,50])+A*v

def s4(K,v,exe):
    A,a=evaluate(K,v,4);rr=list(A.T.rref()[1]);cc=list(A.rref()[1]);Q=A[:,cc]*A[rr,cc].inv();o=a-Q*a[rr,:]
    assert Q*A[rr,:]==A and Q*a[rr,:]+o==a
    q=integer(Q);b=integer(o).ravel()
    inp=str(len(rr))+'\n'+' '.join(map(str,q.ravel()))+'\n'+' '.join(map(str,b))+'\n'
    r=subprocess.run([str(exe)],input=inp,text=True,capture_output=True,check=True)
    out=[tuple(map(int,l.split())) for l in r.stdout.splitlines()]
    assert len(out)==len(set(out));return A,a,rr,out

def hist(n):
    h=np.array([1],dtype=np.int64)
    for i in range(1,n+1):h=np.convolve(h,np.ones(i,dtype=np.int64))
    return h

def is_mahonian(x,n):
    f=dot(W(n)[:,P],x)+W(n)[:,50];h=hist(n)
    return f.min()>=0 and f.max()<len(h) and np.array_equal(np.bincount(f,minlength=len(h)),h)

def swap_census(D,exe):
    K,v=affine(D);assert K.cols==16
    A,a,rr,p4=s4(K,v,exe);assert len(rr)==8 and len(p4)==32
    B,b=evaluate(K,v,5);g=np.array([typ(*w[1:4]) for w in permutations(range(5))]);R=[int(np.flatnonzero(g==i)[0]) for i in range(6)]
    C=sp.Matrix.vstack(A[rr,:],B[R,:]);assert C.rank()==14;dd=[]
    for j,k in enumerate(g):
        c=C.col_join(B[j,:]-B[R[k],:])
        if c.rank()>C.rank():C=c;dd.append(j)
        if C.rows==16:break
    assert dd==[3,33] and abs(C.det())==1
    I=C.inv();off=sp.Matrix.vstack(a[rr,:],b[R,:],sp.Matrix([b[j]-b[R[g[j]]] for j in dd]));M=B*I;u=b-M*off
    assert M[:,8:14]==sp.Matrix([[int(k==j) for j in range(6)] for k in g])
    M=integer(M);u=integer(u).ravel();target=hist(5);nonempty=0;count=0
    for p in p4:
        base=dot(M[:,:8],p)+u
        for d in product(range(-10,11),repeat=2):
            off=base+dot(M[:,14:],d);gs=[]
            for i in range(6):
                f=off[g==i];opts=[]
                for t in range(-int(f.min()),11-int(f.max())):
                    h=np.bincount(f+t,minlength=11)
                    if np.all(h<=target):opts.append((t,h))
                if not opts:break
                gs.append(opts)
            if len(gs)!=6:continue
            nonempty+=1;h0=set()
            for a0,b0,c0 in product(*gs[:3]):
                h=a0[1]+b0[1]+c0[1]
                if np.all(h<=target):h0.add(tuple(h))
            for a0,b0,c0 in product(*gs[3:]):
                if tuple(target-a0[1]-b0[1]-c0[1]) in h0:count+=1
    assert nonempty==616 and count==0
    print('endpoint swap: 32 S4 signatures, 616 nonempty S5 relative-difference choices, zero S5 histogram completions',flush=True)

def both_census(D,exe,S):
    K,v=affine(D);assert K.cols==11
    A,a,rr,p4=s4(K,v,exe);assert len(rr)==9 and len(p4)==254
    B,b=evaluate(K,v,5);C=A[rr,:].col_join(B);rr5=list(C.T.rref()[1][len(rr):]);r5=[j-len(rr) for j in rr5]
    C=C[list(range(len(rr)))+rr5,:];assert len(r5)==2 and abs(C.det())==1
    I=C.inv();off=sp.Matrix.vstack(a[rr,:],b[r5,:]);E=integer(B*I);v0=integer(b-B*I*off).ravel();X=integer(K*I);x0=integer(v-K*I*off).ravel();h=hist(5);out=[]
    for p in p4:
        base=dot(E[:,:9],p)+v0
        for d in product(range(11),repeat=2):
            f=base+dot(E[:,9:],d)
            if f.min()<0 or f.max()>10 or not np.array_equal(np.bincount(f,minlength=11),h):continue
            out.append(tuple(dot(X,(*p,*d))+x0))
    assert len(out)==4;out=[x for x in out if is_mahonian(x,6)]
    expected={tuple(np.zeros(34,dtype=np.int64)),next(x for x,label in S.items() if label=='endpointmixed')}
    assert set(out)==expected
    print('both rotations: dimension 11; 254 S4, 4 S5, exactly 2 S6 = MAK and endpointmixed',flush=True)
    return expected

def universal(data,trans,S):
    counts=Counter();consistent=set()
    for t,(_,_,D) in trans.items():
        rank=sp.Matrix(D[:,:34]).rank();aug=sp.Matrix(D).rank();counts[rank,aug]+=1
        if rank==aug:consistent.add(t)
    assert consistent=={IDENT,LEFT,RIGHT,SWAP}
    print('universal affine rank pairs',sorted(counts.items()),flush=True)
    # Natural span of left-rotatable corrections: all prefix-contained contiguous
    # triples and E,RA,RB,EP. Full rank 21, zero defect.
    w,a,r,inv,*_=data;raw=dot(inv,w[list(r),:50]);C=np.column_stack([raw[:,j]+raw[:,12+j] for j in range(6)]+[raw[:,j] for j in list(range(18,24))+list(range(36,50))]);assert sp.Matrix(C).rank()==21 and not np.any(dot(trans[LEFT][2][:,:34],C))
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'census';subprocess.run(['g++','-std=c++17','-O3',str(HERE/'boundary_census32.cpp'),'-o',str(exe)],check=True)
        swap_census(trans[SWAP][2],exe);both=both_census(np.vstack([trans[LEFT][2],trans[RIGHT][2]]),exe,S)
    for t in (LEFT,RIGHT):
        T,v,D=trans[t]
        for x in both:assert not np.any(dot(D,np.r_[x,1])) and tuple(dot(T,x)+v) not in both
    print('no 4 consecutive narrow Mahonian cyclic rotations; exactly two centers of length-three chains',flush=True)

if __name__=='__main__':
    data=setup();S,norm=seeds(data);trans=defect_data(data);universal(data,trans,S)
