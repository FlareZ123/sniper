#!/usr/bin/env python3
"""Even-even quotient certificate discovery, reusing the rank-ten row matrix."""
import sys, itertools as it, json, time
import RankTen2248Generate53 as gen

def profiles(e):
    lim=max(j for j in range(e+1) if j+(j+1)*j//2<=e); P=[]
    def visit(j,left,p):
        if j==0:
            if left:return
            q=sum(x*x for x in p)
            if (q+e)%4:return
            high=[x for x in p if x>1];low=p.count(1);h=sum(x>=3 for x in high)
            def c(x,y):return min((x+1)//2,(y+1)//2,max(1,h//2))
            for k in range(1,len(high)+1):
                if sum(x*(x+1)//2 for x in high[:k])>low+2*sum(c(x,y) for x,y in it.combinations(high[:k],2))+sum(c(x,y) for x in high[:k] for y in high[k:]):return
            P.append(tuple(p));return
        for n in range(left//j,-1,-1):visit(j-1,left-j*n,p+[j]*n)
    visit(lim,e,[]);return P

def cases(a,b,n):
    P=profiles(a*b-n);imgs=((0,),(0,1),(0,2),(0,3),(0,1,2,3))
    return [(p,im) for p in P for im in imgs]

def columns(a,b,p,img,full_a=True,full_b=True):
    ds,lev,col=gen.cols(a,b,p,img)
    return ds,lev,[x for x in col if not (full_a and abs(a-2*(x[0]+x[1]))==a or full_b and abs(b-2*(x[0]+x[2]))==b)]

def run(a,b,n,path,first,last,d,wd,full_a=True,full_b=True,ranknine_complete=False):
    gen.N=n;gen.E=a*b-n; C=cases(a,b,n);last=min(len(C),last)
    print('cases',len(C), 'range',first,last,'degree',d,wd,flush=True)
    closed=0;cols=0;start=time.time()
    with open(path,'w') as f:
        for idx in range(first,last):
            p,im=C[idx];ds,lev,col=columns(a,b,p,im,full_a,full_b)
            if ranknine_complete:
                assert (a,b,n)==(12,44,512)
                d,wd=(5,4) if idx in (49,54,65,67,68) else (8,6) if idx==69 else (3,2)
                if idx==66:
                    assert p==(1,)*16 and im==(0,1)
                    rec={'idx':idx,'p':p,'img':im,'columns':len(col),'status':'analytic','degree':d,'weighted_degree':wd}
                    f.write(json.dumps(rec,separators=(',',':'),sort_keys=True)+'\n');f.flush();closed+=1;continue
            if not col:
                rec={'idx':idx,'p':p,'img':im,'columns':0,'status':'empty','degree':d,'weighted_degree':wd};closed+=1
            else:
                names,M,rhs,eq=gen.rowdata(a,b,p,im,d,ds,lev,col,wd)
                w=gen.cert(names,M,rhs,eq)
                rec={'idx':idx,'p':p,'img':im,'columns':len(col),'status':'closed' if w else 'open','degree':d,'weighted_degree':wd,'cert':w}
                if w:closed+=1
                else:print('OPEN',idx,p,im,'cols',len(col),flush=True)
            cols+=len(col);f.write(json.dumps(rec,separators=(',',':'),sort_keys=True)+'\n');f.flush()
            if idx%25==0:print('progress',idx,closed,cols,'secs',round(time.time()-start,1),flush=True)
    print('end',closed,'of',last-first,cols,round(time.time()-start,1),flush=True)
    if ranknine_complete:assert closed==last-first
if __name__=='__main__':
    a,b,n=map(int,sys.argv[1:4]);run(a,b,n,sys.argv[4],*map(int,sys.argv[5:]))
