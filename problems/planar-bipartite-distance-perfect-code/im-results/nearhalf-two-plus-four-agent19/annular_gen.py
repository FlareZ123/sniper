import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / "nearhalf-six-agent19"))
import nearhalf_six as A
import itertools as I,collections as C,functools as F

def canonical4():
    n=4;a=((0,1),(2,3));ms=list(A.matchings(list(range(n))))
    stab=[p for p in I.permutations(range(n)) if tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in a))==a]
    seen=set()
    for b,c in I.product(ms,repeat=2):
        if len(A.connected_components(a+b+c,n))>1:continue
        key=min((tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in b)),tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in c))) for p in stab)
        if key in seen:continue
        seen.add(key);yield a,*key

def skeletons():
    n=4
    for a,b,c in canonical4():
        comps=A.connected_components(a+c,n)
        es=tuple(sorted(((x,j),(y,j)) for j,mat in enumerate((a,b,c)) for x,y in mat))
        emb=[]
        for rot in range(0,1<<n,2):
            fs,mp=A.faces(es,rot,n)
            if len(fs)==4:emb.append((rot,fs,mp))
        if not emb:continue
        adj=[[] for i in range(n)]
        for x,y in a+c:adj[x].append(y);adj[y].append(x)
        for seeds in I.product(A.P,repeat=len(comps)-1):
            perms=[None]*n;good=True
            for co,seed in zip(comps,(A.M,)+seeds):
                perms[co[0]]=seed;todo=[co[0]]
                while todo:
                    x=todo.pop()
                    for y in adj[x]:
                        q=A.comp(perms[x],A.S)
                        if perms[y] is None:perms[y]=q;todo.append(y)
                        elif perms[y]!=q:good=False
            if not good or any(perms[y] not in (A.comp(perms[x],s) for s in (A.S,A.U,A.V)) for x,y in b):continue
            for sb in I.product(range(2),repeat=len(comps)-1):
                side=[None]*n
                for co,s in zip(comps,(0,)+sb):
                    for x in co:side[x]=s
                for rot,fs,mp in emb:
                    assert all(mp[x]!=mp[y] for x,y in es)
                    yield tuple(perms),es,tuple(side),rot,fs,mp,0

