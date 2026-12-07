#!/usr/bin/env python3
"""Generate and independently replay rank-3 two-repeat sparse-paving certificates.
Every accepted certificate covers all forbidden triple extensions of its initial F.
The search is heuristic; the certificate replay, not search completeness, proves it.
Python 3 standard library only. See the accompanying manuscript for normalization.
"""
import itertools as I, time, sys, collections, json, hashlib, argparse
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
A=frozenset(range(3))
def fmt(s): return '/'.join(','.join(map(str,sorted(x))) for x in s)
def mask(s): return sum(1<<x for x in s)
def fskey(s): return tuple(sorted(s))

def donor_profiles(d, repeats, group, extra):
    B=frozenset(range(3-d))|frozenset(range(3,3+d)); missing=B-A; out=A-B
    R=tuple(repeats); fresh=3+d+sum(x>=3+d for x in R)
    groups=group+((),)*extra
    rows=[]
    def go(j,n,used):
        if j==len(groups):
            yield (A,)+tuple(rows);return
        g=groups[j]; slots=3-len(g)
        opts=[r for r in R if r not in g]
        for z in range(min(slots,len(opts))+1):
            for extras in I.combinations(opts,z):
                k=slots-z
                rr=frozenset(g+extras+tuple(range(n,n+k)))
                assert len(rr)==3
                rows.append(rr)
                yield from go(j+1,n+k,used)
                rows.pop()
    for rs in go(0,fresh,0):
        if any(all(r in a for a in rs[1:]) for r in out & set(R)): continue
        # All extras beyond a two-outside-row minimum must be needed for at least one outgoing hole.
        need=min(extra, max(0,len(groups)-2))
        if need and any(all(any(r not in a for j,a in enumerate(rs[1:],1) if j!=h) for r in out&set(R)) for h in range(max(3,1+len(group)),len(rs))):continue
        yield rs,B

def patterns(d):
    B=frozenset(range(3-d))|frozenset(range(3,3+d)); R=tuple(range(3+d+2))
    # all pairs except outside gap (outside labels interchangeable)
    for repeats in I.combinations(R,2):
        if 3+d+1 in repeats and 3+d not in repeats:continue
        for groups in ([((3,),)] if d==1 else [((3,4),),((3,),(4,))]):
            for total in range(2,2+len((A-B)&set(repeats))+1):
                if total<len(groups):continue
                yield from ((rs,b,repeats,groups) for rs,b in donor_profiles(d,repeats,groups,total-len(groups)))

def groups3():
    yield ((3,4,5),)
    for x in range(3,6):yield (tuple(y for y in range(3,6) if y!=x),(x,))
    yield ((3,),(4,),(5,))

def prof3(f):
    for group in groups3():
        for extra in range(2 if f==0 else 1):
            for rs,b in donor_profiles(3,(3,f),group,extra):
                if extra and (any(f not in r for r in rs[1:-1]) or f in rs[-1]):continue
                yield rs,b,group

def flip_profiles():
    # current A: f=0, unique slots 1,2. H: e=3, unique slots 4,5.
    # A target {3,unique,unique}; H target {0,unique,unique}.
    # additional donors introduced canonically; each row assigned first available slot.
    used={0,3};sel=[[],[]]
    def go(t,n):
        if t==4:
            # sort donor group choices within each target (order of indistinct unique targets is irrelevant)
            if any(sel[i]!=sorted(sel[i]) for i in range(2)):return
            opts=[]
            for j in range(2,n):
                avail=[a for a in range(3*j,3*j+3) if a not in used]
                opts.append([(None,None)]+[(r,None) for r in (0,3) if len(avail)>=1]+[(0,3)]*(len(avail)>=2))
            for marks in I.product(*opts):
                rows=[frozenset(range(3)),frozenset(range(3,6))]
                for j,(a,b) in enumerate(marks,2):
                    row=list(range(3*j,3*j+3));avail=[x for x in row if x not in used]
                    for p,r in zip(avail,[x for x in (a,b) if x is not None]):row[row.index(p)]=r
                    rows.append(frozenset(row))
                yield tuple(rows),frozenset([3]+sel[0]),frozenset([0]+sel[1])
            return
        i=t//2
        for j in range(n+1):
            if j==i:continue
            free=[a for a in range(3*j,3*j+3) if a not in used]
            if not free:continue
            a=free[0]
            if sel[i] and a<sel[i][-1]:continue
            used.add(a);sel[i].append(a)
            yield from go(t+1,max(n,j+1))
            sel[i].pop();used.remove(a)
    yield from go(0,2)

