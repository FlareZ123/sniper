# Structural saturated-lattice theorem, independent literal regressions.
import sys, random
from itertools import combinations, permutations
from collections import Counter
import importlib.util
from pathlib import Path

spec=importlib.util.spec_from_file_location('satd',Path(__file__).with_name('saturated-distributivity-agent28.py'))
D=importlib.util.module_from_spec(spec);spec.loader.exec_module(D)
legal=D.legal


def groups_at(mask,imm):
    by={}
    for j in range(mask.bit_length()):
        if (mask>>j)&1:
            w=sum(y<2*j for y in imm)
            by[w]=by.get(w,0)|(1<<j)
    g=list(by.values());w=list(by)
    return g,[b-a for a,b in zip(w,w[1:])]


def classify(seq,detail=False):
    L=R=0
    for t,(mask,imm) in enumerate(seq):
        a=legal(mask,imm,L);b=legal(mask,imm,R)
        if a[0][0]!=b[0][0] or a[-1][0]!=b[-1][0]:
            return ('U',t) if detail else 'U'
        L|=a[0][1];R|=b[-1][1]
    for t,(mask,imm) in enumerate(seq):
        if not t:continue
        old=seq[t-1][0];g,bs=groups_at(mask,imm)
        inds=[i for i,G in enumerate(g) if G&old]
        if not inds:continue
        first,last=inds[0],inds[-1]
        for i in range(first+1,last):
            G=g[i]
            maxdel=min([t]+[t-h+(seq[h-1][0]&G).bit_count() for h in range(1,t+1)])
            if maxdel==G.bit_count():
                return ('N-depletion',t,i,g,bs,maxdel) if detail else 'N'
        X=0
        for i,B in enumerate(bs):
            X|=g[i]
            delta=sum(bool((m&X) and (m&~X)) for m,_ in seq[:t])
            if delta>B:
                return ('N-width',t,i,g,bs,delta) if detail else 'N'
    return ('B',) if detail else 'B'


def literal_lattice(codes):
    # Literal joins from principal upsets, no structural prediction.
    n=len(codes);m=len(codes[0]);full=(1<<n)-1;masks=[]
    for i in range(m):
        eq={}
        for j,c in enumerate(codes):eq[c[i]]=eq.get(c[i],0)|(1<<j)
        z=0;row={}
        for x,b in sorted(eq.items(),reverse=True):z|=b;row[x]=z
        masks.append(row)
    ups=[]
    for c in codes:
        z=full
        for i,x in enumerate(c):z &= masks[i][x]
        ups.append(z)
    inv=set(ups)
    for i,a in enumerate(ups):
        for b in ups[:i]:
            if a&b not in inv:return 'N'
    return 'B'


def trim(seq):
    return seq[:next((i for i,(mask,imm) in enumerate(seq) if not imm),len(seq))]


def test_cores(kmax):
    stats=Counter();cache={};codes=0;words=0
    for k in range(1,kmax+1):
        m=2*k+1
        for comb in combinations(range(3,m),k-1):
            if any(p<2*i+1 for i,p in enumerate(comb+(m,),1)):continue
            for s in permutations(comb+(m,)):
                ps=D.phases(s)
                if ps is None:continue
                words+=1
                for seq0 in ps:
                    seq=trim(seq0)
                    if not seq:continue
                    key=tuple(seq)
                    if key not in cache:
                        h=D.all_codes(seq);actual=D.literal_kind(h);pred=classify(seq);codes+=len(h)
                        assert (actual if actual in 'UN' else 'B')==pred,(s,seq,actual,classify(seq,True))
                        cache[key]=(actual,pred)
                    stats[cache[key]]+=1
        print('k',k,'words',words,'phase stats',stats,'cache',len(cache),'codes',codes,flush=True)
    for s,want in [((15,14,7,13,12,8,10),'B'),((12,13,8,14,15,9,16,17),'N'),((8,9,5,10,11),'B')]:
        ps=[trim(x) for x in D.phases(s) if trim(x)]
        assert len(ps)==1
        seq=ps[0];h=D.all_codes(seq)
        assert classify(seq)==want==literal_lattice(h)
        print('explicit',s,classify(seq,True),'codes',len(h),flush=True)


def arrays(mask,imm,states):
    return [tuple(x for x,_ in legal(mask,imm,u)) for u in states]


def test_random(num,seed=784):
    # More general born-token processes, including changing barrier lengths.
    rng=random.Random(seed);stats=Counter();seen=set()
    for ii in range(num):
        n=rng.randrange(5,15);steps=rng.randrange(2,min(n,7))
        B=[rng.randrange(0,5) for _ in range(n-1)]
        drop=[[rng.randrange(1,steps+1) for _ in range(b)] for b in B]
        states={0};mask=0;seq=[];allstates=[];nc=1
        for t in range(steps):
            unused=(1<<n)-1 ^ mask
            possible=[]
            for trial in range(40):
                p=rng.random()*0.8 if trial==0 else rng.random()
                add=sum(1<<j for j in range(n) if (unused>>j)&1 and rng.random()<p)
                m=mask|add
                if m.bit_count()<=t:continue
                imm=tuple(sorted([2*j for j in range(n) if not ((m>>j)&1)]+
                                 [2*j+1 for j,dd in enumerate(drop) for d in dd if d>t]))
                arr=arrays(m,imm,states)
                if len(set((a[0],a[-1]) for a in arr))==1 and nc*(m.bit_count()-t)<=1200:
                    possible.append((m,imm,arr))
                    if trial<5:break
            if not possible:break
            mask,imm,arr=rng.choice(possible)
            seq.append((mask,imm));allstates.append(states);nc*=mask.bit_count()-t
            nxt=set()
            for u in states:
                a=mask&~u
                while a:
                    x=a&-a;a-=x;nxt.add(u|x)
            states=nxt
        # One positive phase only; trivial history-independent cases omitted.
        if len(seq)<2 or any(m.bit_count()-t<=1 for t,(m,_) in enumerate(seq[:-1])):continue
        key=tuple(seq)
        if key in seen:continue
        seen.add(key)
        if all(len(set(arrays(m,imm,ss)))==1 for (m,imm),ss in zip(seq,allstates)):continue
        h=D.all_codes(seq)
        actual=literal_lattice(h);pred=classify(seq)
        assert actual==pred,(seq,nc,actual,classify(seq,True))
        stats[actual]+=1
    print('random bounded positive nonconstant phases',stats,'total',sum(stats.values()),flush=True)


if __name__=='__main__':
    test_cores(int(sys.argv[1]) if len(sys.argv)>1 else 6)
    test_random(int(sys.argv[2]) if len(sys.argv)>2 else 3000)
    print('PASS')
