#!/usr/bin/env python3
"""Exact return partition and finite substitution induction for Cloitre Q5.
Uses Q(sqrt(r)), never floating-point arithmetic for decisions.
For large Pell units, the finite morphism chain is the compact output;
optional expansion may consume substantial memory.
"""
from fractions import Fraction as F
from functools import total_ordering
from math import gcd,isqrt,lcm
from bisect import bisect_right
import argparse,json

R=3
@total_ordering
class Q:
    __slots__=('p','q')
    def __init__(self,p=0,q=0):
        self.p,self.q=F(p),F(q)
    @staticmethod
    def cast(v):return v if isinstance(v,Q) else Q(v)
    def __add__(self,v):
        v=Q.cast(v);return Q(self.p+v.p,self.q+v.q)
    __radd__=__add__
    def __neg__(self):return Q(-self.p,-self.q)
    def __sub__(self,v):return self+-Q.cast(v)
    def __rsub__(self,v):return Q.cast(v)+-self
    def __mul__(self,v):
        v=Q.cast(v);return Q(self.p*v.p+R*self.q*v.q,self.p*v.q+self.q*v.p)
    __rmul__=__mul__
    def __truediv__(self,v):
        v=Q.cast(v);den=v.p*v.p-R*v.q*v.q
        if not den:raise ZeroDivisionError
        z=self*Q(v.p,-v.q);return Q(z.p/den,z.q/den)
    def __rtruediv__(self,v):return Q.cast(v)/self
    def sign(self):
        p,q=self.p,self.q
        if not p:return (q>0)-(q<0)
        if not q:return (p>0)-(p<0)
        if p>0 and q>0:return 1
        if p<0 and q<0:return -1
        v=p*p-R*q*q
        return ((v>0)-(v<0))*(1 if p>0 else -1)
    def __eq__(self,v):
        v=Q.cast(v);return self.p==v.p and self.q==v.q
    def __lt__(self,v):return (self-v).sign()<0
    def __hash__(self):return hash((self.p,self.q))
    def __floor__(self):
        h=lcm(self.p.denominator,self.q.denominator)
        p=int(self.p*h);q=int(self.q*h);z=isqrt(R*q*q)
        if q<0:z=-z-(z*z!=R*q*q)
        return (p+z)//h
    def frac(self):return self-self.__floor__()
    def __repr__(self):return f'({self.p};{self.q})'
    def __float__(self):return float(self.p)+float(self.q)*R**0.5
    def norm(self):return self.p*self.p-R*self.q*self.q
    def pair(self):return [str(self.p),str(self.q)]


def merge(intervals):
    out=[]
    for a,b in sorted(intervals):
        if a>=b:continue
        if out and a<=out[-1][1]:out[-1]=(out[-1][0],max(out[-1][1],b))
        else:out.append((a,b))
    return out


def rotate(intervals,s):
    out=[]
    for a,b in intervals:
        x=(a+s).frac();y=x+b-a
        if y<=1:out.append((x,y))
        else:out.extend(((x,Q(1)),(Q(0),y-1)))
    return merge(out)


def intersect(A,B):
    out=[];i=j=0
    while i<len(A) and j<len(B):
        a,b=A[i];c,d=B[j];l=max(a,c);h=min(b,d)
        if l<h:out.append((l,h))
        if b<=d:i+=1
        if d<=b:j+=1
    return out


def subtract(A,B):
    out=[];j=0
    for a,b in A:
        while j<len(B) and B[j][1]<=a:j+=1
        x=a;k=j
        while k<len(B) and B[k][0]<b:
            l,h=B[k]
            if x<l:out.append((x,min(l,b)))
            x=max(x,h)
            if x>=b:break
            k+=1
        if x<b:out.append((x,b))
    return out


def length(I):return sum((b-a for a,b in I),Q())
def inside(x,I):return any(a<=x<b for a,b in I)


