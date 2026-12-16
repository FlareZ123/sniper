"""Exact A40 invariant-three common-transport witness and relative-orbit exclusion.
Python 3 only; run with --census for the full exhaustive alignment proof.
"""
from collections import Counter, defaultdict
from itertools import product
import sys
from invariant_three_row_agent40 import xs, dot, mv, span, rank, ann, ff, transpose, stack, unpack4


def basis(a):
    b=[];s={0}
    for x in sorted(a):
        if x not in s: b.append(x);s|={x^y for y in s}
    return b

M=[51382,17256,11084,56935,10669]
T0,T1=[0,23,30],[27,4,11]
A0,A1,A2=[ann(t,5) for t in (T0,T1,[x^y for x,y in zip(T0,T1)])]
Drep=[3,4,9,17,96,161,256,544]
ROWS=[[1,2,4,8,15,3,13,12],[15,3,13,11,13,0,8,2],[11,13,15,14,14,11,1,9]]
UB=[31456,11419,45,90,145,263,526,1041,2055,4110]
DB=[0,0,4073,4038,3961,4048,4016,3916,3970,3950]
BB=[334,563,1095,2281]


def kmap(k,p): return sum(dot(k,mv(unpack4(m),p))<<i for i,m in enumerate(M))
K=[[kmap(k,p) for p in (1,2,4,8)] for k in range(16)]
LAM={p:next(iter(ann([mv(k,p) for k in K],5)-{0})) for p in range(1,16)}
Wker={w:next(p for p in range(1,16) if not mv([mv(BB,w)>>(3*j)&7 for j in range(4)],p)) for w in range(1,16)}
AT=transpose([ff(1<<j,24,5,37) for j in range(5)],5)
BT=transpose([ff(1<<j,9,5,37) for j in range(5)],5)
T=[stack([AT[j],BT[j],1<<j]) for j in range(5)]
CONV={mv(T,i)^mv(Drep,j):j for i in range(32) for j in range(256)}
F=[[x<<5 for x in transpose([mv(row,z) for row in ROWS],4)] for z in range(256)]


def verify_joint():
    assert len(CONV)==8192 and all(not dot(v,stack(T0)) and not dot(v,stack(T1)) for v in CONV)
    U=[{CONV[stack([l if x>>j&1 else 0 for j in range(3)])] for l in range(1,32) if not dot(l,mv(T0,x)) and not dot(l,mv(T1,x))} for x in range(1,8)]
    forb=set.union(*U);assert len(forb)==57
    assert len({tuple(f) for f in F})==256
    assert all(rank(F[z])>=(3 if z in forb else 2) for z in range(1,256))
    assert len(span(UB))==1024 and all(not dot(t,v) for t in UB for v in T)
    assert UB[:2]==[stack(T0),stack(T1)] and DB[:2]==[0,0]
    ft=[sum((x>>5)<<(3*j) for j,x in enumerate(F[1<<i])) for i in range(8)]
    assert len(span(BB))==16 and all(not dot(b,f) for b in BB for f in ft)
    assert all(rank([b>>(3*j)&7 for j in range(4)])==3 for b in span(BB)-{0})
    assert all(dot(DB[i],ft[j])==dot(UB[i],Drep[j]) for i in range(10) for j in range(8))
    # Joint local W, C_H with actual transported B (not the earlier GF16 example).
    tr=[4,3,6,14];S=[[4,4,27,10],[14,24,28,7]]
    D=[[27,15,18,2],[27,29,16,13],[1,2,22,23],[14,11,2,22]]
    Bcols=[[b>>(3*j)&7 for j in range(4)] for b in BB]
    def wmap(w,p):
        k,d=w&15,w>>4
        return kmap(k,mv(tr,p))^mv([mv(t,p) for t in D],d)^(mv([mv(t,p) for t in Bcols],d)<<5)
    W=[[wmap(w,p) for p in (1,2,4,8)] for w in range(256)]
    assert all(rank(w)==4 for w in W[1:])
    for p in range(1,16): assert len({wmap(w,p) for w in range(256)})==256
    wi={wmap(w,1):w for w in range(256)};ops=[[wmap(wi[v],p) for v in range(256)] for p in (2,4,8)]
    for v in range(1,256):
        b=[v];ss={0,v}
        for x in b:
            for op in ops:
                u=op[x]
                if u not in ss: b.append(u);ss|={u^z for z in ss}
            if len(ss)==256:break
        assert len(ss)==256
    Hwords=[];hist=Counter()
    for i,w in product(range(4),range(256)):
        top=[mv([T0[j],T1[j]],i) for j in range(3)]
        bot=[mv([S[0][j],S[1][j]],i)^W[w][j] for j in range(4)]
        rr=rank(top+bot);assert (rr>=5) if i else (rr==(4 if w else 0));hist[rr]+=1
        if w<16: Hwords.append(top+bot);assert rr==(5 if i else (4 if w else 0))
    assert hist=={0:1,4:255,5:92,6:340,7:336}
    assert all(not xs(dot(a,b) for a,b in zip(f,W[w])) for f in F for w in (1,2,4,8,16,32,64,128))
    witnesses={29:[157,93,29,32],30:[192,94,96,32]};used=set()
    for l in range(1,32):
        Z=[g for g in range(128) if all(not dot(l,mv(c,g)) for c in Hwords)]
        Pi={g>>3 for g in Z};u=[CONV[stack([l if x>>j&1 else 0 for j in range(3)])] for x in range(8) if not dot(l,mv(T0,x)) and not dot(l,mv(T1,x))]
        if len(Pi)==1:continue
        assert len(Pi)==2 and len(u)==2
        p=next(iter(Pi-{0}));s=witnesses[l];used.add(l)
        assert [x&31 for x in s]==[l if p>>j&1 else 0 for j in range(4)]
        assert all(not xs(dot(a,b) for a,b in zip(s,W[w])) for w in (1,2,4,8,16,32,64,128))
        assert all(rank([a^b for a,b in zip(s,F[v])])==4 for v in u)
    assert used==set(witnesses)
    print('joint local W, C_H, common transport and all rank-one affine extensions PASS')


