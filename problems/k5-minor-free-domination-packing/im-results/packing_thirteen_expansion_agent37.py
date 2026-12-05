#!/usr/bin/env python3
"""Necessary decorated-face consistency for ordinary girth-eight residuals.
Runs the pinned Agent52 seven-coordinate DP, retaining additional exact
rotation demands and the central-double-overlap balance.
Agent37 expansion-filtered variant; original wrapper blob 15e03e4a5abffc147ae9e9197e50042f35eb6826.
Usage: python packing_thirteen_expansion_agent37.py D h q [max_k]
"""
from pathlib import Path
from hashlib import sha1
import sys

BASE_SHA = '7a64b004e4448899f2e45a7bd788a7b3ccf6a2cd'
p = Path(__file__).with_name('packing_twelve_bad_face_ports_agent52.py')
if not p.exists():
    p = Path(__file__).with_name('base.py')
raw = p.read_bytes()
assert sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest() == BASE_SHA
src = raw.decode()

def patch(old, new):
    global src
    assert src.count(old)==1, old
    src=src.replace(old,new)

# Three demand coordinates per LL,LH,LO corner:
# support/nonoverlap, support/overlap, nonsupport/nonoverlap.
# The digits count arms, not faces; each high has at most five arms.
patch('def face_types(q,epsilon,Qmax):', '''DW = { (ct,kind,over): 128**(3*j+k) for j,ct in enumerate((0,1,3))
       for k,(kind,over) in enumerate(((1,0),(1,1),(0,0))) }
YW={ct:128**(9+j) for j,ct in enumerate((0,1,3))}
SW={ct:128**(12+j) for j,ct in enumerate((0,1,3))}

def decorate_face(s,high):
    n=len(s)
    slots={};allslots={};sh=defaultdict(list)
    for u in high:
        a=0 if s[u-1] and (u-1)%n in high else 1 if s[u-1] else 2
        b=0 if s[u] and (u+1)%n in high else 1 if s[u] else 2
        ct=ctype(*sorted((a,b)),1)
        for d in (-1,1):
            v=(u+d)%n; w=(u+2*d)%n
            edge=lambda x: s[x%n if d==1 else (x-1)%n]
            if not edge(u) or v in high: continue
            allslots[u,d]=(ct,v,w)
            if w in high:
                if edge(v):sh[v].append(ct)
                continue
            # U can only continue S-to-low (support) or O-to-low.
            k=edge(v)
            pair=((u+3*d)%n,-d) if k and edge(w) and (u+3*d)%n in high else None
            slots[u,d]=(ct,k,pair)
    keys=sorted(slots); idx={x:i for i,x in enumerate(keys)}
    pairs=[(i,idx[t]) for i,x in enumerate(keys) for t in (slots[x][2],)
           if t is not None and i<idx[t]]
    for marks in product(*(range(3) if slots[x][1] else range(2) for x in keys)):
        if any(bool(marks[i])!=bool(marks[j]) for i,j in pairs): continue
        dkey=sum(DW[slots[x][0],slots[x][1],m-1] for x,m in zip(keys,marks) if m)
        # A bad-O U's Y neighbor is outside Z; an S continuation
        # reaches its central Z mate. These roles cannot coincide.
        zr=set();yr=set()
        for (u,d),m in zip(keys,marks):
            if not m:continue
            v=(u+d)%n;w=(u+2*d)%n;zr.add(v)
            if slots[u,d][1]:zr.add(w)
            else:yr.add(w)
        if zr & yr:continue
        # If such a Y neighbor is itself a low S arm on this face,
        # its *third* direction must be S to a high (the good side
        # of its O edge is not this bad face). Match this requirement
        # to a distinct SH continuation on its opposite high-arm side.
        dkey+=sum(YW[ct] for ct,v,w in allslots.values() if v in yr)
        oo=sum(marks[i]==marks[j]==2 for i,j in pairs)
        # Each SH corner may support at most one such requirement.
        for xs in product(*((0,)+tuple(SW[ct] for ct in ts) for ts in sh.values())):
            yield dkey+sum(xs),oo

@lru_cache(None)
def face_types(q,epsilon,Qmax,decorated=False):''')
patch('              ans.add((ch,excess,Q,vs))', '''              if decorated:
                zcap=sum(u not in high and s[u-1] and s[u] and (u-1)%n in high and (u+1)%n in high for u in range(n))
                ans.update((ch,excess,Q,vs,dkey,oo,zcap) for dkey,oo in decorate_face(s,high))
              else: ans.add((ch,excess,Q,vs))''')
