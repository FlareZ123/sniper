"""Short-scale rank-two terminal census. Uses established A109 bit engine."""
from awan89_dual import *
from itertools import product
from functools import cmp_to_key
from collections import Counter
import json,sys,time,subprocess
from pathlib import Path

def det(a,b):return a[0]*b[1]-a[1]*b[0]
def neg(a):return (-a[0],-a[1])
def cross_sign(a,b):return -1 if det(a,b)>0 else 1 if det(a,b)<0 else 0

def fan_supports(p,q):
    F=[(1,0)]+sorted(signedpath(p)|signedpath(q)|{(0,1)},key=cmp_to_key(cross_sign))
    M=len(F);S=F+[neg(f) for f in F]
    assert all(det(a,b)==1 for a,b in zip(S,S[1:]+S[:1]))
    Z=[(-a[1]-b[1],a[0]+b[0]) for a,b in zip(S,S[1:]+S[:1])]
    def crossing(p):
        a,b=signedparents(p)
        X=[z for z in Z if dot(z,a)>0>dot(z,b)]
        Y=[z for z in Z if dot(z,b)>0>dot(z,a)]
        assert len(X)==len(Y)==2,(p,X,Y)
        return X,Y
    out=set()
    for z in product(*crossing(p),*crossing(q),Z):
        i=next(i for i in range(2*M) if dot(z[0],S[i])<0<dot(z[0],S[i-1]))
        O=(S+S)[i:i+M]
        a,b=O[0],O[-1]
        assert det(a,b)==1
        P=tuple((det(r,b),det(a,r)) for r in O)
        assert P[0]==(1,0) and P[-1]==(0,1)
        zz=[(dot(r,a),dot(r,b)) for r in z]
        rep=[(1,1)]+[(-u[1]-v[1],u[0]+v[0]) for u,v in zip(P,P[1:])]
        rep += [neg(r) for r in rep]
        def sig(r):return tuple(dot(r,t)>0 for t in P)
        si={sig(r):j for j,r in enumerate(rep)}
        assert len(si)==2*M
        ss=tuple(sorted({si[sig(r)] for r in zz}))
        assert M in ss
        out.add((P,ss))
    return out

def run(shards=1,shard=0):
    import fast109 as fast
    import top_fan119 as t
    import weighted109 as w
    assert 0<=shard<shards
    left=residuals()
    assert len(left)==14 and {M for M,p,q in left}=={12}
    supports=set().union(*(fan_supports(p,q) for M,p,q in left))
    assert len(supports)==4368 and len({P for P,ss in supports})==28
    selected=sorted(supports)[shard::shards]
    print('support profiles',len(supports),'fans',len({P for P,ss in supports}),'shard',shard,'of',shards,'selected',len(selected),flush=True)
    blocks=[];dat=[];counts=Counter();start=time.time()
    geom=lru_cache(None)(t.geom)
    for P,ss in selected:
        ge=geom(P)
        if ge is None:counts['branching']+=1;continue
        if len(ss)<3:counts['two_sector']+=1;continue
        if any(set(ss)<=set((a+j)%(2*len(P)) for j in range(len(P))) for a in range(2*len(P))):counts['semicircle']+=1;continue
        if any(all(abs(det(p,q))==1 for q in P if q!=p) for p in P):counts['star']+=1;continue
        rec=fast.prepare(P,ss,ge)
        if rec is None:counts['pruned']+=1;continue
        L,co,imp,on0,off0=rec
        idx=len(dat);dat.append((P,ss,L,co))
        blocks.append(f'{idx} {len(L)} {len(L[0])} {on0} {off0}\n')
        blocks.extend(' '.join(map(str,(ip,c,*f)))+'\n' for f,c,ip in zip(L,co,imp))
    print('prepared',len(dat),'pruning',dict(counts),flush=True)
    binary=Path(fast.__file__).with_name('rank3_109')
    proc=subprocess.run([str(binary)],input=''.join(blocks),text=True,capture_output=True,check=True)
    st=Counter();bad=[];complete=set()
    for line in proc.stdout.splitlines():
        a=line.split()
        if a[0]=='T':
            _,idx,tot,r3,zero=a;idx=int(idx)
            assert idx not in complete and 0<=idx<len(dat);complete.add(idx)
            st['patterns']+=int(tot);st['rank3']+=int(r3);st['zero_support']+=int(zero)
        elif a[0]=='R':
            _,idx,on=a;P,ss,L,co=dat[int(idx)];on=int(on)
            fs={f:c for j,(f,c) in enumerate(zip(L,co)) if c and (on>>j)&1}
            assert fs and w.rank_radical(fs)[0]<3
            cert=w.weighted_certificate(fs)
            if cert:st[cert]+=1;continue
            cat,x,y=t.criterion(fs)
            if cat=='collapse':st['collapse']+=1;continue
            if cat=='pair':
                rest={f:c for f,c in fs.items() if f not in (x,y)}
                if rest and t.nonzero_moment(rest):st['pair']+=1;continue
            c=t.certificate(fs)
            if c:st['geometric']+=1;continue
            st['unresolved']+=1;bad.append((P,ss,list(fs.items())))
        else:raise ValueError(line)
    assert len(complete)==len(dat)
    print('RESULT',shard,shards,dict(st),'elapsed',time.time()-start,flush=True)
    if bad:print('BAD',json.dumps(bad[:20]),flush=True)
    assert st['patterns']==sum(v for k,v in st.items() if k not in ('patterns','zero_support'))
    assert not st['unresolved'] and not st['zero_support'],st
    return st

if __name__=='__main__':
    run(*map(int,sys.argv[1:]))
