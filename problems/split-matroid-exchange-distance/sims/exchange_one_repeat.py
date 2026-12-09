#!/usr/bin/env python3
"""Generate and replay exact bounded profiles for the one-repeat sparse-paving theorem.
Python 3.13.5; no third-party packages. The proof checker is ExchangeOneRepeatCore.lean.
The search is only a certificate producer: correctness is the Lean replay, not BFS completeness.
"""
import itertools as it
from collections import Counter, deque
import json,sys
from pathlib import Path
from hashlib import sha256

def norm(rs,lim):
    seen={};out=[]
    for r in rs:
        out.append(frozenset(a if a<lim else seen.setdefault(a,lim+len(seen)) for a in sorted(r)))
    return tuple(out)

def profiles(d,e):
    A=frozenset(range(3));B=frozenset(range(3-d))|frozenset(range(3,3+d));lim=4+d
    # e in A or B or outside (=3+d). choose distinct occurrence donors, optionally additional buffer.
    D=[[(3,)]] if d==1 else [[(3,4)],[(3,),(4,)]]
    for ds in D:
        n=max(2,len(ds))
        for extra in range(2 if e in A-B and len(ds)==2 else 1):
            groups=ds+[()]*(n+extra-len(ds))
            # if both chosen donors contain e and e is outgoing, one extra hole is needed.
            q=lim;rows=[]
            for g in groups:
                rows.append(tuple(g)+tuple(range(q,q+3-len(g))));q+=3-len(g)
            opts=[(None,) if e in r else (None,)+tuple(a for a in r if a>=lim) for r in rows]
            for marks in it.product(*opts):
                rs=tuple(frozenset(e if a==b else a for a in r) for b,r in zip(marks,rows))
                if e in A-B:
                    if all(e in r for r in rs):continue
                    if extra and (not all(e in r for r in rs[:2]) or e in rs[-1]):continue
                yield (A,)+norm(rs,lim),B

def neighbors(rows,F):
    for i,j in it.combinations(range(len(rows)),2):
        a,b=rows[i],rows[j]
        for x in a-b:
            for y in b-a:
                p=a-{x}|{y};q=b-{y}|{x}
                if p in F or q in F:continue
                r=list(rows);r[i]=p;r[j]=q
                yield tuple(r),(i,j,x,y),(p,q)

def goalpath(rs,targets,budget,F,monotone=False):
    # BFS exact on full state; optional pair-monotone DFS handled separately.
    def goal(s):return all(s[i]==t for i,t in targets.items())
    if goal(rs):return (),frozenset()
    seen={rs};q=deque([(rs,(),frozenset())])
    while q:
        s,seq,cond=q.popleft()
        for r,op,ps in neighbors(s,F):
            if r in seen:continue
            if monotone and any((r[i]&t)<(s[i]&t) or not (s[i]&t)<= (r[i]&t) for i,t in targets.items()):continue
            c=cond|frozenset(ps);p=seq+(op,)
            if goal(r):return p,c
            if len(p)<budget:seen.add(r);q.append((r,p,c))
    return None

def fmt(rs):return '/'.join(','.join(map(str,sorted(r))) for r in rs)

def canon(rs, A, B, e):
    # labels A and B numbered 0..5 with e one of them or outside, other unique
    seen={};out=[];start=7 if e==6 else 6
    for r in rs:
        out.append(frozenset(a if a<start else seen.setdefault(a,start+len(seen)) for a in sorted(r)))
    return tuple(out)

def prof3(t,e):
    # physical token labels 0,1,2 are row I; target 3,4,5 are unique occurrence tokens.
    # t donor pattern: [345], [34],[5], [3],[4],[5]
    D={1:[(3,4,5)],2:[(3,4),(5,)],3:[(3,),(4,),(5,)]}[t]
    count=7 if e==6 else 6;rows=[]
    for ds in D:
        rows.append(tuple(ds)+tuple(range(count,count+3-len(ds))));count+=3-len(ds)
    opts=[]
    for r in rows:
        if e in r:opts.append((None,))
        else:opts.append((None,)+tuple(a for a in r if a>=6))
    # e may occur in multiple donor rows through unused filler tokens
    out=set()
    for places in it.product(*opts):
        rs=tuple(frozenset(e if a==b else a for a in r) for b,r in zip(places,rows))
        if any(len(r)<3 for r in rs):continue
        out.add(canon(rs,frozenset(range(3)),frozenset(range(3,6)),e))
    return out