patch('@lru_cache(None)\ndef canonical(n,es):', '''def subset_digits(a,b,bits,n):
    mask=(1<<bits)-1
    return all(((a>>(i*bits))&mask)<=((b>>(i*bits))&mask) for i in range(n))

@lru_cache(None)
def decks(q,e,Q):
    # Least excess for each exact (corner vector, demand vector, overlap pairs,
    # long-face budget). All contributions are nonnegative.
    ft=face_types(q,e,Q,True)
    dp=[{} for _ in range(q+1)];dp[0][(0,0,0,0,0)]=0
    for c in range(q):
        for (v,d,g,f,zcap),ex in dp[c].items():
            for cc,ee,ff,x,y,z,zz in ft:
                if c+cc>q or ex+ee>e or f+ff>Q:continue
                key=(v+x,d+y,g+z,f+ff,zcap+zz)
                if ex+ee<dp[c+cc].get(key,e+1):dp[c+cc][key]=ex+ee
    exact=[]
    for r in dp:
        t={}
        for v,d,g,f,zcap in r:
            key=(v,d,g); t[key]=max(t.get(key,-1),zcap)
        exact.append(t)
    proj=[];cur={}
    for r in exact:
        for v,d,g in r:cur.setdefault(v,set()).add(d)
        proj.append({v:frozenset(ds) for v,ds in cur.items()})
    print('decorated exact counts',[len(r) for r in exact],flush=True)
    return exact,proj

@lru_cache(None)
def allowed_d(q,e,Q,left,v):
    # Partial states are allowed to use any subset of a feasible deck of
    # charge <= left. Taking separate subsets of its corner and arm counts
    # weakens this condition, so cannot eliminate an actual completion.
    exact,proj=decks(q,e,Q)
    ds=set().union(*(dd for vv,dd in proj[left].items() if subset_digits(v,vv,5,6)))
    todo=list(ds)
    while todo:
        d=todo.pop()
        for i in range(15):
            if (d>>(7*i))&127 and d-128**i not in ds:
                ds.add(d-128**i);todo.append(d-128**i)
    return ds

def decorated_match(q0,e0,Q0,q,e,Q,v,d,g):
    return decks(q0,e0,Q0)[0][q].get((v,d,g),-1)

@lru_cache(None)
def canonical(n,es):''')
patch('                        out.add((B,W,ds.count(O),U,Ov,T,act,port,bv,ao,gu,dbl,bp))', '''                        # For each U arm assign its two distinct continuation types.
                        # Good sides are O, two-high squares are S. A U arm is
                        # overlapping exactly when its high has a good side there.
                        dem=[0]
                        for i in uidx:
                            sides=((i-1)%r,i)
                            over=int(any(k in good for k in sides))
                            choices=[]
                            for kinds in ((0,1),(1,0)):
                                if any(k in good and t!=0 or k in lab and t!=1
                                       for k,t in zip(sides,kinds)): continue
                                a=sum(DW[ctype(*cs[k],LS),t,over]
                                      for k,t in zip(sides,kinds) if k not in good and k not in lab)
                                choices.append(a)
                            dem=[a+b for a in dem for b in choices]
                        for i,x in enumerate(ds):
                            if x!=LS or i in uidx:continue
                            sides=((i-1)%r,i);choices=[0]
                            for k,j in (sides,sides[::-1]):
                                if k in good or k in lab or j in good:continue
                                if j in lab and lab[j][1]!=3:continue
                                a=YW[ctype(*cs[k],LS)]
                                if j not in lab:a+=SW[ctype(*cs[j],LS)]
                                choices.append(a)
                            dem=[a+b for a in dem for b in choices]
                        if T and r==4:continue # expansion at shared S arm
                        for demand in dem:
                            out.add((B,W,ds.count(O),U,Ov,T,act,port,bv,ao,gu,dbl,bp,demand))''')
