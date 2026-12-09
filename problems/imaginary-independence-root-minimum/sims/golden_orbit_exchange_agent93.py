#!/usr/bin/env python3
"""Orbit-aggregated exchange support cuts, with no new LP variables.

Use the noncanonical global residual ledger. Actual simultaneous tight
exchanges give a joint remainder and a partial fixed missing matching.
All support cuts are necessary; no claim that their relaxation is sufficient.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations,product
from golden_joint_exchange_agent93 import (RESIDUAL, EMAX, EMIN, canonical_table,
    mark_maps, members, submasks, single_patterns, joint_patterns, base_code)

@lru_cache(None)
def joint_orbit(t,e,A,B):
    maps=mark_maps(t,e);ans={}
    for m in maps:ans.setdefault((m[A],m[B]),m)
    return tuple(ans[k] for k in sorted(ans))

@lru_cache(None)
def category_orbits(t,e,A,B,pair=False):
    C=((1<<t)-1)^(A|B);maps=[m for m in mark_maps(t,e) if m[A]==A and m[B]==B]
    if pair:
        Z=tuple(product(submasks(C),repeat=2));rep=lambda p:min((m[p[0]],m[p[1]]) for m in maps)
    else:
        Z=submasks(C);rep=lambda p:min(m[p] for m in maps)
    ans=defaultdict(list)
    for z in Z:ans[rep(z)].append(z)
    return tuple(tuple(ans[k]) for k in sorted(ans))

def masks_for_directions(parts,all_small=False):
    n=len(parts);full=(1<<n)-1
    if all_small and n<=8:ids=range(1,1<<n)
    else:ids=sorted({1<<i for i in range(n)}|{full^(1<<i) for i in range(n)}|{full})
    return tuple(tuple(sorted(x for i,p in enumerate(parts) if mask>>i&1 for x in p)) for mask in ids if mask)

class Cuts:
    def __init__(self,S,lin,r,q,e,orb,omega,t,allowed,emax,emin):
        self.S=S;self.lin=lin;self.r=r;self.q=q;self.e=e;self.orb=orb;self.omega=omega;self.t=t;self.allowed=allowed;self.emax=emax;self.emin=emin
        self.N=1<<t;self.maps=mark_maps(t,e);self.seen=set();self.groups=defaultdict(list)
        for A,B in orb.items():self.groups[B].append(A)
        self.P=[(P,Q,{S.index['fixed-matching-type',P,Q]:1}) for P,Q in sorted({min((m[P],m[Q]) for m in self.maps) for P in range(self.N) for Q in range(self.N)})]
        self.W=[(P,{S.index['fixed-unmatched-type',P]:1}) for P in sorted(self.groups)]
        self.states={};self.tight={};self.omit={};self.common={}
        from check_golden_switch_cover_agent51 import states
        for A in sorted(self.groups):
            if not A:continue
            a=omega[A];L=len(self.groups[A]);data=[]
            for u in range(r-a+1):
                for v in range(q-a+1):
                    for p in states(r,q,u,v):data.append((u,v,p,{S.index['fixed-overlap',A,u,v,p]:1}))
            self.states[A]=data
            for tag,n,i in [('K',r,0),('Q',q,1)]:
                self.tight[tag,A]=lin(*[(1,x) for u,v,p,x in data if (u,v)[i]==n-a])
                self.omit[tag,A]=lin(*[(n-(u,v)[i],x) for u,v,p,x in data])
                self.common[tag,A]=lin(*[((u,v)[i],x) for u,v,p,x in data])
        self.E=lin(*[(k,{S.index['U',1,k]:1}) for k in range(1,r)])
    def row(self,expr,b=0):
        k=(tuple(sorted(expr.items())),b)
        if k not in self.seen:self.seen.add(k);self.S.add(expr,b)
    @lru_cache(None)
    def hist(self,A,B,tag,J):
        """Sum projected omitted histograms over the whole ordered pair orbit.

        J is invariant under the stabilizer of (A,B). K omits A; Q omits B
        (for a single Q exchange, A=0). M counts fixed matched omitted pairs.
        The resulting coefficient is invariant under the full mark group.
        """
        N=self.N;transport=[];C=(N-1)^(A|B)
        for m in joint_orbit(self.t,self.e,A,B):
            JJ={ (m[u],m[v]) for u,v in J} if tag=='M' else {m[u] for u in J}
            transport.append((m[A],m[B],m[C],JJ))
        if tag=='M':
            return self.lin(*[(sum(P&A0!=A0 and Q&B0!=B0 and (P&C0,Q&C0) in L for A0,B0,C0,L in transport),x) for P,Q,x in self.P])
        val=lambda P:sum(P&(A0 if tag=='K' else B0)!=(A0 if tag=='K' else B0) and P&C0 in L for A0,B0,C0,L in transport)
        co=[val(P) for P in range(N)]
        return self.lin(*[(co[P if tag=='K' else Q],x) for P,Q,x in self.P],*([(co[P],x) for P,x in self.W] if tag=='K' else []))
    def single(self,A,tag):
        a=A.bit_count();n=self.r if tag=='K' else self.q
        i=0 if tag=='K' else 1;L=len(self.groups[A]);C=(self.N-1)^A
        pats=single_patterns(self.t,self.e,A,self.allowed)
        T=self.tight[tag,A];nt=self.lin(*[(n-(u,v)[i],x) for u,v,p,x in self.states[A] if (u,v)[i]<n-a])
        if not pats:self.row(T);return
        parts=category_orbits(self.t,self.e,A,0)
        dirs=set(masks_for_directions(parts,a>=2))
        possible={m for p in pats for m in p};bad=tuple(m for m in submasks(C) if m not in possible)
        if bad:dirs.add(bad)
        for J in sorted(dirs):
            H=self.hist(A,0,'K',J) if tag=='K' else self.hist(0,A,'Q',J)
            vals=[sum(m in J for m in p) for p in pats];lo,hi=min(vals),max(vals)
            if hi<a:self.row(self.lin((1,H),(-hi,T),(-1,nt)))
            if lo:self.row(self.lin((-1,H),(lo,T)))
        # Cheap cross-density transfer. The swapped clique is K_A union A
        # (or Q_A union A), when tight. Its cross count is at least the
        # inherited common-common rectangle plus all mark-to-other edges.
        # For non-tight sets use the state-specific upper bound on this lower
        # expression (u*v-p + a*(other-1)).
        R=self.r;Q=self.q;other='Q' if tag=='K' else 'K';m=Q if tag=='K' else R
        F=self.lin(*[(k,{self.S.index['M'+str(A),1,k]:1}) for k in range(1,R-a)])
        # Sum singleton degrees over all B in the orbit A. Aut-invariance
        # makes each singleton's multiplicity constant on its own orbit.
        mult=Counter(self.orb[1<<v] for B in self.groups[A] for v in members(B))
        D=self.lin(*[(z//len(self.groups[c]),self.common[other,c]) for c,z in sorted(mult.items())])
        assert all(z%len(self.groups[c])==0 for c,z in mult.items())
        hi=max(self.emax[canonical_table(self.t)[base_code(self.t,self.e,C,a,0,p,())]] for p in pats)
        bound=self.lin(*[(hi if (u,v)[i]==n-a else min(u*v-p+a*(m-1),m*((u,v)[i]+a)),x) for u,v,p,x in self.states[A]])
        self.row(self.lin((1,F),(1,D),(-1,bound)))
        # E + marks-to-other - all possible lost cross edges is another
        # lower bound; the fixed matching accounts for unavoidable missing
        # edges on the lost shore. Sum it state by state over the orbit.
        def lost(u,v,p):
            # K omitted matched vertices >= q-min(u,q,q-v+p).
            return (n-u)*Q-max(0,Q-u,v-p) if tag=='K' else (n-v)*(R-1)
        bound2=self.lin(*[(lost(u,v,p)+(hi if (u,v)[i]==n-a else m*((u,v)[i]+a)),x) for u,v,p,x in self.states[A]])
        self.row(self.lin((L,self.E),(1,D),(-1,bound2)))
    def joint(self,A,B):
        a=A.bit_count();b=B.bit_count();Oa=self.orb[A];Ob=self.orb[B]
        maps=joint_orbit(self.t,self.e,A,B);L=len(maps);dA=L//len(self.groups[Oa]);dB=L//len(self.groups[Ob]);assert dA*len(self.groups[Oa])==L and dB*len(self.groups[Ob])==L
        T=self.lin((dA,self.tight['K',Oa]),(dB,self.tight['Q',Ob]),(1,{-1:-L}))
        KU=self.omit['K',Oa];QV=self.omit['Q',Ob]
        pats=joint_patterns(self.t,self.e,A,B,self.allowed)
        if not pats:self.row(T);return
        cat=category_orbits(self.t,self.e,A,B);mc=category_orbits(self.t,self.e,A,B,True)
        # Cache exact support evaluations. Only nonnegative indicator
        # directions are used; non-tight upper bounds then need no big-M.
        dirs=masks_for_directions(cat,a+b>=3)
        mdirs=list(mc);mpossible={z for U,V,M in pats for z,c in M if c}
        bad=tuple(z for part in mc for z in part if z not in mpossible)
        if bad:mdirs.append(tuple(sorted(bad)))
        def cut(J,K,M):
            f=max(sum(x in J for x in U)+sum(x in K for x in V)+sum(c for z,c in H if z in M) for U,V,H in pats)
            h=self.lin((1,self.hist(A,B,'K',J)) if J else (0,{}),
                       (1,self.hist(A,B,'Q',K)) if K else (0,{}),
                       (1,self.hist(A,B,'M',M)) if M else (0,{}))
            j=int(bool(J));k=int(bool(K));m=int(bool(M))
            for i,l in sorted({(j+m,k),(j,k+m)}):
                delta=i*a+l*b-f
                if delta>0:self.row(self.lin((1,h),(-i*dA,KU),(-l*dB,QV),(delta,T)))
        for J,K in product(dirs,repeat=2):cut(J,K,())
        for M in mdirs:
            cut((),(),M)
            J=tuple(sorted({u for u,v in M}));K=tuple(sorted({v for u,v in M}))
            cut(J,K,M);cut(J,(),M);cut((),K,M)
    def run(self):
        cliques=[A for A in range(1,self.N) if self.omega[A]==A.bit_count()]
        for A in sorted(set(self.orb[B] for B in cliques)):
            for tag in ('K','Q'):self.single(A,tag)
        single=len(self.seen)
        pairs=sorted({min((m[A],m[B]) for m in self.maps) for A in cliques for B in cliques if not A&B})
        for A,B in pairs:self.joint(A,B)
        return single,len(self.seen)-single,len(pairs)

def add_orbit_exchange_rows(S,lin,r,q,e,orb,omega,shape_lam=None,*,test_config=None):
    t=22-r-q if test_config is None else test_config[0]
    allowed=RESIDUAL[t] if test_config is None else test_config[1]
    emax=EMAX[t] if test_config is None else test_config[2]
    emin=EMIN[t] if test_config is None else test_config[3]
    n=len(S.indices);z=len(S.rows);C=Cuts(S,lin,r,q,e,orb,omega,t,allowed,emax,emin);a,b,c=C.run()
    assert len(S.indices)==n
    print('ORBIT EXCHANGE',r,q,e,'single cuts',a,'joint cuts',b,'pair orbits',c,'new rows',len(S.rows)-z,flush=True)
