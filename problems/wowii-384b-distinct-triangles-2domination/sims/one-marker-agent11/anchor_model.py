#!/usr/bin/env python3
"""Independent fixed-anchor graph relaxation for the one-marker frontier.
All exclusions require independent RUP checks. See accompanying proof.
"""
from itertools import combinations
from math import comb
from pathlib import Path
from functools import lru_cache
import argparse, concurrent.futures, hashlib, subprocess, sys, os, time
HERE=Path(__file__).resolve().parent

class CNF:
    def __init__(self):
        self.n=2;self.T=2;self.cs=[(2,)];self.gates={};self.totals={}
    def var(self):self.n+=1;return self.n
    def add(self,*l):
        if self.T in l:return
        s=set(l)-{-self.T}
        if any(-x in s for x in s):return
        self.cs.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def AND(self,*l):
        s=set(l)
        if -self.T in s or any(-x in s for x in s):return -self.T
        s.discard(self.T);L=tuple(sorted(s,key=lambda x:(abs(x),x)))
        if not L:return self.T
        if len(L)==1:return L[0]
        if L not in self.gates:
            v=self.var();self.gates[L]=v
            for x in L:self.add(-v,x)
            self.add(v,*(-x for x in L))
        return self.gates[L]
    def OR(self,*l):return -self.AND(*(-x for x in l))
    def total(self,l,cap=None):
        l=tuple(l)
        if cap is None:cap=len(l)
        # Constants may be stripped without losing a threshold bit.
        trues=l.count(self.T);l=tuple(x for x in l if abs(x)!=self.T)
        if trues:return (self.T,)*min(cap,trues)+self.total(l,max(0,cap-trues))
        cap=min(cap,len(l))
        if cap<=0:return ()
        if len(l)==1:return l
        # Keep a canonical order for shared threshold queries.
        l=tuple(sorted(l,key=lambda x:(abs(x),x)))
        key=(l,cap)
        if key in self.totals:return self.totals[key]
        a=self.total(l[:len(l)//2],cap);b=self.total(l[len(l)//2:],cap)
        r=tuple(self.var() for _ in range(min(cap,len(a)+len(b))))
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                k=i+j
                if 1<=k<=len(r):self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),r[k-1])
                if k<len(r):self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-r[k])
        for x,y in zip(r,r[1:]):self.add(x,-y)
        self.totals[key]=r
        return r
    def ge(self,u,k):return self.T if k<=0 else u[k-1] if k<=len(u) else -self.T
    def le(self,u,k):return -self.ge(u,k+1)
    def eq(self,u,k):return self.AND(self.ge(u,k),self.le(u,k))
    def require_ge(self,x,y,offset=0,guard=None):
        g=[] if guard is None else [-guard]
        for k in range(len(y)+1):self.add(*g,-self.ge(y,k),self.ge(x,k+offset))
    def gt(self,x,y):return self.OR(*(self.AND(self.ge(x,k+1),self.le(y,k)) for k in range(len(y)+1)))
    def dimacs(self,path):
        # Variable 1 is free; these clauses force stable first appearance in Z3's DIMACS transport.
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cs)+self.n-1}\n')
            for i in range(2,self.n+1):f.write(f'1 {i} 0\n')
            for c in self.cs:f.write(' '.join(map(str,c))+' 0\n')

def records():
    out=[]
    for line in (HERE/'frontier.txt').read_text().splitlines():
        if line and not line.startswith('#'):
            h,p,br,k,anc=line.split();out.append((int(h),tuple(map(int,p)),br,int(k),tuple(map(int,anc.split(',')))))
    assert len(out)==60 and len({r[:2] for r in out})==22 and sum(len(r[-1]) for r in out)==172
    return out