def matmask(l,p): return sum(1<<(5*j+i) for j in range(4) if p>>j&1 for i in range(5) if l>>i&1)
def multmask(m,param): return sum(m<<(20*i) for i in range(14) if param>>i&1)


class Aff:
    def __init__(self): self.p={};self.mask=0;self.bad=False
    def insert(self,m,v):
        while m:
            i=m.bit_length()-1
            if i not in self.p:self.p[i]=(m,v);self.mask|=1<<i;return True
            a,b=self.p[i];m^=a;v^=b
        if v:self.bad=True
        return False
    def reduce(self,m,v=0):
        while m&self.mask:
            i=(m&self.mask).bit_length()-1;a,b=self.p[i];m^=a;v^=b
        return m,v


RANK1={0}|{sum((q if v>>i&1 else 0)<<(3*i) for i in range(3)) for q in range(1,8) for v in range(1,8)}
PRE={}


def prep(A,D,th):
    key=A,D,th
    if key in PRE:return PRE[key]
    la=basis(A);pb=basis(D);nr=len(la);nc=len(pb)
    code={sum(sum(dot(l,mv(k,p))<<j for j,l in enumerate(la))<<(nr*i) for i,p in enumerate(pb)) for k in K}
    ab=basis(ann(code,nr*nc));syn=lambda v:sum(dot(z,v)<<j for j,z in enumerate(ab))
    allowed=tuple(sorted(set(range(1<<len(ab)))-({0} if th==1 else {syn(v) for v in RANK1})))
    masks=[xs(matmask(l,p) for j,p in enumerate(pb) for i,l in enumerate(la) if m>>(nr*j+i)&1) for m in ab]
    PRE[key]=(masks,allowed);return PRE[key]


def add_hull(aff,ms,allowed):
    if not allowed:aff.bad=True;return False
    first=allowed[0];diff={x^first for x in allowed};change=False
    for a in basis(ann(diff,len(ms))):change|=aff.insert(mv(ms,a),dot(a,first))
    return change


def relations(aff,ms):
    piv={};rels=[]
    for i,m in enumerate(ms):
        a,v=aff.reduce(m);combo=1<<i
        while a:
            j=a.bit_length()-1
            if j not in piv:piv[j]=(a,v,combo);break
            b,w,c=piv[j];a^=b;v^=w;combo^=c
        else:rels.append((combo,v))
    return rels


def propagate(aff,ms,allowed,th):
    rel=relations(aff,ms);n=len(ms)
    if th==1:
        if any(v for a,v in rel):return False # zero unattainable
        dim=n-len(rel)
        if dim==0:aff.bad=True;return False
        if dim>=2:return False
        q=next(x for x in range(1,1<<n) if all(not dot(a,x) for a,v in rel))
        return aff.insert(ms[(q&-q).bit_length()-1],1)
    return add_hull(aff,ms,[x for x in allowed if all(dot(a,x)==v for a,v in rel)])


def closure(aff,cases):
    while True:
        ch=False
        for ms,allowed,th in cases:
            ch|=propagate(aff,ms,allowed,th)
            if aff.bad:return False
        if not ch:return True


