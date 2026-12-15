#!/usr/bin/env python3
"""Exact necessary outer-fibre trace equations. No external dependencies.

Proof: ../im-results/outer-fibre-trace-agent9.md.
Run --self-test or --residual FILE --b B --p P --a A --q Q.
A rejection is a necessary-condition contradiction, not a feasibility claim.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from copy import deepcopy
import argparse
import json

def phi(p, e):
    return 1 if e == 0 else (p-1)*p**(e-1)

def ram(p, e, x):
    if e == 0: return 1
    if x % p**e == 0: return phi(p,e)
    if x % p**(e-1) == 0: return -p**(e-1)
    return 0

def plan(S,b,p,a,q):
    """Return unconditional rows, disjunctions, and scope tags on allowed S."""
    S=set(S)
    Z={t for t in S if t[2]==1}
    if b<2 or not Z or any(i>1 for i,l,k in Z): return [],[],[]
    j=max(l for i,l,k in Z); K=2**(b-1); h=p**(a-j); mu=F(q-1,2*q)
    rows=[]; disj=[]; tags=['outer']
    def row(pred, rhs, weight=lambda t:1):
        return ({t:weight(t) for t in S if pred(t)}, F(rhs))
    rows.append(row(lambda t:t[2]==1,mu))
    rows.append(row(lambda t:t[0]<=1 and t[1]<=j and t[2]==0,F(1,K*h)-mu))
    for l in range(j+1,a+1):
        rows.append(row(lambda t:t[0]<=1 and t[1]==l and t[2]==0,F(phi(p,l-j),K*h)))
    for i in range(2,b+1):
        rows.append(row(lambda t:t[0]==i and t[1]<=j and t[2]==0,F(phi(2,i-1),K*h)))
        for l in range(j+1,a+1):
            rows.append(row(lambda t:t==(i,l,0),F(phi(2,i-1)*phi(p,l-j),K*h)))
    if j<a:
        A=[row(lambda t:t[2]==1,0,lambda t:(-1)**t[0])]
        B=[row(lambda t:t[0]<=1 and t[1]==l and t[2]==0,0,lambda t:(-1)**t[0])
           for l in range(j+1,a+1)]
        if any(sum((i,l,0) in S for i in range(2))<2 for l in range(j+1,a+1)):
            rows.extend(A);tags.append('odd_q_zero')
        else:
            disj.append((A,B));tags.append('dichotomy')
    if j>=1:
        r=max((l for i,l,k in Z if l<j),default=-1)
        if any(all((i,l,0) not in S for l in [j]+list(range(1,r+1))) for i in range(2,b+1)):
            tags.append('one_functional')
            if r<0:
                rows.append(({},F(1)))
            else:
                E=p**r
                for l in range(r+1):
                    rows.append(row(lambda t:t[2]==1 and t[1]==l,mu*F(phi(p,l),p*E)))
                rows.append(row(lambda t:t[2]==1 and t[1]==j,mu*F(p-1,p)))
    return rows,disj,tags

def projected(S,b,p,a,q):
    """Pull back exact projected rows by summing original block traces."""
    S=set(S); rows=[({t:1 for t in S},F(1))]; branches=[]; tags=Counter()
    for bx in range(b-1):
        for cy in range(a+1):
            image={t:(max(0,t[0]-bx),max(0,t[1]-cy),t[2]) for t in S}
            R,B,T=plan(set(image.values()),b-bx,p,a-cy,q)
            tags.update(T)
            def lift(row):
                c,v=row
                return ({t:c[z] for t,z in image.items() if z in c},v)
            rows.extend(map(lift,R))
            branches.extend((list(map(lift,A)),list(map(lift,B))) for A,B in B)
    return rows,branches,tags

class Linear:
    """Independent exact rational row elimination on original trace variables."""
    def __init__(self):
        self.pivots={}; self.bad=False
    def add(self,row):
        if self.bad:return
        c,v=row; c={t:F(x) for t,x in c.items() if x};v=F(v)
        for t,(r,s) in self.pivots.items():
            w=c.get(t,0)
            if w:
                for k,x in r.items():
                    z=c.get(k,0)-w*x
                    if z:c[k]=z
                    else:c.pop(k,None)
                v-=w*s
        if not c:
            self.bad=bool(v);return
        t=min(c);d=c[t]
        self.pivots[t]=({k:x/d for k,x in c.items()},v/d)
    def extend(self,rows):
        for row in rows:
            self.add(row)
            if self.bad:break

def reject(S,b,p,a,q,extra=()):
    rows,branches,tags=projected(S,b,p,a,q)
    L=Linear();L.extend(extra);L.extend(rows)
    if L.bad:return 'outer_linear'
    # Propagate mandatory branches; do not claim feasibility if both survive.
    pending=branches
    while pending:
        again=[];changed=False
        for A,B in pending:
            LA=deepcopy(L);LA.extend(A);LB=deepcopy(L);LB.extend(B)
            if LA.bad and LB.bad:return 'outer_dichotomy'
            if LA.bad:L=LB;changed=True
            elif LB.bad:L=LA;changed=True
            else:again.append((A,B))
        if not changed:break
        pending=again
    return None

def inherited_rows(fc,m):
    """Optional exact rows of frozen A45 FastCheck, without rerunning its search."""
    B=fc.tuple(m)
    inds=[fc.idx[t] for t in B]
    def lift(row):return ({t:row[i] for t,i in zip(B,inds) if row[i]},row[-1])
    out=list(fc.norm)
    for mix,rows in fc.ad:
        if not m&mix:out.extend(rows)
    for hi,top,pairs,row in fc.sign:
        if not m&hi and m&top and not any(m&u and m&v for u,v in pairs[1:]):out.append(row)
    for hi,top,pairs,row in fc.offset:
        if not m&hi and m&top and not any(m&u and m&v for u,v in pairs):out.append(row)
    for mi,mj,mat,ri in fc.common:
        ci=next((i for i in range(len(mi)-1,-1,-1) if m&mi[i]),-1)
        cj=next((i for i in range(len(mj)-1,-1,-1) if m&mj[i]),-1)
        if ci<0 or ci>=ri or cj<=0:continue
        for ell in range(ci+1,ri+1):
            for good,bad,row in mat[ell,cj]:
                if m&good and not m&bad:out.append(row)
    return list(map(lift,out))

def traces(values,b,p,a,q):
    X=2**b;P=p**a;N=X*P*q
    return {t:sum(f*ram(2,t[0],x)*ram(p,t[1],y)*ram(q,t[2],z)
                  for (x,y,z),f in values.items())/N
            for t in product(range(b+1),range(a+1),range(2))}

def self_test():
    witnesses=0; checked=Counter()
    for b,p,a,q in [(2,3,1,5),(3,3,2,5),(3,5,1,3)]:
        X=2**b;K=X//2;P=p**a
        full=set(product(range(b+1),range(a+1),range(2)))
        def J(z):return int(1<=z<=q//2)
        def Jodd(y,z):
            return J(z) if z else int(1<=y<=P//2)
        for mode in range(3):
            if mode==0:
                # Ordinary additive CRT: both high mean signs, nonzero odd q.
                fn=lambda x,y,z:F(int(x==y==0)-J(z))
                S={t for t in full if t[2]==0}|{(0,0,1)}
            elif mode==1:
                # Selector on the full odd factor, one-functional with j=a.
                fn=lambda x,y,z:F(int(x==0)-Jodd(y,z))
                S={t for t in full if t[0]==0 or (t[1],t[2])==(0,0)}
            else:
                # Odd q vanishes, odd t-pair selector has mean 1/K.
                fn=lambda x,y,z:(F(int(x==0 and y==0)-J(z)) if x%2==0
                                 else F(2,K)*int(y==0 and (x//2)<K//2))
                S={t for t in full if t[2]==0 and not(t[0]==1 and t[1]>0)}|{(0,0,1),(1,0,1)}
            for twist in (0,1):
                vals={(x,y,z):(-1)**(twist*x)*fn(x,y,z) for x,y,z in product(range(X),range(P),range(q))}
                assert vals[0,0,0]==1
                assert all(f*vals[(-x)%X,(-y)%P,(-z)%q]==int(x==y==z==0)
                           for (x,y,z),f in vals.items())
                allowed={(i^twist if i<=1 else i,l,k) for i,l,k in S}
                T=traces(vals,b,p,a,q)
                assert all(not v for t,v in T.items() if t not in allowed)
                R,B,tags=projected(allowed,b,p,a,q)
                # Independent exact check of every derived equation on the true traces.
                good=lambda row:sum(T[t]*w for t,w in row[0].items())==row[1]
                assert all(map(good,R)),(b,p,a,q,mode,twist)
                assert all(all(map(good,A)) or all(map(good,C)) for A,C in B)
                assert reject(allowed,b,p,a,q) is None
                checked.update(tags);witnesses+=1
                if mode==2 and twist==0:
                    assert tags['odd_q_zero']>0
                    assert reject(allowed-{(1,0,1)},b,p,a,q)=='outer_linear'
    # Double-sign lower q with a missing level 0. The old unique-sign
    # one-functional hypothesis does not apply; our positive trace does.
    b,p,a,q=3,3,3,5
    S={(i,l,0) for i in range(b+1) for l in range(a+1)
       if i<=1 or l in (0,3)}|{(0,1,1),(1,1,1),(0,2,1)}
    assert reject(S,b,p,a,q)=='outer_linear'
    assert all(checked[k]>0 for k in ('outer','odd_q_zero','dichotomy','one_functional'))
    print('PASS',witnesses,'valid exact witnesses, projected scopes',dict(checked),
          'and synthetic singleton/double-sign contradictions')

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--self-test',action='store_true')
    ap.add_argument('--residual');ap.add_argument('--b',type=int);ap.add_argument('--p',type=int)
    ap.add_argument('--a',type=int);ap.add_argument('--q',type=int)
    ap.add_argument('--inherited',action='store_true')
    args=ap.parse_args()
    if args.self_test:self_test()
    if args.residual:
        b,p,a,q=args.b,args.p,args.a,args.q
        assert None not in (b,p,a,q)
        src=json.load(open(args.residual))
        raw=src['residual'] if isinstance(src,dict) else src
        fc=None
        if args.inherited:
            from dyadic_fastcheck45 import FastCheck
            fc=FastCheck(b,p,a,q)
        counts=Counter();left=[]
        for item in raw:
            if isinstance(item,dict):mul,S=item.get('multiplicity',1),item['support']
            else:mul,S=item
            S=frozenset(map(tuple,S));extra=inherited_rows(fc,fc.tobits(S)) if fc else ()
            reason=reject(S,b,p,a,q,extra)
            counts[reason or 'surviving']+=mul
            if reason is None:left.append([mul,sorted(S)])
        print(json.dumps({'counts':dict(counts),'residual':left},sort_keys=True))
    if not (args.self_test or args.residual):ap.error('choose --self-test or --residual')

if __name__=='__main__':main()