class Model:
    def __init__(self,row,anchor,near=1,depth=2,global_tri=True,rank_exact=True):
        h,p,br,k,anc=row;assert anchor in anc
        a,u,z,b,s,t=p
        q=(h-1)//2;w=h-2
        self.h=h;self.q=q;self.w=w;self.row=row;self.F=F=CNF()
        A=tuple(range(q));B=tuple(range(q,w));P=(w,w+1);W=tuple(range(w))
        self.A=A;self.B=B;self.P=P;self.W=W
        pop=(a,u,z,k,s-k,q-a-u-z-s,b,t,q-1-b-t,1,1)
        self.cls=cls=[j for j,n in enumerate(pop) for _ in range(n)]
        assert len(cls)==h and pop[anchor]>0 and len(cls[:q])==q
        assert all(cls[v]<6 for v in A) and all(6<=cls[v]<=8 for v in B)
        self.anchor=av=cls.index(anchor)
        self.E={e:F.var() for e in combinations(range(h),2)}
        F.add(self.edge(*P))
        for v,ty in zip(P,br):
            for side,absent in ((A,ty=='B'),(B,ty=='A')):
                ls=[self.edge(v,x) for x in side]
                if absent:
                    for l in ls:F.add(-l)
                else:F.add(*ls)
        self.I={};self.C={};self.EP={};self.O={};self.X={};self.D={};self.tie={}
        self.lowO={};self.lowX={};self.marg={}
        fixed={0:(1,2,0),1:(1,1,1),2:(2,2,0),6:(1,2,0)}
        for v in W:
            side,other=(A,B) if v in A else (B,A)
            il=[self.edge(v,x) for x in side if x!=v];cl=[self.edge(v,x) for x in other];pl=[self.edge(v,x) for x in P]
            I=F.total(il);C=F.total(cl);EP=F.total(pl);O=F.total(il+pl);X=F.total(cl+pl);D=F.total(il+cl+pl)
            self.I[v]=I;self.C[v]=C;self.EP[v]=EP;self.O[v]=O;self.X[v]=X;self.D[v]=D
            F.add(F.ge(D,3));F.require_ge(C,I,int(v in B))
            if v in B:F.add(F.ge(C,2))
            typ=cls[v]
            if typ in fixed:
                for cnt,n in zip((I,C,EP),fixed[typ]):F.add(F.eq(cnt,n))
                self.lowX[v]=2;self.lowO[v]=fixed[typ][0]+fixed[typ][2]
            else:
                F.add(F.ge(X,3));self.lowX[v]=3
                heavy=typ in (3,4,7);self.lowO[v]=2 if heavy else 0
                F.add(F.ge(O,2) if heavy else F.le(O,1))
                if typ==3:F.add(F.ge(I,2))
                if typ==4:F.add(F.le(I,1))
            self.tie[v]=F.AND(*(F.OR(-F.ge(C,i),F.ge(I,i)) for i in range(1,len(C)+1)))
        for v in W:
            for d in (0,1,2):
                self.marg[v,d]=F.OR(*(F.AND(F.eq(self.I[v],i),F.eq(self.C[v],i+d)) for i in range(len(self.I[v])+1) if i+d<=len(self.C[v])))
        for v in P:self.D[v]=F.total([self.edge(v,x) for x in range(h) if x!=v])
        # Maximum-cut tie geometry.
        for x,y in combinations(A,2):F.add(-self.tie[x],-self.tie[y],self.edge(x,y))
        for x in A:
            for y in B:
                for j in range(len(self.I[y])+1):F.add(-self.tie[x],-self.edge(x,y),-F.ge(self.I[y],j),F.ge(self.C[y],j+2))
        tightA=[v for v in A if cls[v] in (0,1,2)]
        # Any B vertex with two effective own neighbors could be added to A,
        # unless an unanchored tight A neighbor fails.
        for y in B:
            F.add(-F.ge(self.O[y],2-int(y==av)),*(self.edge(x,y) for x in tightA if x!=av))
            if cls[y]==7:
                for j in range(len(self.I[y])+1):F.add(-F.eq(self.I[y],j),-F.eq(self.C[y],j+1),*(self.edge(x,y) for x in tightA if cls[x]==0))
        # Exact triangle indicators and unary labels. The bound for an ordinary
        # vertex is the total opposite-side edges plus its cross degree.
        tr=[[] for _ in range(h)];alltri=[]
        for x,y,v in combinations(range(h),3):
            T=(x,y,v)
            if any(j in W and cls[j] in (5,8,0,6) and all(z0==j or z0 in (A if j in A else B) or z0 in P for z0 in T) for j in T):continue
            if any(j in P and br[j-w] in ('A','B') and any(z0 in (B if br[j-w]=='A' else A) for z0 in T) for j in T):continue
            r=F.AND(self.edge(x,y),self.edge(x,v),self.edge(y,v));alltri.append(r)
            for j in T:tr[j].append(r)
        EAmax=comb(s,2)+a+u+2*z+(q-s-a-u-z)
        EBmax=comb(t,2)+(q-1-t)
        # Nonheavy incidences account for all internal edges not entirely among heavies.
        # A ordinary/tight bound uses each nonheavy's internal degree upper bound.
        EAs=[self.edge(x,y) for x,y in combinations(A,2)];EBs=[self.edge(x,y) for x,y in combinations(B,2)]
        F.add(F.le(F.total(EAs,EAmax+1),EAmax));F.add(F.le(F.total(EBs,EBmax+1),EBmax))
        self.tau=[]
        for v in range(h):
            typ=cls[v]
            U=(3 if typ in (0,1,6) else 6 if typ==2 else EBmax+q-1 if typ==5 else EAmax+q if typ==8 else comb(h-1,2)+int(v in P))
            U=min(U,comb(h-1,2)+int(v in P))
            if not rank_exact:U=min(U,h+1)
            extra=int(v in P)
            count=F.total(tr[v]+([F.T] if extra else []),U+1)
            # In exact mode U is a proved bound, not an arbitrary saturation.
            if rank_exact or typ in (0,1,2,5,6,8) and U<h+1:F.add(F.le(count,U))
            ts=count[:U];self.tau.append(ts);F.add(F.ge(ts,2))
            for r in range(2,len(ts)+1):
                d=next(i for i in range(h) if comb(i,2)+extra>=r)
                F.add(-F.ge(ts,r),F.ge(self.D[v],d))
            if typ in (5,8):
                opposite=EBs if v in A else EAs
                side=B if v in A else A
                bound=F.total(opposite+[self.edge(v,x) for x in side],U)
                F.require_ge(bound,ts)
                # If no within-side or marker neighbor, the label is at most opposite-side edge count.
                F.require_ge(F.total(opposite,U),ts,guard=F.eq(self.O[v],0))
        # Same-subclass order with the distinguished anchor removed. Distinctness
        # is still imposed between anchor, subclasses, and marker endpoints.
        groups={j:tuple(v for v in range(h) if cls[v]==j and v!=av) for j in range(11)}
        groupid={v:j for j,G in groups.items() for v in G}
        groupid[av]=11
        if br[0]==br[1] and av not in P:
            groupid[P[0]]=groupid[P[1]]=12;groups[12]=P
        for x,y in combinations(range(h),2):
            X,Y=self.tau[x],self.tau[y]
            if groupid[x]==groupid[y]:
                G=groups[groupid[x]]
                if G.index(y)==G.index(x)+1:
                    F.require_ge(Y,X,1 if rank_exact else 0)
                # Strictly larger label implies neighborhood noncontainment (same low correction).
                F.add(*(F.AND(self.edge(y,v),-self.edge(x,v)) for v in range(h) if v!=x and v!=y))
            if rank_exact and groupid[x]==groupid[y]:continue
            for j in range(2,min(len(X),len(Y))+1):
                if not rank_exact and j==h+1:continue
                F.add(-F.ge(X,j),-F.ge(Y,j),F.ge(X,j+1),F.ge(Y,j+1))
        for r in range(3,h+2):
            need=h+2-r;F.add(F.ge(F.total([F.ge(X,r) for X in self.tau],need),need))
        if global_tri:
            need=(h*(h+3)//2-2+2)//3
            F.add(F.ge(F.total(alltri,need),need))
        # Explicit degree-three labels and nonadjacency. Every W degree-three
        # vertex is labeled 2 or 3; if two are adjacent, the one labeled 3
        # forces the other to have 3 triangles as well.
        for x,y in combinations(W,2):F.add(-F.eq(self.D[x],3),-F.eq(self.D[y],3),-self.edge(x,y))
        # Distinct triangle labels 2,3 support at most two W degree-three vertices.
        low=[F.eq(self.D[v],3) for v in W]
        F.add(F.le(F.total(low,3),2))
        if a+u+b==2:
            for v in range(h):
                if cls[v] not in (0,1,6):F.add(F.ge(self.tau[v],4))
        if t==0:
            guardB=[F.eq(self.C[v],2) for v in B if v!=av]
            guardP=[F.eq(F.total([self.edge(v,x) for x in A]),1) for v in P if v!=av]
            F.add(F.ge(F.total(guardB+guardB+guardP,k),k))
            if br=='AM':
                p0,p1=P
                pUnique=F.eq(F.total([self.edge(p0,x) for x in A]),1)
                mUnique=F.eq(F.total([self.edge(p1,x) for x in A]),1)
                # A-only unique neighbor implies label 2; then at most one W degree 3.
                F.add(-pUnique,F.le(F.total(low,2),1))
                ordinaryGuards=[F.eq(self.C[v],2) for v in B if cls[v]==8]
                # A mixed marker with one A neighbor forces any ordinary c=2
                # B guard (type 0,2,1) to have exactly two triangles.
                F.add(-mUnique,F.le(F.total(ordinaryGuards,2),1))
                F.add(-mUnique,-pUnique,F.le(F.total(ordinaryGuards,1),0))
                # For b=0 and k>=4, neither marker may have a unique A neighbor:
                # each such uniqueness reduces the number of degree-3 B guards,
                # and the guard cover cannot reach four.
                if b==0 and k>=4:F.add(-pUnique);F.add(-mUnique)
        # Extra low-degree neighbor cap: if v has degree d and a neighbor x
        # with degree at most l<d, at least d-l pairs in its neighborhood are absent.
        for x in W:
            if cls[x] not in fixed:continue
            l=sum(fixed[cls[x]])
            for v in range(h):
                if v==x:continue
                for d in range(l+1,h):
                    cap=comb(d,2)-(d-l)+int(v in P)
                    if cap<len(self.tau[v]):F.add(-self.edge(x,v),-F.eq(self.D[v],d),F.le(self.tau[v],cap))
        # Exact cut comparisons, first the most local ones.
        self.basecut={e for e in combinations(W,2) if (e[0] in A)!=(e[1] in A)}
        self.cutseen=set();self.packseen=set()
        for d in range(1,depth+1):
            for S in combinations(W,d):self.cut(set(A)^set(S),True)
        # High-internal singleton exchange B + P + x has only the displayed guards.
        for x in A:
            f=[F.le(self.I[x],1-int(x==av))]
            f.extend(F.AND(F.eq(self.C[y],2),self.edge(x,y)) for y in B if y!=av)
            f.extend(F.AND(*(-self.edge(v,z0) for z0 in A if z0!=x)) for v in P if v!=av)
            F.add(*f)
        # A + P, and all near cuts (or all selections). Every selected unit must
        # fail somewhere when its cardinality is q+1. The leaf is fixed exactly.
        for U in combinations(range(w+1),q+1):
            na=sum(v in A for v in U);nb=sum(v in B for v in U)
            if near<0 or q-na<=near or q-1-nb<=near:self.pack(U)
    def edge(self,x,y):return self.E[min(x,y),max(x,y)]
    def cut(self,S,tiebreak):
        F=self.F;W=self.W;A=self.A;P=self.P;q=self.q
        if len(S)<q:S=set(W)-S
        mask=sum(1<<v for v in S)
        if mask in self.cutseen:return
        self.cutseen.add(mask)
        alt={e for e in combinations(W,2) if (e[0] in S)!=(e[1] in S)}
        if alt==self.basecut:return
        flipped=set(A)^S
        if len(flipped)>len(W)//2:flipped=set(W)-flipped
        if len(flipped)<=2:
            # Cut loss = sum(c-i) + 2*same-side flipped edges
            #            - 2*opposite-side flipped edges.
            # One flip on B, or any two same-side flips, is already strict
            # by B strictness and the A tie clique. Opposite-side flips are
            # nonnegative by the tie-neighbor margin constraint.
            if len(S)!=q or not tiebreak:return
            if len(flipped)==1:
                x=next(iter(flipped));assert x in A
                strict=-self.tie[x]
            else:
                assert len(flipped)==2
                x=next(v for v in flipped if v in A);y=next(v for v in flipped if v in self.B)
                equal=F.AND(self.edge(x,y),F.OR(F.AND(self.marg[x,0],self.marg[y,2]),F.AND(self.marg[x,1],self.marg[y,1])))
                strict=-equal
        else:
            lhs=F.total([self.E[e] for e in sorted(self.basecut-alt)])
            rhs=F.total([self.E[e] for e in sorted(alt-self.basecut)])
            F.require_ge(lhs,rhs,int(len(S)>q))
            if len(S)!=q or not tiebreak:return
            strict=F.gt(lhs,rhs)
        a,u,z,b,s,t=self.row[1];bt=a+u+z
        tight=[];heavy=[]
        for v in sorted(S):
            cross=F.total([self.edge(v,x) for x in W if x not in S]+[self.edge(v,x) for x in P],3)
            own=F.total([self.edge(v,x) for x in S if x!=v]+[self.edge(v,x) for x in P],2)
            tight.append(F.eq(cross,2));heavy.append(F.AND(F.ge(cross,3),F.ge(own,2)))
        ts=F.total(tight,bt+1);hs=F.total(heavy,s)
        F.add(strict,F.ge(ts,bt));F.add(strict,F.ge(ts,bt+1),F.ge(hs,s))
    @lru_cache(None)
    def outside_count(self,v,mask,need):
        F=self.F
        if need<=0:return F.T
        if mask.bit_count()<need:return -F.T
        if mask.bit_count()==1:return self.edge(v,mask.bit_length()-1)
        # Recursive halves are shared between the many near-cut packings.
        width=1<<(self.h-1).bit_length();split=width//2
        while split and (mask>>split==0 or mask&((1<<split)-1)==0):
            # General balanced split of the ordered set of bits when all are on one side.
            # This still gives exact sharing via memoization.
            inds=[x for x in range(self.h) if mask>>x&1]
            split=inds[len(inds)//2];break
        left=mask&((1<<split)-1);right=mask^left
        if not left or not right:
            left=mask&-mask;right=mask^left
        if need==1:return F.OR(self.outside_count(v,left,1),self.outside_count(v,right,1))
        assert need==2
        return F.OR(self.outside_count(v,left,2),self.outside_count(v,right,2),F.AND(self.outside_count(v,left,1),self.outside_count(v,right,1)))
    def pack(self,U):
        if U in self.packseen:return
        self.packseen.add(U);F=self.F;S=set(U)-{self.w}
        if self.w in U:S.update(self.P)
        outside=set(range(self.h))-S;mask=sum(1<<v for v in outside);fail=[]
        for v in sorted(S):
            req=(2 if v in self.W else 1)-int(v==self.anchor)
            if req<=0:continue
            if v in self.W:
                side=self.A if v in self.A else self.B;other=self.B if v in self.A else self.A
                if self.lowX[v]-len(S.intersection(other+self.P))>=req:continue
                if self.lowO[v]-len((S-{v}).intersection(side+self.P))>=req:continue
            else:
                ty=self.row[2][v-self.w]
                if (ty!='B' and set(self.A)<=outside) or (ty!='A' and set(self.B)<=outside):continue
            fail.append(-self.outside_count(v,mask,req))
        F.add(*fail)

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def solve(arg):
    i,an,near,depth,seconds,work,exact,glob=arg
    d=work/f'{i}-{an}';d.mkdir(parents=True,exist_ok=True)
    cnf=d/'in.cnf';proof=d/'out.drat';proof.unlink(missing_ok=True)
    M=Model(records()[i],an,near,depth,glob,exact);M.F.dimacs(cnf)
    nv=M.F.n;nc=len(M.F.cs)+nv-1
    del M;Model.outside_count.cache_clear()
    t=time.monotonic()
    try:
        env=dict(os.environ,NOMIN='1');env.pop('SEED',None)
        r=subprocess.run([str(HERE/'cdcl'),str(cnf),str(proof),str(seconds),str(2+records()[i][0]*(records()[i][0]-1)//2)],capture_output=True,text=True,timeout=seconds+60,env=env)
        (d/'solver.txt').write_text(r.stdout+'\n'+r.stderr)
        if 'RESULT -1' not in r.stdout:return i,an,'OPEN',nv,nc,round(time.monotonic()-t,1),r.stdout[:180],r.stderr[:100]
        r=subprocess.run([str(HERE/'rup'),str(cnf),str(proof)],capture_output=True,text=True,timeout=seconds*3+60)
        if r.returncode==0 and 'PASS' in r.stdout:return i,an,'PASS',nv,nc,sha(cnf),sha(proof),r.stdout.strip(),round(time.monotonic()-t,1)
        return i,an,'REJECTED',r.stdout,r.stderr
    except subprocess.TimeoutExpired:return i,an,'TIMEOUT',nv,nc

def main():
    p=argparse.ArgumentParser();p.add_argument('--cases',default='48-59');p.add_argument('--near',type=int,default=1);p.add_argument('--depth',type=int,default=2);p.add_argument('--seconds',type=int,default=90);p.add_argument('--jobs',type=int,default=4);p.add_argument('--work',type=Path,default=HERE/'work');p.add_argument('--saturated',action='store_true');p.add_argument('--no-global',action='store_true');p.add_argument('--anchor',type=int);p.add_argument('--build',type=int)
    a=p.parse_args();rows=records()
    if a.build is not None:
        M=Model(rows[a.build],a.anchor,a.near,a.depth,not a.no_global,not a.saturated);M.F.dimacs(a.work);print(M.F.n,len(M.F.cs)+M.F.n-1,len(M.packseen),len(M.cutseen));return
    ids=[]
    for r in a.cases.split(','):
        if '-' in r:
            u,v=map(int,r.split('-'));ids.extend(range(u,v+1))
        else:ids.append(int(r))
    jobs=[(i,an,a.near,a.depth,a.seconds,a.work,not a.saturated,not a.no_global) for i in ids for an in rows[i][-1] if a.anchor is None or an==a.anchor]
    with concurrent.futures.ProcessPoolExecutor(a.jobs) as ex:
        for f in concurrent.futures.as_completed([ex.submit(solve,j) for j in jobs]):print(*f.result(),flush=True)
if __name__=='__main__':main()
