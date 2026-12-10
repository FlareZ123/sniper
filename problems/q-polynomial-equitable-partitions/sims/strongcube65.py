#!/usr/bin/env python3
"""Pure-support six-primary solver with extra arithmetic and symmetry gates."""
import argparse, concurrent.futures, itertools, json, time
from sixcube65 import augmented
from gradecube8 import And, Or, Eq, Ne, Imp, solve

def stronger(w,d,a,timeout,axes=None,trace4=True,symmetry=True):
    s,names=augmented(w,d,a,False,timeout,axes)
    width=max(4,(2*d+2).bit_length()); N=1<<w
    fs=lambda p,j:f'f{p}_{j}'
    xs=[]
    def ass(x):xs.append('(assert '+x+')')
    # If all primary-axis pairs collide, every p divides the cross valency t.
    # Connected graph and complement give 0<t<n, so at least one pair separates.
    ass(Or(*(Ne(fs(p,2),fs(p,3)) if p<a else Ne(fs(p,1),fs(p,2)) for p in range(w))))
    # No prime's residue partition can coarsen every other (A8 digit lemma).
    for p in range(w):
        ass(Or(*(And(Eq(fs(q,i),fs(q,j)),Ne(fs(p,i),fs(p,j))) for q in range(w) if q!=p for i,j in itertools.combinations(range(1,d+1),2))))
    # Four distinct real labels: after relabeling, every equality pattern of
    # pair sums is a subpattern of 0,1,2,4 or 0,1,2,3 or 0,2,3,4.
    # Allow subpatterns by imposing only the equality implication.
    if trace4 and d==4:
        xs.extend('(declare-fun z%d () (_ BitVec 4))'%i for i in range(1,5))
        z=lambda i:'z%d'%i
        b=lambda i:'(_ bv%d 4)'%i
        pats=list(itertools.chain.from_iterable(itertools.permutations(p) for p in [(0,1,2,4),(0,1,2,3),(0,2,3,4)]))
        ass(Or(*(And(*(Eq(z(i),b(v)) for i,v in enumerate(pat,1))) for pat in pats)))
        for (i,j),(k,l) in itertools.combinations(itertools.combinations_with_replacement(range(1,5),2),2):
            ass(Imp(Eq(f't{i}_{j}',f't{k}_{l}'),Eq(f'(bvadd {z(i)} {z(j)})',f'(bvadd {z(k)} {z(l)})')))
    # Symmetry: sort descriptors within absent and present groups, then break
    # ties by the whole mask state vector under adjacent coordinate swaps.
    # Valid because all constraints are equivariant under coordinate relabeling.
    if symmetry and a<w-1:
        cat=lambda items:items[0] if len(items)==1 else '(concat '+' '.join(items)+')'
        desc=lambda p:cat(([] if p<a else [f'x{1<<p}',f'y{1<<p}'])+[fs(p,i) for i in range(1,d+1)])
        for p in range(w-1):
            q=p+1
            if p==a-1:continue
            if axes is not None and p>=a and axes[p-a]!=axes[q-a]:continue
            dp,dq=desc(p),desc(q)
            ass(f'(bvule {dp} {dq})')
            swaps=[m for m in range(1,N) if bool(m&(1<<p))!=bool(m&(1<<q))]
            v=cat([f'{g}{m}' for m in swaps for g in 'xyh'])
            u=cat([f'{g}{m^(1<<p)^(1<<q)}' for m in swaps for g in 'xyh'])
            ass(Imp(Eq(dp,dq),f'(bvule {v} {u})'))
    return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names

def check(t):
    w,d,a,timeout,axes=t; start=time.monotonic(); s,names=stronger(*t);res=solve(s).strip();row=dict(w=w,d=d,absent=a,common=False,axes=axes,result=res,seconds=round(time.monotonic()-start,3),bytes=len(s))
    if res=='sat':row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    return row

def main():
    p=argparse.ArgumentParser();p.add_argument('--w',type=int,default=6);p.add_argument('--d',type=int,nargs='+',default=list(range(4,14)));p.add_argument('--absent',type=int,nargs='+',default=list(range(5)));p.add_argument('--timeout',type=int,default=120000);p.add_argument('--workers',type=int,default=1);p.add_argument('--axes');p.add_argument('--split-axes',action='store_true');z=p.parse_args()
    ts=[]
    for a in z.absent:
        ax=[z.axes]
        if z.split_axes:ax=['M'*m+'L'*l+'R'*r for m in range(z.w-a+1) for r in range((z.w-a-m)//2+1) for l in [z.w-a-m-r] if not (a==0 and m==0)]
        for d in z.d:
            for axes in ax:ts.append((z.w,d,a,z.timeout,axes))
    ts.sort(key=lambda t:(t[1],t[2],str(t[4])))
    with concurrent.futures.ProcessPoolExecutor(max_workers=z.workers) as e:
        for fut in concurrent.futures.as_completed([e.submit(check,t) for t in ts]):print(json.dumps(fut.result(),sort_keys=True),flush=True)
if __name__=='__main__':main()
