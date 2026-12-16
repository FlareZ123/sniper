#!/usr/bin/env python3
"""Finite squarefree grade-cube overapproximation with A65 analytic gates.
Base: gradecube8.py c2a2856c19fb15fbb1b58670b62f771d2309b5bb.
For sole present use solecube65.py. Unknown is never counted as exclusion.
"""
import argparse, concurrent.futures, itertools, json, time
from gradecube8 import build, solve, And, Or, Not, Imp, Eq, Ne, Ite
from solecube65 import augmented as sole

def augmented(w,d,a,common,timeout,axes=None):
    if a==w-1:return sole(w,d,common,timeout,'any',True)
    s,names=build(w,d,a,common,timeout,True,axes,not common,False,True,True)
    width=max(4,(2*d+2).bit_length()); B=lambda i:f'(_ bv{i} {width})'
    add=lambda a,b:f'(bvadd {a} {b})'; le=lambda a,b:f'(bvule {a} {b})'
    N=1<<w; A=(1<<a)-1; P=(N-1)^A; bits=[1<<i for i in range(w)]
    F=lambda m:f'first{m}'; L=lambda m:f'x{m}' if common else f'l{m}'; H=lambda m:f'h{m}'
    pure=lambda m:Eq(H(m),B(1)) if common else Or(Eq(f'pl{m}',B(1)),Eq(f'pr{m}',B(1)))
    f=lambda i,j:f'f{i}_{j}'; sep=lambda i:Ne(f(i,1),f(i,2))
    xs=[]
    def ass(c):xs.append('(assert '+c+')')
    def df(n,c):xs.append(f'(define-fun {n} () Bool {c})');return n
    # Strict gap < n, with all labels nonprincipal.
    for i,j in itertools.combinations(range(1,d+1),2):ass(Or(*(Ne(f(p,i),f(p,j)) for p in range(w))))
    allpresentpure=And(*(pure(p) for p in bits[a:]))
    for i,p in enumerate(bits[:a]):
        ass(Imp(sep(i),And(Eq(f(i,0),f(i,2)),Eq(f(i,3),Ite(Eq('sigma',B(1)),f(i,1),f(i,2))))))
        for m in range(1,N-1):
            if not m&p or m==p:continue
            v=m^p
            ass(Imp(And(sep(i),Eq('sigma',B(2)),F(m)),F(v)))
            # p-free pure first mask cannot be comparable to stripped first mask.
            for b in range(1,N):
                if b&p or b&A:continue # any pure first mask is absent-free
                if b&v==b or b&v==v:ass(Imp(And(sep(i),F(m)),Not(pure(b))))
    if a>0:
        cuts=[]
        for c in range(1,A+1):
            cross=Or(*(F(m) for m in range(1,N-1) if m&c and m&(A^c)))
            if c<A and c&1:cuts.append(cross)
            # Every entirely separated absent component excluded under sigma=eta
            # or when all present axes are pure, irrespective of sigma.
            ass(Imp(And(Or(Eq('sigma',B(2)),allpresentpure),Not(cross)),Or(*(Not(sep(i)) for i,p in enumerate(bits[:a]) if p&c))))
        conn=df('absConnected',And(*cuts))
        # A single absent component cannot have two-prime first masks reaching all present q.
        ass(Imp(conn,Not(And(*(Or(*(F(p|q) for p in bits[:a])) for q in bits[a:])))))
        # Arithmetic fusion graph (A65 Theorems G,H): absent cooccurrence
        # plus strip-M2 and separated reverse comparable-mask transfers.
        def m2(m):
            return And(Eq(L(m),B(2)),Eq(H(m),B(3))) if common else And(Eq(f'x{m}',B(2)),Eq(f'y{m}',B(2)),Eq(H(m),B(3)))
        edges={}
        for i,p in enumerate(bits[:a]):
            for j,q in enumerate(bits[i+1:a],i+1):
                edges[i,j]=df(f'fusion{i}_{j}',Or(*(F(m) for m in range(1,N-1) if m&p and m&q)))
            for j,q in enumerate(bits[a:],a):
                forward=[And(F(m),m2(m^q)) for m in range(1,N-1) if m&p and m&q]
                reverse=[]
                for b in range(1,N):
                    if not b&p or b&q:continue
                    comp=Or(*(F(m) for m in range(1,N-1) if m&p and m&q and ((m^q)&b==b or (m^q)&b==m^q)))
                    reverse.append(And(sep(j),F(b),m2(b|q),comp))
                edges[i,j]=df(f'fusion{i}_{j}',Or(*forward,*reverse))
        ass(Or(*(Not(Or(*(e for (i,j),e in edges.items() if bool(c&bits[i])!=bool(c&bits[j])))) for c in range(1,N-1) if c&1)))
        if common:
            allnonsep=And(*(Not(sep(i)) for i in range(a)))
            alltriple=And(*(And(Not(sep(i)),Eq(f(i,2),f(i,3))) for i in range(a)))
            ass(Not(alltriple))
            for m in range(1,N):
                if m&P:ass(Imp(allnonsep,Ne(H(m),B(d))))
    if common:
        # Present separated-axis prefix: a one-step length jump forces mixed
        # states and alternating residues up through the higher top grade.
        for i,p in enumerate(bits[a:],a):
            for m in range(1,N):
                if m&p:continue
                for u,v in [(m,m|p),(m|p,m)]:
                    jump=And(sep(i),Eq(L(v),add(L(u),B(1))))
                    ass(Imp(jump,And(Eq(H(u),add(L(u),B(1))),Eq(H(v),add(L(v),B(1))))))
                    for t in range(3,d+1):ass(Imp(And(jump,le(B(t),H(v))),Eq(f(i,t),f(i,t-2))))
    assert s.endswith('(check-sat)\n')
    return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names

def check(t):
    w,d,a,common,timeout,axes=t; start=time.monotonic(); s,names=augmented(*t);res=solve(s).strip();row=dict(w=w,d=d,absent=a,common=common,axes=axes,result=res,seconds=round(time.monotonic()-start,3),bytes=len(s))
    if res=='sat':row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    return row

def main():
    p=argparse.ArgumentParser();p.add_argument('--w',type=int,default=6);p.add_argument('--d',type=int,nargs='+');p.add_argument('--absent',type=int,nargs='+');p.add_argument('--shape',choices=['mixed','pure','both'],default='both');p.add_argument('--timeout',type=int,default=120000);p.add_argument('--workers',type=int,default=3);p.add_argument('--axes');p.add_argument('--split-axes',action='store_true');z=p.parse_args()
    ts=[]
    for common in (True,False):
        if z.shape=='mixed' and not common or z.shape=='pure' and common:continue
        for a in (z.absent if z.absent is not None else range(1 if common else 0,z.w-1)):
            for d in (z.d or range(4,z.w+a+2 if common else 2*z.w+2)):
                ax=[z.axes]
                if z.split_axes and not common:
                    ax=['M'*m+'L'*l+'R'*r for m in range(z.w-a+1) for r in range((z.w-a-m)//2+1) for l in [z.w-a-m-r] if not (a==0 and m==0)]
                for axes in ax:ts.append((z.w,d,a,common,z.timeout,axes))
    ts.sort(key=lambda t:(t[1],t[3],t[2],str(t[5])))
    with concurrent.futures.ProcessPoolExecutor(max_workers=z.workers) as e:
        for fut in concurrent.futures.as_completed([e.submit(check,t) for t in ts]):print(json.dumps(fut.result(),sort_keys=True),flush=True)
if __name__=='__main__':main()