patch('def insert(d,key,val):', '''@lru_cache(None)
def edge_opt(n,es,ss,pure,T,act,ports,overlaps,u,dbl,clean,ov,od):
    # New affine independence inequality 35 alpha >= 18 n - 4 m.
    # All scores in units of 1/350, apart from the inherited seven.
    best=[-10**9]*3
    for hp,m in indsets(n,es,pure):
        o=nn=g=0; exc=[0]*n
        for j,sq in enumerate(ss):
            if len(sq)!=2:continue
            a,b=sq
            for v,w in ((a,b),(b,a)):
                if not(m>>v&1) and ports[v]>>j&1:g+=1;exc[w]+=1
            if act[a]>>j&1 and bool(m>>a&1)!=bool(m>>b&1):
                v=b if m>>a&1 else a
                if overlaps[v]>>j&1:o+=1
                else:nn+=1
        x=350*hp-160*sum(u[i] for i in range(n) if m>>i&1)+20*sum(ov[i] for i in range(n) if m>>i&1)
        gd=sum(dbl[i] for i in range(n) if not(m>>i&1));gb=int(clean and m!=3)
        for ht,t in indsets(n,es,T&~m):
            gs=g-sum(exc[w] for w in range(n) if t>>w&1);v=x+350*ht
            vals=(v+92*gs+12*gd+15*o+9*nn, v+95*gs+15*(o+nn),
                  v+92*gs+12*gd+52*gb+15*o+9*nn)
            for i,z in enumerate(vals):best[i]=max(best[i],z)
    # High-conflict random-priority bound, retaining impure actual highs.
    # r=0 at saturation; otherwise allow every r<=o and d in [r,2o+2r].
    for sat in (False,True):
        weights=[min(10*max(0,35-16*u[i]-16*od[i]-16*r+8*d+2*ov[i])//(1+d)
                     for r in range(1 if sat else od[i]+1)
                     for d in range(r,2*od[i]+2*r+1)) for i in range(n)]
        val=0
        for _,m in indsets(n,es,(1<<n)-1):
            x=sum(weights[i] for i in range(n) if m>>i&1)
            ht,_=indsets(n,es,T&~m)[0]
            val=max(val,x+350*ht)
        best.append(val)
    return tuple(best)

def insert(d,key,val):''')
patch('def insert(d,key,val):', '''@lru_cache(None)
def random_opt(n,es,ss,pure,T,act,ports,u,dbl,clean,use_b):
    # Each candidate: (owner, opposite for S or -1, weight, primary stubs).
    cand=[];groups=[]
    for j,sq in enumerate(ss):
        if len(sq)!=2:continue
        a,b=sq
        group=[]
        for v,w in ((a,b),(b,a)):
            if ports[v]>>j&1 and not(act[v]>>j&1):
                group.append(len(cand));cand.append((v,w,10,1))
        if group:groups.append(group)
    for v in range(n):
        for _ in range(dbl[v]):
            groups.append([len(cand)]);cand.append((v,-1,4,2))
    if use_b and clean:
        groups.append([len(cand),len(cand)+1]);cand.extend(((0,-1,7,1),(1,-1,7,1)))
    states={}
    for hp,m in indsets(n,es,pure):
        x=16*hp-6*sum(u[i] for i in range(n) if m>>i&1)
        for ht,t in indsets(n,es,T&~m):
            mask=sum(1<<i for i,(v,w,_,_) in enumerate(cand) if not(m>>v&1) and (w<0 or not(t>>w&1)))
            states[mask]=max(states.get(mask,-10**9),x+16*ht)
    # Options for a state: allow candidates at any owner, or a single
    # owner (better coavailability bound because same-owner primary conflicts
    # would make an original six-cycle). Each port may occur in only one state.
    opts={}
    for mask,x in states.items():
        own={cand[i][0] for i in range(len(cand)) if mask>>i&1}
        op=[(mask,tuple((4-2*d)*w if mask>>i&1 else 0 for i,(_,_,w,d) in enumerate(cand)))]
        for v in own:
            a=sum(1<<i for i,(w,_,_,_) in enumerate(cand) if mask>>i&1 and w==v)
            op.append((a,tuple((4-d)*w if a>>i&1 else 0 for i,(_,_,w,d) in enumerate(cand))))
        for a,w in op:
            key=w;opts[key]=max(opts.get(key,-10**9),x)
    best=-10**9;opts=list(opts.items())
    for ix,(w0,x0) in enumerate(opts):
        for w1,x1 in opts[:ix+1]:
            z=4*(x0+x1)
            for group in groups:
                i=group[0]
                if len(group)==1:z+=max(w0[i],w1[i]);continue
                j=group[1]
                # S-mates and clean-B shared middles never selected together.
                z+=max(w0[i]+w1[j],w1[i]+w0[j],w0[i],w1[i],w0[j],w1[j])
            best=max(best,z)
    return best

def insert(d,key,val):''')
patch('                val=val+(val[1]+50*delta,val[3]+46*delta)', '''                val=val+(val[1]+50*delta,val[3]+46*delta)
                ev=edge_opt(n,es,ss,pure,T,tuple(x[6] for x in prof),tuple(x[7] for x in prof),tuple(x[9] for x in prof),u,tuple(x[11] for x in prof),clean,tuple(x[4] for x in prof),tuple(x[2] for x in prof))
                eb=-160*(S+B)+80*sum(u)-80*sum(max(0,x[2]-3) for x in prof)-40*sum(x[11] for x in prof)-20*sum(x[4] for x in prof)-20*sum(len(sq)==3 for sq in ss)
                rb=-48*(S+B)+24*sum(u)-32*sum(max(0,x[2]-3) for x in prof)
                rv=tuple(rb+random_opt(n,es,ss,pure,T,tuple(x[6] for x in prof),tuple(x[7] for x in prof),u,tuple(x[11] for x in prof),clean,b) for b in (False,True))
                vals=tuple(10*base+x for x in val)+tuple(eb+x for x in ev+(ev[2]+92*delta,ev[1]+95*delta))+rv''')
