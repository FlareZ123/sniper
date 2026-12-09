#!/usr/bin/env python3
import itertools as I, collections as C, functools as F, sys
P=list(I.permutations(range(3)))
Q=[(0,0,0)]+[tuple(r if j==i else -r for j in range(3)) for r in (1,2) for i in range(3)]
M=tuple(range(3)); S=(1,0,2); U=(2,1,0); V=(0,2,1)
AB={'A':(-2,-1),'B':(-2,0),'C':(-2,1),'D':(-1,-2),'E':(-1,0),'F':(-1,2)}
weights={'A':1,'B':7,'C':4,'D':5,'E':4,'F':-1}
def comp(p,q):return tuple(p[i] for i in q)
def mate(z):return tuple(2-v if v>=0 else -3-v for v in z)
def port(p,j):
    z=[0]*3;z[p[1]]=1 if j==1 else -1;z[p[2]]=2 if j==2 else -2
    return tuple(z)
def typ(z):
    c=next(i for i in range(3) if z[(i+1)%3]==z[(i+2)%3]);return next(t for t,x in AB.items() if x==(z[(c+1)%3],z[c])),c
trans=C.defaultdict(set)
for rows in I.product(Q,repeat=3):
    row=tuple(zip(*rows))
    if sorted(len(set(z)) for z in row)==[2,3,3]:
        a,b=[z for z in row if len(set(z))==3];z=next(z for z in row if len(set(z))==2)
        trans[a].add((mate(b),typ(z)));trans[b].add((mate(a),typ(z)))
@F.lru_cache(None)
def paths(a,b,L):
    out=[]
    def go(x,w):
        if x==b:out.append(w);return
        if len(w)>=L:return
        for y,z in sorted(trans[x]):go(y,w+(z,))
    go(mate(a),());return tuple(sorted(set(out),key=lambda w:(len(w),w)))
def matchings(left):
    if not left:yield ();return
    a,*vs=left
    for b in vs:
        for rest in matchings([v for v in vs if v!=b]):yield ((a,b),)+rest

def connected_components(edges,n=6):
    adj=[[] for i in range(n)]
    for a,b in edges:adj[a].append(b);adj[b].append(a)
    unseen=set(range(n));out=[]
    while unseen:
        stack=[min(unseen)];unseen.remove(stack[0]);c=[]
        while stack:
            a=stack.pop();c.append(a)
            for b in adj[a]:
                if b in unseen:unseen.remove(b);stack.append(b)
        out.append(tuple(sorted(c)))
    return out

def faces(es,rot,n=6):
    pair={a:b for e in es for a,b in (e,e[::-1])};seen=set();fs=[];mp={}
    for a in sorted(pair):
        if a in seen:continue
        w=[];b=a
        while b not in seen:
            seen.add(b);w.append(b);v,j=pair[b];b=(v,(j+(-1 if rot>>v&1 else 1))%3)
        assert a==b
        for b in w:mp[b]=len(fs)
        fs.append(tuple(w))
    return tuple(fs),mp

def canonical_graphs():
    # Fix matching a, quotient by its setwise stabilizer; no permutation of edge classes.
    a=((0,1),(2,3),(4,5));ms=list(matchings(list(range(6))))
    stab=[p for p in P6 if tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in a))==a]
    seen=set()
    for b,c in I.product(ms,repeat=2):
        if len(connected_components(a+b+c))>1:continue
        key=min((tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in b)),tuple(sorted(tuple(sorted((p[x],p[y]))) for x,y in c))) for p in stab)
        if key in seen:continue
        seen.add(key)
        yield a,*key
P6=list(I.permutations(range(6)))

