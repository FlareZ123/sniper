"""Counterexample CNFs with a fixed locating (r-1)-pair suffix and two failed extensions.
Usage: python CPTransCore35.py r same|distinct output.cnf
Requires prior existence of a locating transversal for every CP_(r-1).
"""
import itertools,sys,math,pathlib

def cnf(r):
    n=2*r
    nv,clauses=n*n,[]
    def arc(u,v):
        if u//2==v//2:return 0
        return 1+u*n+v if u<v else -(1+v*n+u)
    for mask in range(1<<r):
        S=[2*k+((mask>>k)&1) for k in range(r)]
        U=[2*k+1-((mask>>k)&1) for k in range(r)]
        witnesses=[]
        for u,v in itertools.combinations(U,2):
            nv+=1;c=nv;witnesses.append(c)
            for w in S:
                a,b=arc(w,u),arc(w,v)
                if a==b==0:continue
                if a==0:clauses.append([-c,-b])
                elif b==0:clauses.append([-c,-a])
                else:clauses.extend([[-c,-a,b],[-c,a,-b]])
        clauses.append(witnesses)
    return nv,clauses,arc

def core_cnf(r,kind):
    assert r>=3 and kind in ('same','distinct')
    n=2*r;nv,clauses,arc=cnf(r)
    def newvar():
        nonlocal nv
        nv+=1;return nv
    # The suffix with x_1=...=x_(r-1)=0 locates.
    for i,j in itertools.combinations(range(1,r),2):
        W=[]
        for k in range(1,r):
            a,b=arc(2*k,2*i+1),arc(2*k,2*j+1)
            assert a or b
            if not a:W.append(b)
            elif not b:W.append(a)
            else:
                d=newvar();W.append(d)
                clauses.extend([[-d,a,b],[-d,-a,-b]])
        clauses.append(W)
    # Fix the two unavoidable collisions, by permuting the suffix pairs.
    def witness(mask,i,j):
        pairs=list(itertools.combinations(range(r),2))
        return n*n+mask*len(pairs)+pairs.index((i,j))+1
    clauses.extend([[witness(0,0,1)],[witness(1,0,1 if kind=='same' else 2)]])
    # Sort all nonanchor suffix pairs by their complete bit codes against the anchors.
    # Endpoints stay fixed: even means selected in the known suffix.
    anchor=2 if kind=='same' else 3
    def code(j):
        return [arc(u,v) for u in range(2*anchor) for v in (2*j,2*j+1)]
    for i in range(anchor,r-1):
        A,B=code(i),code(i+1);m=len(A);prev=None
        for k,(a,b) in enumerate(zip(A,B)):
            prefix=[] if prev is None else [-prev]
            clauses.append(prefix+[-a,b])
            if k+1<m:
                e=newvar()
                clauses.extend([prefix+[-a,-b,e],prefix+[a,b,e]])
                prev=e
    return nv,clauses

if __name__=='__main__':
    r=int(sys.argv[1]);kind=sys.argv[2];out=pathlib.Path(sys.argv[3]);nv,C=core_cnf(r,kind)
    out.write_text(f'p cnf {nv} {len(C)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in C))
    print(r,kind,nv,len(C))
