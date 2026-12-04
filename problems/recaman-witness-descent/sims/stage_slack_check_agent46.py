from run_packing_check_agent46 import direct
from itertools import product
import random

def stage_stats(word,h):
    E,S={},{}
    peak=h[0]; a=0
    for t,b in enumerate(word):
        if h[t+1] <= peak: continue
        q=peak; v=h[a:t+1]
        qs=[j for j,x in enumerate(v) if x==q]
        shallow=0; ss=0
        for x,y in zip(qs,qs[1:]):
            if y-x==2: shallow+=1
            else:
                ss+=shallow-(shallow+2)//3;shallow=0
        ss+=shallow-(shallow+2)//3
        S[q]=ss
        r=q-1; beg=a-1 if a>0 else a
        rs=[j for j in range(beg,t+1) if h[j]==r]
        L=0;ee=0
        for x,y in zip(rs,rs[1:]):
            if h[x+1]==q:
                assert y-x==2; L+=1
            else:
                ee+=L//3; L=0
        E[q]=ee
        assert ee<=ss, (word,q,ee,ss)
        peak=h[t+1];a=t+1
    return E,S

def check(word):
    h,w=direct(word); E,S=stage_stats(word,h)
    W={};D={};extra={};peak=h[0]
    for t in w: W[h[t]]=W.get(h[t],0)+1
    for t,c in enumerate(word):
        peak=max(peak,h[t+1])
        if c=='D':
            i=h[t+1];D[i]=D.get(i,0)+1
            for q in range(i+3,peak): extra[q]=extra.get(q,0)+2*(q-i)-3
    for q in range(min(h),max(h)+2):
        assert 3*W.get(q,0)<=3*(D.get(q-2,0)-S.get(q-1,0)+E.get(q,0))+extra.get(q,0),(word,q,W,D,E,S,extra)
    H=h[0];cost=0
    for t,c in enumerate(word):
        H=max(H,h[t+1]);v=H-h[t+1]
        if c=='D': cost+=max(0,(v-1)*(v-3))
    assert 3*len(w)<=3*word.count('D')+cost

if __name__=='__main__':
    for n in range(17):
        for p in product('UD',repeat=n):check(''.join(p))
    rng=random.Random(4632026)
    for i in range(5000):
        p=rng.random();R=2+i%8;v=[0];peak=0;word=[]
        for t in range(rng.randrange(1,151)):
            up=peak-v[-1]>=R or rng.random()<p
            word.append('U' if up else 'D');v.append(v[-1]+(1 if up else -1));peak=max(peak,v[-1])
        check(''.join(word))
    print('PASS: all 131071 words through length 16; 5000 seeded bounded-drawdown random words; local telescoping inequality and global depth-three bound')
