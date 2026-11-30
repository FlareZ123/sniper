#!/usr/bin/env python3
"""Finite part of the all-r isolation minimum-order theorem.

Run alongside isolation-minimum-order-agent9.py:
  python3 isolation-minimum-all-r-agent9.py [--dump DIR]
Requires libz3. The companion script supplies shared Boolean and graph helpers.
The prefix lemma (r>=4) is checked for 0 and 1 extra vertices, then r=3,4,5
are exhausted. For r=2 run the companion script separately.
"""
from pathlib import Path
import runpy, argparse, time, gzip
from itertools import combinations
H=runpy.run_path(str(Path(__file__).with_name('isolation-minimum-order-agent9.py')))
Or,And,Not,As,edge=(H[x] for x in ('or_','and_','not_','ass','edge'))
Solver,parse,paths,at_constraints,isolation_constraint=(H[x] for x in ('Solver','parse','path','at_constraints','isolation_constraint'))
import re

def lex_leq(a,b):
    c='true'
    for x,y in reversed(list(zip(a,b))):
        c=Or((And((Not(x),y)),And(('(= '+x+' '+y+')',c))))
    return c

def bool_reach(ss,V,src,steps,prefix):
    for k in range(steps+1):
        for v in V:ss.append('(declare-const %s%d_%d Bool)'%(prefix,k,v))
    for v in V:ss.append(As(('%s0_%d'%(prefix,v)) if v==src else Not('%s0_%d'%(prefix,v))))
    for k in range(1,steps+1):
        for v in V:
            prev='%s%d_%d'%(prefix,k-1,v)
            ss.append(As('(= %s%d_%d %s)'%(prefix,k,v,Or([prev]+[And(('%s%d_%d'%(prefix,k-1,w),edge(v,w))) for w in V if w!=v]))))

def base_constraints(P,V,extras,ss):
    U=[(len(P)+2*i,len(P)+2*i+1) for i in P]
    ss += [As(edge(a,b) if b-a==1 else Not(edge(a,b))) for a,b in combinations(P,2)]
    for i,(a,b) in enumerate(U):
        ss.append(As(edge(a,b)))
        for j in P:
            for x in (a,b):ss.append(As(edge(x,j) if i==j else Not(edge(x,j))))
    for x in extras:
        ss.append(As(Or(edge(x,i) for i in P)))
        for i,j in combinations(P,2):
            if j-i>2:ss.append(As(Not(And((edge(x,i),edge(x,j))))))
    return U

def global_init(n,r):
    L=2*r;P=tuple(range(L+1));V=tuple(range(n));E=tuple(range(3*(L+1),n))
    ss=['(set-option :timeout 30000)']+['(declare-const '+edge(a,b)+' Bool)' for a,b in combinations(V,2)]
    # Keep initial ordering used in the discovery run.
    ss += [As(edge(a,b) if b-a==1 else Not(edge(a,b))) for a,b in combinations(P,2)]
    U=[(L+1+2*i,L+2+2*i) for i in P]
    for i,(a,b) in enumerate(U):
        ss.append(As(edge(a,b)))
        for j in P:
            for x in (a,b):ss.append(As(edge(x,j) if i==j else Not(edge(x,j))))
        ss.append(As(lex_leq([edge(a,w) for w in V if w not in (a,b)],[edge(b,w) for w in V if w not in (a,b)])))
    for a,b in zip(E,E[1:]):
        ss.append(As(lex_leq([edge(a,w) for w in V if w not in (a,b)],[edge(b,w) for w in V if w not in (a,b)])))
    for x in E:
        ss.append(As(Or(edge(x,i) for i in P)))
        for i,j in combinations(P,2):
            if j-i>2:ss.append(As(Not(And((edge(x,i),edge(x,j))))))
    bool_reach(ss,V,0,L-1,'D');ss.append(As(Not('D%d_%d'%(L-1,L))))
    bool_reach(ss,V,r,r,'C');ss.extend(As('C%d_%d'%(r,v)) for v in V)
    # A cross edge between designated private pairs requires an extra whose P-neighbors are contained in those two indices.
    for i,j in combinations(P,2):
        support=Or(And(Not(edge(x,k)) for k in P if k not in (i,j)) for x in E)
        for a in U[i]:
            for b in U[j]:ss.append(As(Or((Not(edge(a,b)),support))))
    # Consequence of the separately checked prefix lemma.
    if r>=4:
        for W in (set(range(6)),set(range(L-5,L+1))):
            ins=[And(Not(edge(x,i)) for i in P if i not in W) for x in E]
            ss.append(As(Or(And((a,b)) for a,b in combinations(ins,2))))
    return ss,P,V

