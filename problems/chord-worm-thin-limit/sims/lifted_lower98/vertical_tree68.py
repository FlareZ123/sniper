#!/usr/bin/env python3
"""Pure vertical refinement and exact replay, either from the full positive-tent domain or the A89 saved frontier.
No solver in verification. Each node stores its own proposed cuts and exact
bounded-variable duals; splitting only c_i,z_i or adding all orientations.
"""
from anchor68 import *
import sys,os,math

# The centered trapezoid family gives (W-1)^3 <= 36(T-1/3)^2.
# Round the cube-root cap upward to 1/1000; D bounds every shift from the anchor.
def width_cap(T):
    z=36*(T-F(1,3))**2
    k=0
    while F(k,1000)**3<z:k+=1
    return min(F(k,1000),4*T-1)

Model=BoxLP

def box_data(node):return ([tuple(p) for p in node['graphs']],[tuple(map(F,b)) for b in node['center_slope_boxes']],[tuple(map(F,b)) for b in node['shift_boxes']])
def tighten(lp):
    n=len(lp.G);B=list(map(list,lp.B));S=list(map(list,lp.S));cert=[]
    for i in range(1,n):
        for k,x in enumerate((lp.c[i],lp.z[i],lp.s[i])):
            if not x.a:continue
            R,a,w,p=lp.solve(x);H,b,v,q=lp.solve(-x)
            if p or q or not R.success or not H.success:continue
            lo,hi=x.range(lp.bounds);K=100000
            A=max(lo,F(math.floor(a*K),K));D=min(hi,F(math.ceil(-b*K),K));assert A<=D
            if A==lo and D==hi:continue
            if k==2:S[i]=[A,D]
            else:B[i][2*k:2*k+2]=[A,D]
            cert.append([i,k,w,v])
    return list(map(tuple,B)),list(map(tuple,S)),cert

def exact_tighten(lp,cert):
    B=list(map(list,lp.B));S=list(map(list,lp.S));seen=set();K=100000
    for i,k,w,v in cert:
        assert 1<=i<len(B) and k in (0,1,2) and (i,k) not in seen;seen.add((i,k));x=(lp.c[i],lp.z[i],lp.s[i])[k];assert x.a
        lo,hi=x.range(lp.bounds);a=lp.exact(w,x);b=lp.exact(v,-x);A=max(lo,F(math.floor(a*K),K));D=min(hi,F(math.ceil(-b*K),K));assert A<=D
        if k==2:S[i]=[A,D]
        else:B[i][2*k:2*k+2]=[A,D]
    return list(map(tuple,B)),list(map(tuple,S))

@lru_cache(1)
def sample_arrays():
    import numpy as np
    anchor,arr=graph_data();out=[]
    for g in arr:
        a=[]
        for h in g:
            t=np.array([float(x) for x,y in h]);y=np.array([float(y) for x,y in h]);i,j,k=map(np.array,zip(*combinations(range(len(t)),3)));c=(t[k]-t[j])/(t[k]-t[i]);d=1-c;e=y[j]-c*y[i]-d*y[k];a.append((t,i,j,k,c,d,e))
        out.append(a)
    return out

