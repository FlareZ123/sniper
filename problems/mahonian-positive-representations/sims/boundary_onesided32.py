"""Exact 21D one-sided narrow MAK census and literal certificates.
NumPy, SymPy, C++17; no floating-point decisions.
"""
from boundary_rotation32 import *
from boundary_rigidity32 import affine,hist,is_mahonian
from concurrent.futures import ThreadPoolExecutor

def coordinates():
    w=np.concatenate([W(4),W(5)]);a=w[:,P];r=sp.Matrix(a).T.rref()[1]
    inv=integer(sp.Matrix(a[list(r)]).inv());raw=dot(inv,w[list(r),:50])
    C=np.column_stack([raw[:,j]+raw[:,12+j] for j in range(6)]+[raw[:,j] for j in list(range(18,24))+list(range(36,50))]);cc=sp.Matrix(C).rref()[1];assert len(cc)==21;K=sp.Matrix(C[:,cc])
    A=sp.Matrix(W(4)[:,P])*K;a0=sp.Matrix(W(4)[:,50]);B=sp.Matrix(W(5)[:,P])*K;b=sp.Matrix(W(5)[:,50]);rr=list(A.T.rref()[1]);C=A[rr,:].col_join(B);r5=[j-len(rr) for j in C.T.rref()[1][len(rr):]];C=A[rr,:].col_join(B[r5,:]);assert rr==[0,1,2,3,4,5,6,8,9,12,13,14,15,16,17] and r5==[0,1,6,8,30,33]
    I=C.inv();o=a0[rr,:].col_join(b[r5,:]);X=K*I;x0=-X*o;Y4=A*I;y4=a0-A*I*o;Y5=B*I;y5=b-B*I*o
    p=sp.symbols('p:9');q=sp.symbols('q:6');aa=p[0]-p[1]+p[2]+p[3]-p[4]-p[6]-p[7]-p[8];bb=p[2]+p[3]-p[5]-p[6]-p[7]-p[8];cc0=p[0]-p[6]-p[7]-p[8]
    f=[*p[:7],p[1]-p[0]+p[6],p[7],p[8],p[4]-p[2]+p[7],p[5]-p[3]+p[8],*q,aa+q[0]+q[1]+q[4],bb+q[0]+q[1]+q[5],aa+q[1]+q[2]+q[4],bb+q[0]+q[3]+q[5],cc0+q[2]+q[3]+q[4],cc0+q[2]+q[3]+q[5]]
    for i,expr in enumerate(Y4*sp.Matrix([*p,*q,*([0]*6)])+y4):assert sp.expand(expr-f[i])==0
    assert Y4[:,15:]==sp.zeros(24,6)
    Z=integer(Y5*2);y=integer(y5*2).ravel();assert np.all(Z[:,15:]%2==0)
    assert np.array_equal(Z.sum(axis=0)[15:],[0,0,120,0,0,120]) and y.sum()==120
    return integer(X*2),integer(x0*2).ravel(),Z,y,rr,r5

def run_census(parts=4):
    X,x0,Z,y,rr,r5=coordinates();inp=' '.join(map(str,[*Z[:,:15].sum(axis=0),int(y.sum()),*(int(v) for row,z in zip(Z,y) for v in [*row,z])]))+'\n'
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'one';subprocess.run(['g++','-std=c++17','-O3',str(HERE/'boundary_onesided32.cpp'),'-o',str(exe)],check=True)
        def go(part):
            r=subprocess.run([str(exe),str(part),str(parts)],input=inp,text=True,capture_output=True,check=True)
            print('partition',part,r.stderr.splitlines()[-1],flush=True);return r.stdout,r.stderr
        with ThreadPoolExecutor(max_workers=parts) as pool:out=list(pool.map(go,range(parts)))
    zs=[tuple(map(int,l.split())) for s,_ in out for l in s.splitlines()];assert len(zs)==len(set(zs))==2314;zs=np.array(zs,dtype=np.int64)
    assert sum(int(r.split('DONE joins ')[1].split()[0]) for _,r in out)==31891896
    F5=(dot(Z,zs.T)+y[:,None]);assert np.all(F5%2==0);F5//=2;assert all(np.array_equal(np.bincount(f,minlength=11),hist(5)) for f in F5.T)
    xx=dot(X,zs.T)+x0[:,None];good=np.all(xx%2==0,axis=0);xs=xx[:,good].T//2;assert len(xs)==2314
    for n in range(4,6):assert all(is_mahonian(x,n) for x in xs)
    for n in range(6,10):
        xs=np.array([x for x in xs if is_mahonian(x,n)],dtype=np.int64);assert len(xs)==60;print('S'+str(n),len(xs),flush=True)
    return {tuple(x) for x in xs}

