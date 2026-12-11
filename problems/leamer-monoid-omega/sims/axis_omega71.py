#!/usr/bin/env python3
"""Exact omega for the zero-height-inclusive (literal survey Definition 4.4) monoid."""
from math import gcd
from functools import reduce

class AxisLeamer:
    def __init__(self, generators, step):
        gs = sorted(set(generators))
        assert gs and gs[0] > 0 and reduce(gcd, gs) == 1 and step > 0
        self.a = a = gs[0]
        b = [True]
        run = 0
        while run < a:
            x = len(b)
            b.append(any(g <= x and b[x-g] for g in gs))
            run = run + 1 if b[-1] else 0
        self.c = c = len(b)-a
        assert step < c and not b[step], 'step must be a positive gap'
        self.F = c-1
        self.h = h = [-1]*c
        self.step = step
        for x in range(c-1, -1, -1):
            if not b[x]:
                continue
            if x+step >= c or h[x+step] is None:
                h[x] = None  # infinity
            else:
                h[x] = max(0, h[x+step]+1)
        self.H = max(v for v in h if v is not None)
        self.j = next((x for x,v in enumerate(h) if v is None),c)

    def member(self, p, q):
        if p < 0 or q < 0:
            return False
        if p >= self.c:
            return True
        h = self.h[p]
        return h is None or q <= h

    def omega(self, x, n):
        assert (x,n) != (0,0) and self.member(x,n)
        base = max(1,n)
        upper = max(n, 1+(x+self.F)//self.a)
        if upper <= base:
            return base
        pc, qc = x+self.F+1, n+self.H+1
        terms = [(p,q) for p in range(self.a,pc+1) for q in range(qc+1) if self.member(p,q)]
        best = base
        for u in range(x+2*self.F+2):
            for v in range(n+2*self.H+3):
                if not self.member(u,v):
                    continue
                P,Q=x+u,n+v
                if P//self.a <= best:
                    continue
                good=[(p,q) for p,q in terms if p<=P and q<=Q and not self.member(u-p,v-q)]
                if not good:
                    continue
                dp=[[-1]*(Q+1) for _ in range(P+1)]
                dp[0][0]=0
                for p in range(1,P+1):
                    for a,b in good:
                        if a<=p:
                            old=dp[p-a];new=dp[p]
                            for q in range(b,Q+1):
                                if old[q-b]>=0 and old[q-b]+1>new[q]:
                                    new[q]=old[q-b]+1
                best=max(best,dp[P][Q])
                assert best<=upper
                if best==upper:
                    return best
        return best

    def reference(self,x,n):
        """Direct finite multiset enumeration (independent of residual normalization).
        For tiny targets only: horizontal and vertical term clipping suffices;
        no shortened residual rectangle and no max-plus recurrence are used.
        """
        base=max(1,n);upper=max(n,1+(x+self.F)//self.a)
        terms=[(p,q) for p in range(self.a,x+self.F+2) for q in range(n+self.H+2) if self.member(p,q)]
        def test(i,L,P,Q,used):
            if L==0:
                u,v=P-x,Q-n
                return self.member(u,v) and all(not self.member(u-p,v-q) for p,q in used)
            for k in range(i,len(terms)):
                p,q=terms[k]
                if test(k,L-1,P+p,Q+q,used+[(p,q)]):
                    return True
            return False
        for L in range(upper,base,-1):
            if test(0,L,0,0,[]):
                return L
        return base

if __name__=='__main__':
    ncheck=0
    for gens,s in [([2,3],1),([3,4],1),([3,5],2),([4,5,7],2),([4,5,6],1)]:
        S=AxisLeamer(gens,s)
        for x in range(1,7):
            for n in range(3):
                if not S.member(x,n):continue
                w=S.omega(x,n);ref=S.reference(x,n)
                assert w==ref,(gens,s,x,n,w,ref)
                ncheck+=1
        print(gens,s,'PASS',flush=True)
    print('independent direct multiset comparisons',ncheck,'PASS')