def pairs():
    # i=0 h=1; choose e-donor, y-donor, z-donor. h is either external, e-donor or y-donor.
    out=set()
    for ds in ((2,3,4),(1,2,3),(2,1,3)):
        n=max(ds)+1
        # target of h: a=0 and two additional distinct occurrence tokens
        I=tuple(3*j for j in ds)
        opts=[x for x in range(3*(n+2)) if x//3!=1 and x!=0 and x not in I]
        for extra in it.combinations(opts,2):
            # only canonical choices from each source row
            if any(tuple(x for x in extra if x//3==j)!=tuple(x for x in opts if x//3==j)[:sum(x//3==j for x in extra)] for j in range(n+2)):continue
            nn=max(n,max(extra)//3+1)
            if any(j>=n and not any(x//3==j for x in extra) for j in range(n,nn)):continue
            H=(0,)+extra
            allowed=[]
            for j in range(nn):
                if j==ds[0]:allowed.append((3*j,))
                elif j in (0,ds[1],ds[2]):allowed.append((None,))
                else:
                    ts=[x for x in H if x//3==j]
                    us=[x for x in range(3*j,3*j+3) if x not in H]
                    allowed.append((None,)+tuple(ts[:1])+tuple(us[:1]))
            for marks in it.product(*allowed):
                E=21;ms=set(x for x in marks if x is not None)
                def conv(xs):return frozenset(E if x in ms else x for x in xs)
                rs=tuple(conv(range(3*j,3*j+3)) for j in range(nn))
                A,B=conv(I),conv(H)
                if len(B)!=3 or rs[1]&B:continue
                # canonical rename unused actual labels; retain i and h target distinctions via row order
                norm={E:E};q=0
                # actual row labels mostly already canonical; remove gaps from deleted physical e marks
                for r in rs:
                    for x in sorted(r):
                        if x not in norm:norm[x]=q;q+=1
                def cn(r):return frozenset(norm[x] for x in r)
                rs=tuple(cn(r) for r in rs);A=cn(A);B=cn(B)
                F=frozenset(frozenset({0})| (rs[j]-{E if j==ds[0] else norm[3*j]}) for j in ds)
                out.add((rs,A,B,F))
    return out

def mono(rs,ts,budget,F):
    # Monotone targeted exchanges, allowing gain in both targets; no correct target token is lost.
    memo=set()
    def go(s,k):
        if all(s[i]==t for i,t in ts.items()):return (),frozenset()
        if k<=0:return None
        key=(s,k)
        if key in memo:return None
        memo.add(key)
        for i,t in ts.items():
            for x in s[i]-t:
                for y in t-s[i]:
                    for j,r in enumerate(s):
                        if j==i or x in r or y not in r or (j in ts and y in ts[j]):continue
                        a=s[i]-{x}|{y};b=r-{y}|{x}
                        if a in F or b in F:continue
                        z=list(s);z[i]=a;z[j]=b
                        out=go(tuple(z),k-1)
                        if out is not None:
                            p,c=out;return ((i,j,x,y),)+p,c|{a,b}
        return None
    return go(rs,budget)

def enc(p):return [i+8*j+64*x+2048*y for i,j,x,y in p]

def find(rs,opts,F,finder):
    for i,op in enumerate(opts):
        if op[0]=='hard':
            if set(op[1])<=F:return i,(),frozenset()
        else:
            z=finder(rs,dict(op[1]),op[2],F)
            if z is not None:return i,*z
    return None

def tree(rs,opts,K,F=frozenset(),finder=goalpath):
    z=find(rs,opts,F,finder)
    if z is None:raise ValueError((rs,opts,F))
    idx,p,C=z;out=[[idx]+enc(p)];r=list(rs);cand=[]
    for i,j,x,y in p:
        a,b=r[i],r[j];r[i]=a-{x}|{y};r[j]=b-{y}|{x}
        for f in (r[i],r[j]):
            if f not in K and f not in F and f not in cand and all(len(f&g)<=1 for g in F):cand.append(f)
    for f in cand:out.extend(tree(rs,opts,K,F|{f},finder))
    return out

def prof(rs,opts,known,F,finder):
    cert=tree(rs,opts,known,F,finder)
    return [list(map(sorted,rs)),[[op[0],[[i,sorted(r)] for i,r in op[1]],op[2]] if op[0]=='fix' else ['hard',list(map(sorted,op[1]))] for op in opts],list(map(sorted,sorted(known,key=lambda r:sorted(r)))),list(map(sorted,sorted(F,key=lambda r:sorted(r)))),cert]

def fix(ts,budget):return ('fix',list(ts.items()),budget)
def single(rs,b,d):return prof(rs,[fix({0:b},d)],frozenset(rs)|{b},frozenset(),goalpath)

def base():
    A=frozenset(range(3));out=[]
    for e in (False,True):
        B=frozenset((0,3,4) if e else (3,4,5));shared=A&B;left=sorted(A-shared);right=sorted(B-shared)
        for d in range(1,len(left)+1):
            T=A-set(left[:d])|set(right[:d]);U=B-set(right[:d])|set(left[:d]);rs=(A,B)
            out.append(prof(rs,[fix({0:T,1:U},3)],frozenset(rs)|{T,U},frozenset(),goalpath))
    return out

def local():
    out=[]
    for d,es in [(1,[0,2,3,4]),(2,[0,1,3,4,5])]:
        for e in es:
            for rs,b in sorted(set(profiles(d,e)),key=lambda p:fmt(p[0])):
                out.append(single(rs,b,d+1))
    return out

def hard():
    out=[];A=frozenset(range(3));B=frozenset(range(3,6))
    # all profiles for e in target B; include both t2 placement variants.
    ps={(t,e,rs) for t,e in [(1,3),(2,3),(2,5),(3,3)] for rs in prof3(t,e)}
    for t,e,rs in sorted(ps,key=lambda p:(p[0],p[1],fmt(p[2]))):
        opts=[fix({0:B},3)]
        if t==3 and sum(e in r for r in rs)==1:
            opts.extend(('hard',[frozenset({x})|(r-{y}) for r,y in zip(rs,range(3,6))]) for x in A)
        out.append(prof((A,)+rs,opts,frozenset((A,B)+rs),frozenset(),mono))
    return out

def pair():
    out=[]
    for rs,A,B,F in sorted(pairs(),key=lambda p:(fmt(p[0]),fmt([p[1]]),fmt([p[2]]),fmt(p[3]))):
        K=frozenset(rs)|{A,B}
        if F&K:continue
        assert all(len(f&g)<=1 for f,g in it.combinations(F,2))
        opts=[fix({1:B},3),fix({0:A},3),fix({0:A,1:B},6)]
        out.append(prof(rs,opts,K,F,mono))
    return out

def emit(groups,outdir):
    outdir=Path(outdir);outdir.mkdir(exist_ok=True,parents=True)
    files=[]
    for group,ps in zip(('Base','Local','Hard','Pair'),groups):
        batches=[];batch=[];size=0
        for k,p in enumerate(ps):
            if batch and size+len(p[-1])>1200:batches.append(batch);batch=[];size=0
            batch.append((k+1,p));size+=len(p[-1])
        if batch:batches.append(batch)
        for b,batch in enumerate(batches,1):
            name=f'ExchangeOneRepeat{group}{b:02}'
            path=outdir/(name+'.lean');files.append(path.name)
            with open(path,'w') as f:
                f.write(f'import ExchangeOneRepeatCore\nopen ExchangeOneRepeat\nnamespace {name}\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
                nums=[]
                for k,(rs,opts,K,F,cert) in batch:
                    nums.append(k)
                    opts='['+', '.join('fix ['+', '.join(f'({i}, {r})' for i,r in op[1])+f'] {op[2]}' if op[0]=='fix' else f'hard {op[1]}' for op in opts)+']'
                    f.write(f'def p{k} := profile {rs} {opts} {K} {F} {cert}\n')
                    f.write(f'theorem c{k} : check p{k} = true := by decide\n')
                f.write('def profiles : List Profile := ['+', '.join('p'+str(i) for i in nums)+']\n')
                f.write('theorem all_checked : profiles.all check = true := by\n  simp [profiles, '+', '.join('c'+str(i) for i in nums)+']\n')
                f.write('theorem sound (M : Packing) (p : Profile) (hp : p ∈ profiles)\n    (hk : ∀ r ∈ p.known, M.bad r = false) (hf : ∀ r ∈ p.forced, M.bad r = true) :\n    ∃ o ∈ p.opts, Holds M p.rows o :=\n  profile_sound M p (List.all_eq_true.mp all_checked p hp) hk hf\n#print axioms sound\nend '+name+'\n')
    return files

if __name__ == '__main__':
    outdir = Path(sys.argv[1] if len(sys.argv)>1 else 'one_repeat_replay')
    outdir.mkdir(parents=True,exist_ok=True)
    groups=[base(),local(),hard(),pair()]
    for name,group in zip(('base','local','hard','pair'),groups):
        print(name,len(group),sum(len(p[-1]) for p in group),sum(len(n)-1 for p in group for n in p[-1]),flush=True)
    data=json.dumps(groups,separators=(',',':')).encode()
    (outdir/'allcert.json').write_bytes(data)
    print('sha256',sha256(data).hexdigest())
    print('\n'.join(emit(groups,outdir)))