def verify_new(xs,known,trans):
    rows=[l.split('|') for l in (HERE/'BoundaryOneSided32.txt').read_text().splitlines() if l.strip() and not l.startswith('#')]
    Z=np.array([list(map(int,a.split())) for a,b in rows]);terms=[[tuple(map(int,t.split(':'))) for t in b.split()] for a,b in rows];assert Z.shape==(16,34) and len(set(map(tuple,Z)))==16
    assert set(map(tuple,Z[:8]))==xs-known
    T,v,D=trans[LEFT];assert not np.any(dot(D,np.column_stack([Z[:8],np.ones(8,dtype=np.int64)]).T));assert np.array_equal(dot(T,Z[:8].T)+v[:,None],Z[8:].T)
    w=np.concatenate([W(4),W(5)]);A=w[:,P];r=sp.Matrix(A).T.rref()[1];I=integer(sp.Matrix(A[list(r)]).inv());R=-dot(I,np.concatenate([W(n)[ranks(words(n)[:,::-1])] for n in (4,5)])[list(r)][:,P]);assert np.array_equal(dot(R,Z[:8].T).T,Z[8+np.array([6,7,5,4,3,2,0,1])])
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'pat';subprocess.run(['g++','-std=c++17','-O3',str(HERE/'boundary_patterns32.cpp'),'-o',str(exe)],check=True);subprocess.run([str(exe),td],check=True)
        for n in range(4,10):
            Q=words(n)+1;a=Q[:,0];v=Q[:,1:];A=np.sum(v<a[:,None],axis=1);I=v[:,0]<a;J=v[:,-1]<a;hi=v>a[:,None];h=hi[:,0].astype(int)+np.sum(hi[:,1:]&~hi[:,:-1],axis=1);D=np.sum((v[:,:-1]>v[:,1:])&~hi[:,:-1],axis=1);k=np.sum(v<=v[:,-1,None],axis=1);m=n-1;vscore=W(m)[ranks(v),50] if m>=4 else np.array([mak(tuple(x)) for x in v]);F=np.column_stack([vscore+2*A+1-h-(A+1)*J,vscore+2*A+1-h-I-A*J,vscore+A+(m-A)*J-D,vscore+A-1+h+(A+1)*I+(k-2*A)*J]);G=dot(W(n)[:,P],Z.T)+W(n)[:,50,None];assert np.array_equal(G[:,[8,9,12,13]],F)
            pat=np.memmap(Path(td)/f'pat{n}.bin',dtype=np.uint8,mode='r',shape=(factorial(n),884))
            for i,t in enumerate(terms):
                j,c=zip(*t);assert min(c)>0 and max(j)<884 and np.array_equal(dot(pat[:,j],c),G[:,i])
                assert np.array_equal(np.bincount(G[:,i],minlength=len(hist(n))),hist(n))
    print('PASS 16 positive representations; four representative literal scores; rotation and reversal pairings',flush=True)

if __name__=='__main__':
    xs=run_census(int(sys.argv[1]) if len(sys.argv)>1 else 4)
    data=setup();S,norm=seeds(data);trans=defect_data(data);paths=close(S,norm,trans)
    T,v,D=trans[LEFT];known={x for x in paths if not np.any(dot(D,np.r_[x,1]))};assert len(known)==52 and known<=xs
    verify_new(xs,known,trans)
