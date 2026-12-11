#!/usr/bin/env python3
"""Exact pattern-pole structural certificate; no external packages.
The example is a complete prefix ray language, not a new open-problem solution.
"""
from collections import defaultdict
from itertools import product
from fractions import Fraction

class Q6:
    __slots__=('a','b')
    def __init__(self,a=0,b=0): self.a=Fraction(a); self.b=Fraction(b)
    def __add__(self,o):
        if not isinstance(o,Q6): o=Q6(o)
        return Q6(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self): return Q6(-self.a,-self.b)
    def __sub__(self,o): return self+-o
    def __rsub__(self,o): return -self+o
    def __mul__(self,o):
        if not isinstance(o,Q6): o=Q6(o)
        return Q6(self.a*o.a-self.b*o.b,self.a*o.b+self.b*o.a+self.b*o.b)
    __rmul__=__mul__
    def __truediv__(self,o):
        if not isinstance(o,Q6): o=Q6(o)
        den=o.a*o.a+o.a*o.b+o.b*o.b
        return self*Q6((o.a+o.b)/den,-o.b/den)
    def __eq__(self,o):
        if not isinstance(o,Q6): o=Q6(o)
        return self.a==o.a and self.b==o.b
    def __bool__(self): return bool(self.a or self.b)
    def __repr__(self): return f'({self.a}+{self.b}*xi)'
xi=Q6(0,1); q=1-xi

def mu(w):
    ans=Q6(1)
    for c in w: ans=ans*(xi if c=='a' else q)
    return ans

def rank(mat):
    a=[list(row) for row in mat]; r=0
    if not a: return r
    for col in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][col]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        v=a[r][col]; a[r]=[x/v for x in a[r]]
        for k in range(len(a)):
            if k!=r and a[k][col]:
                v=a[k][col]; a[k]=[x-v*y for x,y in zip(a[k],a[r])]
        r+=1
        if r==len(a): break
    return r

def run(w,c,left):
    if not left: w=w[::-1]
    return len(w)-len(w.lstrip(c))

def flip(c): return 'b' if c=='a' else 'a'

def example(H=18):
    assert H>=12 and H%6==0
    selected={}
    for i in range(1,H):
        selected['a'*i+'b'*(H-i)]='aaaaaaab' if i==2 else 'ab'
        selected['b'*i+'a'*(H-i)]='abbbbbbb' if i==2 else 'ab'
    P=set(selected); S=set(); C=set(); rows={'a':defaultdict(lambda:defaultdict(Q6)), 'b':defaultdict(lambda:defaultdict(Q6))}
    for u,v in selected.items():
        assert mu(v)==1
        l=len(v); A=v.count('a'); B=l-A
        d=Q6(A)/xi-Q6(B)/q
        assert d
        long=v*(H+2)
        for k in range(l):
            cyclefactor=(long+v)[k:k+H+1]
            assert len(cyclefactor)==H+1
            C.add(cyclefactor)
            w=u+long+v[:k]+flip(v[k]); S.add(w[-H:])
            residue=-mu(u+v[:k]+flip(v[k]))/d
            for c in 'ab':
                i=run(w,c,True); j=run(w,c,False)
                rows[c][i][j]=rows[c][i][j]+residue
    cross={ (s+p)[k:k+H+1] for s in S for p in P for k in range(H) }
    forbidden=C|cross
    v=next(''.join(z) for z in product('ab',repeat=H+1) if ''.join(z) not in forbidden)
    for c in 'ab':
        I=set(rows[c]); J={j for row in rows[c].values() for j in row}
        assert I==set(range(H)) and 0 in J and 2 in J
        assert { (i+j)%H for i in I for j in J }==set(range(H))
        def Tcoef(j,i):
            a=[Q6() for _ in range(H)]
            a[(i+j)%H]=Q6(1)/mu('a'*(i+j)) if c=='a' else Q6(1)/mu('b'*(i+j))
            return a
        for align in ('rows','cols'):
            Aeq=[]
            if align=='rows':
                for j in J-{0}:
                    for i in I: Aeq.append([x-y for x,y in zip(Tcoef(j,i),Tcoef(0,i))])
            else:
                for i in I-{0}:
                    for j in J: Aeq.append([x-y for x,y in zip(Tcoef(j,i),Tcoef(j,0))])
            Aeq.append([Q6(1) for _ in range(H)])
            aug=[row+[Q6(int(k==len(Aeq)-1))] for k,row in enumerate(Aeq)]
            assert rank(aug)>rank(Aeq),(c,align)
        # Newer A33 all-gap additive test: adjacent rows force affine
        # normalized H through H+7. Check the two basis vectors.
        assert 1 in J and max(J)==8
        letter=xi if c=='a' else q
        other=1-letter
        for vcycle in set(selected.values()):
            target='b' if c=='a' else 'a'
            loc=[i for i,a in enumerate(vcycle) if a==target]
            gaps=[(loc[(i+1)%len(loc)]-j-1)%len(vcycle) for i,j in enumerate(loc)]
            assert max(gaps)+H<=H+7
            for a,b in [(1,0),(0,1)]:
                def Hg(g): return mu(c*g)*(a+b*g)
                perturb=len(loc)*other*sum((Hg(h) for h in range(H)),Q6())
                perturb-=sum(((Hg(g)-Hg(g+H))/mu(c*g) for g in gaps),Q6())
                assert not perturb,(c,vcycle,perturb)
        mat=[[rows[c][i].get(j,Q6()) for j in sorted(J)] for i in sorted(I)]
        assert rank(mat)>=2,(c,rank(mat))
        print(f'axis={c} I={len(I)} J={sorted(J)} pole_rank_at_t0={rank(mat)} alignment_infeasible=yes all_gap_forms_identical=yes')
    print(f'H={H} selected_heads={len(P)} terminal_contexts={len(S)} cycle_factors={len(C)} cross_patterns={len(cross)} union={len(forbidden)} universe={2**(H+1)}')
    print(f'certifying_pattern={v} complex_mean={mu(v)} PASS')

if __name__=='__main__':
    example()
