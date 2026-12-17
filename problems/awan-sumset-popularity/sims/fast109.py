"""Mask preparation is exactly top_fan119.model, common rank-3 cert in C++."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import subprocess,sys,time,json
import top_fan119 as t
import weighted109 as w

def prepare(P,ss,ge):
    M=len(P);Z,B,T,SP,req=ge;idx=[j for j in ss if j!=M]
    mask=sum(1<<j for j in ss)
    if any(not mask&r for r in req):return
    def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:t.dot(r,Z[j])))
    wf={p:form([p]) for p in P}
    pf={};tf={}
    for a,b,r in T:
        pf[a,r]=form([a,r]);pf[b,r]=form([b,r])
        if (a,b)!=(P[0],P[-1]):tf[a,b,r]=t.add(wf[a],wf[b])
    def weight(p):return wf[p] if p in wf else wf[t.mul(-1,p)]
    def dominates(f,g):
        d=t.sub(f,g);return all(t.dot(d[2*l:2*l+2],z)>=0 for l,j in enumerate(idx)for z in B[j])
    forbidden=set()
    for a,b in zip(SP,SP[1:]+SP[:1]):
        if any(t.dot(a,Z[j])>0>t.dot(b,Z[j]) for j in ss) and any(t.dot(b,Z[j])>0>t.dot(a,Z[j]) for j in ss):
            forbidden.add(t.add(weight(a),weight(b)))
    if any(t.dot(P[0],Z[j])>0 and t.dot(P[-1],Z[j])>0 for j in ss):
        forbidden.add(t.add(wf[P[0]],wf[P[-1]]))
    allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
    off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
    if on0&off0:return
    implied={f:{g for g in allf if dominates(f,g)}for f in allf}
    for (a,b,r),f in tf.items():
        near=[z for z in T if a in z and b in z]
        assert len(near)==2
        for c,d,e in near:implied[f]|={pf[c,e],pf[d,e]}
    for f in allf:
        todo=list(implied[f]);seen=set(todo)
        while todo:
            g=todo.pop()
            for k in implied[g]-seen:seen.add(k);todo.append(k)
        implied[f]=seen
    on0|=set().union(*(implied[f]for f in on0))
    if on0&off0:return
    off0|={f for f in allf if implied[f]&off0}
    if on0&off0:return
    L=sorted(allf);index={f:i for i,f in enumerate(L)}
    def bm(xs):return sum(1<<index[f] for f in xs)
    co=Counter(wf.values());co.update(tf.values());co.subtract(pf.values())
    return L,[co[f] for f in L],[bm(implied[f]) for f in L],bm(on0),bm(off0)

def census(M,i,shards=1,shard=0):
    P=t.fans(M)[i];ge=t.geom(P);assert ge is not None
    dat=[];blocks=[];sid=0;start=time.time()
    for m in range(3,min(5,2*M)+1):
        for ss in combinations(range(2*M),m):
            if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
            sid+=1
            if (sid-1)%shards!=shard:continue
            z=prepare(P,ss,ge)
            if z is None:continue
            L,co,imp,on0,off0=z;idx=len(dat);dat.append((ss,L,co))
            blocks.append(f'{idx} {len(L)} {len(L[0])} {on0} {off0}\n')
            blocks.extend(' '.join(map(str,(ip,c,*f)))+'\n' for f,c,ip in zip(L,co,imp))
    p=subprocess.run([str(Path(__file__).with_name('rank3_109'))],input=''.join(blocks),text=True,capture_output=True,check=True)
    st=Counter();bad=[];res=[]
    for line in p.stdout.splitlines():
        a=line.split()
        if a[0]=='T':
            _,idx,tot,r3,zero=a;st['patterns']+=int(tot);st['rank3']+=int(r3);st['zero_support']+=int(zero)
        elif a[0]=='R':
            _,idx,on=a;ss,L,co=dat[int(idx)];on=int(on)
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
            if c:st['geometric']+=1;res.append((ss,list(fs.items()),c));continue
            st['unresolved']+=1;bad.append((ss,list(fs.items())))
        else:raise ValueError(line)
    assert st['patterns']==sum(v for k,v in st.items() if k not in ('patterns','zero_support'))
    print('TOTALFAST',M,i,shards,shard,json.dumps(st,sort_keys=True),'seconds',round(time.time()-start,2),flush=True)
    if res:print('FALLBACK',M,i,shards,shard,json.dumps(res),flush=True)
    if bad:print('UNRESOLVED',M,i,shards,shard,json.dumps(bad),flush=True);raise AssertionError('unresolved')
    return st

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('M',type=int);p.add_argument('i',nargs='?',type=int);p.add_argument('--list',action='store_true');p.add_argument('--shards',type=int,default=1);p.add_argument('--shard',type=int,default=0);a=p.parse_args()
    if a.list:print(json.dumps(w.indices(a.M)))
    else:assert a.i in w.indices(a.M);census(a.M,a.i,a.shards,a.shard)