def find_mono(rs,targets,budget,F,known):
    visited=set();masks={i:t for i,t in targets.items()}
    def go(s,b):
        d=sum(len(t-s[i]) for i,t in targets.items())
        if d==0:return ()
        if b<=0 or (d+1)//2>b:return None
        key=(s,b)
        if key in visited:return None
        visited.add(key)
        choices=[]
        for i,t in targets.items():
            for x in s[i]-t:
                for y in t-s[i]:
                    for j,r in enumerate(s):
                        if j==i or x in r or y not in r or (j in targets and y in targets[j]):continue
                        a=s[i]-{x}|{y};bb=r-{y}|{x}
                        if a in F or bb in F:continue
                        z=list(s);z[i]=a;z[j]=bb
                        cost=sum(v not in known and all(len(v&g)<2 for g in F) for v in (a,bb))
                        gain=1+(j in targets and x in targets[j])
                        choices.append((-gain,cost,i,j,x,y,a,bb,tuple(z)))
        choices.sort(key=lambda t:t[:6])
        for _,_,i,j,x,y,a,bb,z in choices:
            p=go(z,b-1)
            if p is not None:return ((i,j,x,y,a,bb),)+p
        return None
    return go(rs,budget)

def find_general(rs,targets,budget,F,known):
    visited=set();target_keys=tuple(targets);target_union=set().union(*targets.values())
    def lower(s):
        ds=[len(t-s[i]) for i,t in targets.items()];d=sum(ds)
        if len(target_keys)==2:
            i,j=target_keys; c0=len((s[i]-targets[i])&targets[j]); c1=len((s[j]-targets[j])&targets[i]);return max(max(ds),d-min(c0,c1)),d
        return d,d
    def go(s,b):
        lb,d=lower(s)
        if d==0:return ()
        if lb>b:return None
        key=(s,b)
        if key in visited:return None
        visited.add(key);choices=[]
        for i,j in I.combinations(range(len(s)),2):
            a,c=s[i],s[j]
            for x in a-c:
                for y in c-a:
                    p=a-{x}|{y};q=c-{y}|{x}
                    if p in F or q in F:continue
                    z=list(s);z[i]=p;z[j]=q;z=tuple(z)
                    ll,dd=lower(z)
                    if ll>b-1:continue
                    cost=sum(v not in known and all(len(v&g)<2 for g in F) for v in (p,q))
                    relevant=sum(v in target_union for v in (x,y))
                    choices.append((dd,ll,cost,-relevant,i,j,x,y,p,q,z))
        choices.sort(key=lambda t:t[:8])
        for _,_,_,_,i,j,x,y,p,q,z in choices:
            r=go(z,b-1)
            if r is not None:return ((i,j,x,y,p,q),)+r
        return None
    return go(rs,budget)

def canon(rs, A, B, F, e, f):
    # canonical unique names within each row by membership in targets, repeats fixed 30,31.
    rename={e:30,f:31};n=0
    for r in rs:
        for x in sorted(r,key=lambda x:(x not in A,x not in B,x)):
            if x not in rename:rename[x]=n;n+=1
    def cv(xs):return frozenset(rename[x] for x in xs)
    return tuple(cv(r) for r in rs),cv(A),cv(B),frozenset(cv(r) for r in F)

