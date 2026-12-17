#!/usr/bin/env python3
"""One-path high-mutual q12 projections, after the distinct-image zero charge.
Pinned base: four_q12_high90.py blob 3f4aac449497d88415548af023580af01db513d5.
The extra constraints below are necessary, not sufficient, for actual hosts.
"""
from four_q12_high90 import build, profiles
from pathlib import Path
import argparse, hashlib, json, subprocess

INDICES=(0,4,8,12,17,22,29)

def strengthen(q,index):
    E0,n,o,p,x=profiles()[index];mu=frozenset(E0);B=len(mu);y=3;D=range(4);V=tuple(range(13));sat=V[4:];R=tuple(i for i in V if i!=y);m=sum(y in e for e in mu);eps=int(m==2);T=q.T;Z=-T
    def E(i,j):return Z if i==j else T if y in (i,j) else q.v(('E',*sorted((i,j))))
    def F(i,j,k):return Z if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
    def Q(i,j):
        if i==j:return Z
        if i>=4:return E(i,j)
        if i==y:return Z
        if j==y:return Z if tuple(sorted((i,j))) in mu else T
        if tuple(sorted((i,j))) in mu:return Z
        return q.v(('Q',i,j))
    def Res(i,j):return q.conj(E(i,j),-Q(i,j))
    def Tag(i,a,v):return q.conj(Res(i,a),Q(a,i),F(i,a,v)) if len({i,a,v})==3 and i<4 else Z
    odd={i:q.v(('odd',i)) for i in V if i!=y};odd[y]=T
    for i in range(3):q.add(odd[i])
    q.exact([odd[i] for i in sat],4)
    zeros={(i,v):q.conj(Res(i,v),-q.disj(*[Tag(i,a,v) for a in V if a not in (i,v)])) for i in D for v in V if v!=i}
    zall=list(zeros.values());q.min(zall,2*B);q.max(zall,2*B+eps)
    q.exact([zeros[i,y] for i in range(3)],0)
    light=[];slack=[]
    for v in R:
        ts=[Tag(i,a,v) for i in D if i!=v for a in V if a not in (i,v)];zv=[zeros[i,v] for i in D if i!=v];d=q.thresholds(ts,7)
        def path(k):return q.conj(d[2*k],-d[2*k+1])
        if v<3:
            q.max(ts,4);q.exact(zv,0,path(2));q.min(zv,1,path(1));q.max(zv,1+eps,path(1));slack.append(q.conj(path(1),q.thresholds(zv,2)[2]))
        else:
            q.exact(ts,2,-odd[v]);q.exact(zv,0,-odd[v]);q.max(ts,6)
            for k in (1,2,3):
                g=q.conj(odd[v],path(k));q.min(zv,3-k,g);q.max(zv,3-k+(eps if k<3 else 0),g)
                if k<3:slack.append(q.conj(g,q.thresholds(zv,4-k)[4-k]))
            light.append(q.conj(odd[v],path(1)))
    L=q.disj(*light);q.max(slack,eps)
    z_any=[q.disj(*[zeros[i,v] for i in D if i!=v]) for v in V]
    q.exact(z_any,2*B,-L);q.exact(z_any,2*B-1,L)
    q.exact(zall,2*B,-L)
    for v in V:
        hits=[F(i,j,v) for i,j in sorted(mu) if v not in (i,j)]
        q.max(hits,2);q.max(hits,1,-L)
    for i,j in sorted(mu):q.exact([F(i,j,v) for v in V if v not in (i,j)],2,-L)
    for i in D:
        mi=sum(i in e for e in mu);zs=[zeros[i,v] for v in V if v!=i];q.max(zs,mi+(eps if i==y else 0));q.exact(zs,mi,-L)
    # Common saturated residual leaf of two mutually residual unit cliques.
    for a,b in sorted(mu):
        if y not in (a,b):
            for v in sat:q.add(-Res(a,v),-Res(b,v),F(a,b,v))
    # Since each of the m mutual rows gives at least one internal y tag,
    # m=2 exhausts the two tags: no tag at y can have another centre.
    if m==2:
        for i in range(3):
            if tuple(sorted((i,y))) not in mu:
                for a in V:
                    if a not in (i,y):q.add(-Tag(i,a,y))
        for i in range(3):
            if tuple(sorted((i,y))) in mu:q.exact([Tag(i,a,y) for a in V if a not in (i,y)],1)
    return q

def run(index,root,cadical,checker,limit):
    assert index in INDICES;q=build(profiles()[index],3,None);strengthen(q,index);data=q.dimacs();root=Path(root);root.mkdir(parents=True,exist_ok=True);p=root/f'onehigh-{index}.cnf';p.write_bytes(data);proof=p.with_suffix('.lrat')
    r=dict(index=index,vars=len(q.ids),clauses=int(data.splitlines()[0].split()[3]),cnf_sha256=hashlib.sha256(data).hexdigest());print('BUILT',json.dumps(r),flush=True)
    args=[cadical,'-q',str(p)] if not checker else [cadical,'-q','--lrat','--no-binary',str(p),str(proof)]
    try:s=subprocess.run(args,capture_output=True,text=True,timeout=limit)
    except subprocess.TimeoutExpired:r['status']='TIMEOUT';return r
    if s.returncode==20:
        r['status']='UNSAT'
        if checker:
            ck=subprocess.run([checker,str(p),str(proof)],capture_output=True,text=True,timeout=limit)
            if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
            r.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
    elif s.returncode==10:
        r['status']='SAT_RELAXATION';vals={int(t) for l in s.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0};p.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals and k[0] in ('E','F','G','Q','odd')],indent=2))
    else:r.update(status='ERROR',code=s.returncode,output=s.stdout[-500:]+s.stderr[-500:])
    return r

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--list',action='store_true');ap.add_argument('--index',type=int);ap.add_argument('--root',default='/tmp/onehigh90');ap.add_argument('--cadical',default='cadical');ap.add_argument('--checker');ap.add_argument('--limit',type=int,default=300);a=ap.parse_args()
    if a.list:
        for i in INDICES:print(i,profiles()[i])
        return
    r=run(a.index,a.root,a.cadical,a.checker,a.limit);print(json.dumps(r,sort_keys=True),flush=True);Path(a.root,f'manifest-{a.index}.json').write_text(json.dumps(r,indent=2)+'\n')
    if a.checker and r['status']!='LEAN_UNSAT':raise SystemExit(1)
if __name__=='__main__':main()
