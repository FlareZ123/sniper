#!/usr/bin/env python3
"""Independent exact coverage and certificate replay for simple rank-three k=4.
Uses direct enumeration of all labeled target partitions, not the generator's
row-count recursion. Reuses only the set-based line closure from the previously
committed deficit-two verifier; no C++ search code is involved.
"""
from itertools import combinations,permutations
from pathlib import Path
import gzip,lzma,sys,hashlib,time
from check_deficit_two38 import Checker,require,bits
from functools import lru_cache

PROFILES=((0,1,2,2),(1,1,1,2))
FULL=(1<<12)-1
P3=tuple(sum(1<<i for i in c) for c in combinations(range(12),3))
SUB3={m:tuple(t for t in P3 if t&m==t) for m in range(1<<12) if m.bit_count()==6}

def linemask(profile):return sum(1<<(3*i+j) for i in range(4) for j in range(profile[i]))
def normal(profile,T):
    ds=[next(j for j in range(4) if T[j]&(1<<i)) for i in range(12)]
    return tuple(tuple(sorted(ds[3*i:3*i+profile[i]]))+tuple(sorted(ds[3*i+profile[i]:3*i+3])) for i in range(4))
@lru_cache(maxsize=None)
def symmetries(profile):
    return tuple((p,tuple(p.index(j) for j in range(4))) for p in permutations(range(4)) if all(profile[i]==profile[p[i]] for i in range(4)))
@lru_cache(maxsize=None)
def canonical(profile,rows):
    return min(tuple(tuple(sorted(inv[v] for v in rows[p[i]][:profile[i]]))+tuple(sorted(inv[v] for v in rows[p[i]][profile[i]:])) for i in range(4)) for p,inv in symmetries(profile))

def expected_for(profile):
    L=linemask(profile);ok=tuple(t for t in P3 if (t&L).bit_count()<=2);ks=set();total=0
    for a in ok:
        for b in ok:
            if a&b:continue
            rem=FULL^a^b
            for c in SUB3[rem]:
                d=rem^c
                if (c&L).bit_count()>2 or (d&L).bit_count()>2:continue
                total+=1
                ks.add(canonical(profile,normal(profile,(a,b,c,d))))
    return ks,total

class FourChecker(Checker):
    def __init__(self,data):
        super().__init__(data);self.goals={i:0 for i in range(1,16) if i.bit_count()<=3}
    def node4(self,init,L,T,lines,bases,depth=0):
        self.nodes+=1;self.maxdepth=max(self.maxdepth,depth)
        head=self.get();goal=head>>4;n=head&15
        require(goal in self.goals and n<=3*goal.bit_count(),'invalid goal/budget')
        self.goals[goal]+=1;self.maxpath=max(self.maxpath,n)
        rows=list(init);tested=[];seen=set()
        for _ in range(n):
            ij=self.get();i,j=ij>>4,ij&15;a,b=self.get(),self.get()
            require(0<=i<j<4 and a in rows[i] and b in rows[j],'invalid swap')
            rows[i]=frozenset((rows[i]-{a})|{b});rows[j]=frozenset((rows[j]-{b})|{a})
            require(len(rows[i])==len(rows[j])==3 and not rows[i]&rows[j],'invalid rows')
            for t in (rows[i],rows[j]):
                require(not self.forbidden(t,lines),'forced nonbasis on path')
                if t not in seen:seen.add(t);tested.append(t)
        require(all(not(goal&(1<<i)) or rows[i]==T[i] for i in range(4)),'target goal not achieved')
        bset=set(bases);children=0
        for t in tested:
            if self.known(t,L,bset):continue
            child=self.extend(t,L,lines,bset)
            if child is not None:
                children+=1;self.branches+=1
                self.node4(init,L,T,child,frozenset(bset),depth+1)
            bset.add(t)
        if children==0:self.leaves+=1
    def root(self,L,T):
        init=tuple(frozenset(range(3*i,3*i+3)) for i in range(4));bases=frozenset((*init,*T))
        require(all(len(b)==3 and len(b&L)<=2 for b in bases),'invalid initial basis')
        self.node4(init,L,T,(L,),bases)

def main():
    require(len(sys.argv)==3,'usage: check_four_row38.py patterns certificate')
    t0=time.monotonic();raw=Path(sys.argv[2]).read_bytes();data=gzip.decompress(raw) if raw[:2]==b'\x1f\x8b' else lzma.decompress(raw) if raw[:6]==b'\xfd7zXZ\x00' else raw
    expected={};totals={}
    for profile in PROFILES:
        expected[profile],totals[profile]=expected_for(profile)
        print('coverage',profile,'labeled_partitions',totals[profile],'normalized',len(expected[profile]),flush=True)
    C=FourChecker(data);seen={p:set() for p in PROFILES};counts={p:0 for p in PROFILES}
    for idx,line in enumerate(Path(sys.argv[1]).read_text().splitlines()):
        k,l,*T=map(int,line.split());require(k==4 and len(T)==4 and all(t.bit_count()==3 for t in T),'bad input shape')
        require(all(0<=t<=FULL for t in T) and sum(T)==FULL and (T[0]|T[1]|T[2]|T[3])==FULL,'target not partition')
        p=next((p for p in PROFILES if linemask(p)==l),None);require(p is not None,'bad source line')
        require(all((t&l).bit_count()<=2 for t in T),'bad target line counts')
        key=canonical(p,normal(p,T));require(key in expected[p] and key not in seen[p],f'unexpected or duplicate {idx}')
        seen[p].add(key);old=C.nodes
        try:C.root(bits(l),tuple(map(bits,T)))
        except Exception as e:raise ValueError(f'root {idx} at byte {C.pos}') from e
        counts[p]+=C.nodes-old
    require(seen==expected,'incomplete root coverage');require(C.pos==len(data),'trailing certificate bytes')
    roots=sum(map(len,seen.values()));require(C.nodes==roots+C.branches,'tree accounting')
    print('PASS all normalized patterns, literal paths and first-failure branches')
    for p in PROFILES:print('profile',p,'roots',len(seen[p]),'nodes',counts[p])
    print('TOTAL roots',roots,'nodes',C.nodes,'branches',C.branches,'leaves',C.leaves,'maxdepth',C.maxdepth,'maxpath',C.maxpath)
    print('GOALS by number corrected',[(n,sum(v for g,v in C.goals.items() if g.bit_count()==n)) for n in (1,2,3)])
    print('CERTIFICATE SHA256',hashlib.sha256(data).hexdigest(),'bytes',len(data))
    print('elapsed_seconds',round(time.monotonic()-t0,3))
if __name__=='__main__':main()
