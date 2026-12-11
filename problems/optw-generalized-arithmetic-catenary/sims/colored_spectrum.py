"""Exact threshold component counting for a plus an arithmetic block of atoms.
All integers; finite colored monomial rewriting, no factorization enumeration
in the solver. The direct full-fiber oracle below is separate test code.
"""
from collections import deque
from itertools import product
from math import gcd, lcm


def ceildiv(x, y):
    return -((-x) // y)


def atom_block(a, h, d, k):
    """Minimal atoms for signed parameters; k counts non-base generators."""
    assert 1 <= k < a and gcd(a, d) == 1
    block = [a*h+i*d for i in range(1, k+1)]
    assert min(block) > 0
    if h <= 0:
        raw = sorted([a, block[0]])
        return [raw[0]] if raw[1] % raw[0] == 0 else raw
    if d > 0:
        return [a] + block
    b, g = -d, block[-1]
    J = max([0] + [k*(1+b*l//h)-a*l
                   for l in range(1, h*(k-1)//g+1)])
    keep_a = all(k*((1+b*l)//h) < a*l for l in range(1, k//g+1))
    return ([a] if keep_a else []) + sorted(block[J:])


def canonical(K,z,y,w):
    p,r=divmod(w,K)
    q=y-p-(r!=0)
    assert z>=0 and p>=0 and q>=0
    return (z,p,q,r)


def state(K,t):
    z,p,q,r=t
    return z,p+q+(r!=0),K*p+r


def weight(t, weights, shifts):
    return sum(x*g for x,g in zip(t[:3],weights))+shifts[t[3]]


def shift(t, v):
    return tuple(x+y for x,y in zip(t[:3],v))+(t[3],)


def divisible(t, s):
    return t[3]==s[3] and all(x>=y for x,y in zip(t[:3],s[:3]))


def difference(t,s):
    return tuple(x-y for x,y in zip(t[:3],s[:3]))


def min_distance(K,dz,dy,dw):
    p=max(0,-dy,ceildiv(-dw,K),ceildiv(dw-K*dy,K))
    return p+max(0,-dz,dy,dy+dz)


def edge_pairs(a,B,b,K,N):
    """Minimal translation pairs of every threshold edge, O(K N^2)."""
    for dz in range(-N,N+1):
        for dy in range(-N,N+1):
            dw,rem=divmod(-a*dz-B*dy,b)
            if rem or min_distance(K,dz,dy,dw)>N or not (dz or dy or dw):
                continue
            for r in range(K):
                dp,r1=divmod(r+dw,K)
                dq=dy-dp-(r1!=0)+(r!=0)
                v=(dz,dp,dq)
                s=tuple(max(0,-x) for x in v)+(r,)
                t=tuple(max(0,x) for x in v)+(r1,)
                if s>t: # reversed displacement supplies all other orientations
                    yield s,t


class Rewrite:
    def __init__(self,a,B,b,K):
        self.K=K
        self.weights=(a,B+K*b,B)
        self.shifts=(0,)+tuple(B+b*r for r in range(1,K))
        self.rules=[]
        self.by_color=[[] for _ in range(K)]
        self.pairs=deque()
        self.threshold=1

    def normal(self,t):
        while True:
            for i in self.by_color[t[3]]:
                s,u=self.rules[i]
                if divisible(t,s):
                    t1=shift(u,difference(t,s))
                    assert t1<t
                    t=t1
                    break
            else:
                return t

    def add(self,s,t):
        s,t=self.normal(s),self.normal(t)
        if s==t:return
        if s<t:s,t=t,s
        assert weight(s,self.weights,self.shifts)==weight(t,self.weights,self.shifts)
        i=len(self.rules)
        self.rules.append((s,t))
        self.pairs.extend((j,i) for j in self.by_color[s[3]])
        self.by_color[s[3]].append(i)

    def close(self):
        while self.pairs:
            i,j=self.pairs.popleft()
            s,u=self.rules[i];t,v=self.rules[j]
            w=tuple(max(x,y) for x,y in zip(s[:3],t[:3]))+(s[3],)
            self.add(shift(u,difference(w,s)),shift(v,difference(w,t)))

    def extend(self,a,B,b,N):
        assert N>=self.threshold
        for s,t in edge_pairs(a,B,b,self.K,N):
            if min_distance(self.K,*difference_states(self.K,t,s))>self.threshold:
                self.add(s,t)
        self.close()
        self.threshold=N

    def leads(self):
        out=[]
        for r,indices in enumerate(self.by_color):
            candidates=[self.rules[i][0] for i in indices]
            out.append([s[:3] for s in candidates
                        if not any(t!=s and divisible(s,t) for t in candidates)])
        return out

    def count(self,n):
        """Test/evaluation using only compressed monomials, not full vectors."""
        A,C,B=self.weights
        leads=self.leads();total=0
        for r,delta in enumerate(self.shifts):
            for z in range((n-delta)//A+1):
                for p in range((n-delta-z*A)//C+1):
                    q,rem=divmod(n-delta-z*A-p*C,B)
                    if not rem and not any(z>=x and p>=y and q>=w for x,y,w in leads[r]):
                        total+=1
        return total

    def standard_boxes(self):
        """Disjoint boxes: (color, coordinate lower bounds, exclusive upper bounds).
        None upper bound means an unbounded interval. Each is entirely standard.
        """
        for r,leads in enumerate(self.leads()):
            intervals=[]
            for i in range(3):
                cuts=sorted({0}|{s[i] for s in leads})
                intervals.append(list(zip(cuts,cuts[1:]+[None])))
            for I in product(*intervals):
                lo=tuple(x for x,_ in I)
                if not any(all(x>=y for x,y in zip(lo,s)) for s in leads):
                    yield r,lo,tuple(y for _,y in I)

    def term_boxes(self):
        for r,lo,hi in self.standard_boxes():
            yield self.shifts[r],lo,hi


def difference_states(K,t,s):
    return tuple(x-y for x,y in zip(state(K,t),state(K,s)))


def all_boxes(K,shifts,multiple=False):
    for r,delta in enumerate(shifts):
        if not multiple:
            yield delta,(0,0,0),(None,None,None)
            continue
        if K<2: continue
        e=int(r!=0)
        P=max(0,ceildiv(2-r,K));Q=max(0,ceildiv(2-K*e+r,K))
        R=max(0,2-e-P-Q)
        for p in range(P,P+R):
            yield delta,(0,p,Q+P+R-p),(None,p+1,None)
        yield delta,(0,P+R,Q),(None,None,None)


def series_cap2(weights,boxes,limit):
    """Counts of standard monomials, saturated at 2; positive convolution."""
    out=[0]*(limit+1)
    for delta,lo,hi in boxes:
        base=delta+sum(x*g for x,g in zip(lo,weights))
        if base>limit: continue
        arr=[0]*(limit-base+1);arr[0]=1
        for g,l,u in zip(weights,lo,hi):
            nxt=[0]*len(arr)
            if u is None:
                for j,v in enumerate(arr):
                    nxt[j]=min(2,v+(nxt[j-g] if j>=g else 0))
            else:
                width=u-l
                for r in range(min(g,len(arr))):
                    total=0
                    for j in range(r,len(arr),g):
                        total+=arr[j]
                        if j>=g*width:total-=arr[j-g*width]
                        nxt[j]=min(2,total)
            arr=nxt
        for j,v in enumerate(arr):out[base+j]=min(2,out[base+j]+v)
    return out


def stability_bound(weights, boxes):
    """For n>=returned bound, cap2 counts have period dividing L."""
    L=lcm(*weights);T=0
    for delta,lo,hi in boxes:
        base=delta+sum(g*(l+(L//g-1 if u is None else u-l-1))
                       for g,l,u in zip(weights,lo,hi))
        T=max(T,base+L)
    return T


def spectrum(a,h,d,k):
    """Full spectrum of the literal integer-parameter family.
    A positive-step fast formula is preferable on its conventional domain.
    """
    atoms=atom_block(a,h,d,k)
    if len(atoms)==1:return {0}
    if len(atoms)==2:return {0,max(atoms)}
    if a not in atoms:
        B=atoms[0];b=atoms[1]-B
        return {0,2,ceildiv(B,len(atoms)-1)+b}
    block=[g for g in atoms if g!=a];B=block[0];b=block[1]-B;K=len(block)-1
    rw=Rewrite(a,B,b,K);W=rw.weights;L=lcm(*W)
    allb=list(all_boxes(K,rw.shifts));multib=list(all_boxes(K,rw.shifts,True))
    data=[];T=max(stability_bound(W,allb),stability_bound(W,multib))
    for N in range(2,max(atoms)+1):
        rw.extend(a,B,b,N)
        boxes=list(rw.term_boxes());T=max(T,stability_bound(W,boxes));data.append((N,boxes))
    limit=T+L-1
    c0=series_cap2(W,allb,limit);m0=series_cap2(W,multib,limit)
    prev=[min(2,c+(m>0)) for c,m in zip(c0,m0)]
    answer={0}
    for N,boxes in data:
        curr=series_cap2(W,boxes,limit)
        if any(c==1 and p>1 for c,p in zip(curr,prev)):answer.add(N)
        prev=curr
    assert max(prev)<=1
    return answer


# Independent small full-vector oracle, not used by spectrum().
def full_fibers(atoms,limit):
    F=[[] for _ in range(limit+1)]
    def go(i,n,vec):
        if i==len(atoms):F[n].append(vec);return
        g=atoms[i]
        for x in range((limit-n)//g+1):go(i+1,n+x*g,vec+(x,))
    go(0,0,())
    return F


def components(fiber,N):
    rem=set(fiber);c=0
    while rem:
        todo=[rem.pop()];c+=1
        while todo:
            x=todo.pop()
            nbr=[y for y in rem if max(sum(max(0,a-b) for a,b in zip(x,y)),
                                        sum(max(0,b-a) for a,b in zip(x,y)))<=N]
            rem.difference_update(nbr);todo.extend(nbr)
    return c


def direct_atoms(raw):
    seen={0};out=[];G=max(raw)
    for g in sorted(raw):
        if g in seen:continue
        out.append(g)
        seen={x+y*g for x in seen for y in range((G-x)//g+1)}
    return out


def selftest():
    import random
    rng=random.Random(21);cases=0;comparisons=0;period_checks=0;unique_checks=0
    for a in range(2,15):
        for k in range(1,a):
            for h in range(-2,8):
                for d in range(-15,16):
                    raw=[a]+[a*h+i*d for i in range(1,k+1)]
                    if gcd(a,d)!=1 or min(raw)<=0:continue
                    assert sorted(atom_block(a,h,d,k))==direct_atoms(raw),(a,h,d,k)
                    cases+=1
    print('atom cutoff checks',cases,flush=True)
    tuples=[(4,3,-3,2),(5,9,-15,2),(7,4,-8,3),(8,3,-7,3),
            (5,2,1,2),(6,2,1,4),(7,2,2,4),(6,2,-1,4),(9,2,-5,3),
            (11,3,-9,3)]
    tuples=[(a,h,d,k) for a,h,d,k in tuples if gcd(a,d)==1 and min(a*h+i*d for i in range(1,k+1))>0]
    while len(tuples)<45:
        a=rng.randrange(3,10);k=rng.randrange(2,a);h=rng.randrange(1,5)
        d=rng.randrange(-10,6)
        raw=[a]+[a*h+i*d for i in range(1,k+1)]
        if gcd(a,d)!=1 or min(raw)<=0:continue
        atoms=atom_block(a,h,d,k)
        if len(atoms)>=3 and a in atoms:tuples.append((a,h,d,k))
    for a,h,d,k in tuples:
        atoms=atom_block(a,h,d,k)
        if len(atoms)<3 or a not in atoms:continue
        block=[g for g in atoms if g!=a];B=block[0];b=block[1]-B;K=len(block)-1
        rw=Rewrite(a,B,b,K);F=full_fibers(atoms,90)
        C=series_cap2(rw.weights,all_boxes(K,rw.shifts),90)
        J=series_cap2(rw.weights,all_boxes(K,rw.shifts,True),90)
        assert all(min(2,C[n]+(J[n]>0))==min(2,len(f)) for n,f in enumerate(F))
        unique_checks+=len(F)
        for N in range(2,min(max(atoms),12)+1):
            rw.extend(a,B,b,N)
            for n,f in enumerate(F):
                expected=components(f,N);got=rw.count(n)
                assert expected==got,(a,h,d,k,N,n,expected,got)
                comparisons+=1
            boxes=list(rw.term_boxes());W=rw.weights;L=lcm(*W)
            T=stability_bound(W,boxes)
            cap=series_cap2(W,boxes,90)
            assert all(cap[n]==min(2,rw.count(n)) for n in range(91))
            if T+L+2<=200000:
                seq=series_cap2(W,boxes,T+L+2)
                for n in range(T,T+min(L,3)):
                    assert seq[n]==seq[n+L]
                    period_checks+=1
        if max(atoms)<=15 and lcm(*rw.weights)<=3000:
            spec=spectrum(a,h,d,k)
            observed={next(N for N in range(max(atoms)+1) if components(f,N)==1)
                      for f in F if f}
            assert observed<=spec,(a,h,d,k,observed,spec)
            print('spectrum',a,h,d,k,sorted(spec),flush=True)
    print('full factorization component comparisons',comparisons)
    print('literal full-fiber uniqueness comparisons',unique_checks)
    print('period comparisons',period_checks)


if __name__=='__main__':selftest()
