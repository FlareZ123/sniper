"""Integer rectangle envelopes for actual marked common neighborhoods."""
import os
from collections import Counter,defaultdict
from math import comb
from check_golden_switch_cover_agent51 import states
from golden_matching_bounds_agent12 import rect
MOM=((1,1),(1,2),(2,1),(1,3),(3,1),(2,2))

def read_table(path,e):
    tab={}
    with open(path) as f:
        for line in f:
            h=line.split();assert h[0]=='G' and len(h)==13
            code,a,b,*rest=map(int,h[1:]);g=tuple(rest[:8]);n=rest[8]
            assert code==e and g[0]==1 and n>0
            key=g,a,b;assert key not in tab
            z={}
            for _ in range(n):
                x=list(map(int,next(f).split()));assert len(x)==16
                k=tuple(x[:4]);l=tuple(x[4::2]);u=tuple(x[5::2])
                assert k not in z and all(0<=a<=b for a,b in zip(l,u))
                z[k]=l,u
            tab[key]=z
    return tab

def add_geometry_rows(S,lin,r,q,e,orb,omega,shape_lam):
    tab=read_table(os.environ['AGENT93_MARK_GEOMETRY_TABLE'],e)
    vals=[tab[g,a,b]for g,a,b,x in shape_lam];sel=[x for g,a,b,x in shape_lam]
    sizes=Counter(orb.values());before=len(S.rows);support=0;strict=0;total=0
    localrows=0
    for A,L in sorted(sizes.items()):
        if not A:continue
        a=omega[A];cap=r-a;groups=defaultdict(list);data=[]
        for u in range(cap+1):
            for v in range(q-a+1):
                for p in states(r,q,u,v):
                    z=a,u,v,p;x=S.var(('fixed-overlap',A,u,v,p))
                    allowed=tuple(i for i,V in enumerate(vals)if z in V)
                    groups[allowed].append(x)
                    if allowed:data.append((z,x,allowed))
        for allowed,xs in groups.items():
            if len(allowed)<len(sel):
                S.add(lin(*[(1,x)for x in xs],*[(-L,sel[i])for i in allowed]));support+=1
        for k,(s,j) in enumerate(MOM):
            if s>q-a or s+j>cap:continue
            F=lin(*[(comb(h,j),{S.index['M'+str(A),s,h]:1})for h in range(j,cap-s+1)])
            assert F
            # Existing matching bound and new state geometry intersect.
            U=[];V=[]
            for z,x,allowed in data:
                _,u,v,p=z;old=rect(u,v,max(p,u+v-cap,0),j,s)
                hi=min(old,max(vals[i][z][1][k]for i in allowed))
                lo=min(vals[i][z][0][k]for i in allowed)
                if lo>hi:
                    S.add(x,0);lo=hi
                total+=1;strict+=hi<old or lo>0
                U.append((hi,x));V.append((lo,x))
            S.add(lin((1,F),*[(-h,x)for h,x in U if h]))
            S.add(lin((-1,F),*[(h,x)for h,x in V if h]))
            # Every one-hot shape has its own global moment range.
            ranges=[]
            for i,VV in enumerate(vals):
                subset=[(z,VV[z])for z,x,allowed in data if z in VV]
                if not subset: ranges.append((0,0));continue
                ranges.append((min(l[k]for z,(l,h)in subset),max(min(h[k],rect(z[1],z[2],max(z[3],z[1]+z[2]-cap,0),j,s))for z,(l,h)in subset)))
            S.add(lin((1,F),*[(-L*h,sel[i])for i,(l,h)in enumerate(ranges)if h]))
            S.add(lin((-1,F),*[(L*l,sel[i])for i,(l,h)in enumerate(ranges)if l]))
            # Strong one-hot lift for small shape sets; for the larger r11
            # table the global support rows keep size modest.
            if len(sel)<=40:
                for i,VV in enumerate(vals):
                    uh=[];vl=[];du=dl=0
                    for (z,x,allowed),(H,_),(l,_) in zip(data,U,V):
                        if z in VV:
                            h=min(H,VV[z][1][k]);b=max(l,VV[z][0][k])
                        else:h=H;b=l
                        uh.append((h,x));vl.append((b,x));du=max(du,H-h);dl=max(dl,b-l)
                    if du:
                        S.add(lin((1,F),*[( -h,x)for h,x in uh if h],(L*du,sel[i])),L*du);localrows+=1
                    if dl:
                        S.add(lin((-1,F),*[(b,x)for b,x in vl if b],(L*dl,sel[i])),L*dl);localrows+=1
    print('MARK GEOMETRY',r,q,e,'shapes',len(sel),'support rows',support,'strict state moments',strict,'/',total,'lifted rows',localrows,'total new rows',len(S.rows)-before,flush=True)
