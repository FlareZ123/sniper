#!/usr/bin/env python3
"""Independent exact checker for the deficit-two local-repair certificate.

Usage: python3 check_deficit_two38.py deficit_two_patterns.txt deficit_two_certificate.bin[.gz]
Uses sets of labels, not the C++ search, lower bound, or bit-mask line closure.
It independently checks complete normalized-pattern coverage, every swap, and
all first-failure branches of the adversarial line-completion proof tree.
"""
from itertools import product
from pathlib import Path
import gzip,sys,hashlib,time

def require(c,msg):
    if not c:raise ValueError(msg)

def bits(n):return frozenset(i for i in range(n.bit_length()) if (n>>i)&1)

def key_from_patterns(k,u,L,A,B):
    dest=tuple(0 if i in A else 1 if i in B else 2 for i in range(3*k))
    if B:
        require(L==frozenset(3*i+j for i in range(k) for j in range(1 if i<2 else 2)),"wrong split L")
        rows=[dest[3*i:3*i+3] for i in range(k)]
        s=tuple((d[0],*sorted(d[1:])) for d in rows[:2])
        t=tuple(sorted((*sorted(d[:2]),d[2]) for d in rows[2:]))
        require(len(A)==len(B)==3 and not A&B,"invalid pair targets")
        require((len(L&A),len(L&B))==(1 if u>=1 else 2,1 if u>=2 else 2),"wrong target profile")
        return ('pair',k,u,s,t)
    require(k==4 and L==frozenset(3*i+j for i in range(1,4) for j in range(2)),"wrong zero L")
    require(len(A)==3 and len(A&L)==u<=2,"wrong zero target")
    rows=[dest[3*i:3*i+3] for i in range(k)]
    return ('zero',k,u,tuple(sorted(rows[0])),tuple(sorted((*sorted(d[:2]),d[2]) for d in rows[1:])))

def independently_expected_keys():
    # Generate row-local assignments directly from all 3^3 possible maps.
    # The independent recursion maintains remaining target L/O counts; it
    # neither calls pair_patterns.py nor uses its precomputed count table.
    slack=[d for d in product(range(3),repeat=3) if d[1]<=d[2]]
    tight=[d for d in product(range(3),repeat=3) if d[0]<=d[1]]
    def cost(d,nl):
        return tuple(sum(d[j]==v for j in J) for J in (range(nl),range(nl,3)) for v in (0,1))
    sc={d:cost(d,1) for d in slack};tc=[cost(d,2) for d in tight]
    def sub(a,b):return tuple(x-y for x,y in zip(a,b))
    def fill(count,lo,rem,prefix):
        if count==0:
            if rem==(0,0,0,0):yield tuple(prefix)
            return
        if min(rem)<0 or sum(rem)>3*count:return
        for i in range(lo,len(tight)):
            nxt=sub(rem,tc[i])
            if min(nxt)>=0:
                prefix.append(tight[i]);yield from fill(count-1,i,nxt,prefix);prefix.pop()
    expected=set()
    for k in range(4,9):
        for u in range(3):
            a,b=(1 if u>=1 else 2,1 if u>=2 else 2)
            total=(a,b,3-a,3-b)
            for s1 in slack:
                for s2 in slack:
                    rem=sub(sub(total,sc[s1]),sc[s2])
                    if min(rem)<0:continue
                    for t in fill(k-2,0,rem,[]):
                        expected.add(('pair',k,u,(s1,s2),t))
    # Independently enumerate 3 target labels among the 12 zero-source labels,
    # canonicalizing by arbitrary outsider and L permutations inside rows.
    from itertools import combinations
    L=frozenset(3*i+j for i in range(1,4) for j in range(2))
    for c in combinations(range(12),3):
        A=frozenset(c);ell=len(A&L)
        if ell<=2:expected.add(key_from_patterns(4,ell,L,A,frozenset()))
    return expected

