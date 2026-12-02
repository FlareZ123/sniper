import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / "nearhalf-six-agent19"))
import nearhalf_six_finish as F
import itertools as I,collections as C,functools as M
A=F.A

def seqword(w,k):
    if k<3:return tuple((-x if s==0 else 3+x) for t,c,s in w for x in [A.vlabel(t,c)[k]] if x<0)
    i,j=list(I.combinations(range(3),2))[k-3];out=[]
    for t,c,s in w:
        z=A.vlabel(t,c);x,y=z[i],z[j]
        if (x<0)!=(y<0):
            h=abs(x)+abs(y);out.append(h if s==0 else 5-h)
    return tuple(out)
@M.lru_cache(None)
def allwords(w):
    if not all(F.emptyword(seqword(w,k)) for k in range(6)):return False
    for p in I.combinations(range(3),2):
        for h in F.ALL:
            out=[]
            for t,c,s in w:
                x,y=[A.vlabel(t,c)[i] for i in p]
                if s:x,y=F.mate(x),F.mate(y)
                z=F.hletter(x,y,h)
                if z is not None:out.append(z)
            if not F.emptyword(out):return False
    return True
@M.lru_cache(None)
def side_score(w):
    if not w:return 0
    t,c,s=w[0];best=(t in 'CE')+side_score(w[1:])
    if t not in 'ADF':return best
    for i,(u,d,z) in enumerate(w[1:],1):
        if c==d and (t+u in ('AA','DF','FD','FF') and s==z or t+u in ('AF','FA') and s!=z):
            best=max(best,1+side_score(w[1:i])+side_score(w[i+1:]))
    return best

def read_cases(fp):
    for l in fp:
        nt,nf,ng,outer,njs,*js=map(int,l.split());assert njs==len(js)
        lab=list(map(int,next(fp).split()));fixed=list(map(int,next(fp).split()));assert len(lab)==len(fixed)==nt
        faces=[]
        for i in range(nf):
            n,*ids=map(int,next(fp).split());assert n==len(ids);faces.append(ids)
        groups=[]
        for i in range(ng):
            f,g,n,m,*ids=map(int,next(fp).split());assert m==len(ids)
            groups.append((f,g,n,ids))
        yield lab,fixed,faces,groups,outer,js

def allocs(case):
    lab,fixed,faces,groups,outer,js=case
    for choices in I.product(*(list(I.combinations(ids,n)) for f,g,n,ids in groups)):
        assignment=fixed.copy()
        for (f,g,n,ids),choice in zip(groups,choices):
            for i in ids:assert assignment[i]==-1;assignment[i]=f if i in choice else g
        assert all(x>=0 for x in assignment)
        yield tuple(tuple(F.decode(lab[i]) for i in ids if assignment[i]==f) for f,ids in enumerate(faces))

def curvature(w,j):
    K,u,v,r=F.demand(w)
    return K//3+4*j-3

def main():
    ct=C.Counter();hist=C.Counter();maxadj=0
    for case in read_cases(sys.stdin):
        ct['cases']+=1
        lab,fixed,faces,groups,outer,js=case
        for ws in allocs(case):
            ct['alloc']+=1
            if not all(allwords(w) for w in ws):continue
            ct['word']+=1
            if not all(F.valid(w,True) for i,w in enumerate(ws) if i!=outer):continue
            ct['disk']+=1
            w=ws[outer];c=C.Counter(t for t,x,s in w)
            assert c['B']==0 and c['C']==2 and c['D']==4 and c['A']==c['E']==0
            adj=sum(x[1]==y[1] for x,y in zip(w,w[1:]+w[:1]));maxadj=max(maxadj,adj)
            for j in js:
                ct['j']+=1
                demand=curvature(w,j)
                assert side_score(w)+j<demand # separating K impossible
                cap2=2*(c['C']+1)+c['D']+2+c['F']+6*j-4
                assert cap2%2==0
                cap=cap2//2;slack=cap-demand-2
                assert cap>=15 and 0<=slack<=2 and adj<=1
                hist[(c['F'],j,slack)]+=1
                # Nonseparating K: d+delta+n/3+2(k-1)<=slack.
                # n is a multiple of 6. If n=6, d=delta=0, so no marked
                # block consumes internal F; if n=0 this is automatic.
                for k in (1,2):
                    for n in (0,6):
                        for d in range(slack+1):
                            for delta in range(slack+1):
                                if d+delta+n//3+2*(k-1)>slack:continue
                                assert n==0 or d==0
                                # At least cap-d-3-d-delta pair blocks have
                                # just one distinguished-face corner. The two
                                # cuts' circles merge with at most 2 new
                                # same-color adjacencies. If k=2, the two
                                # noncrossing component blocks are intervals;
                                # their two cyclic wraps add at most 2 more.
                                assert cap-3-2*d-delta>adj+2+(2 if k==2 else 0)
    assert ct==C.Counter(cases=136,alloc=1115,word=311,disk=240,j=324),ct
    assert hist==C.Counter({(10,2,2):12,(10,3,1):12,(10,4,0):12,(16,2,1):60,(16,3,0):60,(22,2,0):168}),hist
    assert maxadj==1
    print('counts',ct,'outer F / theta j / slack',sorted(hist.items()),'max adjacency',maxadj)
    print('PASS: no all-split four-T plus theta arrangement')

if __name__=='__main__':main()
