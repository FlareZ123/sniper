"""Reproduce the deficit-four, four-distinct-fiber exclusion.

Run: python four_fiber_residual_agent14.py 5
     python four_fiber_residual_agent14.py 7
Requires NumPy, Numba; uses no saved orbit lists or randomized inputs.
"""
import sys,itertools,collections,time
import numpy as np
from numba import njit
from four_fiber_affine_agent14 import param,advance,gauge_states
from four_fiber_moments_agent14 import data,orbits,evaluate
from coarse_modular_certificate_agent14 import D,H,Model,selected_kernels

@njit
def sort4(a):
    for i in range(1,len(a)):
        x=a[i]; j=i
        while j and a[j-1]>x: a[j]=a[j-1]; j-=1
        a[j]=x

@njit
def equal_sorted(a,b):
    if len(a)!=len(b): return False
    for i in range(len(a)):
        if a[i]!=b[i]: return False
    return True

@njit
def eval_options(p,n,nums,ss,lab,reps,offset,baseq,baseqsum,plans,hcount,hd,hn,proj,known_ref,perms,permcount,invmat,M):
    # Candidate families in each direction; each option is four fine quotient points.
    opts=np.full((13,24,4),-1,np.int64); cnt=np.ones(13,np.int64)
    starts=np.zeros((13,4),np.int64)
    for e in range(13):
        k=0
        for z in range(nums[e]):
            starts[e,z]=k
            if ss[e,z]==1:
                q=baseq[e,z]
                q0=(q//n+p*M[offset[e]+2*z])%n
                q1=(q%n+p*M[offset[e]+2*z+1])%n
                opts[e,0,k]=q0*n+q1
            k+=ss[e,z]
        if nums[e]==4: sort4(opts[e,0])
    # Plane multisets from globally singleton directions.
    expected=np.full((len(hn),4),-1,np.int64)
    for h in range(len(hn)):
        f=known_ref[h]
        if f>=0:
            for k in range(4): expected[h,k]=proj[h,f,opts[f,0,k]]
            sort4(expected[h])
    for e in range(13):
        if nums[e]==4: continue
        for z in range(nums[e]):
            s=ss[e,z]
            if s==1: continue
            # Obtain two projected multisets by subtracting known singleton lines.
            vals=np.full((2,4),-1,np.int64)
            for i in range(2):
                h=plans[e,z,i]; q=baseq[e,z]; t=proj[h,e,q]%p
                tmp=np.full(4,-1,np.int64); l=0
                for a in expected[h]:
                    if a%p==t: tmp[l]=a; l+=1
                for z1 in range(nums[e]):
                    if ss[e,z1]!=1: continue
                    q1=opts[e,0,starts[e,z1]]; v=proj[h,e,q1]
                    if v%p!=t: continue
                    found=False
                    for j in range(l):
                        if tmp[j]==v: tmp[j]=-1; found=True; break
                    if not found: return False,opts,cnt
                k=0
                for j in range(l):
                    if tmp[j]>=0: vals[i,k]=tmp[j]; k+=1
                if k!=s: return False,opts,cnt
            # Try every pairing, use the inverse of the two independent forms.
            cand=np.full((24,4),-1,np.int64); nc=0
            for r in range(permcount[s]):
                a=np.full(4,-1,np.int64); xsum=0; ysum=0; good=True
                for j in range(s):
                    x,y=vals[0,j],vals[1,perms[s,r,j]]
                    u=(invmat[e,z,0,0]*x+invmat[e,z,0,1]*y)%n
                    v=(invmat[e,z,1,0]*x+invmat[e,z,1,1]*y)%n
                    q=u*n+v
                    if u%p!=baseq[e,z]//n%p or v%p!=baseq[e,z]%n%p:
                        good=False; break
                    a[j]=q; xsum+=u; ysum+=v
                if not good: continue
                sort4(a[:s])
                for j in range(1,s):
                    if a[j]==a[j-1]: good=False; break
                if not good: continue
                if (xsum-baseqsum[e,z,0]-p*M[offset[e]+2*z])%n or (ysum-baseqsum[e,z,1]-p*M[offset[e]+2*z+1])%n: continue
                for j in range(nc):
                    if equal_sorted(a[:s],cand[j,:s]): good=False; break
                if good: cand[nc]=a; nc+=1
            if not nc: return False,opts,cnt
            old=cnt[e]; start=starts[e,z]
            # Cartesian product; copy backwards so no option is overwritten.
            for i in range(old-1,-1,-1):
                aa=opts[e,i].copy()
                for j in range(nc):
                    idx=i*nc+j; opts[e,idx]=aa
                    opts[e,idx,start:start+s]=cand[j,:s]
            cnt[e]=old*nc
            assert cnt[e]<=24
        c=0
        for i in range(cnt[e]):
            good=True
            for h in range(len(hn)):
                if known_ref[h]<0: continue
                has=False
                for j in range(hcount[h]):
                    if hd[h,j]==e: has=True; break
                if not has: continue
                a=np.empty(4,np.int64)
                for j in range(4): a[j]=proj[h,e,opts[e,i,j]]
                sort4(a)
                if not equal_sorted(a,expected[h]): good=False; break
            if good: opts[e,c]=opts[e,i]; sort4(opts[e,c]); c+=1
        cnt[e]=c
        if c==0: return False,opts,cnt
    return True,opts,cnt

@njit
def all_compat(opts,idx,hcount,hd,proj):
    for h in range(len(hcount)):
        f=hd[h,0]; a=np.empty(4,np.int64)
        for k in range(4): a[k]=proj[h,f,opts[f,idx[f],k]]
        sort4(a)
        for j in range(1,hcount[h]):
            e=hd[h,j]; b=np.empty(4,np.int64)
            for k in range(4): b[k]=proj[h,e,opts[e,idx[e],k]]
            sort4(b)
            if not equal_sorted(a,b): return False
    return True

@njit
def search(X,W,p,n,nums,ss,lab,reps,off,baseq,baseqsum,plans,hcount,hd,hn,proj,known_ref,perms,permcount,invmat,contrib,target):
    stats=np.zeros(5,np.int64); wlen=W.shape[0]; nt=len(target); mod=n*n
    for x in X:
        nonzero=False
        for j in range(12,len(x)):
            if x[j]: nonzero=True; break
        if not nonzero: continue
        stats[0]+=1
        M=np.zeros(wlen,np.int64)
        for j in range(wlen):
            for i in range(len(x)): M[j]+=W[j,i]*x[i]
            M[j]%=p
        good,opts,cnt=eval_options(p,n,nums,ss,lab,reps,off,baseq,baseqsum,plans,hcount,hd,hn,proj,known_ref,perms,permcount,invmat,M)
        if not good: continue
        stats[1]+=1
        sums=np.zeros((13,24,nt),np.int64)
        for e in range(13):
            for j in range(cnt[e]):
                for t in range(nt):
                    for k in range(4): sums[e,j,t]+=contrib[t,e,opts[e,j,k]]
        idx=np.zeros(13,np.int64)
        while True:
            stats[2]+=1; good=True
            for t in range(nt):
                a=0
                for e in range(13): a+=sums[e,idx[e],t]
                if a%mod!=target[t]: good=False; break
            if good:
                stats[3]+=1
                if all_compat(opts,idx,hcount,hd,proj):
                    stats[4]+=1
                    return stats,x,opts,idx
            j=0
            while j<13:
                idx[j]+=1
                if idx[j]<cnt[j]: break
                idx[j]=0; j+=1
            if j==13: break
    return stats,np.zeros(W.shape[1],np.int64),np.zeros((13,24,4),np.int64),np.zeros(13,np.int64)

def prep(p,models,trans):
    n=p*p; Ds,hn,hd,hcount,js,pivs=data()
    xy=np.array(list(itertools.product(range(n),repeat=2)),np.int64)
    proj=np.zeros((len(hn),13,n*n),np.int64)
    for h,v in enumerate(hn):
        for j in range(hcount[h]):
            e=hd[h,j]; proj[h,e]=(xy@v[js[e]])%n
    perms=np.zeros((5,24,4),np.int64); permcount=np.zeros(5,np.int64)
    for s in range(1,5):
        for j,perm in enumerate(itertools.permutations(range(s))):
            perms[s,j,:s]=perm; permcount[s]+=1
    contrib=[]; target=[]
    for M in models:
        for x in trans:
            C=np.empty((13,n*n),np.int64); x=np.array(x,np.int64)
            for e in range(13):
                q=(x[js[e]]-x[pivs[e]]*Ds[e,js[e]])%n; d=(q-xy)%n
                C[e]=n*M.ge[e][d[:,0],d[:,1]]
            for h,v in enumerate(hn):
                e=hd[h,0]
                C[e]-=(hcount[h]-1)*M.gh[tuple(v)][(x@v-proj[h,e])%n]
            contrib.append(C%(n*n)); target.append((n*M.B-4*M.CB)%(n*n))
    return Ds,hn,hd,hcount,js,pivs,proj,perms,permcount,np.array(contrib),np.array(target)

def plans_for(S,p,xs,prepdata):
    n=p*p; W,nums,ss,lab,reps,off,label_idx=xs
    Ds,hn,hd,hcount,js,pivs,proj,perms,permcount,contrib,target=prepdata
    baseq=np.zeros((13,4),np.int64); baseqsum=np.zeros((13,4,2),np.int64)
    for e in range(13):
        qq=(S[:,js[e]]-S[:,pivs[e],None]*Ds[e,js[e]])%n
        for z in range(nums[e]):
            a=reps[e,z]; baseq[e,z]=qq[a,0]*n+qq[a,1]
            baseqsum[e,z]=qq[lab[e]==lab[e,a]].sum(axis=0)%n
    known_ref=np.full(len(hn),-1,np.int64)
    for h in range(len(hn)):
        for e in hd[h,:hcount[h]]:
            if nums[e]==4: known_ref[h]=e; break
    plans=np.full((13,4,2),-1,np.int64); invmat=np.zeros((13,4,2,2),np.int64)
    for e in range(13):
        for z in range(nums[e]):
            if ss[e,z]==1: continue
            clean=[]
            for h in range(len(hn)):
                if known_ref[h]<0 or e not in hd[h,:hcount[h]]: continue
                t=S[reps[e,z]]@hn[h]%p
                if any(ss[e,y]>1 and y!=z and S[reps[e,y]]@hn[h]%p==t for y in range(nums[e])): continue
                clean.append(h)
            assert len(clean)>=2, (S,e,z)
            a,b=clean[:2]; plans[e,z]=a,b
            A=hn[[a,b]][:,js[e]]
            det=int(A[0,0]*A[1,1]-A[0,1]*A[1,0])
            invmat[e,z]=np.array([[A[1,1],-A[0,1]],[-A[1,0],A[0,0]]])*pow(det,-1,n)%n
    return nums,ss,lab,reps,off,baseq,baseqsum,plans,hcount,hd,hn,proj,known_ref,perms,permcount,invmat,contrib,target

if __name__=='__main__':
    p=int(sys.argv[1]); assert p in (5,7); n=p*p
    A=orbits(p,4); R=evaluate(A,p,*data())
    print('ORBIT CENSUS',p,len(A),collections.Counter(map(tuple,R)),flush=True)
    assert len(A)=={5:997,7:12264}[p]
    assert np.all(R[:,0]>=0)
    assert np.all((R[:,1]==0)|((R[:,1]==1)&(R[:,2]==1)))
    B=A[R[:,0]>0]; assert len(B)=={5:36,7:80}[p]
    models=[Model(p,V) for V in selected_kernels(p)]
    prepdata=prep(p,models,[(0,0,0),(1,2,3),(p,0,0),(0,p,0),(0,0,p),(1,1,1)])
    total=np.zeros(5,np.int64)
    for i,S in enumerate(B):
        t=time.monotonic(); xs=param(S,p); W=xs[0]
        g,_,_,_,states=advance(S,p)
        X=gauge_states(states,W.shape[1],p); args=plans_for(S,p,xs,prepdata)
        stats,x,opts,idx=search(X,W,p,n,*args); total+=stats
        print(p,i,'ghost',g,'states',len(states),'vectors',len(X),'stats',stats.tolist(),'seconds',round(time.monotonic()-t,3),flush=True)
        assert not stats[4], (S,x,[opts[e,idx[e]] for e in range(13)])
    print('TOTAL',total.tolist(),flush=True)
    expected={5:100040,7:1210188}[p]
    assert total.tolist()==[expected,expected,expected,0,0]
    print('PASS: all four-distinct-fiber supports excluded',p)
