#!/usr/bin/env python3
"""Exact certificate for the 3-exception NCI numerical lemmas.

Usage: python3 three_verify.py compact.json check
       python3 three_verify.py compact.json lean KEY START END > Arith.lean

'check' exhaustively tests Boolean patterns with arbitrary integer guards abstracted
as Boolean variables; 'lean' verifies every excluded pattern by omega over Int.
No external SAT/SMT solver is needed in either verification stage.
"""
import itertools,json,sys

EDGES=[(s,i) for s in range(8) for i in range(3) if not(s>>i&1)]
DIR=[sum(1<<j for j,(s,d) in enumerate(EDGES) if d==i) for i in range(3)]

def graph(p):
    adj=[[] for _ in range(8)]
    for j,(s,i) in enumerate(EDGES):
        if p>>j&1:
            t=s^(1<<i);adj[s].append(t);adj[t].append(s)
    seen=set();good=0;large=0
    for s in range(8):
        if s in seen:continue
        comp={s};todo=[s]
        while todo:
            for t in adj[todo.pop()]:
                if t not in comp:comp.add(t);todo.append(t)
        seen|=comp
        if len(comp)>=3:large+=1;good|=sum(1<<t for t in comp)
    return good,large

def mask(core,n):
    assert all(1<=abs(x)<=n for x in core)
    assert len({abs(x) for x in core})==len(core)
    pos=sum(1<<(x-1) for x in core if x>0)
    neg=sum(1<<(-x-1) for x in core if x<0)
    return pos|neg,pos

def check(data):
    states=[p for p in range(4096) if all(p&d for d in DIR)]
    g={p:graph(p) for p in states};assert len(states)==3375
    bank=[mask(c,12) for c in data['unique']];bad=0
    for p in states:
        if g[p][1]>1:
            bad+=1
            assert any(p&m==v for m,v in bank),(p,g[p])
    print('unique:',len(states),'patterns,',bad,'disconnected-large-component patterns excluded',flush=True)
    FULL=sum(1<<p for p in states)
    notgood=[sum(1<<p for p in states if not(g[p][0]>>s&1)) for s in range(8)]
    for j in (0,1):
        J=(1<<j)-1;ss=[s for s in range(8) if not s&J];nb=len(ss);n=24+nb
        bank=[]
        for core in data['bridge'+str(j)]:
            m,v=mask(core,n)
            qmask=(m>>12)&4095;qvalue=(v>>12)&4095
            excluded=sum(1<<q for q in states if q&qmask==qvalue)
            bank.append((m&4095,v&4095,m>>24,v>>24,excluded))
        # For a fixed left graph p and bridge pattern b, all right graphs
        # where no bridge has both endpoints good are represented by qbits.
        tests=0;raw=0;survivors=0
        for p in states:
            gp=g[p][0];active=[(bm,bv,x) for pm,pv,bm,bv,x in bank if p&pm==pv]
            # cache possible right graph patterns by selected bad bridge positions
            qcache={0:FULL}
            leftgood=sum(1<<i for i,s in enumerate(ss) if gp>>s&1)
            for b in range(1,1<<nb):
                k=b&leftgood
                if k not in qcache:
                    qbits=FULL
                    for i,s in enumerate(ss):
                        if k>>i&1:qbits &= notgood[s|J]
                    qcache[k]=qbits
                qbits=qcache[k]
                if not qbits:continue
                tests+=1;raw+=qbits.bit_count()
                for bm,bv,x in active:
                    if b&bm==bv:
                        qbits &= ~x
                        if not qbits:break
                assert not qbits,('bridge',j,p,b,(qbits&-qbits).bit_length()-1)
                survivors+=qbits.bit_count()
        print('bridge',j,':',tests,'nonempty blocks,',raw,'counterexample Boolean patterns excluded, survivors',survivors,flush=True)

def make_lean(data,key,start,end):
    J=None if key=='unique' else list(range(int(key[-1])))
    n=3 if J is None else 4
    ivars=['K','C','r']+[f'{x}{i}' for i in range(n) for x in 'ab']
    base=['0 <= K','0 <= C']
    for i in range(n):base += [f'0 <= a{i}',f'a{i} <= K',f'0 <= b{i}',f'b{i} <= C']
    for i,j in itertools.combinations(range(n),2):
        if j==3 and i in J:base += [f'a{i} <= a{j}',f'b{i} <= b{j}']
        else:base += [f'a{i} + a{j} <= K + b{i}',f'a{i} + a{j} <= K + b{j}',f'b{i} + b{j} <= C + a{i}',f'b{i} + b{j} <= C + a{j}']
    def w(i):return f'(a{i} - b{i})'
    def bal(s,l):
        delta=(f'({w(3)} - ({" + ".join(w(i) for i in J) or "0"}))') if l else None
        return ' + '.join(['r']+([delta] if l else [])+[w(i) for i in range(3) if s>>i&1])
    def gd(i,s,l):return f'(nciGuard (K + C) a{i} b{i} ({bal(s,l)}))'
    guards=[gd(i,s,l) for l in range(1+(J is not None)) for s,i in EDGES]
    if J is not None:guards += [gd(3,s,0) for s in range(8) if not s&((1<<len(J))-1)]
    print('import Lean\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option linter.unusedVariables false\nnamespace NCIThreeException\ndef nciGuard (Q a b r : Int) : Bool := decide (b <= r /\\ r <= Q - a)')
    for i,core in enumerate(data[key]):
        if not start<=i<end:continue
        mask(core,len(guards))
        lits=[guards[x-1] if x>0 else '(! '+guards[-x-1]+')' for x in core]
        print(f'theorem {key}_core{i} ({" ".join(ivars)} : Int)')
        for j,h in enumerate(base):print(f'  (h{j} : {h})')
        print(f'  : (! ({" && ".join(lits)})) = true := by\n  simp [nciGuard] <;> omega\n#print axioms {key}_core{i}')
    print('end NCIThreeException')

if __name__=='__main__':
    data=json.load(open(sys.argv[1]));assert set(data)=={'unique','bridge0','bridge1'}
    if sys.argv[2]=='check':check(data)
    elif sys.argv[2]=='lean':make_lean(data,sys.argv[3],int(sys.argv[4]),int(sys.argv[5]))
    else:raise ValueError(sys.argv[2])