class Checker:
    def __init__(self,data):
        self.data=data;self.pos=0;self.nodes=0;self.leaves=0;self.branches=0;self.maxdepth=0
        self.goals={1:0,2:0,3:0};self.maxpath=0
    def get(self):
        require(self.pos<len(self.data),'truncated certificate')
        b=self.data[self.pos];self.pos+=1;return b
    @staticmethod
    def forbidden(t,lines):return any(t<=line for line in lines)
    @staticmethod
    def known(t,L,bases):return len(t&L)==2 or t in bases
    @staticmethod
    def extend(t,L,lines,bases):
        # Necessary line closure: rank-two flats sharing two distinct
        # points coincide in a simple rank-three matroid. It is safe to
        # reject only a union containing a specified basis.
        union=set(t);remaining=list(lines)
        while True:
            hit=next((i for i,line in enumerate(remaining) if len(union&line)>=2),None)
            if hit is None:break
            union.update(remaining.pop(hit))
        if len(union&L)>=2 and union-L:return None
        if any(b<=union for b in bases):return None
        remaining.append(frozenset(union))
        return tuple(remaining)
    def node(self,init,L,A,B,lines,bases,depth=0):
        self.nodes+=1;self.maxdepth=max(self.maxdepth,depth)
        head=self.get();goal=head>>4;n=head&15
        require(goal in (1,2,3) and (bool(B) or goal==1),'invalid goal')
        require(n<=(6 if goal==3 else 3),'path too long')
        self.goals[goal]+=1;self.maxpath=max(self.maxpath,n)
        rows=list(init);tested=[];seen=set()
        for _ in range(n):
            ij=self.get();i,j=ij>>4,ij&15;a,b=self.get(),self.get()
            require(0<=i<j<len(rows) and a in rows[i] and b in rows[j],'invalid swap')
            rows[i]=frozenset((rows[i]-{a})|{b});rows[j]=frozenset((rows[j]-{b})|{a})
            require(len(rows[i])==len(rows[j])==3 and not rows[i]&rows[j],'invalid resulting rows')
            for t in (rows[i],rows[j]):
                require(not self.forbidden(t,lines),'path uses forced nonbasis')
                if t not in seen:seen.add(t);tested.append(t)
        require(not(goal&1) or rows[0]==A,'A not corrected')
        require(not(goal&2) or rows[1]==B,'B not corrected')
        # Partition every completion by the first nonbasis along the path.
        # For each possible first failure, recursively verify a child under
        # the added line constraint AND all earlier successes as bases.
        bset=set(bases);children=0
        for t in tested:
            if self.known(t,L,bset):continue
            child=self.extend(t,L,lines,bset)
            if child is not None:
                children+=1;self.branches+=1
                self.node(init,L,A,B,child,frozenset(bset),depth+1)
            bset.add(t)
        if children==0:self.leaves+=1
    def pattern(self,k,u,L,A,B):
        init=tuple(frozenset(range(3*i,3*i+3)) for i in range(k))
        bases=frozenset((*init,A,*([B] if B else [])))
        require(all(len(b)==3 and len(b&L)<=2 for b in bases),'invalid initial basis')
        self.node(init,L,A,B,(L,),bases)

def main():
    require(len(sys.argv)==3,'usage: check_deficit_two38.py patterns certificate')
    t0=time.monotonic();raw=Path(sys.argv[2]).read_bytes()
    data=gzip.decompress(raw) if raw[:2]==b'\x1f\x8b' else raw
    expected=independently_expected_keys();seen=set();C=Checker(data);counts={}
    for n,line in enumerate(Path(sys.argv[1]).read_text().splitlines()):
        k,u,l,a,b,*_=map(int,line.split());L,A,B=map(bits,(l,a,b))
        require(all(0<=x<3*k for x in L|A|B),'out-of-range label')
        key=key_from_patterns(k,u,L,A,B)
        require(key in expected and key not in seen,f'unexpected/duplicate pattern {n}')
        seen.add(key);old=C.nodes
        try:C.pattern(k,u,L,A,B)
        except Exception as e:raise ValueError(f'pattern {n} failed at byte {C.pos}') from e
        typ=key[0];cnt=counts.setdefault((typ,k,u),[0,0]);cnt[0]+=1;cnt[1]+=C.nodes-old
    require(seen==expected,f'missing {len(expected-seen)} patterns')
    require(C.pos==len(data),f'trailing certificate bytes: {len(data)-C.pos}')
    require(C.nodes==len(seen)+C.branches,'tree accounting mismatch')
    print('PASS independent normalized-pattern coverage and complete line-branch replay')
    for key,v in sorted(counts.items()):print(*key,'patterns',v[0],'nodes',v[1])
    print('TOTAL patterns',len(seen),'nodes',C.nodes,'branches',C.branches,'leaves',C.leaves,'maxdepth',C.maxdepth,'maxpath',C.maxpath,'goals',C.goals)
    print('CERTIFICATE SHA256',hashlib.sha256(data).hexdigest(),'bytes',len(data))
    print('elapsed_seconds',round(time.monotonic()-t0,3))
if __name__=='__main__':main()
