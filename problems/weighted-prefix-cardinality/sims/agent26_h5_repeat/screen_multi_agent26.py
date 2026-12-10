"""Regenerate the exact first-stage H3 frontier used by Agent26.
Reuse A4's census and integer price screen, restricting enumeration to B<=4
for the only relevant degrees 3 and 4. No numerical decisions.
"""
import json,sys,subprocess
from pathlib import Path
from collections import Counter
HERE=Path(__file__).resolve().parent
A4=HERE.parent/'rank5_multi_agent4'
sys.path.insert(0,str(A4))
from multi_rank5_agent4 import g,cost,decode,automaton,certify,compact,direct,exact_dual,XS,F
def screen(m,slist,rs=1):
    p=HERE/f'm{m}.txt'
    exe=HERE/'enumerate_multi'
    if not exe.exists():
        subprocess.run(['g++','-O3','-std=c++17',str(A4/'multi_rank5_agent4.cpp'),'-o',str(exe)],check=True)
    if not p.exists():
        with p.open('w') as f:subprocess.run([str(exe),str(m),'4'],stdout=f,check=True)
    stats=Counter();bad=[];nbase=0
    for line in p.open():
        w=line.split();k=w.index('0');ids=list(map(int,w[:k]));rank1mask,q1=map(int,w[k+1:k+3])
        base=list(map(decode,ids));bc=[(w.count('a'),w.count('b')) for w in base]
        if any(n>1 for (a,b),n in Counter(bc).items() if a and a<=rs):continue
        cls=[(i,cap,n,tuple(masks)) for i,cap,n,*masks in (list(map(int,u.split(':'))) for u in w[k+3:])]
        rows=automaton(tuple(w for w in base if w.count('b')==1));y=certify(rows,F(2,3));gap=1-F(1,3)/y;assert gap>0
        todo=[]
        for s in slist:
            B=g(3,s)-sum(cost(a,3,s-b) for a,b in bc)-1
            if B<0:bad.append([ids,3,s,B]);continue
            if 1-F(g(3,s))/(3**s*F(3,2)**3)<gap:stats[s,'cutoff']+=1;continue
            c=compact(cls,rank1mask,q1,m,3,s,rs)
            if direct(c,3,s)<=B:stats[s,'direct']+=1
            else:todo.append((s,B,c))
        for x in XS:
            if not todo:break
            y=certify(rows,x);rem=[]
            for s,B,c in todo:
                if exact_dual(c,3,s,bc,x,y,B)[0]:stats[s,'dual']+=1
                else:rem.append((s,B,c))
            todo=rem
        bad.extend([ids,3,s,B] for s,B,c in todo);nbase+=1
    assert nbase==4976
    result={'m':m,'j':3,'rs':rs,'bases':nbase,'stats':[[s,k,v] for (s,k),v in stats.items()],'bad':bad}
    print(m,slist,stats,'bad',len(bad))
    return result
if __name__=='__main__':
    m,*s=map(int,sys.argv[1:])
    out=screen(m,s)
    (HERE/f'frontier-m{m}-j3.json').write_text(json.dumps(out))
    for k in s:
        (HERE/f'm{m}-s{k}.json').write_text(json.dumps({**out,'bad':[c for c in out['bad'] if c[2]==k]}))
