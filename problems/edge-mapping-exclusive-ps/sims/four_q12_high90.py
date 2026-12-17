#!/usr/bin/env python3
"""Necessary actual-support formulas for four-site q=(4,4,4,12), higher mutual.
All W vertices represented (n positive saturated, 4 sites). This is a
projection, never a sufficient host realization. See proof for bridge.
"""
from itertools import combinations, permutations, product
from pathlib import Path
import argparse, hashlib, json, subprocess

class CNF:
    def __init__(self):
        self.ids={}; self.cs=[]; self.cache={}; self.tc={}; self.T=self.v(('true',)); self.add(self.T)
    def v(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*lits):
        s=set(lits)
        if any(-x in s for x in s):return
        self.cs.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def conj(self,*xs):
        s=set(xs);s.discard(self.T)
        if -self.T in s or any(-x in s for x in s):return -self.T
        if not s:return self.T
        if len(s)==1:return next(iter(s))
        k=tuple(sorted(s));
        if k not in self.cache:
            y=self.v(('and',k));self.cache[k]=y
            for x in k:self.add(-y,x)
            self.add(y,*(-x for x in k))
        return self.cache[k]
    def disj(self,*xs):return -self.conj(*(-x for x in xs))
    def eq(self,a,b):self.add(-a,b);self.add(a,-b)
    def thresholds(self,xs,k):
        # t[j] means at least j inputs are true, including constants/duplicates.
        xs=tuple(xs); key=(xs,k)
        if key in self.tc:return self.tc[key]
        a=[self.T]+[-self.T]*k
        for i,x in enumerate(xs):
            a=[self.T]+[self.disj(a[j],self.conj(x,a[j-1])) if j<=i+1 else -self.T for j in range(1,k+1)]
        self.tc[key]=a;return a
    def max(self,xs,k,gate=None):
        if k<0:self.add(-gate if gate is not None else -self.T)
        elif k<len(xs):self.add(-gate if gate is not None else -self.T,-self.thresholds(xs,k+1)[k+1])
    def min(self,xs,k,gate=None):
        if k>0:self.add(-gate if gate is not None else -self.T,self.thresholds(xs,k)[k])
    def exact(self,xs,k,gate=None):self.min(xs,k,gate);self.max(xs,k,gate)
    def dimacs(self):
        # Strip constants from clauses (apart from the unit fixing T).
        rows=[]
        for c in self.cs:
            if self.T in c and c!=(self.T,):continue
            rows.append(tuple(x for x in c if x!=-self.T))
        return ('p cnf %d %d\n'%(len(self.ids),len(rows))+''.join(' '.join(map(str,c))+' 0\n' for c in rows)).encode()

# Labels 0,1,2 are unit sites, 3 is the distinguished y, and the rest saturated.
# Representatives of high-mutual graphs under permutations of the three units.
# Cases B=2 m=2; B=3 m=2 (triangle or path), m=3, I=1; B=4 m=1,2,3.
# Use canonical actual edge sets rather than a hand-enumerated list.
def mutual_graphs():
    es=tuple(combinations(range(4),2));out=[]
    for B in (2,3,4):
        for E0 in combinations(es,B):
            S=frozenset(E0);m=sum(3 in e for e in S);I=sum(sum(i in e for e in S)==3 for i in range(3))
            if m<=1 and not I:continue
            orb=[]
            for p in permutations(range(3)):
                pp=p+(3,);orb.append(tuple(sorted(tuple(sorted((pp[a],pp[b]))) for a,b in S)))
            if E0==min(orb):out.append(E0)
    return out

def profiles():
    out=[]
    for E0 in mutual_graphs():
        B=len(E0);m=sum(3 in e for e in E0);I=sum(sum(i in e for e in E0)==3 for i in range(3));eps=int(m>=2)
        for n in (9,10):
            for o in (0,1):
                for p in (1,2,3):
                    if m==3 and B==3 and p<2:continue
                    if n+p>8+I+eps+2*o:continue
                    if n+2*B>18:continue
                    # For n=10 one W vertex is outside R_y; choose a representative
                    # under the stabilizer of the mutual graph. It cannot be a mutual unit.
                    if n==9:out.append((E0,n,o,p,None));continue
                    cand=[i for i in range(3) if tuple(sorted((i,3))) not in E0]+[4]
                    for x in cand:
                        if x<3:
                            orb=[]
                            for perm in permutations(range(3)):
                                pp=perm+(3,)
                                if tuple(sorted(tuple(sorted((pp[a],pp[b]))) for a,b in E0))==E0:orb.append(pp[x])
                            if x!=min(orb):continue
                        out.append((E0,n,o,p,x))
    return out

