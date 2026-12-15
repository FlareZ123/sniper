import json,sys,itertools,functools
import numpy as np
P=17
D=np.array([(1,b,c) for b in range(P) for c in range(P)]+[(0,1,c) for c in range(P)]+[(0,0,1)],dtype=np.int16)
index={tuple(map(int,v)):i for i,v in enumerate(D)}
def did(v):
    z=next(x for x in v if x%P);return index[tuple(x*pow(int(z)%P,-1,P)%P for x in v)]
def hist(S):
    vals=(np.array(S,dtype=np.int16)@D.T)%17
    H=np.stack([(vals==i).sum(axis=0) for i in range(P)],axis=1).astype(np.int16)
    return vals,H
@functools.lru_cache(None)
def layout(H,L):
    matched={0,1,17,*H,*L};times=sorted(set(range(18))-matched);assert len(times)==13 and 17 not in times
    dom=[((1<<13)-1)^(1<<i) for i in range(13)]
    X=np.full((13,13,13,13),-1,dtype=np.int16)
    for i,a in enumerate(times):
        for j,b in enumerate(times):
            if i>=j:continue
            for k,c in enumerate(times):
                if c==a:continue
                u=pow((a-c)%17,-1,17)
                for l,d in enumerate(times):
                    if d==b or c==d:continue
                    v=pow((b-d)%17,-1,17)
                    x=did((u-v,u*a-v*b,u*a*a-v*b*b-a+b));X[i,j,k,l]=x;X[j,i,l,k]=x
    return times,dom,X
B=[]
for S in itertools.combinations(range(17),4):
    mask=sum(1<<x for x in S)
    if all(sum(1<<((x+t)%17) for x in S)>=mask for t in range(17)):B.append(S)
assert len(B)==140
DIFF=(np.arange(17)[None,:,None]-np.array(B)[:,None,:])%17
@functools.lru_cache(maxsize=50000)
def exact(hist):
    h=np.array(hist,dtype=np.int16)
    c=h[DIFF].sum(axis=-1)
    return int(np.partition(c,-4,axis=1)[:,-4:].sum(axis=1).max())
def can(H,L,allowed,s):
    times,dom,X=layout(tuple(H),tuple(L));z=np.append(allowed,False)[X]
    adj=np.sum(z*(1<<np.arange(13,dtype=np.int64)),axis=-1).tolist()
    def dfs(todo,ds):
        if not todo:return True
        i=min(todo,key=lambda j:ds[j].bit_count())
        d=ds[i]
        if not d:return False
        rem=[j for j in todo if j!=i]
        while d:
            bit=d&-d;d-=bit;k=bit.bit_length()-1
            new=ds.copy();ok=True
            for j in rem:
                new[j]&=adj[i][j][k]
                if not new[j]:ok=False;break
            if ok and dfs(rem,new):return True
        return False
    return any(dfs(list(I),dom) for I in itertools.combinations(range(13),s))
def mixed(path,T,s):
    records=json.load(open(path));quick=0;count=0
    for H,L,S in records:
        _,F=hist(S);upper=4*np.partition(F,-4,axis=1)[:,-4:].sum(axis=1)
        allow=upper>=T
        if can(H,L,allow,s):
            quick+=1
            for j in np.flatnonzero(allow):allow[j]=exact(tuple(map(int,F[j])))>=T
            assert not can(H,L,allow,s),(H,L,S,T,s)
        count+=1
        if count%250==0:print('CAPACITY PROGRESS',count,'quick survivors',quick,flush=True)
    print('MIXED CAPACITY',path,'T',T,'s',s,'SUPPORTS',count,'EXACT NEEDED',quick,'ZERO',flush=True)
def six(path):
    records=json.load(open(path));cases=0;maxrow=0
    for H,L,S in records:
        assert not L and len(S)<=18
        vals,F=hist(S);Q=np.array(S)
        for j,z in zip(*np.where(F+3*len(S)>=64)):
            w=3+(vals[:,j]==z);bounds=[]
            for t in [0,1,17,*H]:
                b=Q[:,2] if t==17 else (Q[:,0]+t*Q[:,1]+t*t*Q[:,2])%17
                sums=np.bincount(b,weights=w,minlength=17).astype(int);bounds.append(sum(min(17,x) for x in sums))
            best=min(bounds);maxrow=max(maxrow,best);cases+=1;assert best<64
    print('SIX CAPACITY',len(records),'exceptional fibers',cases,'max row bound',maxrow,flush=True)
if __name__=='__main__':
    if sys.argv[1]=='six':six(sys.argv[2])
    else:mixed(sys.argv[2],int(sys.argv[3]),int(sys.argv[4]))
