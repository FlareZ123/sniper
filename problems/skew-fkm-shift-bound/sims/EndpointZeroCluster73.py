"""Exact diagnostics for arbitrary zero clusters, including both endpoints.
Imports the previously tested labelled-cut and pure-zero helpers. Adds grouped
bad-cut multinomial elimination and good-only mixed-polymer certificates.
"""
from ZeroClusterRibbon73 import (Label, F, fac, intervals, subsets, bits,
    polynomial_product, cube_vertices, adddiff, pure_zero, coordinates,
    literal_test, prod, comb, defaultdict, product)
import argparse


def word_polynomial(shifts):
    p=[1]
    for k in shifts:p=polynomial_product(p,[k,1])
    return p


def word_coordinates(shifts,B):
    p=[F(1)]
    for k in shifts:p=polynomial_product(p,[F(k),1-F(k,B)])
    return p


def vertical_polynomial(mask,m):
    p=[F(1)]
    for i,j in intervals(mask,m):
        for k in range(1,j-i):p=polynomial_product(p,[k,-1])
    return [F(0)]*mask.bit_count()+p


def add_poly(p,q,c=1):
    assert len(p)==len(q)
    for i,v in enumerate(q):p[i]+=c*v


def shift_transport(i,j,n,u,v,S,m):
    """Return M and an exact positive homogeneous certificate M*P-Q.
    P adds u,v detached zero rows; S is the selected set of local main cuts.
    The common factors (y)_i(y)_j are appended at the end.
    """
    h=u+v;s=len(S);r=n-h-1
    assert h>=s>=1 and r>=0
    low=list(range(1,r+1));positive=[k for k in range(1,n) if k not in S]
    high=positive[:r]
    assert all(a<=b<=a+s for a,b in zip(low,high))
    extra=list(range(i,i+u))+list(range(j,j+v))
    # Match the zero factors of P to distinct zero factors of Q.
    rest=[0]*s+positive[r:]
    pairs=list(zip(low,high))
    for a in sorted(extra):
        b=0 if a==0 else rest[0]
        assert b in rest
        rest.remove(b);pairs.append((a,b))
    assert not rest and len(pairs)==n-1
    P=[a for a,b in pairs];Q=[b for a,b in pairs]
    common=list(range(i))+list(range(j))
    M=1;words=[]
    for t,(a,b) in enumerate(pairs):
        if a==b:new=M
        elif t<r:
            assert a>0 and b>a
            new=(M*b+a-1)//a
        else:
            assert a>0
            new=(m+1)*M
        d=new-M;c=new*a-M*b
        assert d>=0 and 0<=c<=(m+1)*d
        if d:
            k,e=divmod(c,d);other=common+P[:t]+Q[t+1:]
            if d-e:words.append((d-e,other+[k]))
            if e:words.append((e,other+[k+1]))
        else:assert c==0
        M=new
    assert M<=(m+1)**(3*h)
    # Reconstruct the full polynomial without expanding any huge multiplicity.
    check=[F(0)]*m
    for c,w in words:
        assert len(w)==m-1 and 0<=min(w)<=max(w)<=m+1 and c>0
        add_poly(check,word_polynomial(w),c)
    expected=[M*x for x in word_polynomial(common+P)]
    add_poly(expected,word_polynomial(common+Q),-1)
    assert check==expected
    return M,words


def multinomial(N,i,j):return comb(N,i)*comb(N-i,j)