@F.lru_cache(None)
def theta_candidates(w,dem):
    c=sum(t=='C' for t,i,s in w);d=sum(t=='D' for t,i,s in w);b=sum(t=='B' for t,i,s in w);f=sum(dem)
    W=4*c+5*d+7*b
    assert (c+d)%3==0;s=(c+d)//3
    k=(f+c-b)//3;assert 3*k==f+c-b and k>=0
    # left side of annular curvature: 2k-s+4j-3. Upper bounds: 3j+outercap-2 or j+outercap.
    # outercap=(3s+3k+b)/2
    js=[]
    for j in range(2,(W+18-f)//6+1):
        demand=2*k-s+4*j-3;cap2=3*s+3*k+b
        if 2*demand<=6*j+cap2-4 or 2*demand<=2*j+cap2:
            js.append(j)
    return tuple(js)

@F.lru_cache(None)
def outer_demands(w):
    # All whole-face invariants still apply when the face contains another T component.
    b0=[0]*3;b1=[0]*3;weight=0;parity=0;side=0
    for t,c,s in w:
        b0[c]+={'B':1,'C':-1}.get(t,0);b1[c]+=A.F2[t];weight+=A.weights[t];parity^=A.INV[t,c,s];side+=1-2*s
    assert len(set(b1))==1
    out=[]
    for k in range(max(0,-min(b0)),(weight+6-sum(b0))//3+1):
        f=[k+x for x in b0]
        for bits in I.product(range(2),repeat=3):
            q=parity
            for c,b in enumerate(bits):
                if b:q^=A.INV['F',c,0]
                if (f[c]-b)%2:q^=A.INV['F',c,1]
            if q:continue
            for a in I.product(*(range(b,f[c]+1,2) for c,b in enumerate(bits))):
                if (side+2*sum(a)-sum(f))%3:continue
                dem=tuple(x for c in range(3) for x in (a[c],f[c]-a[c]))
                if theta_candidates(w,dem):out.append(dem)
    return tuple(out)

@F.lru_cache(None)
def inner_demands(w):return tuple(d for d in A.face_demands(w) if A.count_partition_valid(w,d))

def count_cases():
    ct=C.Counter();sur=[]
    for sk in skeletons():
        ct['skeleton']+=1
        f,bs=A.base_data(sk);bd=A.bdata(sk,bs)
        for bits,w in A.fixed_allocs(sk,f):
            ct['fixed']+=1
            for outer in range(len(w)):
                ds=[(outer_demands if i==outer else inner_demands)(tuple(sorted(W))) for i,W in enumerate(w)]
                if any(not d for d in ds):continue
                ct['demands']+=1
                for bundles,ext,alloc in A.supply_options(bd,len(sk[4]),ds):
                    dem=[0]*6
                    for e,z in alloc.items():
                        if outer in e:
                            dem=[x+y for x,y in zip(dem,z[e.index(outer)])]
                    js=theta_candidates(tuple(sorted(w[outer])),tuple(dem));assert js
                    sur.append((sk,f,bits,bd,bundles,ext,alloc,outer,js))
    assert ct==C.Counter(fixed=144,demands=65,skeleton=16),ct
    assert len(sur)==69
    print('counts',ct,'supply',len(sur),file=sys.stderr)
    return sur

def export(sur,out):
    ncases=0
    for sk,fixed,bits,bd,bundles,ext,alloc,outer,js in sur:
        p,es,side,rot,fs,mp,long=sk
        exopts=[]
        for e,zs in bundles.items():
            exopts.append([dict((z[0],k) for z,k in zip(zs,cs)) for cs in A.compositions(ext[e],len(zs)) if all(k<len(z[2]) for k,z in zip(cs,zs))])
        for cs in I.product(*exopts):
            exs={i:k for d in cs for i,k in d.items()};bo={i:opts for i,f,g,v,opts in bd}
            ps=[];labels={};fixed_face={};groups=C.defaultdict(list);idx=0
            for i,(x,y) in enumerate(es):
                if i in bo:w=bo[i][exs[i]]
                else:w=next(w for w in A.paths(A.port(p[x[0]],x[1]),A.port(p[y[0]],y[1]),3) if (len(w)+1)%2==side[x[0]]^side[y[0]])
                ps.append([])
                for j,(t,c) in enumerate(w):
                    s=side[x[0]]^((j+1)%2);labels[idx]='ABCDEF'.index(t)*6+c*2+s;ps[-1].append(idx)
                    if t=='F':groups[tuple(sorted((mp[x],mp[y])))+(2*c+s,)].append(idx)
                    idx+=1
            for b,(i,j,t,c,s) in zip(bits,fixed):fixed_face[ps[i][j]]=mp[es[i][b]]
            assert len(fixed_face)+sum(map(len,groups.values()))==idx
            eidx={a:(i,0) for i,(a,b) in enumerate(es)}|{b:(i,1) for i,(a,b) in enumerate(es)}
            facepos=[]
            for k,face in enumerate(fs):
                w=[]
                for dart in face:
                    i,rev=eidx[dart];w.extend(ps[i][::-1] if rev else ps[i])
                assert len(w)==len(set(w));facepos.append(w)
            ncases+=1
            out.write(f'{idx} {len(fs)} {len(groups)} {outer} {len(js)} '+' '.join(map(str,js))+'\n')
            out.write(' '.join(str(labels[j]) for j in range(idx))+'\n')
            out.write(' '.join(str(fixed_face.get(j,-1)) for j in range(idx))+'\n')
            for w in facepos:out.write(str(len(w))+' '+' '.join(map(str,w))+'\n')
            for (f,g,k),ids in sorted(groups.items()):
                n=alloc[f,g][0][k];assert n<=len(ids)
                out.write(f'{f} {g} {n} {len(ids)} '+' '.join(map(str,ids))+'\n')
            for e in bundles:
                for k in range(6):
                    if e+(k,) not in groups:assert alloc[e][0][k]==0 and alloc[e][1][k]==0
    assert ncases==136
    print('length-specific cases',ncases,file=sys.stderr)

if __name__=='__main__':
    assert len(list(canonical4()))==4
    print('canonical4',len(list(canonical4())),file=sys.stderr)
    export(count_cases(),sys.stdout)
