# Independent exhaustive comparison against literal finite posets.
# Generate all saturated peak words through k=6 and factor at deterministic zeros.
from itertools import combinations,permutations
from collections import Counter


def phases(word):
    k=len(word);m=2*k+1;peaks=set(word)
    deadlines=[min(word[j-1] if j else m+1,word[j] if j<k else m+1) for j in range(k+1)]
    out=[];seq=[];done=0;old=0
    for a in range(m,0,-1):
        if a in peaks:continue
        born=sum(1<<j for j,d in enumerate(deadlines) if d>a)
        elig=born&~old
        if elig.bit_count()<=done:return None
        imm=tuple(sorted([2*j for j,d in enumerate(deadlines) if d<=a]+[2*j+1 for j,p in enumerate(word) if p<a]))
        seq.append((elig,imm));done+=1
        if elig.bit_count()==done:
            out.append(tuple(seq));seq=[];done=0;old=born
    assert not seq
    return out


def legal(mask,imm,used):
    ans=[];active=mask&~used
    while active:
        x=active&-active;active-=x;j=x.bit_length()-1
        rank=((mask&~used)&(x-1)).bit_count()+sum(y<2*j for y in imm)
        ans.append((rank,x))
    return ans


def predicted(seq):
    L=R=0
    for mask,imm in seq:
        x=legal(mask,imm,L);y=legal(mask,imm,R)
        if [r for r,_ in x]!=[r for r,_ in y]:return False
        L|=x[0][1];R|=y[-1][1]
    return True


def hall_predicted(seq):
    for t,(mask,imm) in enumerate(seq):
        if t==0:continue
        for symbol in imm:
            left=(1<<((symbol+1)//2))-1
            max_l=min([t]+[t-h+(seq[h-1][0]&left).bit_count() for h in range(1,t+1)])
            max_r=min([t]+[t-h+(seq[h-1][0]&~left).bit_count() for h in range(1,t+1)])
            if max_l+max_r!=t:return False
    return True


def all_codes(seq):
    a=[(0,())]
    for mask,imm in seq:
        a=[(u|x,c+(r,)) for u,c in a for r,x in legal(mask,imm,u)]
    return [c for u,c in a]


def literal_kind(codes):
    n=len(codes);m=len(codes[0]);S=set(codes);assert len(S)==n
    if tuple(map(min,zip(*codes))) not in S or tuple(map(max,zip(*codes))) not in S:return 'U'
    full=(1<<n)-1;masks=[]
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
    inv={a:i for i,a in enumerate(ups)}
    assert len(inv)==n
    for i,a in enumerate(ups):
        for b in ups[:i]:
            if a&b not in inv:return 'N'
    lowers=[0]*n
    for i,a in enumerate(ups):
        while a:
            b=a&-a;j=b.bit_length()-1;lowers[j]|=1<<i;a-=b
    lower_signatures=set(lowers)
    for j in range(n):
        low=lowers[j]&~(1<<j)
        if not low or low not in lower_signatures:continue
        bad=[a for i,a in enumerate(ups) if not (lowers[i]>>j)&1]
        for i,a in enumerate(bad):
            for b in bad[:i]:
                k=inv[a&b]
                if (lowers[k]>>j)&1:return 'L'
    return 'D'


def test(kmax=6):
    cache={};word_counts=Counter();phase_counts=Counter();code_count=0
    for k in range(1,kmax+1):
        m=2*k+1
        for p in combinations(range(3,m),k-1):
            if any(x<2*i+1 for i,x in enumerate(p+(m,),1)):continue
            for s in permutations(p+(m,)):
                ps=phases(s)
                if ps is None:continue
                status='D'
                for seq0 in ps:
                    seq=seq0[:next((i for i,(mask,imm) in enumerate(seq0) if not imm),len(seq0))]
                    if not seq:continue
                    if seq not in cache:
                        h=all_codes(seq);kind=literal_kind(h);code_count+=len(h)
                        pred=predicted(seq);hall=hall_predicted(seq)
                        assert pred==hall==(kind=='D'),(s,seq,kind,pred,hall)
                        prod=1
                        for i in range(len(seq)):prod*=len({x[i] for x in h})
                        assert (len(h)==prod)==pred
                        cache[seq]=kind
                    kind=cache[seq];phase_counts[kind]+=1
                    if 'D L N U'.split().index(kind)>'D L N U'.split().index(status):status=kind
                word_counts[status]+=1
        print('k',k,'word statuses',dict(word_counts),'phase statuses',dict(phase_counts),'distinct phase codes',code_count,'distinct phase schedules',len(cache),flush=True)
    print('PASS')

if __name__=='__main__':
    import sys
    test(int(sys.argv[1]) if len(sys.argv)>1 else 6)