def dp_constraints(adj,L):
    out=[]
    for u in range(len(adj)):
        if u in (0,L) or adj[u]&((1<<0)|(1<<L)):continue
        p=paths(adj,0,L,u)
        if p is not None:
            out.append(As(Or([Not(edge(a,b)) for a,b in zip(p,p[1:])]+[edge(u,w) for w in p])))
    return out

def find_isolating(adj,k,P,limit=100):
    n=len(adj);closed=[adj[v]|(1<<v) for v in range(n)]
    constraints=sorted(set(closed[a]|closed[b] for a,b in combinations(range(n),2) if adj[a]>>b&1),key=lambda m:(m.bit_count(),m))
    minimal=[]
    for x in constraints:
        if not any((x&y)==y for y in minimal):minimal.append(x)
    out=set();seen=set();pmask=sum(1<<v for v in P)
    def dfs(S,remain):
        if len(out)>=limit or S in seen:return
        seen.add(S)
        if not remain:
            chosen=[v for v in range(n) if S>>v&1]
            rest=[v for v in P if not S>>v&1]+[v for v in range(n) if v not in P and not S>>v&1]
            out.add(tuple(sorted(chosen+rest[:k-len(chosen)])));return
        left=k-S.bit_count()
        if left==0:return
        used=0;lb=0
        for m in remain:
            if not m&used:used|=m;lb+=1
        if lb>left:return
        m=min(remain,key=lambda m:m.bit_count());bits=[]
        while m:
            x=m&-m;m^=x;bits.append(x)
        bits.sort(key=lambda x:(-sum(bool(x&y) for y in remain),not bool(x&pmask),x))
        for x in bits:
            dfs(S|x,[y for y in remain if not y&x])
            if len(out)>=limit:return
    dfs(0,minimal);return sorted(out)

def prefix_init(extra):
    k=5;t=3;P=tuple(range(k+1));base=3*(k+1);V=tuple(range(base+extra));n=len(V)
    ss=['(set-option :timeout 20000)']+['(declare-const '+edge(a,b)+' Bool)' for a,b in combinations(V,2)]
    ss += [As(edge(a,b) if b-a==1 else Not(edge(a,b))) for a,b in combinations(P,2)]
    for i in P:
        a=k+1+2*i;b=a+1;ss.append(As(edge(a,b)))
        for j in P:
            for x in (a,b):ss.append(As(edge(x,j) if i==j else Not(edge(x,j))))
    # ext is a harmless relaxation: it may declare an extra dominated externally.
    # Actual included extras have all P-neighbors in this window, so ext=false.
    for x in range(base,n):
        ss += ['(declare-const ext%d Bool)'%x,As(Or(edge(x,i) for i in P))]
        for i,j in combinations(P,2):
            if j-i>2:ss.append(As(Not(And((edge(x,i),edge(x,j))))))
        for i in P[:-2]:ss.append(As(Not(And(('ext%d'%x,edge(x,i))))))
    # Integer distance labels certify the prefix geodesic.
    for v in V:ss.append('(declare-const d%d Int)'%v)
    for v in V:
        ss.append(As('(<= 0 d%d %d)'%(v,k+1)))
        if v in P:ss.append(As('(= d%d %d)'%(v,v)))
    for a,b in combinations(V,2):
        ss.append(As('(=> %s (and (<= d%d (+ d%d 1)) (<= d%d (+ d%d 1))))'%(edge(a,b),a,b,b,a)))
    # Necessary first three steps of a shortest endpoint-private-to-center path.
    for x in (k+1,k+2):
        for s in range(t+1):
            for v in V:ss.append('(declare-const R%d_%d_%d Bool)'%(x,s,v))
        for v in V:ss.append(As(('' if v==x else '(not ')+'R%d_0_%d'%(x,v)+('' if v==x else ')')))
        for s in range(1,t+1):
            for v in V:
                eligible=('true' if v>=s else 'false') if v in P else And(Not(edge(v,j)) for j in P if j<s-1)
                ss.append(As('(= R%d_%d_%d %s)'%(x,s,v,And((eligible,Or(And(('R%d_%d_%d'%(x,s-1,w),edge(w,v))) for w in V if w!=v))))))
        ss.append(As(Or('R%d_%d_%d'%(x,t,v) for v in V)))
    return ss,P,V

def prefix_iso(V,S):
    T=[x for x in V if x not in S and x!=5]
    lets=' '.join('(u%d %s)'%(v,And([Not(edge(v,s)) for s in S]+([Not('ext%d'%v)] if v>=18 else []))) for v in T)
    return As('(let ('+lets+') '+Or(And(('u%d'%a,'u%d'%b,edge(a,b))) for a,b in combinations(T,2))+')')

