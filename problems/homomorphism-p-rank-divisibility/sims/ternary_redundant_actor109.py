"""Exact mod-three cocycle computations for A . (U x C3).

U splits, C3 acts trivially on A, t conjugates x_i by a cocycle a_i,
t^3=w in A^U. The split-complement parameter lambda is cut out by
an explicitly linear obstruction matrix. All arithmetic is in F3.
"""
import itertools, json, math, sys
import numpy as np

P=3
def rref(m):
    a=np.asarray(m,dtype=np.int64).copy()%P
    rows,cols=a.shape
    piv=[]; r=0
    for c in range(cols):
        nz=np.flatnonzero(a[r:,c])
        if not len(nz): continue
        t=r+int(nz[0]); a[[r,t]]=a[[t,r]]
        a[r]=(a[r]*int(pow(int(a[r,c]),-1,P)))%P
        for i in range(rows):
            if i!=r and a[i,c]: a[i]=(a[i]-a[i,c]*a[r])%P
        piv.append(c);r+=1
        if r==rows:break
    return a,piv

def nullspace(m):
    a,piv=rref(m); cols=a.shape[1]
    free=[j for j in range(cols) if j not in piv]
    b=np.zeros((len(free),cols),dtype=np.int64)
    for r,j in enumerate(free):
        b[r,j]=1
        for i,c in enumerate(piv): b[r,c]=-a[i,j]%P
    return b

def rank(m):return len(rref(m)[1])

def module(h,extra):
    mons=[(0,)*h]+[tuple(int(j==i) for j in range(h)) for i in range(h)]+list(extra)
    a=len(mons); index={m:i for i,m in enumerate(mons)}
    X=[]
    for i in range(h):
        mat=np.zeros((a,a),dtype=np.int64)
        for j,m in enumerate(mons):
            n=list(m); n[i]+=1; n=tuple(n)
            if n in index:mat[index[n],j]=1
        # A is the linear dual; use transposed algebra multiplications.
        X.append(mat.T.copy())
    return mons,X

def equations(X):
    h=len(X);a=len(X[0]);rows=[]
    # Cocycle equations for x_i^3 and [x_i,x_j].
    for i in range(h):
        z=np.zeros((a,h*a),dtype=np.int64);z[:,i*a:(i+1)*a]=X[i]@X[i]%P;rows.extend(z)
    for i in range(h):
        for j in range(i+1,h):
            z=np.zeros((a,h*a),dtype=np.int64)
            z[:,j*a:(j+1)*a]=X[i];z[:,i*a:(i+1)*a]=-X[j]
            rows.extend(z)
    return np.array(rows,dtype=np.int64)%P

def analyze(h,extra,full=True):
    mons,X=module(h,extra);a=len(mons);eq=equations(X)
    Z1=nullspace(eq); B1=np.concatenate(X,axis=0).T%P
    basis=list(rref(B1)[0][:rank(B1)])
    oldrank=len(basis);H1=[]
    for z in Z1:
        if rank(np.array(basis+[z]))>len(basis):basis.append(z);H1.append(z)
    H1=np.array(H1,dtype=np.int64)
    fixed=nullspace(np.concatenate(X,axis=0))
    assert len(fixed)==1
    center=fixed[0]
    left=nullspace(eq.T)
    I=np.eye(a,dtype=np.int64);J=[(I+x)%P for x in X]
    def obstruction(coc,w):
        ai=coc.reshape(h,a);rhs=[]
        for i in range(h):
            z=np.zeros((a,h),dtype=np.int64)
            z[:,i]=(X[i]@ai[i]-w)%P
            rhs.extend(z)
        for i in range(h):
            for j in range(i+1,h):
                z=np.zeros((a,h),dtype=np.int64)
                z[:,j]=J[j]@ai[i]%P
                z[:,i]=-J[i]@ai[j]%P
                rhs.extend(z)
        return left@np.array(rhs,dtype=np.int64)%P
    blocks=[obstruction(c,np.zeros(a,dtype=np.int64)) for c in H1]
    blocks.append(obstruction(np.zeros(h*a,dtype=np.int64),center))
    blocks=np.array(blocks,dtype=np.int64)
    # Compress the row dimension without affecting any instance's column rank.
    wide=np.concatenate([b for b in blocks],axis=1)
    _,piv=rref(wide.T)
    blocks=blocks[:,piv,:]
    mu=len(H1); j0=h*(h-1)//2+(a-h-1)+mu
    dist={}; class4={}; examples={}
    for coeff in itertools.product(range(P),repeat=mu+1):
        # Full extension splits iff both the H1 class and t-power vanish.
        if not any(coeff):continue
        v=np.array(coeff,dtype=np.int64)
        matrix=np.tensordot(v,blocks,axes=(0,0))%P
        r=h-rank(matrix);j=j0+r
        dist[j]=dist.get(j,0)+1
        coc=np.tensordot(v[:-1],H1,axes=(0,0)).reshape(h,a)%P
        high=any(np.any(X[i]@X[jj]@coc[k]%P) for i in range(h) for jj in range(h) for k in range(h))
        if high:class4[j]=class4.get(j,0)+1
        if str(j) not in examples or (high and not examples[str(j)]["class4"]):
            examples[str(j)]={"coeff":coeff,"a":coc.tolist(),"w":(coeff[-1]*center%P).tolist(),"r":r,"class4":high}
    return {"h":h,"extra":extra,"a":a,"mu":mu,"j0":j0,"order_log":a+h+1,
            "total":3**(mu+1)-1,"dist":dist,"class4_dist":class4,"examples":examples}