patch('tuple(10*base+x for x in val));cnt+=1', 'vals);cnt+=1')
patch('def rec(v,B,W,ov,act,gu,bmax,vkey):','def rec(v,B,W,ov,act,gu,bmax,vkey,dkey):')
patch('insert(out,(ch,A,B,W,ov%2,gu-oo,bmax,vkey),','insert(out,(ch,A,B,W,ov%2,gu-oo,bmax,vkey,dkey),')
patch('max(bmax,x[0]),nv);prof.pop()', 'max(bmax,x[0]),nv,nd);prof.pop()')
patch('if usefaces and nv not in down[left]:continue', '''if usefaces and nv not in down[left]:continue
                nd=dkey+x[13]
                if nd not in allowed_d(q,epsilon,Qmax,left,nv):continue''')
patch('rec(0,0,0,0,0,0,0,0)', 'rec(0,0,0,0,0,0,0,0,0)')
patch('for (ch,A,B,W,par,g,bmax,vkey),vals in X.items():','for (ch,A,B,W,par,g,bmax,vkey,dkey),vals in X.items():')
patch('for (c,a,b,w,p,gg,bm,vvkey),vv in Y.items():','for (c,a,b,w,p,gg,bm,vvkey,ddkey),vv in Y.items():')
patch('if usefaces and v not in down[left]:continue', '''if usefaces and v not in down[left]:continue
            if dkey+ddkey not in allowed_d(q,epsilon,Qmax,left,v):continue''')
patch('key=(ch+c,A+a,B+b,W+w,par^p,g+gg,max(bmax,bm),v)','key=(ch+c,A+a,B+b,W+w,par^p,g+gg,max(bmax,bm),v,dkey+ddkey)')
patch('out={(0,0,0,0,0,0,0,0):[(0,)*7]}','out={(0,0,0,0,0,0,0,0,0):[(0,)*16]}')
patch('assert (D,h,q) in ((9,9,6),(10,10,7),(10,10,8)) and usefaces','assert 8<=D<=10 and D==h and (2*D-12-q)//2==0 and usefaces')
patch('for (ch,A,B,W,par,g,bmax,vkey),vals in dp.items():','for (ch,A,B,W,par,g,bmax,vkey,dkey),vals in dp.items():')
patch('                for val in vals:\n                    score=baseline+max(val if B==2*(q-ch) else val[:3]);minv=min(minv,score);states+=1', '''                zbad=decorated_match(q,epsilon,Qmax,q-ch,epsilon,Qmax,vkey,dkey,g)
                if zbad<0:continue
                for val in vals:
                    sat=B==2*(q-ch)
                    score160=baseline+max(val[:7] if sat else val[:3])
                    edge=val[7:14]
                    score350=160*R-80*De-20*zbad+max(edge if sat else (edge[0],edge[1],edge[3]))
                    score128=48*R-32*De+max(val[14:] if sat else val[14:15])
                    score=max(140*score160,64*score350,175*score128);minv=min(minv,score);states+=1''')
patch('if score<=1920:', 'if score<=291200:')
patch('vecparts(vkey),score)', 'vecparts(vkey),dkey,g,score)')
# Adjacent all-S square expansion: at each end of a shared high-high
# edge, the end and the two opposite vertices are a 3-mark packing.
# Their degree sum is at least 11 (fixed S-neighbor union <= 3,
# and 7 fixed incidences). Opposite cubic lows have degree 3
# since all non-highs in the present cases are cubic.
patch('    conflict=[]\n    for vs,ss,c in opts:', '''    def opposite_degree(v,face):
        if len(face)==2:return 3
        if len(face)==3:
            if face[1]==v:return 3
            w=face[2] if face[0]==v else face[0]
            return 4+ts[w]
        return 4+ts[face[(face.index(v)+2)%4]]
    conflict=[]
    for vs,ss,c in opts:''')
patch('            if len(inter)>2 or (len(inter)==2 and not S.intersection(tt)):bad.add(j)', '''            if len(inter)>2 or (len(inter)==2 and not S.intersection(tt)):bad.add(j)
            if len(inter)==2 and S.intersection(tt):
                if any(4+ts[v]+opposite_degree(v,vs)+opposite_degree(v,ww)<11 for v in inter):bad.add(j)''')
patch("if __name__=='__main__':", "if False:")
ns={'__name__':'decorated_dp'}
exec(compile(src,str(p),'exec'),ns)
D,h,q=map(int,sys.argv[1:4])
ns['run'](D,h,q,max_k=int(sys.argv[4]) if len(sys.argv)>4 else None)
print('decorated cache',ns['allowed_d'].cache_info())
