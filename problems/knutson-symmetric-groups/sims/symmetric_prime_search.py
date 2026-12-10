"""Prime-local variant of symmetric_index_search, exact for n<=30.
Only p-power cycle types; p-local image compression by elementary column
operations over Z/p^e, with at most one pivot column per class. See manuscript.
"""
from symmetric_index_search import *
import json

@lru_cache(None)
def power_partitions(n,p):
    powers=[1]
    while powers[-1]*p<=n:powers.append(powers[-1]*p)
    def gen(m,i):
        if m==0:
            yield ();return
        if i==0:
            yield (1,)*m;return
        a=powers[i]
        for c in range(m//a,-1,-1):
            for tail in gen(m-c*a,i-1): yield (a,)*c+tail
    return tuple(gen(n,len(powers)-1))

def column_basis(A,p,e):
    """Equivalent column image mod p**e; no row operations."""
    M=p**e;A=np.array(A,dtype=np.int64,copy=True)%M
    m,n=A.shape;k=0
    for i in range(m):
        if k==n:break
        row=A[i,k:]
        nz=np.flatnonzero(row)
        if not len(nz): continue
        d=1
        while np.all(row%(d*p)==0):d*=p
        j=k+int(np.flatnonzero(row%(d*p))[0])
        if j!=k:A[:,[k,j]]=A[:,[j,k]]
        if k+1<n:
            inv=pow(int(A[i,k]//d),-1,M//d)
            fac=((A[i,k+1:]//d)*inv)%(M//d)
            A[i:,k+1:]=(A[i:,k+1:]-A[i:,k:k+1]*fac[None,:])%M
            assert not np.any(A[i,k+1:])
        k+=1
    assert not np.any(A[:,k:])
    return A[:,:k]

def main():
    n0=int(sys.argv[1]) if len(sys.argv)>1 else 17
    n1=int(sys.argv[2]) if len(sys.argv)>2 else n0
    assert 1<=n0<=n1<=30, 'int64 bounds only justified through 30'
    for n in range(n0,n1+1):
        t=time.time();ps=partitions(n);N=len(ps); fac=factorial(n)
        deg=char_column((1,)*n)
        assert len(deg)==N and sum(int(d)**2 for d in deg)==fac
        # All degree values from independent hook-length computation.
        for lam,d in zip(ps,deg):
            hook=prod(a-j+sum(b>j for b in lam[i+1:]) for i,a in enumerate(lam) for j in range(a))
            assert hook*int(d)==fac
        total=0
        for p in primes(n):
            e=vp(fac,p); M=p**e
            types=power_partitions(n,p); C=np.array([char_column(mu) for mu in types])
            assert types[-1]==(1,)*n
            assert np.array_equal(C[-1],deg)
            assert C.shape==(len(types),N)
            # Exact independent column orthogonality using Python ints if n>20.
            if fac<=2**63-1:
                assert np.array_equal(C@C.T,np.diag([z(mu) for mu in types]))
            else:
                for mod in (1000003,1000033):
                    D=C%mod
                    assert np.array_equal((D@D.T)%mod,np.diag([z(mu)%mod for mu in types]))
            B=column_basis(C,p,e); memo=set(); count=0
            for i,di in enumerate(deg):
                d=int(di)
                if d%p:continue
                support=np.flatnonzero(C[:,i]);v=e-vp(d,p);key=(tuple(support.tolist()),v)
                if key in memo:continue
                A=B[support,:]
                b=np.zeros(len(support),dtype=np.int64);b[-1]=p**v
                count+=1
                if not solvable_prime(A,b,p,e):
                    # Get dual certificate directly on original, uncompressed lattice.
                    R=C[support,:]
                    ans,cert=solvable_prime(R,b,p,e,track=True);assert not ans
                    modulus,w=cert
                    assert all(sum(int(R[j,k])*w[j] for j in range(len(w)))%modulus==0 for k in range(N))
                    assert ((fac//d)*w[-1])%modulus!=0
                    print('COUNTEREXAMPLE',n,ps[i], 'degree',d,'p',p,'mod',modulus,'support',len(support),'time',time.time()-t,flush=True)
                    json.dump(dict(n=n,partition=ps[i],degree=d,p=p,modulus=modulus,cycles=[types[j] for j in support],weights=w),open(f'/tmp/a15-review/S{n}-counterexample.json','w'),indent=2)
                    return
                memo.add(key)
            total+=count
            print(f'n={n} p={p}: {len(types)} classes, {B.shape[1]} image generators, {count} tests PASS, elapsed {time.time()-t:.2f}s',flush=True)
        print(f'PASS n={n}: {total} unique prime/support/target checks, elapsed {time.time()-t:.2f}s',flush=True)

if __name__=='__main__':main()
