#!/usr/bin/env python3
"""All-doubled near-cut residuals, Agent66. Python 3 standard library.
Search emits witnesses; an independent literal-set replay checks every path
and adversarial child. Generated Lean modules use the existing sound DAG core.
No completeness of the witness search or random sampling is assumed.
"""
import argparse, collections, hashlib, itertools as I, json
from pathlib import Path

def bitset(xs): return sum(1<<x for x in set(xs))

def elements(m): return [i for i in range(m.bit_length()) if (m>>i)&1]

def packing(F,K):
    return not F&K and all((a&b).bit_count()<=1 for a,b in I.combinations(F,2))

def double_matchings(s):
    # each nonadjacent double row oriented p,p+2, retained p+3
    # distance2 graph each edge appears once since s>=5
    pairs=[(p,(p+2)%s) for p in range(s)]
    for d in range(s//3+1):
        for chosen in I.combinations(pairs,d):
            slots={i:j for j,pair in enumerate(chosen) for i in pair}
            if len(slots)!=2*d: continue
            if any(p in slots and q in slots and slots[p]!=slots[q] for p,q in pairs): continue
            retained=[(p+3)%s for p,q in chosen]
            if len(set(retained))!=len(retained):continue
            yield chosen, slots, retained

def outside_patterns(lengths, s):
    # canonical equality pattern across unordered pairs of outside elements
    def rec(i,next_name,out):
        if i==len(lengths):
            yield tuple(out)
            return
        l=lengths[i]
        for old_count in range(l+1):
            for old in I.combinations(range(s,next_name),old_count):
                new=tuple(range(next_name,next_name+l-old_count))
                out.append(old+new)
                yield from rec(i+1,next_name+len(new),out)
                out.pop()
    yield from rec(0,s,[])

def residual_profiles(s, *, d_filter=None, outside=True):
    # yields actual triples as bit masks: row order by first slot
    pairs2=[(p,(p+2)%s) for p in range(s)]
    for chosen,slots,retained in double_matchings(s):
        if d_filter is not None and len(chosen)!=d_filter:continue
        sing=tuple(p for p in range(s) if p not in slots)
        # forced rejections for singleton adjacency
        fbase={p:{(p+1)%s} for p in sing}
        choices=[]
        for p,q in pairs2:
            if p in slots and q in slots:continue
            if p in slots:fbase[q].add(p)
            elif q in slots:fbase[p].add(q)
            else: choices.append((p,q))
        double_rows=[]
        DK=set();DF=set()
        for (p,q),c in zip(chosen,retained):
            pp,qq=(p-1)%s,(q-1)%s
            dk={bitset((c,u,v)) for u in (p,pp) for v in (q,qq)}
            df={bitset((c,p,pp)),bitset((c,q,qq))}
            assert all(x.bit_count()==3 for x in dk|df)
            DK |= dk;DF |= df
            double_rows.append((min(p,q),bitset((c,p,q)),bitset((c,pp,qq))))
        if not packing(DF,DK):continue
        for bits in I.product((0,1),repeat=len(choices)):
            Fp={p:set(fbase[p]) for p in sing}
            for (p,q),b in zip(choices,bits):
                Fp[p if b else q].add(q if b else p)
            # choose each singleton's unique forbidden completion; other F labels fixed
            # recursively enforce each mover fixed exactly once total
            def assignment(j,used,fixed):
                if j==len(sing):
                    if len(used)==s:yield tuple(fixed)
                    return
                p=sing[j]
                for f in sorted(Fp[p]):
                    ff=Fp[p]-{f}
                    if ff&used:continue
                    fixed.append((p,f,tuple(sorted(ff))))
                    yield from assignment(j+1,used|ff,fixed)
                    fixed.pop()
            for fixed in assignment(0,set(retained),[]):
                ls=[2-len(ff) for p,f,ff in fixed]
                for outs in outside_patterns(ls,s):
                    K=set(DK);F=set(DF);rows=list(double_rows)
                    for (p,f,ff),oo in zip(fixed,outs):
                        pp=bitset(ff+oo)
                        F.add(pp|(1<<f))
                        K.update(pp|(1<<z) for z in range(s) if z not in Fp[p])
                        rows.append((p,pp|1<<p,pp|1<<((p-1)%s)))
                    if packing(F,K):
                        rr=sorted(rows)
                        yield tuple(x[1] for x in rr),tuple(x[2] for x in rr),frozenset(K),frozenset(F),chosen

def singleton_rejections(s,rows,targets,K):
    Fp=[]
    for p,r in enumerate(rows):
        fixed=r&targets[p]
        assert fixed.bit_count()==2 and (r^fixed)==1<<p
        Fp.append({z for z in range(s) if (fixed|1<<z) not in K})
    return Fp

def guaranteed(K,F,t):
    return t in K or (t not in F and any((t&f).bit_count()>=2 for f in F))

def find_path(rows, target,K,F, s, budget, max_nodes=200000, allow_out=False, unknown=False):
    # IDA-style depth-first using complete legal moves, target gain ordered.
    # Restrict outside labels initially; every accepted path independently replayed.
    n=len(rows)
    mask=(1<<(max((r.bit_length() for r in rows),default=0)))-1 if allow_out else (1<<s)-1
    allowed=set()
    ground=list(range(max(x.bit_length() for x in rows)))
    for comb in I.combinations(ground,3):
        t=bitset(comb)
        if (t not in F if unknown else guaranteed(K,F,t)):allowed.add(t)
    seen={}
    visits=0
    def search(state,b):
        nonlocal visits
        visits+=1
        if visits>max_nodes:return None
        wrong=[(r&~t).bit_count() for r,t in zip(state,target)]
        W=sum(wrong)
        if W==0:return ()
        if max(max(wrong),(W+1)//2)>b:return None
        if seen.get(state,-1)>=b:return None
        seen[state]=b
        opts=[]
        for i,j in I.combinations(range(n),2):
            ri,rj=state[i],state[j]
            if wrong[i]==wrong[j]==0 and b<((W+1)//2)+1:continue
            for x in elements(ri&~rj&mask):
                for y in elements(rj&~ri&mask):
                    xi,yi=1<<x,1<<y
                    a,c=ri^xi^yi,rj^xi^yi
                    if a not in allowed or c not in allowed:continue
                    gain=wrong[i]+wrong[j]-(a&~target[i]).bit_count()-(c&~target[j]).bit_count()
                    if W-gain>2*(b-1):continue
                    opts.append((-gain, int(a not in K and not guaranteed(K,F,a))+int(c not in K and not guaranteed(K,F,c)),i,j,x,y,a,c))
        opts.sort()
        for _,_,i,j,x,y,a,c in opts:
            z=list(state);z[i]=a;z[j]=c
            sub=search(tuple(z),b-1)
            if sub is not None:return ((i,j,x,y),)+sub
            if visits>max_nodes:return None
        return None
    p=search(rows,budget)
    return p,visits

def certify_residual(rows,target,K,F0,s,budget,max_dag=100000):
    memo={};nodes=[]
    def rec(F):
        if F in memo:return memo[F]
        if len(memo)+len(nodes)>max_dag:raise RuntimeError('node cap')
        p,n=find_path(rows,target,K,F,s,budget,max_nodes=50000)
        if p is None:
            p,n=find_path(rows,target,K,F,s,budget,max_nodes=50000,allow_out=True)
        if p is None:
            p,n=find_path(rows,target,K,F,s,budget,max_nodes=50000,allow_out=True,unknown=True)
        if p is None:
            raise ValueError(('path search failed',F,n))
        state=list(rows);uncertain=set()
        for i,j,x,y in p:
            a,b=1<<x,1<<y
            assert state[i]&a and not state[j]&a and state[j]&b and not state[i]&b
            state[i]^=a|b;state[j]^=a|b
            for t in (state[i],state[j]):
                assert t not in F
                if not guaranteed(K,F,t):uncertain.add(t)
        assert tuple(state)==target
        children=[(t,rec(F|{t})) for t in sorted(uncertain)]
        memo[F]=len(nodes);nodes.append((tuple(sorted(F)),p,children))
        return memo[F]
    root=rec(F0)
    # exact independent replay, actual set state with known/nonbasis packing proof
    for j,(fs,pp,children) in enumerate(nodes):
        F=set(fs); state=[set(elements(r)) for r in rows];Kset={frozenset(elements(k)) for k in K}; Fset={frozenset(elements(f)) for f in F}
        assert len(pp)<=budget
        observed=set()
        for a,b,x,y in pp:
            assert a!=b and x in state[a]-state[b] and y in state[b]-state[a]
            state[a].remove(x);state[a].add(y);state[b].remove(y);state[b].add(x)
            for w in (state[a],state[b]):
                w=frozenset(w);assert len(w)==3 and w not in Fset
                if w not in Kset and all(len(w&f)<2 for f in Fset):observed.add(bitset(w))
        assert tuple(bitset(r) for r in state)==target
        for t in observed:
            assert any(q==t and k<j and set(nodes[k][0])<=F|{t} for q,k in children)
    assert set(nodes[root][0])<=set(F0)
    return nodes,root

def backward_block(m,pattern,outs=None):
    # label i maps to i+1, range -1,...,m+1; outside starts m+3.
    # rows indexed i=1..m. First is i=1; last moving slot contains a0 (from cut).
    mlabels=m+3
    if outs is None:outs=tuple(mlabels+i for i in range(m))
    rows=[];target=[];K=set();F=set()
    for i in range(1,m+1):
        a,b=i+1+1,i-2+1
        fixed=a if pattern[(i-1)%3] else b
        f=b if pattern[(i-1)%3] else a
        pp=bitset((fixed,outs[i-1]))
        rows.append(pp|1<<(i+1 if i<m else 1))
        target.append(pp|1<<i)
        F.add(pp|1<<f)
        for z in range(mlabels):
            if z not in (fixed,f):K.add(pp|1<<z)
    if not packing(F,K):return None
    return tuple(rows),tuple(target),frozenset(K),frozenset(F),mlabels

def all_block_profiles(m):
    for pat in I.product((False,True),repeat=3):
        for outs in outside_patterns([1]*m,m+3):
            data=backward_block(m,pat,tuple(o[0] for o in outs))
            if data is not None:yield pat,tuple(o[0] for o in outs),data

def cases():
    for s in (6,7):
        for r,t,K,F,d in residual_profiles(s):
            if not d:
                ff=singleton_rejections(s,r,t,K)
                if not all(ff[p]=={(p+1)%s,(p-2)%s} for p in range(s)):continue
            yield f"cycle{s}",r,t,K,F,s,s
    for pat,outs,(r,t,K,F,s) in all_block_profiles(5):
        yield "block5",r,t,K,F,s,4

def emit_lean(out, records, index):
    name=f"AllDoubled66_{index:03d}"
    with (out/(name+".lean")).open("w") as f:
        f.write("import ExchangeTwoRepeatCore\nopen ExchangeOneRepeat\nnamespace "+name+"\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n")
        for i,rec in enumerate(records):
            kind,r,t,K,F,s,budget,nodes,root=rec
            rows=[elements(x) for x in r]
            targets="["+", ".join(f"({j}, {elements(x)})" for j,x in enumerate(t))+"]"
            ks=[elements(x) for x in K];fs=[elements(x) for x in F]
            ns=[]
            for forced,path,children in nodes:
                ms=[a+8*b+64*x+2048*y for a,b,x,y in path]
                assert all(a<8 and b<8 and x<32 and y<32 for a,b,x,y in path)
                ns.append(f"  ⟨{list(forced)}, 0, {ms}, {[j for _,j in children]}⟩")
            ns="#[\n"+",\n".join(ns)+"\n]"
            f.write(f"def p{i} := ExchangeTwoRepeat.profile {rows} [ExchangeOneRepeat.fix {targets} {budget}] {ks} {fs} {ns} {root}\n")
            f.write(f"theorem c{i} : ExchangeTwoRepeat.check p{i} = true := by decide\n")
        f.write("def profiles : List ExchangeTwoRepeat.DagProfile := ["+", ".join(f"p{i}" for i in range(len(records)))+"]\n")
        f.write("theorem all_checked : profiles.all ExchangeTwoRepeat.check = true := by\n  simp [profiles, "+", ".join(f"c{i}" for i in range(len(records)))+"]\n")
        f.write("theorem sound (M : Packing) (p : ExchangeTwoRepeat.DagProfile) (hp : p ∈ profiles)\n    (hk : ∀ r ∈ p.known, M.bad r = false) (hf : ∀ r ∈ p.initial, M.bad r = true) :\n    ∃ o ∈ p.opts, Holds M p.rows o :=\n  ExchangeTwoRepeat.profile_sound M p (List.all_eq_true.mp all_checked p hp) hk hf\n#print axioms sound\nend "+name+"\n")
    return name

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("out",type=Path)
    parser.add_argument("--batch",type=int,default=32)
    a=parser.parse_args()
    a.out.mkdir(parents=True,exist_ok=True)
    counts=collections.Counter(); totals=collections.Counter(); roots=collections.Counter()
    modules=[];batch=[]; digest=hashlib.sha256()
    with (a.out/"certificates.jsonl").open("wb") as f:
        for kind,r,t,K,F,s,budget in cases():
            assert packing(F,K) and all(x.bit_count()==3 for x in set(r)|set(t)|K|F)
            assert all(x in K for x in r+t)
            assert collections.Counter(x for w in r for x in elements(w))==collections.Counter(x for w in t for x in elements(w))
            nodes,root=certify_residual(r,t,K,F,s,budget)
            counts[kind]+=1;totals[kind]+=len(nodes);roots[(kind,len(nodes[root][1]))]+=1
            rec=(kind,r,t,sorted(K),sorted(F),s,budget,nodes,root)
            line=(json.dumps(rec,separators=(",",":"))+"\n").encode()
            f.write(line);digest.update(line)
            batch.append(rec)
            if len(batch)>=a.batch:
                modules.append(emit_lean(a.out,batch,len(modules)));batch=[]
        if batch: modules.append(emit_lean(a.out,batch,len(modules)))
    (a.out/"modules.txt").write_text("\n".join(modules)+"\n")
    assert counts=={"cycle6":40,"cycle7":410,"block5":216}
    print("PASS profiles",dict(counts),"nodes",dict(totals),"roots",dict(roots),"modules",len(modules),"sha256",digest.hexdigest())

if __name__=="__main__":
    main()
