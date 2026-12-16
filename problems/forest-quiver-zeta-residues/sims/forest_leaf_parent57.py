#!/usr/bin/env python3
"""Leaf-parent mass discount for all-leaf isolated residues (A57, #4081).

Exact integer/rational arithmetic only; no probabilistic primality or
numerical root decisions. Census concerns necessary profiles, not trees.
The rank-two order-six exception is explicitly retained separately.
"""
from fractions import Fraction as F
from math import gcd,lcm
from random import Random
import argparse
from forest_leaf_mass75 import (base_profiles, first_multiple, ceilq, iroot,
                                primes_to, primitive_part, order, vp, factor,
                                parametric_profiles)
from forest_sink_budget57 import face_count_cap


def scale_cap(U,C,r,L,sigma):
    """All-leaf, sinks exactly leaves, primitive witness: uniform D_j cap.
    Intersect old total-mass cap and new discounted non-sink-mass cap.
    All-leaf C=r*(L-1)-1+sigma; U=1 mod t, where C=t/(g*v).
    """
    A=F(U-1)/C
    Aint=A*(1-sigma)
    assert A.denominator==Aint.denominator==1
    cap=min(A+L-2,Aint+2*L-5,face_count_cap(U,C,r,L,L,sigma)-1)
    if L>=4:cap=min(cap,F(U-r-1,r))
    return int(cap//1)


def parent_cap(M,S,R,r,L,parents,cut):
    """Explicit parent masses, distinct vertices, counted internal cuts."""
    K=(r*(L-1)-1)*M+S
    Aint=F((K//R-1)*(M-S),K)
    assert K%R==0 and Aint.denominator==1
    bonus=F(0)
    for w in sorted(parents)[:L-1]:
        if w<R:bonus+=1-F(w,R)
    return int(Aint)+L-3+int(bonus//1)-cut


def vals(ell,u,C,r,L,sigma):
    return sum(F(scale_cap(ell**j,C,r,L,sigma),
                 ell**j if j<u else (ell-1)*ell**(u-1))
               for j in range(1,u+1))


def tail_need(ell,V,u0,C,r,L,sigma):
    best=1; total=F(0)
    for b in range(u0):
        if b:total+=F(scale_cap(ell**b,C,r,L,sigma),ell**b)
        best=max(best,1+ceilq((ell-1)*ell**b*(V-total)))
    return best


def three_rows(N,nmin=2,nmax=None):
    """Parametric inversion for L=3, with t=6 exceptional profiles separate.
    Every nonexceptional cancellation has a primitive prime ell, outside D,
    ell^(B*V+1)|M (B=2r-1). This bounds primes by (N/D)^(1/(2r)).
    """
    rows=[];exceptions=[];basecount=0
    for p,f,n,g,D,base_need in base_profiles(N,nmin,nmax):
        basecount+=1
        r=n-1; B=2*r-1;Q=p**(f//g)
        # The sole primitive-divisor exception; no primitive test is asserted.
        if n==2 and Q==2 and g==f and f in (1,4,5):
            v=5 if f==1 else 1
            C=F(6,g*v);sig=C-B
            D0=lcm(D,g*v);need=max(base_need,ceilq(3/sig),ceilq(5/(1-sig)))
            M0=first_multiple(D0,need,f,g,N)
            if M0 is not None:exceptions.append((M0,p,f,n,g,3,sig,6,v,D0,need,(),5))
        Pmax=iroot(N//D,2*r)
        orders={}
        for ell in primes_to(Pmax):
            if ell<=max(2*B,g*B)+1:continue
            t=order(Q,ell)
            if t>2*B and t>g*B and (g*n)%t:
                orders.setdefault(t,[]).append(ell)
        for t,pl in orders.items():
            pp=primitive_part(Q,t);witness=[];D1=D
            for ell in pl:
                assert pp%ell==0 and D%ell!=0
                V=vp(pp,ell);pp//=ell**V
                D1*=ell**(B*V+1);witness.append((ell,V))
            if pp!=1 or D1>N or not witness:continue
            for v in range(1,(t-1)//(g*B)+1):
                if gcd(t,v)!=1:continue
                C=F(t,g*v);sig=C-B
                if not 0<sig<1:continue
                D0=lcm(D1,g*v);Ireq=1;details=[]
                for ell,V in witness:
                    u0=B*V+1
                    # Explicit summed bound V <= (1-sigma)*u/C+1/(ell-1).
                    u0=max(u0,ceilq(C*(V-F(1,ell-1))/(1-sig)))
                    core=D0//ell**vp(D0,ell)
                    while core*ell**u0<=N and vals(ell,u0,C,r,3,sig)<V:u0+=1
                    D0=lcm(D0,ell**u0)
                    if D0>N:break
                    Ireq=max(Ireq,tail_need(ell,V,u0,C,r,3,sig))
                    details.append((ell,V,u0,vals(ell,u0,C,r,3,sig)))
                if D0>N:continue
                need=max(base_need,ceilq(3/sig),ceilq(Ireq/(1-sig)))
                M0=first_multiple(D0,need,f,g,N)
                if M0 is not None:rows.append((M0,p,f,n,g,3,sig,t,v,D0,need,tuple(details),Ireq))
    return basecount,sorted(rows),sorted(exceptions)


def large_rows(N,nmin=2,nmax=None):
    """Strengthen the existing A75 L>=4 parametric families."""
    bc,old=parametric_profiles(N,nmin,nmax)
    rows=[]
    for _,p,f,n,g,L,sig,t,v,D,need,witness,Ireq in old:
        C=F(t,g*v);r=n-1;details=[]
        for ell,V in witness:
            u0=max(r*V+1,ceilq(C*(V-F(2*L-5,ell-1))/(1-sig)))
            core=D//ell**vp(D,ell)
            while core*ell**u0<=N and vals(ell,u0,C,r,L,sig)<V:u0+=1
            D=lcm(D,ell**u0)
            if D>N:break
            Ireq=max(Ireq,tail_need(ell,V,u0,C,r,L,sig))
            details.append((ell,V,u0,vals(ell,u0,C,r,L,sig)))
        if D>N:continue
        need=max(need,ceilq(Ireq/(1-sig)))
        M0=first_multiple(D,need,f,g,N)
        if M0 is not None:rows.append((M0,p,f,n,g,L,sig,t,v,D,need,tuple(details),Ireq))
    return bc,len(old),sorted(rows)


def expand(rows,N):
    out=set()
    for M0,p,f,n,g,L,sig,t,v,D,need,w,Ireq in rows:
        for M in range(M0,N+1,D):
            if gcd(M,f)!=g:continue
            S=sig*M
            assert S.denominator==1
            out.add((p,f,n,g,M,L,int(S),t,v))
    return out


def direct_three(N,nmin=2,nmax=None):
    """Independent mass/S inversion at L=3, no parametric v loop.
    Compute t,v from K,M directly; use the same necessary inequalities.
    """
    good=set();excepts=set();loops=0
    for p,f,n,g,D,base_need in base_profiles(N,nmin,nmax):
        r=n-1;B=2*r-1;Q=p**(f//g)
        for M in range(D,N+1,D):
            if M<base_need or gcd(M,f)!=g:continue
            m=M//g;fm=dict(factor(M));elig=[ell for ell,u in fm.items() if u>=2*r]
            for S in range(3,M):
                loops+=1
                K=B*M+S;h=gcd(K,m);t=K//h;v=m//h;C=F(K,M);sig=F(S,M)
                if Q==2 and t==6:
                    if n==2 and M-S>=5:excepts.add((p,f,n,g,M,3,S,t,v))
                    continue
                if not elig or t>=max(elig) or (g*n)%t==0:continue
                pp=primitive_part(Q,t);Ireq=1
                if pp==1:continue
                for ell in elig:
                    if pp%ell:continue
                    V=vp(pp,ell);pp//=ell**V;u=fm[ell]
                    u0=max(B*V+1,ceilq(C*(V-F(1,ell-1))/(1-sig)))
                    if u<u0 or S%ell**u or vals(ell,u,C,r,3,sig)<V:
                        pp=-1;break
                    while vals(ell,u0,C,r,3,sig)<V:u0+=1
                    Ireq=max(Ireq,tail_need(ell,V,u0,C,r,3,sig))
                if pp==1 and M-S>=Ireq:good.add((p,f,n,g,M,3,S,t,v))
    return good,excepts,loops



def tree_exponents(weights,arcs,r):
    E=list(weights);M=sum(weights)
    for i in range(len(E)):E[i]+=M*r
    for a,b in arcs:E[a]-=M*r
    return E


def literal_faces(weights,arcs,r,R):
    """Independent literal upper-filter and equality-edge enumeration."""
    N=len(weights);E=tree_exponents(weights,arcs,r)
    G=0;nf=0
    for mask in range(1<<N):
        if any((mask>>b)&1 and not (mask>>a)&1 for a,b in arcs):continue
        pos=[i for i in range(N) if (mask>>i)&1]
        edges=[(a,b) for a,b in arcs if (mask>>a)&1 and (mask>>b)&1]
        for eq in range(1<<len(edges)):
            parent=list(range(N))
            def root(i):
                while parent[i]!=i:i=parent[i]
                return i
            for j,(a,b) in enumerate(edges):
                if (eq>>j)&1:parent[root(a)]=root(b)
            sums={}
            for i in pos:
                h=root(i);sums[h]=sums.get(h,0)+E[i]
            nf+=1
            if all(x%R==0 for x in sums.values()):G=max(G,len(sums))
    return G,nf


def cut_counts(weights,arcs,r,R):
    N=len(weights);E=tree_exponents(weights,arcs,r)
    adj=[[] for _ in range(N)]
    for a,b in arcs:adj[a].append(b);adj[b].append(a)
    leaves={i for i in range(N) if len(adj[i])==1}
    cut=0
    for a,b in arcs:
        if a in leaves or b in leaves:continue
        seen={b}|leaves;stack=[a];val=0
        while stack:
            u=stack.pop()
            if u in seen:continue
            seen.add(u);val+=E[u];stack.extend(adj[u])
        cut+=val%R==0
    e=cut+sum(E[i]%R==0 for i in leaves)
    return leaves,{adj[i][0] for i in leaves},cut,e


def composition(total,ids,rng):
    assert total>=len(ids)>0
    cuts=[0]+sorted(rng.sample(range(1,total),len(ids)-1))+[total]
    return dict(zip(ids,(b-a for a,b in zip(cuts,cuts[1:]))))


def diagnostics():
    rng=Random(571211);cases=faces=strict=0
    for z in range(250):
        N=rng.randrange(5,11)
        # Random labelled tree; orient away from an internal root, then
        # reverse independent internal edges if this creates no sink.
        und=[(i,rng.randrange(i)) for i in range(1,N)]
        adj=[[] for _ in range(N)]
        for a,b in und:adj[a].append(b);adj[b].append(a)
        leaves={i for i in range(N) if len(adj[i])==1};L=len(leaves)
        if L<3:continue
        internal=set(range(N))-leaves
        root=rng.choice(sorted(internal));arcs=[];seen={root};q=[root]
        for a in q:
            for b in adj[a]:
                if b not in seen:seen.add(b);q.append(b);arcs.append((a,b))
        for j,(a,b) in enumerate(arcs):
            if b in internal and rng.randrange(2):
                cand=arcs[:];cand[j]=(b,a)
                if {a for a,b in cand}==internal:arcs=cand
        assert {a for a,b in arcs}==internal
        r=rng.randrange(1,4);B=r*(L-1)-1;k=rng.randrange(2,7)
        ds=[d for d in range(1,k) if gcd(d,k)==1];d=rng.choice(ds);t=B*k+d
        ell=next(x for x in range(t+1,100*t+2,t) if len(factor(x))==1 and factor(x)[0]==(x,1))
        U=ell**rng.randrange(1,3)
        # Arbitrary positive integer weights on a prescribed rational grid.
        # Scale the total if needed, then select actual vertex masses.
        mul=max(1,(L+d*U-1)//(d*U),(len(internal)+(k-d)*U-1)//((k-d)*U))
        M=k*U*mul;S=d*U*mul;R=t*mul
        a=composition(S,sorted(leaves),rng);a.update(composition(M-S,sorted(internal),rng));w=[a[i] for i in range(N)]
        # Every fourth trial plant repeated residue classes using masses
        # multiple of R, retaining positivity and the prescribed totals.
        if z%4==0:
            for ids in (sorted(leaves),sorted(internal)):
                for i in ids[:-1]:
                    shift=(w[i]-1)%R
                    if shift:w[i]-=shift;w[ids[-1]]+=shift
        G,nf=literal_faces(w,arcs,r,R);faces+=nf
        ls,ps,cut,e=cut_counts(w,arcs,r,R)
        assert ls==leaves
        cap=parent_cap(M,S,R,r,L,[w[i] for i in ps],cut)
        assert G-1-e<=cap,(w,arcs,r,R,G,e,cap)
        assert cap<=int(F((U-1)*(k-d),t))+2*L-5-cut
        old=int(F((U-1)*(k-d),t))+2*L-4
        strict+=cap<old;cases+=1
    print('LITERAL FACE/PARENT CHARGE PASS',cases,faces,'strict vs old nonsink mass cap',strict,flush=True)


def show(N,nmin,nmax):
    bc,rows,exceptions=three_rows(N,nmin,nmax)
    print('THREE',N,nmin,nmax,'bases',bc,'families',len(rows),'exceptions',len(exceptions),flush=True)
    for row in rows[:12]:print(row,flush=True)
    for row in exceptions:print('ZSIGMONDY',row,flush=True)
    bc,old,rows=large_rows(N,nmin,nmax)
    print('LARGE',N,nmin,nmax,'bases',bc,'previous',old,'new',len(rows),flush=True)
    for row in rows[:12]:print(row,flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('N',type=int,nargs='?',default=1000000)
    ap.add_argument('--min-rank',type=int,default=2)
    ap.add_argument('--max-rank',type=int)
    ap.add_argument('--check',action='store_true')
    args=ap.parse_args()
    if args.check:
        diagnostics()
        _,rows,ex=three_rows(3000)
        a,b,loops=direct_three(3000)
        assert a==expand(rows,3000),(a-expand(rows,3000),expand(rows,3000)-a)
        assert b==expand(ex,3000),(b-expand(ex,3000),expand(ex,3000)-b)
        print('DIRECT THREE-LEAF PASS',loops,len(a),len(b),flush=True)
    show(args.N,args.min_rank,args.max_rank)