def skeletons():
    for a,b,c in canonical_graphs():
        comps=connected_components(a+c)
        es=tuple(sorted(((x,j),(y,j)) for j,mat in enumerate((a,b,c)) for x,y in mat))
        emb=[]
        for rot in range(0,64,2):
            fs,mp=faces(es,rot)
            if len(fs)==5:emb.append((rot,fs,mp))
        if not emb:continue
        # All short a or all long a, as each a-c orbit has a multiple of 3 long edges.
        for long in (0,1):
            if long and len(comps)!=1:continue
            adj=[[] for i in range(6)]
            for mat,swap in ((a,U if long else S),(c,S)):
                for x,y in mat:adj[x].append((y,swap));adj[y].append((x,swap))
            for seeds in I.product(P,repeat=len(comps)-1):
                perms=[None]*6;good=True
                for co,seed in zip(comps,(M,)+seeds):
                    perms[co[0]]=seed;todo=[co[0]]
                    while todo:
                        x=todo.pop()
                        for y,s in adj[x]:
                            q=comp(perms[x],s)
                            if perms[y] is None:perms[y]=q;todo.append(y)
                            elif perms[y]!=q:good=False
                if not good or any(perms[y] not in (comp(perms[x],s) for s in (S,U,V)) for x,y in b):continue
                for sb in I.product(range(2),repeat=len(comps)-1):
                    side=[None]*6
                    for co,s in zip(comps,(0,)+sb):
                        for x in co:side[x]=s
                    for rot,fs,mp in emb:
                        assert all(mp[x]!=mp[y] for x,y in es)
                        yield tuple(perms),es,tuple(side),rot,fs,mp,long


def base_data(skel):
    p,es,side,rot,fs,mp,long=skel
    weight=69
    fixed=[];bopts=[]
    for i,(x,y) in enumerate(es):
        a,b=port(p[x[0]],x[1]),port(p[y[0]],y[1])
        opts=tuple(w for w in paths(a,b,weight+2 if x[1]==1 else 3) if (len(w)+1)%2==side[x[0]]^side[y[0]])
        assert opts
        if x[1]==1:
            # first/last D color and physical side invariant with length.
            assert all(len(w)>=2 and w[0][0]==w[-1][0]=='D' and all(t=='F' for t,c in w[1:-1]) for w in opts)
            assert all(w[0]==opts[0][0] and w[-1]==opts[0][-1] and len(w)%2==len(opts[0])%2 for w in opts)
            fixed += [(i,0,*opts[0][0],side[x[0]]^1),(i,-1,*opts[0][-1],side[y[0]]^1)]
            bopts.append((i,opts))
        else:
            assert len(opts)==1
            fixed += [(i,j,t,c,side[x[0]]^((j+1)%2)) for j,(t,c) in enumerate(opts[0])]
    return fixed,bopts

F2={'A':1,'B':0,'C':-1,'D':-1,'E':1}

def fixed_allocs(skel,fixed):
    p,es,side,rot,fs,mp,long=skel
    # Enumerate second-flux balanced allocations. Each terminal affects just one
    # pairwise flux vector, and each binary decision chooses an adjacent face.
    # Meet in middle on exact vector of face differences (first two colors relative to third).
    vals=[]
    n=len(fs)
    for i,j,t,c,s in fixed:
        f2=F2[t];v=[0]*(2*n)
        opts=[]
        for dart in es[i]:
            f=mp[dart];v=[0]*(2*n)
            if c==2:v[2*f]=v[2*f+1]=-f2
            else:v[2*f+c]=f2
            opts.append(tuple(v))
        vals.append(opts)
    def partial(lo,hi):
        v=[0]*(2*n)
        def go(k,bits):
            if k==hi:
                yield tuple(v),bits;return
            for b,vec in enumerate(vals[k]):
                for i,x in enumerate(vec):v[i]+=x
                yield from go(k+1,bits+(b,))
                for i,x in enumerate(vec):v[i]-=x
        yield from go(lo,())
    mid=len(fixed)//2;tab=C.defaultdict(list)
    for v,b in partial(0,mid):tab[v].append(b)
    for v,b in partial(mid,len(fixed)):
        for a in tab.get(tuple(-x for x in v),[]):
            bits=a+b;w=[[] for _ in fs]
            for bit,(i,j,t,c,s) in zip(bits,fixed):w[mp[es[i][bit]]].append((t,c,s))
            yield bits,w


def vlabel(t,c):
    a,b=AB[t];return tuple(b if i==c else a for i in range(3))
def inv(t,c,s):
    z=vlabel(t,c);out=0
    for i,x in enumerate(z):
        if x<0:out ^= 1<<(2*i+((-x if s==0 else 3+x)-1))
    for k,(i,j) in enumerate(I.combinations(range(3),2)):
        x,y=z[i],z[j]
        if (x<0)!=(y<0):
            h=abs(x)+abs(y);h=h if s==0 else 5-h
            out ^= 1<<(6+k*4+h-1)
    return out