def defect_data(r):
    c=Q(0,F(1,r));points=sorted((j*c).frac() for j in range(r));assert points[0]==0
    def phi(x):return sum(((x-j*c).frac() for j in range(r)),Q())
    V=[phi(x) for x in points];K=min([phi(1-c)]+[v for x,v in zip(points,V) if x>=1-c])
    d=(Q(F(r+1,2))+c*K)/(1+Q(0,1))
    J=merge((x,min(y,x+(K-v)/r)) for x,y,v in zip(points,points[1:]+[Q(1)],V) if v<K)
    assert J and all(0<=a<b<=1-c for a,b in J)
    return c,d,K,J


def gaps(J,c):
    remaining=J[:];out={};k=0
    while remaining:
        k+=1;pre=rotate(J,-k*c)
        hit=intersect(remaining,pre)
        if hit:out[k]=hit
        remaining=subtract(remaining,pre)
    assert sum((length(v) for v in out.values()),Q())==length(J)
    # Kac identity, exact in the quadratic field.
    assert sum((k*length(v) for k,v in out.items()),Q())==1
    return out


def induced_step(a,b,cuts):
    L=a+b;L1=max(a,b)
    if a<b:a1,b1=a,b-a
    else:a1,b1=a-b,b
    assert a1>0 and b1>0 and a1+b1==L1
    new=sorted(set([Q(0),b1,L1]+[x if x<L1 else x-a for x in cuts[1:-1]]))
    assert new[0]==0 and new[-1]==L1
    def T(x):return x+a if x<b else x-b
    sigma=[]
    for lo,hi in zip(new,new[1:]):
        x=(lo+hi)/2;y=T(x);w=[bisect_right(cuts,x)-1]
        if y>=L1:w.append(bisect_right(cuts,y)-1);y=T(y)
        assert y==(x+a1 if x<b1 else x-b1)
        sigma.append(w)
    return a1,b1,new,sigma


def compose(chain,budget):
    if not chain:raise ValueError('empty chain')
    words=[list(w) for w in chain[-1]]
    for sigma in reversed(chain[:-1]):
        n=sum(sum(len(sigma[x]) for x in w) for w in words)
        if n>budget:return None
        words=[[x for j in w for x in sigma[j]] for w in words]
    return words


def induce(J,c,budget):
    anchor=(J[0][0]+J[0][1])/2
    J0=rotate(J,-anchor);assert J0[0][0]==0
    a,b=c,1-c;cuts=sorted(set([Q(0),b,Q(1)]+[x for I in J0 for x in I]))
    labels=[inside((x+y)/2,J0) for x,y in zip(cuts,cuts[1:])]
    initial=cuts[:];seen={};chain=[];stage=0
    while True:
        L=a+b;key=(a/L,tuple(x/L for x in cuts))
        if L<=J0[0][1]:
            if key in seen:
                n1,L1=seen[key];break
            seen[key]=(stage,L)
        a,b,cuts,sigma=induced_step(a,b,cuts);chain.append(sigma);stage+=1
    n2=stage;scale=L/L1
    assert 0<scale<1 and scale.norm()==1
    sigma=compose(chain[n1:n2],budget)
    # The initial tower expansion, with defect membership on each letter.
    base=compose(chain[:n1],budget) if n1 else [[i] for i in range(len(initial)-1)]
    g=None
    if base is not None:
        g=[]
        for w in base:
            pos=[i for i,x in enumerate(w) if labels[x]]+[len(w)]
            assert pos[0]==0
            g.append([y-x for x,y in zip(pos,pos[1:])])
    if sigma is not None:
        assert len(sigma)==len(cuts)-1
        lens=[len(w) for w in sigma]
        # Prove primitivity for expanded small examples by graph powers.
        A=len(sigma);reach=[set(w) for w in sigma]
        for k in range(A*A+1):
            if all(len(x)==A for x in reach):break
            reach=[set().union(*(reach[j] for j in w)) for w in sigma]
        else:raise AssertionError('not primitive')
    else:lens=None
    return dict(anchor=anchor.pair(),first=n1,second=n2,scale=scale.pair(),
                alphabet=len(cuts)-1,base_gap_words=g,period_words=sigma,
                period_lengths=lens,initial_labels=labels,chain=chain)