def candidate(lp,R):
    import numpy as np
    from scipy.spatial import ConvexHull
    x=R.x;pts=np.array([[a.ev(x),b.ev(x)] for a,b in zip(lp.x,lp.y)]);h=ConvexHull(pts);area=h.volume
    X=sorted(set(map(tuple,pts[h.vertices])));lo=[];hi=[]
    def cr(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    for p in X:
        while len(lo)>=2 and cr(lo[-2],lo[-1],p)<=0:lo.pop()
        lo.append(p)
    for p in X[::-1]:
        while len(hi)>=2 and cr(hi[-2],hi[-1],p)<=0:hi.pop()
        hi.append(p)
    hi=hi[::-1];lx,ly=np.array(lo).T;ux,uy=np.array(hi).T;S=np.linspace(lx[0],lx[-1]-1,max(2,int(100*max(0,lx[-1]-lx[0]-1))+1));used={g for g,o in lp.ids};best=-1e30;p=None
    for g,ors in enumerate(sample_arrays()):
        if g in used:continue
        val=1e30
        for t,i,j,k,c,d,e in ors:
            x=S[:,None]+t[None,:];u=np.interp(x,ux,uy);l=np.interp(x,lx,ly);v=np.maximum(e[None,:]-(u[:,j]-c*l[:,i]-d*l[:,k]),-e[None,:]-(c*u[:,i]+d*u[:,k]-l[:,j]));val=min(val,float(v.max(axis=1).min()))
        if val>best:best=val;p=g
    return area,p,best

def choose_split(lp,R):
    best=(-1,None)
    for i in range(1,len(lp.B)):
        for k,e in enumerate((lp.c[i],lp.z[i])):
            a,b=lp.B[i][2*k:2*k+2];w=float(b-a)
            if w<=0:continue
            err=0.
            if R.success:
                x=R.x;prod=lp.p if k==0 else lp.q
                err=sum(abs(prod[i,j].ev(x)-e.ev(x)*lp.s[j].ev(x)) for j in range(len(lp.B)))
            score=w*(1 if k==0 else .7)+3*err
            if score>best[0]:best=(score,(i,k))
    return best[1]

def split(B,i,k):
    a,b=B[i][2*k:2*k+2];assert a<b;m=(a+b)/2
    for l,u in ((a,m),(m,b)):
        W=list(B);q=list(W[i]);q[2*k:2*k+2]=[l,u];W[i]=tuple(q);yield W

def common_cuts(cuts,oldO=None,newO=None):
    # Keep a bounded tail. When adding a witness, the reference point index
    # moves; old graph-vertex indices never change. Sector cuts use O implicitly.
    out=[]
    for k,P,R in cuts[-60:]:
        if oldO is not None and k!='s':P=[newO if i==oldO else i for i in P];R=[newO if i==oldO else i for i in R]
        out.append([k,P,R])
    return out

def run(T,root,node,out,rounds,limit,tight,force_add):
    ids,B,S=box_data(node);stack=[('',ids,B,S,node.get('cuts',()),True)];leaves=0;n=0;t=time.monotonic();fp=open(out,'w')
    while stack and n<limit:
        path,ids,B,S,cuts,new=stack.pop();n+=1;lp=Model(T,ids,B,S,cuts);R,v,w,phase,it=lp.certify(rounds);rec={'path':path,'cuts':lp.cuts}
        if w:
            rec.update(kind='leaf',w=w,phase=phase,value=str(v));leaves+=1
        else:
            wid=max(max(b-a,d-c) for a,b,c,d in B);sw=sum(b-a+d-c for a,b,c,d in B)+sum(b-a for a,b in S)
            B2,S2,c=B,S,[]
            if R.success and (new or (tight>0 and len(path)%tight==0)):
                B2,S2,c=tighten(lp);nw=sum(b-a+d-c for a,b,c,d in B2)+sum(b-a for a,b in S2)
                if c and (new or nw<sw*F(85,100)):
                    assert exact_tighten(lp,c)==(B2,S2);rec['tight']=c;B,S=B2,S2;lp=Model(T,ids,B,S,lp.cuts);R,v,w,phase,it=lp.certify(rounds);rec['postcuts']=lp.cuts
                else:c=[]
            if w:
                rec.update(kind='leaf',w=w,phase=phase,value=str(v));leaves+=1
            else:
                area,p,gap=(float('inf'),None,-1)
                if R.success:
                    try:area,p,gap=candidate(lp,R)
                    except Exception:pass
                wid=max(max(b-a,d-c) for a,b,c,d in B)
                if force_add is not None and len(ids)==2:p=force_add;area=0;gap=1
                if p is not None and len(ids)<12 and ((area<float(T)+.001 and gap>.0001) or (wid<F(1,100) and area<float(T)+.002)):
                    rec.update(kind='add',p=p);anchor,arr=graph_data();cs=[]
                    for o,g in enumerate(arr[p]):
                        assert p not in [g for g,o in ids];A=ids+[(p,o)];C=B+[(-2*T,2*T,-2*T,2*T)];D=S+[(1-4*T,4*T-1)];cs.append((path+str(o),A,C,D,common_cuts(lp.cuts,lp.O,lp.O+len(hull(g))),True))
                    stack.extend(reversed(cs))
                elif wid>F(1,100000):
                    i,k=choose_split(lp,R);rec.update(kind='split',i=i,k=k);cs=[(path+str(j),ids,W,S,common_cuts(lp.cuts),False) for j,W in enumerate(split(B,i,k))];stack.extend(reversed(cs))
                else:
                    rec.update(kind='unresolved',area=area,gap=gap);fp.write(json.dumps(rec,separators=(',',':'))+'\n');fp.flush();print('UNRESOLVED',root,path,area,gap,flush=True);break
        fp.write(json.dumps(rec,separators=(',',':'))+'\n');fp.flush();BoxLP.back.cache_clear();BoxLP.triangle_range.cache_clear()
        print('NODE',root,n,leaves,len(stack),path,rec['kind'],'graphs',len(ids),'val',round(float(v),8) if v is not None else None,'time',round(time.monotonic()-t,1),flush=True)
    fp.close();print('COMPLETE' if not stack and rec['kind']!='unresolved' else 'INCOMPLETE',root,n,leaves,len(stack),round(time.monotonic()-t,1),flush=True)

def verify(T,root,node,file,allow_prefix=False):
    ids,B,S=box_data(node);stack=[('',ids,B,S)];leaves=0;n=0;vmin=None
    for line in (lzma.open(file,'rt') if file.endswith('.xz') else open(file)):
        rec=json.loads(line);assert stack;path,ids,B,S=stack.pop();assert rec['path']==path;n+=1;lp=Model(T,ids,B,S,rec['cuts'])
        if 'tight' in rec:
            B,S=exact_tighten(lp,rec['tight']);lp=Model(T,ids,B,S,rec['postcuts'])
        kind=rec['kind']
        if kind=='leaf':
            v=lp.exact(rec['w'],Lin() if rec['phase'] else lp.A);assert v==F(rec['value']) and (v>0 if rec['phase'] else v>=T);leaves+=1;vmin=v if vmin is None else min(vmin,v)
        elif kind=='split':
            i,k=rec['i'],rec['k'];assert 1<=i<len(B) and k in (0,1);stack.extend(reversed([(path+str(j),ids,W,S) for j,W in enumerate(split(B,i,k))]))
        elif kind=='add':
            p=rec['p'];anchor,arr=graph_data();assert 0<=p<len(arr) and p not in [g for g,o in ids];stack.extend(reversed([(path+str(o),ids+[(p,o)],B+[(-2*T,2*T,-2*T,2*T)],S+[(1-4*T,4*T-1)]) for o in range(len(arr[p]))]))
        else:raise AssertionError(kind)
        BoxLP.back.cache_clear();BoxLP.triangle_range.cache_clear()
    if stack:
        assert allow_prefix,('unfinished',len(stack));print('PREFIX PASS',root,n,leaves,'pending',len(stack),'min',vmin,flush=True)
    else:print('TREE PASS',root,n,leaves,'min',vmin,flush=True)

def main():
    global Model
    ap=argparse.ArgumentParser();ap.add_argument('--frontier',default='frontier.json');ap.add_argument('--box',type=int,default=-1);ap.add_argument('--target',default='73/200');ap.add_argument('--rounds',type=int,default=10);ap.add_argument('--limit',type=int,default=10000);ap.add_argument('--tight',type=int,default=2);ap.add_argument('--force-add',type=int);ap.add_argument('--out',required=True);ap.add_argument('--verify',action='store_true');ap.add_argument('--anchor-cuts',action='store_true');ap.add_argument('--allow-prefix',action='store_true');a=ap.parse_args();Model=AnchorBoxLP if a.anchor_cuts or a.box<0 else BoxLP;
    if a.box>=0:d=load_frontier(a.frontier);T=F(d['target']);node=d['frontier'][a.box]
    else:
        T=F(a.target);M=2*T;D=width_cap(T);node={'graphs':[[0,0],[1,1]],'center_slope_boxes':[[0,0,0,0],[str(-M),str(M),str(-M),str(M)],[str(-M),str(M),str(-M),str(M)]],'shift_boxes':[[0,0],[str(-D),str(D)],[str(-D),str(D)]],'cuts':[]}
    if a.verify:verify(T,a.box,node,a.out,a.allow_prefix)
    else:run(T,a.box,node,a.out,a.rounds,a.limit,a.tight,a.force_add)
if __name__=='__main__':main()