INV={(t,c,s):inv(t,c,s) for t,c,s in I.product(AB,range(3),range(2))}
@F.lru_cache(None)
def face_demands(w):
    # Allowed 6-vector of F counts (exceptional color, side); necessary disk tests.
    b0=[0]*3;b1=[0]*3;weight=0;parity=0;side=0
    for t,c,s in w:
        b0[c]+={'B':1,'C':-1}.get(t,0);b1[c]+=F2[t];weight+=weights[t];parity^=INV[t,c,s];side+=1-2*s
    assert len(set(b1))==1
    out=[]
    for k in range(-min(b0), (weight-sum(b0))//3+1):
        f=[k+x for x in b0];r=max(0,-k,-k-b1[0]);r+=r%2
        if (k or k+b1[0] or r) and 6*r+sum(f)+12>weight:continue
        # All pairwise ring and changed-sign parities.
        for bits in I.product(range(2),repeat=3):
            q=parity
            for c,b in enumerate(bits):
                if b:q^=INV['F',c,0]
                if (f[c]-b)%2:q^=INV['F',c,1]
            if q:continue
            for a in I.product(*(range(b,f[c]+1,2) for c,b in enumerate(bits))):
                if (side+2*sum(a)-sum(f))%3:continue
                out.append(tuple(x for c in range(3) for x in (a[c],f[c]-a[c])))
    return tuple(out)


def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
ZERO=(0,)*6

def bdata(sk,bs):
    p,es,side,rot,fs,mp,long=sk
    out=[]
    for i,opts in bs:
        a,b=es[i]
        cv=[]
        for w in opts:
            cnt=C.Counter((c,side[a[0]]^((j+1)%2)) for j,(t,c) in enumerate(w) if t=='F')
            cv.append(tuple(cnt[c,s] for c in range(3) for s in range(2)))
        assert all(v==tuple(x+k for x in cv[0]) for k,v in enumerate(cv))
        out.append((i,mp[a],mp[b],cv[0],opts))
    return out

def compositions(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for v in compositions(n-a,k-1):yield (a,)+v

# Connected components of b-edge dual graph; underlying simple graph is a forest
# for every enumerated embedding. For each bundle all extensions are interchangeable
# at count level. Check whether demands can be supplied, enumerate length choices later.
def supply_options(bd,n,ds):
    bundles=C.defaultdict(list)
    for i,f,g,v,opts in bd:bundles[tuple(sorted((f,g)))].append((i,v,opts))
    comps=connected_components(tuple(bundles),n)
    for comp0 in comps:
        bedges=[(f,g) for f,g in bundles if f in comp0];assert len(bedges)==len(comp0)-1
        if not bedges:
            if ZERO not in ds[comp0[0]]:return
    # prefilter independently per connected component
    solutions=[]
    for vs in comps:
        if len(vs)==1:continue
        es0=[(f,g) for f,g in bundles if f in vs];base=[tuple(sum(z[1][k] for z in bundles[e]) for k in range(6)) for e in es0];totbase=tuple(sum(v[k] for v in base) for k in range(6));sol=[]
        # leaf stripping order independent of the capacities
        eds={i:set(e) for i,e in enumerate(es0)};vertices=set(vs);elim=[]
        while eds:
            u=next(v for v in sorted(vertices) if sum(v in e for e in eds.values())==1)
            i=next(i for i,e in eds.items() if u in e);v=next(x for x in eds[i] if x!=u);elim.append((i,u,v));del eds[i];vertices.remove(u)
        last=next(iter(vertices))
        for dem in I.product(*(ds[v] for v in vs)):
            total=tuple(sum(z[k] for z in dem) for k in range(6));delta=minus(total,totbase)
            if delta[0]<0 or len(set(delta))>1:continue
            for ext in compositions(delta[0],len(es0)):
                if any(ext[i]>sum(len(z[2])-1 for z in bundles[e]) for i,e in enumerate(es0)):continue
                rest=dict(zip(vs,dem));good=True;alloc={}
                for i,u,v in elim:
                    cap=tuple(x+ext[i] for x in base[i]);x=rest[u];y=minus(cap,x)
                    if min(y)<0:good=False;break
                    rest[v]=minus(rest[v],y)
                    if min(rest[v])<0:good=False;break
                    e=es0[i];alloc[e]=(x,y) if u==e[0] else (y,x)
                if good and rest[last]==ZERO:sol.append((dict(zip(es0,ext)),alloc))
        if not sol:return
        solutions.append(sol)
    for combination in I.product(*solutions):
        extensions={};allocs={}
        for ex,al in combination:extensions.update(ex);allocs.update(al)
        yield bundles,extensions,allocs


@F.lru_cache(None)
def count_score(x):
    if not any(x):return 0
    i=next(i for i,v in enumerate(x) if v)
    best=-100000
    for y in I.product(*(range(v+1) if j!=i else range(1,v+1) for j,v in enumerate(x))):
        a,b,c,d,e,f=y;r=max(0,b-c-f,b+d-a-e-f);r+=(r+a+b+d+f)%2
        u=r+f+c-b;v=r+f+a+e-d-b
        score=0 if r==u==v==0 else 1-r
        best=max(best,score+count_score(minus(x,y)))
    return best

@F.lru_cache(None)
def count_partition_valid(w,dem):
    cnt=[C.Counter(t for t,c,s in w if c==i) for i in range(3)]
    for i,ct in enumerate(cnt):ct['F']=dem[2*i]+dem[2*i+1]
    K=sum(2*ct['F']+ct['C']+ct['A']+ct['E']-ct['D']-2*ct['B'] for ct in cnt)
    u=cnt[0]['F']+cnt[0]['C']-cnt[0]['B'];v=cnt[0]['F']+cnt[0]['A']+cnt[0]['E']-cnt[0]['D']-cnt[0]['B'];r=max(0,-u,-v);r+=r%2
    if u==v==0:return True
    score=sum(count_score(tuple(ct[t] for t in AB)) for ct in cnt)
    return 3*score>=3*r+K+6


def export(sur,out):
    ncases=0
    for sk,fixed,bits,bd,bundles,ext,alloc in sur:
        p,es,side,rot,fs,mp,long=sk
        exopts=[]
        for e,zs in bundles.items():
            exopts.append([dict((z[0],k) for z,k in zip(zs,cs)) for cs in compositions(ext[e],len(zs)) if all(k<len(z[2]) for k,z in zip(cs,zs))])
        for cs in I.product(*exopts):
            exs={i:k for d in cs for i,k in d.items()}
            bo={i:opts for i,f,g,v,opts in bd}
            ps=[];labels={};fixed_face={};groups=C.defaultdict(list);idx=0
            for i,(x,y) in enumerate(es):
                if i in bo:w=bo[i][exs[i]]
                else:w=next(w for w in paths(port(p[x[0]],x[1]),port(p[y[0]],y[1]),3) if (len(w)+1)%2==side[x[0]]^side[y[0]])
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
            out.write(f'{idx} {len(fs)} {len(groups)}\n')
            out.write(' '.join(str(labels[j]) for j in range(idx))+'\n')
            out.write(' '.join(str(fixed_face.get(j,-1)) for j in range(idx))+'\n')
            for w in facepos:out.write(str(len(w))+' '+' '.join(map(str,w))+'\n')
            for (f,g,k),ids in sorted(groups.items()):
                n=alloc[f,g][0][k]
                assert n<=len(ids)
                out.write(f'{f} {g} {n} {len(ids)} '+' '.join(map(str,ids))+'\n')
            for e in bundles:
                for k in range(6):
                    if e+(k,) not in groups:assert alloc[e][0][k]==0 and alloc[e][1][k]==0
    assert ncases==24440
    print('length-specific cases',ncases,file=sys.stderr)

def main():
    assert len(list(canonical_graphs()))==11
    skels=list(skeletons());assert len(skels)==216
    print('skeleton configurations',len(skels),file=sys.stderr)
    cnt=C.Counter();sur=[]
    for sk in skels:
        f,bs=base_data(sk);bd=bdata(sk,bs)
        for bits,w in fixed_allocs(sk,f):
            cnt['fixed']+=1
            ds=[face_demands(tuple(sorted(W))) for W in w]
            if any(not d for d in ds):continue
            cnt['all_faces']+=1
            incident={v for _,f,g,_,_ in bd for v in (f,g)}
            if any(ZERO not in ds[i] for i in range(len(ds)) if i not in incident):continue
            cnt['incident']+=1
            ds=[tuple(d for d in D if count_partition_valid(tuple(sorted(W)),d)) for W,D in zip(w,ds)]
            if any(not d for d in ds):continue
            for bundles,ext,alloc in supply_options(bd,len(sk[4]),ds):
                sur.append((sk,f,bits,bd,bundles,ext,alloc))
    assert cnt==C.Counter(fixed=12768,all_faces=2991,incident=707),cnt
    assert len(sur)==3520
    print('fixed/face/incident',dict(cnt),'count-partition supply',len(sur),file=sys.stderr)
    export(sur,sys.stdout)

if __name__=='__main__':main()