def grouped_bad(a,L,B):
    """Exact integral bad-sector payment plus good debt records and labels."""
    m=len(a);q=m-1;A=sum(a);N=A+m
    long=[i for i,x in enumerate(a) if x];left=long[0];right=m-1-long[-1]
    G=(1<<long[-1])-(1<<long[0])
    coeff={(i,j):multinomial(N,i,j) for i in range(left+1) for j in range(right+1)}
    budgets=defaultdict(int);good_debts=[];exact_positive=[];lab=defaultdict(lambda:defaultdict(F))
    for i,j in coeff:
        n=m-i-j
        for s in range(1<<(n-1)):
            S=[k for k in range(1,n) if s>>(k-1)&1]
            d=2**len(S)*coeff[i,j]
            shifts=list(range(i))+list(range(j))+[0]*len(S)+[k for k in range(1,n) if k not in S]
            if len(S)%2==0:
                if S:exact_positive.append((d,shifts))
                continue
            chosen=s<<i
            if chosen&G:
                dest=chosen|(1<<(i-1) if i else 0)|(1<<(m-j-1) if j else 0)
                norm=F(2**len(S)*L**m,fac(i)*fac(j)*prod(A+h for h in range(1,n+1)))
                good_debts.append((dest,norm,d,shifts))
                # Assign reversed local factors in the detached zero chains.
                factors={}
                if i:
                    factors[i-1]=0
                    for t in range(1,i):factors[t-1]=i-t
                if j:
                    factors[m-j-1]=0
                    for t in range(1,j):factors[m-j+t-1]=j-t
                for h in range(1,n):factors[i+h-1]=0 if h in S else h
                assert len(factors)==q and sorted(factors.values())==sorted(shifts)
                assert sum(1<<b for b,k in factors.items() if not k)==dest
                for e in subsets(((1<<q)-1)^dest):
                    D=dest|e;v=norm
                    for b,k in factors.items():
                        if k:v*=1-F(k,B) if D>>b&1 else k
                    assert v>=0
                    lab[D][dest]+=v
            else:
                u=max((h for h in S if i+h<=left),default=0)
                v=max((n-h for h in S if i+h>=m-right),default=0)
                assert u+v>=len(S)>0 and i+u<=left and j+v<=right
                M,words=shift_transport(i,j,n,u,v,S,m)
                budgets[i+u,j+v]+=d*M
                exact_positive.extend((d*c,w) for c,w in words)
    for (i,j),M in coeff.items():
        assert budgets[i,j]<M
        exact_positive.append((M-budgets[i,j],list(range(i))+list(range(j))+list(range(1,m-i-j))))
    # Independently compare every original bad mask with the regrouped exact
    # positive vertical words, less the good debts (before horizontal transport).
    original=[F(0)]*m
    for c in range(1<<q):
        if c&G:continue
        M=1;remaining=N;main=0
        for i,j in intervals(c,m):
            if sum(a[i:j]):main+=1
            else:M*=comb(remaining,j-i);remaining-=j-i
        assert main==1
        add_poly(original,vertical_polynomial(c,m),M)
    actual=[F(0)]*m
    for c,w in exact_positive:add_poly(actual,word_polynomial(w),c)
    for dest,norm,c,w in good_debts:add_poly(actual,word_polynomial(w),-c)
    assert original==actual
    # Independent labelled coordinate check for the good debts.
    exact=[defaultdict(F) for _ in range(m)]
    for dest,norm,c,w in good_debts:
        for r,v in enumerate(word_coordinates(w,B)):exact[r][dest]+=norm*v
    got=[defaultdict(F) for _ in range(m)]
    for D,ds in lab.items():
        for dest,v in ds.items():got[D.bit_count()][dest]+=v
    for r in range(m):assert all(exact[r][d]==got[r][d] for d in set(exact[r])|set(got[r]))
    return G,good_debts,lab,len(exact_positive)


