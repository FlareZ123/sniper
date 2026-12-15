"""Finite diagnostics for the equal-list inverse theorem. No external dependencies."""
from itertools import combinations, product
from functools import reduce
from operator import or_
from random import Random

class Group:
    def __init__(self, moduli):
        self.mods = tuple(moduli)
        self.pts = list(product(*(range(q) for q in self.mods)))
        self.idx = {a:i for i,a in enumerate(self.pts)}
        self.N = len(self.pts)
        self.p = next(q for q in range(2,self.N+1) if self.N%q==0)
        self.add = [[self.idx[tuple((x+y)%q for x,y,q in zip(a,b,self.mods))]
                     for b in self.pts] for a in self.pts]
        self.neg = [self.idx[tuple(-x%q for x,q in zip(a,self.mods))] for a in self.pts]
        self.mask = (1<<self.N)-1
    def trans(self, a, bits):
        if len(self.mods)==1:
            return ((bits<<a)|(bits>>(self.N-a)))&self.mask
        row=self.add[a]; out=0
        while bits:
            z=bits&-bits; bits-=z
            out|=1<<row[z.bit_length()-1]
        return out
    def addsets(self, X, Y):
        out=0
        while X:
            z=X&-X; X-=z
            out|=self.trans(z.bit_length()-1,Y)
        return out
    def lin(self, a, d, k):
        out=[]
        for _ in range(k):
            out.append(a); a=self.add[a][d]
        return out
    def progression(self,A):
        S=set(A);m=len(A)
        return any(set(self.lin(a,self.add[b][self.neg[a]],m))==S
                   for a,b in product(A,repeat=2) if a!=b)
    def coset(self,A):
        if len(A)>self.p: return False
        a,b=A[:2];d=self.add[b][self.neg[a]]
        return self.lin(0,d,self.p+1)[-1]==0 and set(A)<=set(self.lin(a,d,self.p))
    def exception(self,A):
        m=len(A)
        if (m,self.p)==(6,11): template=(0,1,3,4,5,9)
        elif (m,self.p)==(8,17): template=(0,1,3,7,8,12,14,15)
        else: return False
        S=set(A)
        for a,b in product(A,repeat=2):
            if a==b:continue
            d=self.add[b][self.neg[a]]; orbit=self.lin(a,d,self.p+1)
            if orbit[-1]==a and {orbit[i] for i in template}==S:return True
        return False
    def restricted(self,A,h):
        out=0
        for t in combinations(A,h):
            v=0
            for a in t:v=self.add[v][a]
            out|=1<<v
        return out
    def parallelogram(self,A):
        if len(A)!=4: return False
        a,b,c,d=A
        return (self.add[a][b]==self.add[c][d] or self.add[a][c]==self.add[b][d]
                or self.add[a][d]==self.add[b][c])
    def literal(self,A,nmax):
        # DP by first and last letter. A bit represents a sum, independent of pair/triple formulas.
        m=len(A)
        D=[[1<<A[i] if i==j else 0 for j in range(m)] for i in range(m)]
        for n in range(2,nmax+1):
            E=[]
            for row in D:
                pre=[0];suf=[0]*(m+1)
                for x in row:pre.append(pre[-1]|x)
                for i in range(m-1,-1,-1):suf[i]=suf[i+1]|row[i]
                E.append([self.trans(a,pre[j]|suf[j+1]) for j,a in enumerate(A)])
            D=E
            yield n,reduce(or_,(x for row in D for x in row),0),reduce(or_,(x for i,row in enumerate(D) for j,x in enumerate(row) if i!=j),0)

def check(g,A,nmax):
    m=len(A);p=g.p
    B=g.restricted(A,2);D=g.restricted(A,3);Ab=sum(1<<a for a in A)
    ap=g.progression(A) if m>=2 else False
    co=g.coset(A) if m>=2 else False
    exc=g.exception(A)
    bb=[1]
    for i in range(nmax//2):bb.append(g.addsets(bb[-1],B))
    count=0
    for n,L,C in g.literal(A,nmax):
        k=n//2
        assert L==(bb[k] if n%2==0 else g.addsets(bb[k],Ab)),(g.mods,A,n,'L identity')
        assert C==(bb[k] if n%2==0 else g.addsets(bb[k-1],D)),(g.mods,A,n,'C identity')
        for cyc,S in ((False,L),(True,C)):
            T=n*(m-2)+(1 if n%2==0 else -2 if cyc else 2)
            target=min(p,T);s=S.bit_count()
            assert s>=target,(g.mods,A,n,cyc,s,target)
            if T<0: pred=False
            elif m==2: pred=True
            elif cyc and n==5 and m==3: pred=p>=3
            elif T<p:
                if n==2:pred=m==3 or g.parallelogram(A) or ap
                elif cyc and n==3:pred=m<=4 or ap or exc
                else:pred=ap
            elif n==2 or (cyc and n==3):
                if T==p: continue # exact-prime restricted boundary outside theorem
                pred=co # uses the separately proved strict saturated restricted inverse
            elif T==p:pred=ap or co
            else:pred=co
            assert (s==target)==pred,(g.mods,A,n,cyc,s,target,ap,co,exc,pred)
            count+=1
    return count

def main():
    rng=Random(140)
    cases=checks=0
    for p in (2,3,5,7,11,13,17):
        g=Group((p,))
        # All translated sets for p<=13, and all 8-sets for the F17 exception.
        ms=range(1,p+1) if p<=13 else (8,)
        for m in ms:
            for A in combinations(range(1,p),m-1):
                checks+=check(g,(0,)+A,8);cases+=1
        print('prime',p,'cumulative cases',cases,'checks',checks,flush=True)
    for moduli in ((4,),(9,),(25,),(49,),(2,2),(3,3),(5,5),(7,7),(11,11),(17,),(19,)):
        g=Group(moduli)
        sets=set()
        for _ in range(220):
            m=rng.randint(1,min(11,g.N)); sets.add(tuple(sorted(rng.sample(range(g.N),m))))
        for _ in range(50):
            a=rng.randrange(g.N);d=rng.randrange(1,g.N)
            sets.add(tuple(sorted(set(g.lin(a,d,rng.randint(2,min(10,g.N)))))))
            u=rng.randrange(1,g.N);sets.add(tuple(sorted({a,g.add[a][d],g.add[a][u],g.add[g.add[a][d]][u]})))
        if g.p==11:
            for a,d in [(0,1),(3,7)]:
                O=g.lin(a,d,11);sets.add(tuple(sorted(O[i] for i in (0,1,3,4,5,9))))
        for A in sets:checks+=check(g,A,9);cases+=1
        print('group',moduli,'cumulative cases',cases,'checks',checks,flush=True)
    print('PASS',cases,'sets',checks,'classification checks',flush=True)

if __name__=='__main__':main()