def pure_pairs():
    # Row 0 has only unique labels; a=0. Row 1 targets a.
    # B target donors distinct. H external (2,3,4) or donor of e (1,2,3), or other donor (2,1,3).
    # e always B's first selected label. f either B's second or external.
    # Need also H supplies B's second f vs third unique when f in B.
    out=set()
    for ds in ((2,3,4),(1,2,3),(2,1,3),(2,3,1)):
      n=max(ds)+1; bt=tuple(3*j for j in ds);used={0,*bt}
      # H target two further distinct tokens, allow exactly 0 or 1 common physical token from row 1.
      options=[a for a in range(3*(n+2)) if a not in used]
      for ht in I.combinations(options,2):
        if sum(a//3==1 for a in ht)>1:continue
        nn=max(n,max(ht)//3+1)
        if any(not any(a//3==j for a in ht) for j in range(n,nn)):continue
        if any(tuple(a for a in ht if a//3==j)!=tuple(a for a in options if a//3==j)[:sum(a//3==j for a in ht)] for j in range(nn)):continue
        H=(0,)+ht
        for ftarget in (True,False):
          marks=[]
          for j in range(nn):
            if j==0:marks.append(((None,None),));continue
            free=[a for a in range(3*j,3*j+3) if a not in bt]
            # target vs nontarget choices (at most 2 free); enumerate directly
            es=[bt[0]] if j==ds[0] else [None]+free
            fs=[bt[1]] if ftarget and j==ds[1] else [None]+free
            marks.append(tuple((e,f) for e in es for f in fs if e is None or f is None or e!=f))
          for mr in I.product(*marks):
            mp={a:30 for a,b in mr if a is not None};mp.update({b:31 for a,b in mr if b is not None})
            def cv(t):return frozenset(mp.get(a,a) for a in t)
            rs=tuple(cv(range(3*j,3*j+3)) for j in range(nn));A=cv(bt);B=cv(H)
            if len(A)!=3 or len(B)!=3 or len(rs[1]&B)>1:continue
            # common target occurrences in H are matched to themselves.
            if cv(a for a in ht if a//3==1)!=rs[1]&B:continue
            F=frozenset(frozenset({0})|(rs[j]-{mp.get(a,a)}) for j,a in zip(ds,bt))
            K=frozenset(rs)|{A,B}
            if F&K or any(len(a&b)>1 for a,b in I.combinations(F,2)):continue
            # Choose extra hole if otherwise f occurrence count exceeds remaining row count.
            overload=[r for r in (30,31) if sum(r in row for row in rs)-int(r in A)-int(r in B)>len(rs)-2]
            if overload:
                assert overload==[31] and not ftarget
                # one extra f-hole row, may contain e or not
                for extra in (frozenset((3*nn,3*nn+1,3*nn+2)),frozenset((30,3*nn,3*nn+1))):
                    if extra in F:continue
                    yield canon(rs+(extra,),A,B,F,30,31)
            else:yield canon(rs,A,B,F,30,31)

def profiles():
    B=frozenset((0,3,4))
    for rs,t in sorted({(rs,b) for rs,b,r,g in patterns(2) if set(r)&{3,4}},key=lambda p:(len(p[0]),fmt(p[0]),fmt([p[1]]))):
        yield 'Low',rs,[('fix',[(0,t)],3)],frozenset()
    for rs,t,group in sorted({(rs,b,g) for f in (4,6) for rs,b,g in prof3(f)},key=lambda p:(len(p[2]),fmt(p[0]),p[2])):
        opts=[('fix',[(0,t)],3)]
        if len(group)==3:
            for a in sorted(rs[0]):
                assert not any(a in r for r in rs[1:])
                opts.append(('hard',tuple(frozenset({a})|(r-set(g)) for r,g in zip(rs[1:],group))))
        yield 'Hard',rs,opts,frozenset()
    def pair_opts(a,b):return [('fix',[(0,a)],3),('fix',[(1,b)],3),('fix',[(0,a),(1,b)],6)]
    for rs,a,b in sorted(set(flip_profiles()),key=lambda p:(len(p[0]),fmt(p[0]),fmt(p[1:]))):
        yield 'Flip',rs,pair_opts(a,b),frozenset()
    for rs,a,b,F in sorted(set(pure_pairs()),key=lambda p:(len(p[0]),fmt(p[0]),fmt(p[1:3]),fmt(sorted(p[3],key=fskey)))):
        yield 'Pair',rs,pair_opts(a,b),F

def certify(item):
    kind,rs,opts,F0=item
    K=frozenset(rs)|frozenset(t for o in opts if o[0]=='fix' for i,t in o[1]);memo={};nodes=[]
    assert all(len(r)==3 for r in K|F0) and not K&F0
    assert all(len(a&b)<2 for a,b in I.combinations(F0,2))
    assert len(rs)<=8 and all(0<=x<32 for r in rs for x in r)
    def rec(F):
        if F in memo:return memo[F]
        for ix,o in enumerate(opts):
            if o[0]=='hard' and set(o[1])<=F:
                memo[F]=len(nodes);nodes.append((tuple(sorted(map(mask,F))),ix,(),()));return memo[F]
        p=None
        for finder in (find_mono,find_general):
            for ix,o in enumerate(opts):
                if o[0]!='fix':continue
                p=finder(rs,dict(o[1]),o[2],F,K)
                if p is not None:break
            if p is not None:break
        if p is None:raise ValueError((kind,fmt(rs),opts,fmt(F)))
        cand=[]
        for i,j,x,y,a,b in p:
            for v in (a,b):
                if v not in K and v not in F and v not in cand and all(len(v&g)<2 for g in F):cand.append(v)
        children=tuple(rec(F|{v}) for v in cand)
        memo[F]=len(nodes)
        nodes.append((tuple(sorted(map(mask,F))),ix,tuple(i+8*j+64*x+2048*y for i,j,x,y,a,b in p),children))
        return memo[F]
    root=rec(F0)
    ks=sorted(map(mask,K));initial=sorted(map(mask,F0))
    # Independent integer-mask replay, with no reference to search state.
    s0=list(map(mask,rs));km=set(ks)
    for ni,(ff,oi,moves,children) in enumerate(nodes):
        F=set(ff);o=opts[oi]
        if o[0]=='hard':
            assert not moves and all(mask(r) in F for r in o[1]);continue
        assert len(moves)<=o[2];s=s0.copy();seen=[]
        for m in moves:
            i=m%8;j=m//8%8;x=m//64%32;y=m//2048
            xx=1<<x;yy=1<<y
            assert i!=j and s[i]&xx and not s[j]&xx and s[j]&yy and not s[i]&yy
            s[i]^=xx|yy;s[j]^=xx|yy;seen.extend((s[i],s[j]))
        assert all(s[i]==mask(t) for i,t in o[1]) and not set(seen)&F
        for r in set(seen)-F-km:
            if all((r&f).bit_count()<2 for f in F):
                assert any(j<ni and set(nodes[j][0])<=F|{r} for j in children)
    assert set(nodes[root][0])<=set(initial)
    def rows(xs):return [sorted(r) for r in xs]
    oo=[['fix',[(i,sorted(t)) for i,t in o[1]],o[2]] if o[0]=='fix' else ['hard',rows(o[1])] for o in opts]
    return kind,rows(rs),oo,rows(sorted(K,key=fskey)),rows(sorted(F0,key=fskey)),nodes,root

def emit(path,batch,idx):
    nm='ExchangeTwoRepeat%04d'%idx
    with (path/(nm+'.lean')).open('w') as f:
        f.write('import ExchangeTwoRepeatCore\nopen ExchangeOneRepeat\nnamespace '+nm+'\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
        for i,(kind,rs,opts,K,F,nodes,root) in enumerate(batch):
            oo='['+', '.join('ExchangeOneRepeat.fix ['+', '.join(f'({j}, {t})' for j,t in o[1])+f'] {o[2]}' if o[0]=='fix' else 'ExchangeOneRepeat.hard '+str(o[1]) for o in opts)+']'
            nn='#[\n'+',\n'.join('  ⟨'+str(list(ff))+', '+str(ix)+', '+str(list(ms))+', '+str(list(ch))+'⟩' for ff,ix,ms,ch in nodes)+'\n]'
            f.write(f'def p{i} := ExchangeTwoRepeat.profile {rs} {oo} {K} {F} {nn} {root}\n')
            f.write(f'theorem c{i} : ExchangeTwoRepeat.check p{i} = true := by decide\n')
        f.write('def profiles : List ExchangeTwoRepeat.DagProfile := ['+', '.join('p'+str(i) for i in range(len(batch)))+']\n')
        f.write('theorem all_checked : profiles.all ExchangeTwoRepeat.check = true := by\n  simp [profiles, '+', '.join('c'+str(i) for i in range(len(batch)))+']\n')
        f.write('theorem sound (M : Packing) (p : ExchangeTwoRepeat.DagProfile) (hp : p ∈ profiles)\n    (hk : ∀ r ∈ p.known, M.bad r = false) (hf : ∀ r ∈ p.initial, M.bad r = true) :\n    ∃ o ∈ p.opts, Holds M p.rows o :=\n  ExchangeTwoRepeat.profile_sound M p (List.all_eq_true.mp all_checked p hp) hk hf\n#print axioms sound\nend '+nm+'\n')
    return nm

def main():
    ap=argparse.ArgumentParser();ap.add_argument('out',type=Path);ap.add_argument('--jobs',type=int,default=1);ap.add_argument('--batch-nodes',type=int,default=2000);ap.add_argument('--batch-profiles',type=int,default=100);ap.add_argument('--group',choices=('Low','Hard','Flip','Pair'));ap.add_argument('--offset',type=int,default=0);ap.add_argument('--limit',type=int);a=ap.parse_args()
    a.out.mkdir(parents=True,exist_ok=True);start=time.time();ps=[p for p in profiles() if a.group is None or p[0]==a.group];ps=ps[a.offset:None if a.limit is None else a.offset+a.limit]
    print('profiles',dict(collections.Counter(p[0] for p in ps)),flush=True)
    batch=[];size=0;idx=0;counts=collections.Counter();tot=collections.Counter();dig=hashlib.sha256();modules=[]
    def flush():
        nonlocal batch,size,idx
        if batch:
            modules.append(emit(a.out,batch,idx));idx+=1;size=0;batch=[]
    with ProcessPoolExecutor(max_workers=a.jobs) as pool, (a.out/'certificates.jsonl').open('wb') as f:
        for j,c in enumerate(pool.map(certify,ps,chunksize=1)):
            kind=c[0];counts[kind]+=1;n=len(c[-2]);tot[kind]+=n
            line=(json.dumps(c,separators=(',',':'))+'\n').encode();dig.update(line);f.write(line)
            if batch and (size+n>a.batch_nodes or len(batch)>=a.batch_profiles):flush()
            batch.append(c);size+=n
            if j%500==499:print(j+1,'nodes',sum(tot.values()),'sec',round(time.time()-start,1),flush=True)
    flush();(a.out/'modules.txt').write_text('\n'.join(modules)+'\n')
    print('PASS',dict(counts),'nodes',dict(tot),'modules',len(modules),'sha256',dig.hexdigest(),'sec',round(time.time()-start,1),flush=True)
if __name__=='__main__':main()
