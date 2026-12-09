#!/usr/bin/env python3
"""Independent exact proof verifier; Python standard library only."""
import collections,itertools,json,sys,pathlib
K=5;N=2*K;FULL=(1<<N)-1;D0=(1<<K)-1;SCALE=10**6
A0=[sum(1<<j for j in c) for c in itertools.combinations(range(N),K-1)]
R0=[sum(1<<j for j in c) for c in itertools.combinations(range(N),K)]

def canonical(ds):
    z=[0]*16
    for i in range(N):z[sum(((d>>i)&1)<<j for j,d in enumerate(ds))]+=1
    return min(tuple(z[sum(((m>>p[j])&1)<<j for j in range(4))] for m in range(16)) for p in itertools.permutations(range(4)))

def all_cases():
    D=[r for r in R0 if r!=D0 and (r&D0).bit_count()>=3]
    result={}
    for r,s,t in itertools.combinations(D,3):
        if min((r&s).bit_count(),(r&t).bit_count(),(s&t).bit_count())<3:continue
        ds=[D0,r,s,t]
        key=canonical(ds)
        result.setdefault(key,ds)
    return result

def model(ds):
    A=[a for a in A0 if all((a&d).bit_count()>=2 for d in ds)]
    R=[r for r in R0 if any((r&a)==a for a in A)]
    X=A+R;ai={a:i for i,a in enumerate(A)};ri={r:i+len(A) for i,r in enumerate(R)}
    rows=[]
    def con(d,rhs):rows.append((tuple(d.items()),rhs))
    for i,a in enumerate(A):con({i:K-1,**{ri[a|(1<<j)]:-1 for j in range(N) if not a>>j&1}},0)
    for i,a in enumerate(A):
        for j,c in enumerate(A[:i]):
            if not a&c:con({i:1,j:1},1)
    for r in R:
        if r<(FULL^r) and FULL^r in ri:con({ri[r]:1,ri[FULL^r]:1},1)
        con({ri[r]:-(K-2),**{i:1 for i,a in enumerate(A) if a&r==a}},2)
    fixed={i:1 for i,a in enumerate(A) if any(a&d==a for d in ds)}
    fixed.update({ri[r]:1 for r in ds})
    cells=collections.defaultdict(list)
    for i in range(N):cells[sum(((d>>i)&1)<<j for j,d in enumerate(ds))].append(i)
    group=[]
    for p in itertools.permutations(range(4)):
        mp={c:sum(((c>>j)&1)<<p[j] for j in range(4)) for c in cells}
        if any(len(cells[c])!=len(cells.get(d,[])) for c,d in mp.items()):continue
        cl=list(cells)
        for zz in itertools.product(*(list(itertools.permutations(cells[mp[c]])) for c in cl)):
            a=[0]*N
            for c,t in zip(cl,zz):
                for i,j in zip(cells[c],t):a[i]=j
            assert sorted(a)==list(range(N))
            def image(s):return sum(1<<a[j] for j in range(N) if s>>j&1)
            assert {image(d) for d in ds}==set(ds)
            group.append(tuple(ai[image(x)] if i<len(A) else ri[image(x)] for i,x in enumerate(X)))
    assert group
    return A,R,rows,fixed,group

def verify(fn):
    with open(fn) as f:
        head=json.loads(next(f));ds=head['ds'];assert head['scale']==SCALE
        assert len(ds)==len(set(ds))==4 and all(0<=d<=FULL and d.bit_count()==K for d in ds)
        assert all((a&b).bit_count()>=3 for a,b in itertools.combinations(ds,2))
        A,R,rows,fixed,G=model(ds);nv=len(A)+len(R)
        assert [len(A),len(R),len(G)]==[head['A'],head['R'],head['group']]
        obj=[1]*len(A)+[-1]*len(R);nodes=leaves=0
        def rec(bd,gg):
            nonlocal nodes,leaves
            nodes+=1;line=json.loads(next(f))
            if line[0]=='L':
                _,thr,ww,claimed=line;assert thr in (0,1)
                rem=[thr*SCALE*x for x in obj];ub=0
                for i,w in ww:
                    assert type(i) is int and 0<=i<len(rows) and type(w) is int and w>=0
                    coeff,rhs=rows[i];ub+=w*rhs
                    for j,a in coeff:rem[j]-=w*a
                for j,q in enumerate(rem):ub+=q*bd[j] if j in bd else max(q,0)
                assert ub==claimed and ub<thr*SCALE,(fn,nodes,ub,claimed)
                leaves+=1;return
            assert line[0]=='B';_,j,orbit=line
            assert 0<=j<nv and orbit==sorted({g[j] for g in gg}) and all(z not in bd for z in orbit)
            rec(bd|dict.fromkeys(orbit,0),gg)
            rec(bd|{j:1},[g for g in gg if g[j]==j])
        rec(fixed,G)
        assert json.loads(next(f))==['END',nodes,leaves]
        assert not f.read().strip()
    return canonical(ds),nodes,leaves

if __name__=='__main__':
    d=pathlib.Path(sys.argv[1]);cases=all_cases();assert len(cases)==28
    seen=set();nodes=leaves=0
    for fn in sorted(d.glob('*.jsonl'),key=lambda p:int(p.stem)):
        key,m,l=verify(fn);assert key in cases and key not in seen;seen.add(key);nodes+=m;leaves+=l;print(fn.stem,m,l,flush=True)
    assert seen==set(cases),(len(seen),len(cases))
    print('VERIFIED',len(seen),nodes,leaves)
