"""Exhaustive seven-minimum branching census; exact witnesses, no sampling."""
from bounded_fan60 import *
from itertools import combinations

EXPECTED={
5:{2:(43712,15140,28483,34,55),5:(43712,11592,32066,0,54),6:(43712,9328,34331,0,53),7:(43712,16424,27167,62,59),10:(43712,14160,29492,2,58),11:(43712,10612,33039,4,57),16:(0,0,0,0,0)},
6:{2:(284128,177469,106302,100,257),5:(284128,172505,111362,5,256),6:(284128,168280,115594,0,254),7:(284128,184654,99072,134,268),10:(284128,181407,102441,13,267),11:(284128,174829,109017,17,265),16:(87424,52607,34730,16,71)}
}
CATS=('patterns','star','first_jet','second_jet','private_single')

def balanced_conditions(P,ss,ge,wf,pf,tf):
    M=len(P);Z,B,T,SP,req=ge;idx=[j for j in ss if j!=M]+[M];k=len(idx)
    out=[]
    for a,b in combinations(range(k),2):
        if sum(dot(r,Z[idx[a]])*dot(r,Z[idx[b]])<0 for r in P)!=1:continue
        def proj(f):
            x=f[2*a:2*a+2] if a<k-1 else (0,0)
            y=f[2*b:2*b+2] if b<k-1 else (0,0)
            return sub(x,y)
        out.append((sum(any(proj(f)) for f in wf.values()),tuple(f for f in pf.values() if any(proj(f))),tuple(f for f in tf.values() if any(proj(f)))))
    return out

def balanced_fast(cond,on):
    return any(s+sum(f in on for f in D)==sum(f in on for f in J) for s,J,D in cond)

def run_shard(n,fi,cap,shard=None):
    M=7;P=fans(M)[fi];ge=geom(P);st=Counter()
    for m in (range(3,cap+1) if shard is None else (7,)):
        for si,ss in enumerate(combinations(range(2*M),m)):
            if shard is not None and si%2!=shard:continue
            if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
            cond=None
            for fs,on,wf,pf,tf in model(P,ss,ge):
                if cond is None:cond=balanced_conditions(P,ss,ge,wf,pf,tf)
                st['patterns']+=1
                if balanced_fast(cond,on):st['star']+=1;continue
                c=constant_jet(fs,n)
                if c:st[c+'_jet']+=1;continue
                c=private_certificate(tuple(sorted(fs.items())),n)
                assert c=='single',(n,fi,ss,fs,c)
                st['private_single']+=1
    print(n,fi,cap,shard,dict(st),flush=True)
    return st

def run_branch(n,fan=None):
    f=fans(7);branch=[]
    for i,P in enumerate(f):
        T=geom(P)[2]
        if max(sum(len(set(t)&set(u))==2 for u in T if t!=u) for t in T)>2:branch.append(i)
    assert len(f)==22 and branch==[2,5,6,7,10,11,16]
    total=Counter()
    for i in branch:
        if fan is not None and i!=fan:continue
        st=run_shard(n,i,6)
        assert st['patterns']==(0 if i==16 else 43712)
        if n==6:
            for s in (0,1):
                sh=run_shard(n,i,7,s)
                assert sh['patterns']==(43712 if i==16 else 120208)
                st.update(sh)
        assert tuple(st[c] for c in CATS)==EXPECTED[n][i],st
        total.update(st)
    print('TOTAL',n,dict(total),flush=True)
    if fan is None:assert total['patterns']=={5:262272,6:1792192}[n]
    return total

if __name__=='__main__':
    import sys
    run_branch(int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else None)