class EndLabel(Label):
    def __init__(self,a,D,L,B,G):
        super().__init__(a,D,L,B)
        self.G=G
        reg=[i for i,x in enumerate(self.reg) if x]
        self.first,self.last=reg[0],reg[-1]
        assert self.first<self.last and D&G

    def forbidden(self,i,j):return i<=self.first and j>self.last

    def scalar(self,atoms):
        z=[F(1)];h=0
        for j,aj in enumerate(atoms,1):
            a,b,kind,_,_=aj
            if kind=='z':
                if j==1 or atoms[j-2][2]!='z':h=j-1
                val=F(0)
                for i in range(h,j):
                    ai=atoms[i][0];ratio=self.om[ai,b]/prod(self.om[x,y] for x,y,*_ in atoms[i:j])
                    val+=(-1)**(j-i-1)*ratio*z[i]
            else:
                val=z[j-1]
                if j>=2:
                    ai,bi,ki,*_=atoms[j-2]
                    if ki==kind=='o' and b-a==1 and not self.forbidden(ai,b):
                        edge=self.om[ai,b]/(self.om[ai,bi]*self.om[a,b])
                        assert edge<=self.reserve(atoms[j-2])*(1-self.reserve(aj))-F(1,200*self.H**2)
                        val-=edge*z[j-2]
            for i in range(j-2,-1,-1):
                part=atoms[i:j]
                if any(y-x!=1 or k not in ('o','z') for x,y,k,*_ in part):break
                ai=part[0][0]
                if self.forbidden(ai,b):continue
                if len(part)%2==0 and any(x[2]=='z' for x in part) and any(x[2]=='o' for x in part):
                    ratio=self.om[ai,b]/prod(self.om[x,y] for x,y,*_ in part)
                    val-=ratio*z[i]
            assert val>0
            if kind=='z':
                k=tuple(self.ks[x] for x,y,*_ in atoms[h:j]);zz=pure_zero(k,self.B)
                assert zz*z[h]/2<=val<=zz*z[h]
                assert val>=z[j-1]*F(1,4*self.m)**self.rows[a,b]
            else:assert val>=self.reserve(aj)*z[j-1]
            z.append(val)
        return z[-1]

    def expansion(self,debts):
        grouped=defaultdict(F)
        for c in range(1,1<<(self.n-1)):
            orig=sum(b for j,b in enumerate(self.cuts) if c>>j&1)
            if not orig&self.G:continue
            blocks=intervals(c,self.n);assert not any(self.forbidden(i,j) for i,j in blocks)
            coeff=prod(self.om[i,j] for i,j in blocks)
            for choices in product(*(self.block(i,j) for i,j in blocks)):
                key=tuple(atom for _,ats in choices for atom in ats)
                grouped[key]+=coeff*prod(s for s,_ in choices)
        out=defaultdict(F)
        for atoms,coeff in grouped.items():
            direct=prod(self.om[i,j] for i,j,*_ in atoms);segment=[];ratio=F(1)
            for atom in atoms:
                if atom[2]=='p':ratio*=self.scalar(segment);segment=[]
                else:segment.append(atom)
            ratio*=self.scalar(segment)
            assert coeff==direct*ratio>0
            base=sum(self.cuts[j-1] for i,j,*_ in atoms[:-1])|sum(b for i,j,k,b,s in atoms)
            sel=tuple(s for i,j,k,b,s in atoms if s)
            assert base&self.G and (base|sum(sel)) & self.D == base|sum(sel)
            out[base,sel]+=coeff
        # Check the sharper endpoint/core comparison when no internal zero groups.
        if all(self.reg[self.first:self.last+1]):
            fine_atoms=tuple((i,i+1,'o' if x else 'z',0,0) for i,x in enumerate(self.reg))
            z=self.scalar(fine_atoms)
            baseline=pure_zero(tuple(self.ks[:self.first]),self.B)*pure_zero(tuple(self.ks[self.last+1:]),self.B)*self.scalar(fine_atoms[self.first:self.last+1])
            assert z>=F(99,100)*baseline
        for c,v in debts.items():
            assert c&self.G and c&self.D==c
            adddiff(out,c,self.D,v);out[self.D,()]-=v
        assert out[self.D,()]>self.fine*F(1,16*(4*self.m)**self.m)
        good=[c for c in subsets(self.D) if c&self.G]
        share=out[self.D,()]/len(good);out[self.D,()]=F(0)
        for c in good:out[c,()]+=share;adddiff(out,c,self.D,share)
        return out