def build(profile, level=0, shape=None):
    E0,n,o,p,outside=profile;mu=frozenset(E0);B=len(mu);y=3;D=range(4);V=tuple(range(n+4));sat=V[4:];R=tuple(i for i in V if i!=y and i!=outside);assert len(R)==12
    good=tuple(i for i in R if tuple(sorted((i,y))) not in mu);bad=tuple(i for i in R if i not in good);m=len(bad)
    q=CNF();T=q.T;Z=-T
    def E(i,j):return Z if i==j else T if y in (i,j) and (j if i==y else i) in R else q.v(('E',*sorted((i,j))))
    def F(i,j,k):return Z if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
    def Q(i,j):
        if i==j:return Z
        if i>=4:return E(i,j)
        if i==y:return Z if j in R else E(i,j)
        if j==y:return Z if i in bad else E(i,j)
        if tuple(sorted((i,j))) in mu:return Z
        return q.v(('Q',i,j))
    def Res(i,j):return q.conj(E(i,j),-Q(i,j))
    def G(i,j,k):return Z if len({i,j,k})<3 or i==y else q.v(('G',i,*sorted((j,k))))
    def Tag(i,a,v):return q.conj(Res(i,a),Q(a,i),F(i,a,v)) if len({i,a,v})==3 and i<4 else Z
    def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
    def others(i):return tuple(j for j in V if j!=i)
    # Explicit graph and actual flag closure for asymmetric residual edges.
    for i,j in combinations(V,2):
        e=E(i,j);q.add(-Q(i,j),e);q.add(-Q(j,i),e)
        ismu=(i,j) in mu
        if ismu:q.add(Res(i,j));q.add(Res(j,i))
        else:q.add(-e,Q(i,j),Q(j,i))
        fs=[F(i,j,k) for k in V if k not in (i,j)];q.max(fs,2)
        if not ismu:q.min(fs,2,q.disj(Res(i,j),Res(j,i)))
        for f in fs:q.add(-f,e)
    # At units exact residual clique of size four; regular five-groups
    # at every represented centre except y (at most one regular W leaf there).
    for i in V:
        vs=others(i)
        if i<3:q.exact([Res(i,j) for j in vs],4)
        for j,k in combinations(vs,2):
            g=G(i,j,k);f,h=F(i,j,k),F(i,k,j)
            q.add(-g,Q(i,j));q.add(-g,Q(i,k));q.add(-g,f,h);q.add(-g,-f,-h)
            q.add(-Q(i,j),-f,g);q.add(-Q(i,k),-h,g)
            if i<3:q.add(-Res(i,j),-Res(i,k),f,h)
        if i==y:continue
        for j,k,a in combinations(vs,3):
            x,z,w=G(i,j,k),G(i,j,a),G(i,k,a);q.add(-x,-z,w);q.add(-x,-w,z);q.add(-z,-w,x)
        for j in vs:
            oth=tuple(k for k in vs if k!=j);gs=[G(i,j,k) for k in oth];ins=[q.conj(G(i,j,k),F(i,k,j)) for k in oth];outs=[F(i,j,k) for k in oth];q.max(gs,4);q.max(ins,2);gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
            for a in (3,4):q.add(-gt[a],it[a-2]);q.add(-gt[a],ot[a-2])
        if i<3:
            ext=[q.conj(Res(i,j),-Res(i,k),F(i,j,k)) for j in vs for k in vs if j!=k]
            rec=[q.conj(Res(i,j),Res(i,k),F(i,j,k),F(i,k,j)) for j,k in combinations(vs,2)];q.max(ext+rec,2)
            for j in vs:q.add(-Res(i,j),*[q.conj(Res(i,k),F(i,k,j)) for k in vs if k!=j])
    # y: every independent four must block a regular group with >=5 external
    # flags; >=5 internal image flags cannot coexist with that. Every good
    # source has both images visible, not necessarily in R when n=10.
    for U in combinations(R,4):
        fs=[F(y,i,j) for i in U for j in U if i!=j];ind=-q.disj(*fs)
        if outside is None and len(set(U)&set(good))>=2: q.add(*fs)
        elif len(set(U)&set(good))==4: q.add(*fs)
        else: q.max([F(y,i,j) for i in U for j in R if i!=j],3,ind)
    for U in combinations(R,5):
        q.add(*(F(y,i,j) for i in U for j in U if i!=j))
        q.add(*[-q.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
    ext=[F(y,i,outside) for i in R] if outside is not None else []
    rec=[q.conj(F(y,i,j),F(y,j,i)) for i,j in combinations(R,2)]
    q.max(ext+rec,6) # visible external and reciprocal waste only
    # Exact zero memberships and mixed-zero Hall. Unit cap and y cap.
    zeros={};zall=[]
    for i in D:
        vs=others(i);muts=tuple(j for j in vs if tuple(sorted((i,j))) in mu);zrow=[];goodzero=[]
        for v in vs:
            z=q.conj(Res(i,v),-q.disj(*[Tag(i,a,v) for a in vs if a!=v]));zeros[i,v]=z;zrow.append(z);zall.append(z)
            if v not in muts:goodzero.append(z)
            q.add(-z,*[F(i,a,v) for a in muts if a!=v])
        cap=(0,1,3,4)[len(muts)] if i==y else len(muts)+int(len(muts)==3)
        q.max(zrow,cap)
        if i<3:q.max(goodzero,1)
        if i==y:
            # All independent subsets of zero leaves need >=|A| distinct
            # mutual sources. The inequality for larger A follows from small subsets.
            for k in range(2,min(len(muts)+1,4)+1):
                for U in combinations(R,k):
                    # No conflicts and all are zero.
                    antecedent=[-zeros[i,v] for v in U]+[F(i,a,b) for a in U for b in U if a!=b]
                    for S in combinations(muts,min(k-1,len(muts))):
                        q.add(*antecedent,*[F(i,a,b) for a in muts if a not in S for b in U if a!=b])
        # A122's Hall injective good-zero assignment, stronger only for
        # the all-good subsets; unit clique leaves can have at most one.
    # Exact tag counts and parity, all support vertices have positive tags.
    # The upper limits come from aggregate charge, not a host order bound.
    odd={i:q.v(('odd',i)) for i in V if i!=y};odd[y]=T if o else Z
    q.min([odd[i] for i in V],8)
    # S >= 5-o, and n+2S+Du+p <= 21+I+extra under zero cap.
    q.min([odd[i] for i in sat],5-o)
    # At most 2p tags at a centre. Upper bound from everyone else's min 1,
    # total Q-2B. Additional odd charge is enforced with exact zero counts.
    alltags=[];light=[]
    maxp=24-2*B-(len(V)-1)
    for v in V:
        vs=others(v);ts=[Tag(i,a,v) for i in D if i!=v for a in vs if a!=i];alltags.extend(ts)
        d=q.thresholds(ts,2*maxp+1);q.add(d[2]);q.add(-d[2*maxp+1])
        for k in range(1,maxp+1):q.add(-d[2*k-1],d[2*k])
        if v==y:q.exact(ts,2*p);continue
        zv=[zeros[i,v] for i in D if i!=v];incoming=[Res(i,v) for i in D if i!=v]
        if v<3:
            one=q.conj(odd[v],-d[3]);q.min(zv,1,one);q.min(incoming,2,one)
        else:
            one=q.conj(odd[v],-d[3]);two=q.conj(odd[v],d[4],-d[5]);light.append(one)
            q.min(zv,2,one);q.min(incoming,4,one);q.min(zv,1,two)
            internal=[q.conj(Tag(i,a,v),Res(i,v)) for i in D for a in vs if a!=i]
            ex=q.thresholds(incoming,5)
            for r in range(5):q.max(internal,r-1,q.conj(two,ex[r],-ex[r+1]))
    q.max(light,1)
    # Upper and lower tag conservation follows from residual edge counts,
    # so no huge redundant global totalizer is needed.
    # At each good represented leaf, paired edges plus actual tags are
    # exactly the represented extras in its regular five-group.
    for v in V:
        vs=others(v)
        for a in vs:
            ps=[Pa(v,a,b) for b in vs if b!=a];tags=[Tag(i,a,v) for i in vs if i!=a];gg=[G(a,v,b) for b in vs if b!=a]
            q.max(ps+tags,2)
            q.min(ps+tags,2,q.thresholds(gg,4)[4])
            for b in vs:
                if b==a:continue
                # The exact extra decomposition at a for good leaf a of v.
                q.add(-E(v,a),-Q(a,v),-G(a,v,b),F(v,a,b),Pa(v,a,b),Tag(b,a,v))
                q.add(-E(v,a),-Q(a,v),-Pa(v,a,b),G(a,v,b))
                q.add(-E(v,a),-Q(a,v),-Tag(b,a,v),G(a,v,b))
                q.add(-Pa(v,a,b),-F(v,a,b));q.add(-Tag(b,a,v),-F(v,a,b))
        if level>=1:
            for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,a,c))
            for a,b,c,d in combinations(vs,4):
                for x,z,w in ((b,c,d),(b,d,c),(c,b,d)):q.add(-Pa(v,a,x),-Pa(v,x,z),-Pa(v,z,w),-Pa(v,w,a))
            for b in vs:
                for a,c in combinations([a for a in vs if a!=b],2):
                    pp=q.conj(Pa(v,a,b),Pa(v,b,c));f,h=F(a,b,c),F(c,b,a);q.add(-pp,f,h);q.add(-pp,-f,-h)
                    for x,z,flag in ((a,c,f),(c,a,h)):
                        local=F(v,x,z);tag=Tag(z,x,v);g=q.conj(pp,flag);q.add(-g,local,tag);q.add(-g,-local,-tag);q.add(-g,-F(v,z,x))
                        for w in vs:
                            if w not in (x,b):q.add(-g,-tag,-Pa(v,x,w))
    # Closed support: every path is pure residual, since a mixed path has
    # both endpoints residual and its regular strand would be an oriented
    # path with every vertex of outdegree >=1. All regular groups outside W
    # are saturated and undamaged; parity gives o=(3+M) mod 2.
    if outside is None and level>=3:
        M=1-o # with positive p and <=11 good residual leaves only M=0,1,
              # except m=1,p=1,o=1 permitting M=2.
        possibilities=[k for k in range(3) if (3+k)%2==o and 5*k+p<=len(good)]
        if possibilities==[0]:
            for a in good:
                q.exact([Pa(y,a,b) for b in good if b!=a]+[Tag(i,a,y) for i in D if i not in (a,y)],2)
        if shape is not None:
            paths,cyc,mixedsets=shape
            assert sorted([a for P in paths for a in P]+list(cyc)+[a for C in mixedsets for a in C])==sorted(good)
            assert len(paths)==p and len(mixedsets) in possibilities
            paired={frozenset((a,b)) for P in paths for a,b in zip(P,P[1:])}
            if cyc:paired|={frozenset((a,cyc[(i+1)%len(cyc)])) for i,a in enumerate(cyc)}
            mixedverts={a for U in mixedsets for a in U}
            for a,b in combinations(R,2):q.add(Pa(y,a,b) if frozenset((a,b)) in paired else -Pa(y,a,b))
            for a in good:
                q.exact([Tag(i,a,y) for i in D if i not in (a,y)],0 if a in mixedverts else 2-sum(a in e for e in paired))
                for b in R:
                    if a==b:continue
                    extra=T if frozenset((a,b)) in paired else Tag(b,a,y)
                    q.eq(G(a,y,b),q.disj(F(y,a,b),extra))
            for P in paths:
                dirs=[]
                for a,b,c in zip(P,P[1:],P[2:]):
                    f=F(a,b,c);h=F(c,b,a);dirs.append(f);q.add(f,h);q.add(-f,-h)
                    for x,z,flag in ((a,c,f),(c,a,h)):
                        # A122/A48 ordinary/anomaly alternatives; a tag at
                        # this endpoint may have a good residual site origin.
                        local=F(y,x,z);tag=Tag(z,x,y);q.add(-flag,local,tag);q.add(-flag,-local,-tag);q.add(-flag,-F(y,z,x))
                        if x not in (P[0],P[-1]):q.add(-flag,-tag)
                for f,h in zip(dirs,dirs[1:]):q.add(f,-h)
            if cyc:
                C=len(cyc);s={a:cyc[(i+1)%C] for i,a in enumerate(cyc)};pr={v:u for u,v in s.items()};r={a:s[s[a]] for a in cyc}
                for a in cyc:
                    q.add(F(y,a,r[a]));q.add(F(a,s[a],y));q.add(F(a,s[a],r[a]));q.add(F(a,r[a],pr[a]));q.add(-F(y,a,s[a]));q.add(-F(y,a,pr[a]));q.add(-F(y,a,pr[pr[a]]))
                    for b in R:
                        if b in (a,r[a],pr[a]):continue
                        x=F(y,a,b);q.eq(F(a,r[a],b),x);q.add(-x,F(a,b,pr[a]));q.add(-x,F(a,b,s[a]))
            for U in mixedsets:
                s={a:U[(i+1)%5] for i,a in enumerate(U)};pr={v:u for u,v in s.items()}
                for a in U:
                    r=s[a];q.add(F(y,a,r));q.add(-F(y,a,pr[a]))
                    for b in R:
                        if b in (a,r):continue
                        x=F(y,a,b);q.eq(F(a,r,b),x)
                        for k in V:
                            if k not in (a,b):q.add(-x,-F(a,b,k))
    # Symmetry of saturated labels and equivalent units: lex order by
    # oddness, exact zero count and residual-incidence bit vector.
    # Safe even if oddness unobserved, since actual parity travels with label.
    if level>=2 and shape is None:
        def lex(a,b):
            pref=T
            for x,z in zip(a,b):q.add(-pref,-x,z);pref=q.conj(pref,q.disj(q.conj(x,z),q.conj(-x,-z)))
        ss=[v for v in sat if v!=outside]
        for a,b in zip(ss,ss[1:]):lex([odd[a]]+[Res(i,a) for i in D],[odd[b]]+[Res(i,b) for i in D])
        # Unit permutations preserving mu and outside. Compare unit odd and
        # arcs among units only; no need to order saturation labels twice.
    return q