def gap_substitution(sigma,g,budget):
    """Produce a positive substitution on decorated gap occurrences.
    Partition a sufficiently high power at whole base-letter boundaries.
    The compact induction chain remains valid if the optional expansion is large.
    """
    if sigma is None or g is None:return None
    A=len(sigma);power=[w[:] for w in sigma];m=1
    while not all(len(set(w))==A for w in power):
        if sum(sum(len(sigma[x]) for x in w) for w in power)>budget:return None
        power=[[x for j in w for x in sigma[j]] for w in power];m+=1
    q=0;outer=[[i] for i in range(A)];L=max(map(len,g))
    while min(map(len,outer))<L:
        if sum(sum(len(sigma[x]) for x in w) for w in outer)>budget:return None
        outer=[[x for j in w for x in sigma[j]] for w in outer];q+=1
    total=sum(sum(sum(len(g[x]) for x in power[j]) for j in w) for w in outer)
    if total>budget:return None
    offsets=[0]
    for w in g:offsets.append(offsets[-1]+len(w))
    def decorated(w):return [i for a in w for i in range(offsets[a],offsets[a+1])]
    refined=[]
    for a,w in enumerate(outer):
        count=len(g[a]);parts=[[j] for j in w[:count-1]]+[w[count-1:]]
        for part in parts:
            u=decorated([x for j in part for x in power[j]])
            assert len(set(u))==offsets[-1]
            refined.append(u)
    return dict(power=m+q,letters=offsets[-1],words=refined,coding=[x for w in g for x in w])

def direct3(c,J,gap_parts):
    assert J==[(2*c-1,c-Q(F(1,3)))]
    assert list(gap_parts)==[7,12,19]
    eta=2-Q(0,1);l=length(J);lo=J[0][0]
    A=[(lo,lo+2*eta*l)];B=[(lo+2*eta*l,lo+3*eta*l)];C=[(lo+3*eta*l,lo+l)]
    assert gap_parts=={7:A,12:C,19:B}
    tr={7:1-2*eta,19:1-5*eta,12:-3*eta}
    domains={7:(Q(0),2*eta),19:(2*eta,3*eta),12:(3*eta,Q(1))}
    subst={7:[19,7],19:[19,7,12,7,7,12,7],12:[19,7,12,7]}
    for v,(lo,hi) in domains.items():
        x,y=2*eta+eta*lo,2*eta+eta*hi
        for i,k in enumerate(subst[v]):
            L,H=domains[k];assert L<=x<y<=H
            if i:assert y<=2*eta or x>=3*eta
            x+=tr[k];y+=tr[k]
        assert 2*eta<=x<y<=3*eta
        assert (x,y)==(2*eta+eta*(lo+tr[v]),2*eta+eta*(hi+tr[v]))
    return subst


def main():
    global R
    p=argparse.ArgumentParser();p.add_argument('orders',type=int,nargs='*',default=[3,5,6,7,8,10,11,12]);p.add_argument('--budget',type=int,default=200000);p.add_argument('--json',action='store_true');args=p.parse_args()
    for r in args.orders:
        R=r
        if r<2 or isqrt(r)**2==r:raise ValueError('nonsquare r>=2 required')
        c,d,K,J=defect_data(r);G=gaps(J,c);I=induce(J,c,args.budget)
        result=dict(r=r,shift=d.pair(),density=length(J).pair(),components=len(J),
                    gaps={k:(length(v)/length(J)).pair() for k,v in G.items()},induction=I)
        result['refined_gap_substitution']=gap_substitution(I['period_words'],I['base_gap_words'],args.budget)
        if r==3:result['direct_substitution']=direct3(c,J,G)
        if args.json:print(json.dumps(result,separators=(',',':')))
        else:print(r,'components',len(J),'gap alphabet',list(G),'induction',I['first'],I['second'],'alphabet',I['alphabet'],'scale',I['scale'],'period lengths',I['period_lengths'],'refined letters',None if result['refined_gap_substitution'] is None else result['refined_gap_substitution']['letters'])
if __name__=='__main__':main()
