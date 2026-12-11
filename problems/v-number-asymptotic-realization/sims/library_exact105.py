"""Exact finite-state envelope of row-independent coherent rank-label libraries.
Type entries: (name, alpha, capped v, reg, attainable reductions in capped v).
All arithmetic integral. See the accompanying proof of the finite excess bound.
"""
from collections import defaultdict

C=('C',3,3,3,(0,1))
H=('H',12,23,18,(0,1,2,3))
N=('N',15,27,21,(0,1,2,3,4))
P=('P',9,17,13,(0,1,2))
M=('M',7,13,11,(0,))
B=('B',6,8,6,(0,3))
W=('W',18,35,24,(0,1,2,3))


def rec_counts(slacks,limit,i=0):
    if i==len(slacks):
        yield ()
    else:
        l=slacks[i]
        for n in range(limit//l+1):
            for tail in rec_counts(slacks,limit-l*n,i+1):
                yield (n,)+tail


def block_options(lib,limit):
    hi=lib[-1]; h=hi[2]-hi[3]+1; c=hi[3]+1
    lo=lib[:-1]; L=[h*(x[3]+1)-c*(x[2]-x[3]+1) for x in lo]
    assert all(x>0 for x in L)
    opts={}; exact={}
    for counts in rec_counts(L,limit-h):
        if not any(counts):continue
        slack=sum(x*n for x,n in zip(L,counts))
        a=min(x[1] for x,n in zip(lo,counts) if n)
        n0=sum(counts); g0=sum(x[2]*n for x,n in zip(lo,counts))
        for p in range((limit-h-slack)//h+1):
            excess0=h*(1+p)+slack
            rmax=(limit-excess0)//c
            nmax=(rmax+a*(2*n0+2+p)-g0)//(hi[2]-2*a)
            for n in range(nmax+1):
                allc=counts+(n,); m=2*(n0+n)+2+p
                D=1+p+sum((x[3]+1)*k for x,k in zip(lib,allc))
                G=sum((x[2]-x[3]+1)*k for x,k in zip(lib,allc))
                delta=max(0,g0+n*hi[2]-a*m)
                E=excess0+c*delta
                if G-delta>0 and E<=limit:
                    assert E==h*D-c*(G-delta)
                    opts[(E,G-delta)]=(allc,p,delta)
                poss=1
                for x,k in zip(lib,allc):
                    for _ in range(k):
                        next_bits=0
                        for r in x[4]: next_bits |= poss << r
                        poss=next_bits & ((1 << (rmax+1))-1)
                for red in range(delta,rmax+1):
                    if poss>>red&1 and G-red>0:
                        E=excess0+c*red
                        assert E==h*D-c*(G-red)
                        exact[(E,G-red)]=(allc,p,red)
    return opts,exact,(h,c)


def combine(opts,limit):
    reach=[{} for _ in range(limit+1)];reach[0][0]=()
    by_e=defaultdict(list)
    for (e,g),w in opts.items():by_e[e].append((g,w))
    for e in range(limit+1):
        for e1,items in by_e.items():
            if e+e1>limit:continue
            for g0,w0 in list(reach[e].items()):
                for g1,w1 in items:
                    reach[e+e1].setdefault(g0+g1,w0+(w1,))
    return {(e,g):w for e,d in enumerate(reach) for g,w in d.items()}


def residue_cost(g,h,c):
    q,r=divmod(g,h)
    if h==7:
        if r==0: z=1
        elif r==1: z=5 if q==0 or 5<=q<=15 else 6
        elif r==2: z=8 if 4<=q<=13 else (10 if 1<=q<=3 else 9)
        elif r==3: z=13 if q==0 else (14 if q<=2 else (11 if q<=12 else 12))
        elif r==4: z=17 if q<=1 else (14 if q<=11 else 15)
        elif r==5: z=20 if q==0 else (17 if q<=9 else 18)
        else: z=20 if q<=8 else 21
    else:
        z=[1,6,9,9,13,16,16,20,23,23,26,26][r]
        if q==0: z=[1,5,8,8,12,15,15,19,22,22,26,26][r]
        if q==1 and r in (5,8,9): z={5:15,8:22,9:22}[r]
    return c*q+z


def solve(lib,limit):
    opts,exact,(h,c)=block_options(lib,limit)
    A=combine(opts,limit);X=combine(exact,limit)
    cutoff=max(max(g for e,g in A),max(g for e,g in X))+1
    def get(g,ex):
        R=X if ex else A;best=(10**9,None)
        for (e,g0),w in R.items():
            n=max(0,(g-g0+h-1)//h)
            if ex:
                red=g0+n*h-g
                if red<0 or (n==0 and red) or red>n*max(lib[-1][4]):continue
            else:red=0
            gg=g0+n*h-red
            D=(e+c*g0)//h+(c*n+1 if n else 0)
            if gg<g or h*D-c*g>limit:continue
            if D<best[0]:best=(D,(w,n,red,g0,e,gg))
        return best
    bad=[];values=[];details={}
    for g in range(1,cutoff+2*h):
        a=get(g,False);x=get(g,True)
        if a[0]!=x[0]:bad.append((g,a[0],x[0]))
        assert a[0]<10**9 and x[0]<10**9
        assert a[0]==residue_cost(g,h,c)
        values.append(a[0]);details[g]=a
    if len(lib)==3:
        assert not bad
        assert (len(opts),len(exact),len(A),len(X),cutoff)==(775,781,799,802,313)
    else:
        assert bad==[(2,8,9)]
        assert (len(opts),len(exact),len(A),len(X),cutoff)==(55,59,58,61,34)
    earliest=max([g for g in range(1,cutoff+h)
                  if values[g+h-1]!=values[g-1]+c],default=0)+1
    assert earliest==(107 if h==7 else 22)
    print('PASS library', [x[0] for x in lib], 'Emax',limit,
          'block opts',len(opts),len(exact),'states',len(A),len(X),
          'cutoff',cutoff,'period starts',earliest,'exact exceptions',bad)
    return details


if __name__=='__main__':
    allfield=solve([C,H,N],38)
    odd=solve([C,H,N,P,M,B,W],76)
    print('All-field G=13:',allfield[13])
    print('Odd G=21:',odd[21])