def census():
    # Generate every sensitive (top,projected-bottom) parameter and the fixed dimension witness.
    cases=[];critical=[];Ecrit={0,4,11,15,16,20,27,31};acrit=10;Pcrit=ann([acrit],4)
    for i in range(1,1024):
        t=mv(UB,i);tc=[t>>(5*j)&31 for j in range(3)];r=rank(tc)
        for w in range(16):
            dp=mv(DB,i)^mv(BB,w);dc=[dp>>(3*j)&7 for j in range(4)];s=rank(dc)
            if set(tc)<=Ecrit and all(not mv(dc,p) for p in Pcrit):critical.append((i,w))
            if r+s>=5 or s==0:continue
            cases.append((i+(w<<10),tuple(sorted(ann(tc,5))),tuple(sorted(ann(transpose(dc,3),4))),5-r-s))
    assert len(critical)==7 and Counter(c[3] for c in cases)=={1:1764,2:42}
    cases.sort(key=lambda c:-c[3])
    # All H dual alignments compatible with the mandatory row singularities.
    S={l for l in range(1,32) if rank([sum(dot(l,k[j])<<j for j in range(4)) for k in K])==3}
    assert len(S)==15 and len(set(LAM.values()))==15
    u=basis(A1);v=[next(w for w in A0 if w^x in A2) for x in u];v.append(next(w for w in A0 if w not in span(v)))
    iv={mv(v+u,x):x for x in range(32)};H=[]
    for v1,v2,v3 in product(sorted(S),repeat=3):
        A=span([v1,v2,v3])
        if len(A)!=8 or not A-{0}<=S:continue
        for u1,u2 in product(sorted(S-A),repeat=2):
            B=span([u1,u2]);C=span([v1^u1,v2^u2])
            if len(B)!=4 or A&B!={0} or not B-{0}<=S or not C-{0}<=S:continue
            q=[v1,v2,v3,u1,u2];H.append(tuple(mv(q,iv[x]) for x in range(32)))
    assert len(H)==len(set(H))==96
    groups=defaultdict(list)
    for tr in product(range(1,16),repeat=4):
        if rank(tr)!=4:continue
        pm=tuple(mv(tr,p) for p in range(16));iv={p:j for j,p in enumerate(pm)}
        alpha=sum(dot(acrit,iv[1<<j])<<j for j in range(4))
        eq=[(multmask(matmask(LAM[pm[p]],pm[p]),w<<10),1) for w,p in Wker.items()]
        groups[alpha].append((tr,pm,eq))
    assert len(groups)==15 and all(len(g)==1344 for g in groups.values())
    res=Counter();stage1=[]
    # Precompute per-H transformed row support; P choices act only on kernel planes.
    for hi,g in enumerate(H):
        E=ann([g[x] for x in ann(Ecrit,5)],5)
        good={a for a in range(1,16) if any(all(mv(k,p) in E for p in ann([a],4)) for k in K[1:])}
        cand=[p for a in good for p in groups[a]];res['dimension']+=20160-len(cand)
        if not cand:continue
        heq=[]
        for i,A in [(1,A0),(2,A1),(3,A2)]:
            for l in sorted(g[x] for x in A-{0}):
                rowspace={sum(dot(l,k[j])<<j for j in range(4)) for k in K};pb=basis(ann(rowspace,4));assert len(pb)==1
                heq.append((multmask(matmask(l,pb[0]),i),1))
        cc=[(param,tuple(sorted(g[x] for x in A)),D,th) for param,A,D,th in cases]
        for tr,pm,weq in cand:
            prepared=[]
            for param,A,D,th in cc[:42]:
                ms,allowed=prep(A,tuple(sorted(pm[x] for x in D)),th)
                if not allowed:break
                prepared.append(([multmask(m,param) for m in ms],allowed,th))
            if len(prepared)<42:res['empty']+=1;continue
            aff=Aff()
            for m,v in heq+weq:aff.insert(m,v)
            assert not aff.bad
            for ms,allowed,th in prepared:
                add_hull(aff,ms,allowed)
                if aff.bad:break
            if aff.bad:res['affine']+=1;continue
            stage1.append((hi,tr));res['stage1']+=1
            if not closure(aff,prepared):res['short']+=1;continue
            # Remaining 1764 threshold-one conditions; all share the same lift variables.
            for param,A,D,th in cc[42:]:
                ms,allowed=prep(A,tuple(sorted(pm[x] for x in D)),th);assert allowed
                prepared.append(([multmask(m,param) for m in ms],allowed,th))
            if not closure(aff,prepared):res['full']+=1;continue
            res['survivors']+=1;print('SURVIVOR',hi,tr,flush=True)
        if hi%8==7:print('H alignments processed',hi+1,dict(res),flush=True)
    assert res=={'dimension':1612800,'empty':274412,'affine':45914,'stage1':2234,'short':779,'full':1455}
    assert res['dimension']+res['empty']+res['affine']+res['short']+res['full']==96*20160
    print('ALL 1935360 alignments excluded:',dict(res))


if __name__=='__main__':
    verify_joint()
    if '--census' in sys.argv:census()
