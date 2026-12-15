"""Exact seeded balanced-star diagnostic. Sampling is not a classification."""
from separated_binomial60 import *

def verify(Fan,z,h,tt,rng):
    out=[];flat=[x for w in z for x in w]
    T,adj=triangle_graph(Fan)
    for i,j in combinations(range(len(z)),2):
        sep=[r for r in Fan if dot(r,z[i])*dot(r,z[j])<0]
        if len(sep)!=1:continue
        r=sep[0]
        if dot(r,z[i])<0:r=neg(r)
        affected=[(sgn,a,v) for sgn,a,v in tt if coeff_on(v,[(i,1),(j,-1)])!=(0,0)]
        assert all(coeff_on(v,[(i,1),(j,-1)])==r for sgn,a,v in affected)
        if sum(s for s,a,v in affected):continue
        K=sum(s*dot(v,flat) for s,a,v in affected)
        assert K<=0
        L=sum(s<0 for s,a,v in affected)
        star=[t for t in T if canonical(r) in t]
        qs=set()
        for t in star:
            for q in t:
                if q==canonical(r):continue
                if det(r,q)<0:q=neg(q)
                assert det(r,q)==1
                qs.add(q)
        qs=sorted(qs,key=lambda q:dot(r,q))
        assert all(add(a,r)==b for a,b in zip(qs,qs[1:]))
        if dot(qs[0],z[i])<0:
            r=neg(r);qs=[neg(q) for q in qs]
        assert all(dot(q,z[i])>0 and dot(q,z[j])>0 for q in qs)
        at=[t for t in range(len(qs)-1) if dot(coeff(Fan,(qs[t],qs[t+1]),z),flat)<=h]
        di=[t for t in range(1,len(qs)-1) if wt(dot(r,w) for w in z)+wt(dot(qs[t],w) for w in z)<=h]
        assert len(at)==L and len(di)==L-1 and at==list(range(at[0],at[-1]+1))
        assert di==list(range(at[0]+1,at[-1]+1))
        qs=qs[at[0]:at[-1]+2]
        assert K==L*wt(dot(r,w) for w in z)-dot(coeff(Fan,(qs[0],qs[-1]),z),flat)
        if K==0:
            q0,qL=qs[0],qs[-1]
            assert not any(dot(q0,w)<0 and dot(qL,w)<0 for w in z)
            pos=[a for a,w in enumerate(z) if dot(r,w)>0 and 0<dot(qL,w)<dot(r,w)]
            negs=[a for a,w in enumerate(z) if dot(r,w)<0 and 0<dot(q0,w)<-dot(r,w)]
            assert pos and negs and L>=2
            assert not ({i,j}&set(pos+negs))
            for _ in range(5):
                x=[(rng.randrange(-7,8),rng.randrange(-7,8)) for _ in z[:-1]]
                x.append(tuple(-sum(w[b] for w in x) for b in (0,1)))
                fx=[a for w in x for a in w]
                R=sum(dot(r,w) for a,w in enumerate(x) if dot(r,z[a])>0)
                U=[sum(dot(q,w) for a,w in enumerate(x) if dot(q,z[a])>0 and dot(r,z[a])>0) for q in qs]
                V=[sum(dot(q,w) for a,w in enumerate(x) if dot(q,z[a])>0 and dot(r,z[a])<0) for q in qs]
                Q=[u+v for u,v in zip(U,V)]
                d=[R+U[t]-U[t+1] for t in range(L)]
                e=[R+V[t+1]-V[t] for t in range(L)]
                A=[U[t+1]+V[t] for t in range(L)]
                assert sum(d)==Q[0] and sum(e)==Q[-1]
                assert R+sum(R+q for q in Q[1:-1])==sum(A)
                Q2=R**2+sum((R+q)**2 for q in Q[1:-1])-sum(a*a for a in A)
                assert Q2==2*sum(e[s]*d[t] for s in range(L) for t in range(s+1,L))
                assert Q2==sum(s*dot(v,fx)**2 for s,_,v in affected)
                if L==2:
                    assert Q[1]==d[1]+e[0] and A==[R+d[1],R+e[0]]
                else:
                    assert (L-2)*(L-3)//2-(L-2)**2==-(L-2)*(L-1)//2
        out.append((i,j,L,K))
    return out

def scan(k,num,seed):
    rng=Random(seed);formal=Random(seed+100000);stats=Counter()
    for _ in range(5000000):
        h=rng.randrange(20,250);s=sample(k,h,rng)
        if s is None:continue
        z,P=s;Fan=minimum_fan(P,0);M=len(Fan)
        if M<4:continue
        shortest=min(wt(d) for d in P.values())
        if not all(any(abs(det(u,r))>=2 for r in Fan) for u,d in P.items() if wt(d)==shortest):continue
        tt=terms(Fan,z,h)
        if len(tt)==4*M-7:continue
        stats['profiles']+=1
        E=ears(Fan,z);T,adj=triangle_graph(Fan)
        old=False;first=False
        for e in E:
            for i,j in product(e[3],e[4]):
                c,j0,imb,st=group_counter(Fan,z,h,T,adj,e,i,j)
                if (st and len(imb)==j0) or (not st and j0==1 and not imb):first=True
                if not imb and (j0==2 or j0==1 and st):old=True
                if (k-1)%2 and j0==2 and st and len(imb)<=1:old=True
        w=verify(Fan,z,h,tt,formal)
        stats['covered']+=bool(w);stats['new_vs_tested_ear_criteria']+=bool(w) and not old and not first
        stats['choices']+=len(w)
        for i,j,L,K in w:
            if K==0:
                stats['zero_K_L'+str(L)]+=1
                stats['formal_quadratic_checks']+=5
        if stats['profiles']>=num:break
    assert stats['profiles']==num
    print(k,dict(stats),flush=True)
    return stats

if __name__=='__main__':
    total=Counter()
    for k,num in ((6,500),(7,200),(8,200),(9,100)):
        total.update(scan(k,num,602000+k))
    print('TOTAL',dict(total),flush=True)
    assert total['profiles']==1000 and total['choices']==1506
    assert total['covered']==741 and total['new_vs_tested_ear_criteria']==237
    assert total['zero_K_L2']==54 and total['zero_K_L3']==58 and total['zero_K_L4']==11
    assert total['formal_quadratic_checks']==615