def prefix_covers(adj,S,ext):
    N=(1<<5)|ext
    for v in S:N|=adj[v]|(1<<v)
    left=((1<<len(adj))-1)&~N
    return all(not(adj[i]&left) for i in range(len(adj)) if left>>i&1)

def finish(label,ss,result,it,Sset,seen,dps,dump,s,proof_dir):
    print(label,result,'iterations',it,'isolation',len(Sset),'AT',len(seen),'DP',len(dps),flush=True)
    assert result=='unsat',(label,result)
    payload='\n'.join(ss)+'\n(check-sat)\n'
    if dump:(dump/(label+'.smt2')).write_text(payload)
    if proof_dir:
        proof=s.eval('(get-proof)')
        for suffix,data in [('smt2.gz',payload),('smtproof.gz',proof)]:
            with gzip.open(proof_dir/(label+'.'+suffix),'wt',encoding='utf-8',compresslevel=9) as f:f.write(data)
        print('Z3 proof bytes',len(proof),'SMT-LIB input bytes',len(payload),flush=True)

def solve_prefix(extra,dump,proof_dir=None):
    label='prefix-%d'%extra;ss,P,V=prefix_init(extra);n=len(V)
    if proof_dir:ss.insert(1,'(set-option :produce-proofs true)')
    Sset=set();allsets=list(combinations(V,5));seen=set();s=Solver()
    for a,b in combinations(P,2):
        for x in V:
            if x in P:continue
            S=tuple(sorted(set(P)-{a,b}|{x}));Sset.add(S);ss.append(prefix_iso(V,S))
    assert not s.eval('\n'.join(ss)).strip()
    it=0
    while True:
        it+=1;res=s.eval('(check-sat)').strip()
        if res!='sat':
            finish(label,ss,res,it,Sset,seen,set(),dump,s,proof_dir);s.close();return
        model=s.eval('(get-model)');adj=parse(model,n)
        ext=sum(1<<int(a) for a,b in re.findall(r'\(define-fun ext(\d+) \(\) Bool\s+(true|false)\)',model) if b=='true')
        iso=[]
        for T in allsets:
            if prefix_covers(adj,T,ext):
                iso.append(T)
                if len(iso)>=200:break
        ac=at_constraints(adj,limit=100)
        assert iso or ac,('prefix counterexample',extra)
        more=[]
        for T in iso:
            assert T not in Sset;Sset.add(T);more.append(prefix_iso(V,T))
        for C in ac:
            assert C not in seen;seen.add(C);more.append(C)
        ss.extend(more);assert not s.eval('\n'.join(more)).strip()

def solve_global(n,r,dump,proof_dir=None):
    label='global-r%d-n%d'%(r,n);ss,P,V=global_init(n,r);L=2*r
    if proof_dir:ss.insert(1,'(set-option :produce-proofs true)')
    s=Solver();Sset=set();seen=set();dps=set()
    for a,b in combinations(P,2):
        for x in V:
            if x in P:continue
            S=tuple(sorted(set(P)-{a,b}|{x}));Sset.add(S);ss.append(isolation_constraint(V,S))
    assert not s.eval('\n'.join(ss)).strip()
    it=0
    while True:
        it+=1;res=s.eval('(check-sat)').strip()
        if res!='sat':
            finish(label,ss,res,it,Sset,seen,dps,dump,s,proof_dir);s.close();return
        adj=parse(s.eval('(get-model)'),n)
        dc=dp_constraints(adj,L);ac=at_constraints(adj,limit=100);iso=find_isolating(adj,L,P,limit=100)
        assert dc or ac or iso,('global counterexample',r,n)
        more=[]
        for T in iso:
            assert T not in Sset;Sset.add(T);more.append(isolation_constraint(V,T))
        for C in ac:
            assert C not in seen;seen.add(C);more.append(C)
        for C in dc:
            assert C not in dps;dps.add(C);more.append(C)
        ss.extend(more);assert not s.eval('\n'.join(more)).strip()

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--dump',type=Path);p.add_argument('--proof-dir',type=Path);args=p.parse_args()
    if args.dump:args.dump.mkdir(parents=True,exist_ok=True)
    if args.proof_dir:args.proof_dir.mkdir(parents=True,exist_ok=True)
    for e in (0,1):solve_prefix(e,args.dump,args.proof_dir)
    for r in (3,4,5):
        for n in range(6*r+3,6*r+7):solve_global(n,r,args.dump,args.proof_dir)
    print('All fourteen finite instances UNSAT.')