def star_shapes():
    # All good leaves are saturated. Canonical component lengths, paths
    # unordered and oriented cycles put in increasing cyclic order.
    good=tuple(range(4,13));out=[]
    for c in (0,6,7):
        for l in range(1,(9-c)//2+1):
            r=9-c-l
            out.append(((good[:l],good[l:l+r]),good[l+r:],()))
    return out

def run(index,root,cadical,checker,limit,level,shapeid=None):
    profile=profiles()[index];shape=None if shapeid is None else star_shapes()[shapeid];assert shapeid is None or index==16;q=build(profile,level,shape);data=q.dimacs();root=Path(root);root.mkdir(parents=True,exist_ok=True);p=root/f'high-{index}-l{level}-s{shapeid}.cnf';p.write_bytes(data);proof=p.with_suffix('.lrat')
    rec=dict(index=index,profile=profile,shapeid=shapeid,level=level,vars=len(q.ids),clauses=int(data.splitlines()[0].split()[3]),cnf_sha256=hashlib.sha256(data).hexdigest());print('BUILT',json.dumps(rec),flush=True)
    args=[cadical,'-q',str(p)] if not checker else [cadical,'-q','--lrat','--no-binary',str(p),str(proof)]
    try:r=subprocess.run(args,capture_output=True,text=True,timeout=limit)
    except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
    if r.returncode==20:
        rec['status']='UNSAT'
        if checker:
            ck=subprocess.run([checker,str(p),str(proof)],capture_output=True,text=True,timeout=limit)
            if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
            rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
    elif r.returncode==10:
        rec['status']='SAT_RELAXATION';vals={int(t) for l in r.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0};p.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals and k[0] in ('E','F','G','Q','odd')],indent=2))
    else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
    return rec

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--list',action='store_true');ap.add_argument('--shapeid',type=int);ap.add_argument('--index',type=int);ap.add_argument('--root',default='/tmp/high90');ap.add_argument('--cadical',default='cadical');ap.add_argument('--checker');ap.add_argument('--limit',type=int,default=300);ap.add_argument('--level',type=int,choices=(0,1,2,3),default=1);a=ap.parse_args()
    if a.list:
        for i,p in enumerate(profiles()):print(i,p)
        return
    r=run(a.index,a.root,a.cadical,a.checker,a.limit,a.level,a.shapeid);print(json.dumps(r,sort_keys=True),flush=True);Path(a.root,f'manifest-{a.index}-s{a.shapeid}.json').write_text(json.dumps(r,indent=2)+'\n')
    if a.checker and r['status']!='LEAN_UNSAT':raise SystemExit(1)
if __name__=='__main__':main()