def shapes(h,v):
    mons=[m for m in itertools.product(range(3),repeat=h) if sum(m)==2]
    # At v<=2 all possible downsets have quadratic extras only.
    seen=set()
    for extra in itertools.combinations(mons,v):
        orbit=min(tuple(sorted(tuple(m[i] for i in perm) for m in extra)) for perm in itertools.permutations(range(h)))
        if orbit in seen:continue
        seen.add(orbit);yield orbit

def nontrivial_actor_replay():
    """Independent solvability check for every second-order actor on one module.

    We solve the full commuting-lift equations, without using the top-tensor
    obstruction. Central t-cube parameters do not occur in these equations;
    each of the three choices therefore has the same verdict.
    """
    h=3; extra=((0,0,2),(0,1,1));mons,X=module(h,extra);a=len(mons)
    eq=equations(X); Z1=nullspace(eq);B1=np.concatenate(X,axis=0).T%P
    basis=list(rref(B1)[0][:rank(B1)]);H1=[]
    for z in Z1:
        if rank(np.array(basis+[z]))>len(basis):basis.append(z);H1.append(z)
    H1=np.array(H1,dtype=np.int64)
    cocycles=[]
    for coeff in itertools.product(range(P),repeat=len(H1)):
        c=np.tensordot(np.array(coeff,dtype=np.int64),H1,axes=(0,0)).reshape(h,a)%P
        if any(np.any(X[i]@X[j]@c[k]%P) for i in range(h) for j in range(h) for k in range(h)):
            cocycles.append(c)
    I=np.eye(a,dtype=np.int64);J=[(I+x)%P for x in X]
    Ybasis=[X[2]@X[2]%P,X[1]@X[2]%P]
    checked=0; actors=0; class4_count=len(cocycles)
    for yc in itertools.product(range(P),repeat=2):
        Y=sum((yc[i]*Ybasis[i] for i in range(2)),start=np.zeros((a,a),dtype=np.int64))%P
        L=(I+Y)%P;Lpow=[I,L,L@L%P];S=[np.zeros_like(I),I,(I+L)%P]
        actors+=1
        for lam in itertools.product(range(P),repeat=h):
            if not any(lam):continue
            blocks=[]
            for i in range(h):
                for j in range(i+1,h):
                    block=np.zeros((a,h*a),dtype=np.int64)
                    block[:,j*a:(j+1)*a]=(J[i]@Lpow[lam[i]]-I)%P
                    block[:,i*a:(i+1)*a]=-(J[j]@Lpow[lam[j]]-I)%P
                    blocks.extend(block)
            left=nullspace(np.array(blocks,dtype=np.int64).T)
            for c in cocycles:
                rhs=[]
                for i in range(h):
                    for j in range(i+1,h):
                        rhs.extend((J[j]@S[lam[j]]@c[i]-J[i]@S[lam[i]]@c[j])%P)
                obstruction=left@np.array(rhs,dtype=np.int64)%P
                if not np.any(obstruction):
                    raise AssertionError({"actor":yc,"lambda":lam,"cocycle":c.tolist(),"reason":"unexpected commuting lifts"})
                checked+=1
    return {"status":"PASS","h":h,"extra":extra,"module_dimension":a,
            "cohomology_dimension":len(H1),"class_four_cohomology_parameters":class4_count,
            "second_order_actors":actors,"nonzero_graph_parameters":3**h-1,
            "independent_commuting_lift_systems":checked,"central_power_choices":3,
            "covered_group_power_parameters":actors*class4_count*3}

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='actor-replay':
        print(json.dumps(nontrivial_actor_replay()),flush=True);sys.exit(0)
    h=int(sys.argv[1]) if len(sys.argv)>1 else 3
    vmax=int(sys.argv[2]) if len(sys.argv)>2 else 2
    for v in range(vmax+1):
        for extra in shapes(h,v):
            r=analyze(h,extra)
            print(json.dumps(r),flush=True)
