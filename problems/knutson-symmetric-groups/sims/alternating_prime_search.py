"""Exact 2-local alternating-group index tests, n<=30.
Only nonsplit conjugacy classes (all 2-elements for n>=2).
Restrictions of conjugate nonsymmetric partitions duplicate; self-conjugates
split into two irreducibles with half the restricted values, identical here.
"""
from symmetric_prime_search import *

def transpose(lam): return tuple(sum(a>j for a in lam) for j in range(lam[0])) if lam else ()

def main():
    n0=int(sys.argv[1]) if len(sys.argv)>1 else 2
    n1=int(sys.argv[2]) if len(sys.argv)>2 else 30
    assert 2<=n0<=n1<=30
    for n in range(n0,n1+1):
        t=time.time();ps=partitions(n); fac=factorial(n)//2;e=vp(fac,2)
        types=[mu for mu in power_partitions(n,2) if sum(a%2==0 for a in mu)%2==0]
        assert types[-1]==(1,)*n
        C=np.array([char_column(mu) for mu in types]);rows=[];names=[];mult=[]
        for i,lam in enumerate(ps):
            lt=transpose(lam)
            if lam<lt: continue
            c=C[:,i]
            if lam==lt:
                assert np.all(c%2==0)
                rows.append(c//2); names.append(lam);mult.append(2)
            else:
                rows.append(c);names.append(lam);mult.append(1)
        R=np.array(rows).T; N=len(names); deg=R[-1,:]
        assert sum(int(d)**2*m for d,m in zip(deg,mult))==fac
        # All 2-element classes are nonsplit, and centralizer sizes halve.
        for mod in (1000003,1000033):
            D=R%mod; assert np.array_equal(((D*np.array(mult)[None,:])@D.T)%mod,np.diag([z(mu)//2%mod for mu in types]))
        if e==0: continue
        B=column_basis(R,2,e);memo=set();count=0;eq=0;eq_examples=[];fail=[]
        for i,di in enumerate(deg):
            d=int(di)
            if d%2:continue
            v=e-vp(d,2);support=np.flatnonzero(R[:,i]);key=(tuple(support.tolist()),v)
            if mult[i]==1:
                # Does the naive stricter hook bound hold on supported classes?
                bad=[types[j] for j in support if sum(vp(factorial(k),2) for k in types[j])>v]
                if bad: eq+=1;eq_examples.append((names[i],bad[0]))
            if key in memo:continue
            b=np.zeros(len(support),dtype=np.int64);b[-1]=2**v;A=B[support,:]
            count+=1
            if not solvable_prime(A,b,2,e):
                orig=R[support,:]; ans,cert=solvable_prime(orig,b,2,e,track=True);assert not ans
                modulus,w=cert
                assert all(sum(int(orig[j,k])*w[j] for j in range(len(w)))%modulus==0 for k in range(N))
                assert ((fac//d)*w[-1])%modulus!=0
                print('COUNTEREXAMPLE',n,names[i], 'degree',d,'mod',modulus,'support',len(support),flush=True)
                json.dump(dict(n=n,partition=names[i],degree=d,p=2,modulus=modulus,cycles=[types[j] for j in support],weights=w),open(f'A{n}-counterexample.json','w'),indent=2)
                fail.append((names[i],d,modulus))
            memo.add(key)
        print(f'DONE A{n} 2-local index {2 if fail else 1}:  {N} distinct columns, {len(types)} classes, {count} prime/support tests, strict hook-bound failures {eq}, failures {fail}, strict hook examples {eq_examples[:3]}, {time.time()-t:.2f}s',flush=True)
if __name__=='__main__':main()
