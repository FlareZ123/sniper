"""Independent exact linear-system replay of the Hilbert-(1,3,2,1) descent.

Every second-order redundant actor is included. Each graph complement is
tested by its full root and commutation equations in A and in A0. The tensor
criterion is not used to decide solvability.
"""
import itertools,json
import numpy as np
from ternary_redundant_actor109 import module,equations,rref,nullspace,rank,P

def h1_basis(X):
    eq=equations(X);Z1=nullspace(eq);B1=np.concatenate(X,axis=0).T%P
    basis=list(rref(B1)[0][:rank(B1)]);out=[]
    for z in Z1:
        if rank(np.array(basis+[z]))>len(basis):basis.append(z);out.append(z)
    return np.array(out,dtype=np.int64)

def matrices_and_rhs_basis(X,Y,lam,cohomology,center):
    h=len(X);a=len(center);I=np.eye(a,dtype=np.int64);L=(I+Y)%P
    J=[(I+x)%P for x in X];Lp=[I,L,L@L%P]
    S=[np.zeros_like(I),I,(I+L)%P]
    M=[J[i]@Lp[lam[i]]%P for i in range(h)]
    rows=[]
    for i in range(h):
        z=np.zeros((a,h*a),dtype=np.int64)
        z[:,i*a:(i+1)*a]=(I+M[i]+M[i]@M[i])%P
        rows.extend(z)
    for i in range(h):
        for j in range(i+1,h):
            z=np.zeros((a,h*a),dtype=np.int64)
            z[:,j*a:(j+1)*a]=(M[i]-I)%P
            z[:,i*a:(i+1)*a]=-(M[j]-I)%P
            rows.extend(z)
    mat=np.array(rows,dtype=np.int64)%P
    right=[]
    for pidx in range(len(cohomology)+1):
        ai=(cohomology[pidx].reshape(h,a) if pidx<len(cohomology) else np.zeros((h,a),dtype=np.int64))
        w=center if pidx==len(cohomology) else np.zeros(a,dtype=np.int64)
        rhs=[]
        for i in range(h):
            alpha=S[lam[i]]@ai[i]%P
            alpha2=(I+Lp[lam[i]])@alpha%P
            cube=(J[i]@alpha+J[i]@J[i]@alpha2+lam[i]*w)%P
            rhs.extend(-cube%P)
        for i in range(h):
            for j in range(i+1,h):
                rhs.extend((J[j]@S[lam[j]]@ai[i]-J[i]@S[lam[i]]@ai[j])%P)
        right.append(rhs)
    return mat,np.array(right,dtype=np.int64).T%P

def main():
    h=3;extra=((0,0,2),(0,1,1),(0,1,2))
    mons,X=module(h,extra);a=len(mons);A0dim=a-1
    X0=[x[:A0dim,:A0dim] for x in X]
    assert all(not np.any(x[A0dim:,:A0dim]) for x in X)
    H1=h1_basis(X);H10=h1_basis(X0)
    center=nullspace(np.concatenate(X,axis=0))[0]
    top=np.zeros(a,dtype=np.int64);top[-1]=1
    gauged=[]
    for coc in H1:
        ai=coc.reshape(h,a)
        choices=[]
        for z in range(P):
            candidate=np.array([(ai[i]-z*X[i]@top)%P for i in range(h)])
            if all(not np.any(X[j]@X[k]@candidate[i]%P) for i in range(h) for j in range(h) for k in range(h)):
                choices.append(candidate)
        assert len(choices)==1
        assert not np.any(choices[0][:,-1])
        gauged.append(choices[0].reshape(-1))
    H1=np.array(gauged,dtype=np.int64)
    projected=H1.reshape(len(H1),h,a)[:,:,:A0dim].reshape(len(H1),-1)
    assert len(H1)==4 and len(H10)==5
    j0=h*(h-1)//2+3+len(H1)
    j00=h*(h-1)//2+2+len(H10)
    assert j0==j00==10
    param=np.array(list(itertools.product(range(P),repeat=len(H1)+1)),dtype=np.int64)
    Ybasis=[X[2]@X[2]%P,X[1]@X[2]%P,X[1]@X[2]@X[2]%P]
    systems=0;group_params=0;section_nullity_checks=0;count_dist={}
    for yc in itertools.product(range(P),repeat=3):
        Y=sum((yc[i]*Ybasis[i] for i in range(3)),start=np.zeros((a,a),dtype=np.int64))%P
        assert not np.any(Y@Y%P)
        Y0=Y[:A0dim,:A0dim]
        counts=np.zeros(len(param),dtype=np.int64)
        for lam in itertools.product(range(P),repeat=h):
            full,rhs=matrices_and_rhs_basis(X,Y,lam,H1,center)
            small,rhs0=matrices_and_rhs_basis(X0,Y0,lam,projected,center[:A0dim])
            # Direct linear solvability, no top-tensor test.
            obs=nullspace(full.T)@rhs%P
            obs0=nullspace(small.T)@rhs0%P
            ok=np.all(param@obs.T%P==0,axis=1)
            ok0=np.all(param@obs0.T%P==0,axis=1)
            assert np.array_equal(ok,ok0),(yc,lam)
            assert h*a-rank(full)==h*A0dim-rank(small),(yc,lam,"extra section directions")
            counts+=ok.astype(np.int64)
            systems+=len(param)-1
            section_nullity_checks+=1
        for n in counts[1:]:count_dist[int(n)]=count_dist.get(int(n),0)+1
        group_params+=len(param)-1
    return {"status":"PASS","hilbert_function":[1,h,2,1],
            "module_dimensions":[a,A0dim],"H1_dimensions":[len(H1),len(H10)],
            "j0_both":j0,"second_order_actors":27,
            "nonzero_cohomology_and_power_parameters":group_params,
            "full_vs_socle_quotient_graph_solvability_checks":systems,
            "equal_section_nullity_checks":section_nullity_checks,
            "split_complement_count_distribution":count_dist}

if __name__=='__main__':print(json.dumps(main()),flush=True)