def certificate(a,L,round_integer=False):
    m=len(a);q=m-1;B=L
    assert m>=4 and any(a) and all(x==0 or x>=L for x in a)
    G,debts,lab,positive_count=grouped_bad(a,L,B)
    long=[i for i,x in enumerate(a) if x];rep=sum(1<<i for i in long[:-1]);gaps=[(1<<j)-(1<<i) for i,j in zip(long,long[1:])]
    def eff(mask):return sum(1<<i for i,g in zip(long,gaps) if mask&g)
    assert all(bool(c&G)==bool(eff(c)) for c in range(1<<q))
    if not G:
        assert not debts and not lab
        print('PASS all-bad exact integer transport',m,long,'records',positive_count,flush=True)
        return
    w={c:F(L**m,prod(prod(sum(a[i:j])+h for h in range(1,j-i+1)) for i,j in intervals(c,m))) for c in range(1<<q) if c&G}
    out=[defaultdict(F) for _ in range(m)]
    for D in range(1,1<<q):
        if D&G:
            for key,z in EndLabel(a,D,L,B,G).expansion(lab[D]).items():out[D.bit_count()][key]+=z
    eps=F(1,16*(8*m)**m);gamma=eps/2**(q+2)
    target=[defaultdict(F) for _ in range(m)]
    for c in w:
        p,_=coordinates(c,m,B)
        for r in range(m):target[r][eff(c)]+=w[c]*p[r]
    for c,norm,_,shifts in debts:
        for r,v in enumerate(word_coordinates(shifts,B)):target[r][eff(c)]-=norm*v
    K=0
    for r in range(1,m):
        actual=defaultdict(F)
        for (c,sel),z in out[r].items():
            assert z>=0 and c&G and (c|sum(sel)).bit_count()<=r
            blocks=[(1<<(j-1))-(1<<i) for i,j in intervals(c,m)]
            ids=[next(i for i,b in enumerate(blocks) if d&~b==0) for d in sel]
            assert len(ids)==len(set(ids)) and len(sel)==len(set(sel))
            for D,s in cube_vertices(c,sel):actual[eff(D)]+=s*z
        assert all(actual[e]==target[r][e] for e in set(actual)|set(target[r]))
        for e in subsets(rep):
            if e and e.bit_count()<=r:
                reserve=sum(out[r].pop((c,()),F(0)) for c in w if eff(c)==e)
                assert reserve>eps*w[e]
                cost=gamma*w[e]*sum(comb(q-s,r-s)*F(B-1,B)**(r-s) for s in range(e.bit_count(),r+1))
                out[r][e,()]=reserve-cost;assert out[r][e,()]>0
        K+=len(out[r])
    assert K<=(100*m)**(10*m)
    assert (K*(4*B)**q*gamma.denominator).bit_length()<L
    if round_integer:
        A=sum(a);T=F(fac(A+m),L**m)
        mu={c:prod(fac(sum(a[i:j])) for i,j in intervals(c,m)) for c in w}
        residual={e:[0]*m for e in subsets(rep) if e}
        for c in w:
            p,_=coordinates(c,m,1);e=eff(c);assert mu[c]==mu[e]
            for r in range(m):
                x=T*w[c]*p[r]/mu[c];assert x.denominator==1
                residual[e][r]+=int(x)
        for c,norm,coef,shifts in debts:
            e=eff(c);assert mu[c]==mu[e]
            for r,v in enumerate(word_coordinates(shifts,1)):
                x=T*norm*v/mu[c];assert x.denominator==1
                residual[e][r]-=int(x)
        for r in range(1,m):
            for (c,sel),z in out[r].items():
                mult=(T*z/(mu[c]*B**(q-r))).__floor__()
                for D,sign in cube_vertices(c,sel):
                    e=eff(D);assert mu[c]%mu[e]==0
                    for s in range(r,m):residual[e][s]-=mult*sign*(mu[c]//mu[e])*comb(q-r,s-r)*B**(q-s)*(-(B-1))**(s-r)
        assert all(min(xs)>=0 and not any(xs[:e.bit_count()]) for e,xs in residual.items())
    print('PASS endpoint zero-cluster certificate',m,'positive rows',long,'L',L,'bad records',positive_count,'good records',K,'rounding',round_integer,flush=True)


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--max-rows',type=int,default=8);args=ap.parse_args()
    count=0
    for m in range(4,args.max_rows+1):
        L=10**9*max(8,m)**2*m*m
        patterns={tuple(int(i in ps) for i in range(m)) for ps in ({0},{m//2},{m-1},{1,m-1},{0,m-2},{1,m-2},{m//2-1,m//2},{1,2,m-2},{1,m//2,m-2})}
        if m>=7:patterns.add(tuple(int(i in (1,m-2)) for i in range(m)))
        for pattern in sorted(patterns):
            certificate([L*x for x in pattern],L)
            certificate([L*(1+10**i)*x for i,x in enumerate(pattern)],L)
            literal_test([3*x for x in pattern]);count+=2
            if m<=5 and sum(pattern)==2:certificate([6000*x for x in pattern],6000,True)
    print('PASS all endpoint zero-cluster tests',count,'large-scale profiles',flush=True)

if __name__=='__main__':main()
