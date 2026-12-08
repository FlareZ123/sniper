"""Exact order-79 reduction. The companion C++ cone census handles four v=15 cores."""
from itertools import combinations, combinations_with_replacement
from fractions import Fraction
import strict_minimum_agent87 as c
import strict_bound_agent87 as b

def candidates79():
    n=79
    assert b.S5[2][900]>2*n-4
    for p in range(1,900):
        for D in range(1,2*n-2):
            e=2*n-3-D;t=n-2-2*D+p;q=2*p-D
            if e<0 or t<0 or q<=0:continue
            if (b.S5[4][p]>q or b.S5[3][p]>t or b.S4[3][q]>t or
                b.S5[2][p]>e or b.S4[2][q]>e or b.S3[2][t]>e):continue
            if max(b.S5[1][p],b.S4[1][q],b.S3[1][t])>n:continue
            yield p,D,e,t,q

def core14():
    out=set(); hittypes=set()
    partlist=[a for a in combinations_with_replacement(range(1,11),5)
              if sum(a)==14 and sum(Fraction(1,x) for x in a)<2]
    assert partlist==[(2,2,3,3,4),(2,3,3,3,3)]
    for parts in partlist:
        pp=[i for i,n in enumerate(parts) for _ in range(n)]
        E=[(i,j) for i in range(14) for j in range(i+1,14) if pp[i]!=pp[j]]
        allc={k:[frozenset(combinations(C,2)) for C in combinations(range(14),k)
                 if len({pp[i] for i in C})==k] for k in (3,4,5)}
        masks=[sum(1<<j for j,C in enumerate(allc[5]) if edge in C) for edge in E]
        assert min((a|z|d).bit_count() for a,z,d in combinations(masks,3))>len(allc[5])-130
        for k in range(3):
            for rem in combinations(E,k):
                rem=set(rem)
                t,q,p=(sum(not(C&rem) for C in allc[j]) for j in (3,4,5))
                if 130<=p<=147 and 2*p>q:
                    out.add((p,q,t))
                    if (p,q,t)==(132,260,201):
                        hittypes.add((parts,k,tuple(sorted(tuple(sorted((parts[pp[i]],parts[pp[j]]))) for i,j in rem)),len({x for edge in rem for x in edge}),len({pp[x] for edge in rem for x in edge})))
    assert out=={(132,260,201),(144,276,208)}
    assert hittypes=={((2,2,3,3,4),1,((3,4),),2,2),((2,3,3,3,3),2,((3,3),(3,3)),3,3)}
    return out

def branches(t,q,p,v):
    D=2*p-q;out=[]
    for l in range(30,3*t//v+1):
        for x in range(max(0,q-b.U(t-l),q-b.T(5,v-1,4)),min(q,b.u(l),b.T(4,v-1,3))+1):
            y=max(b.lower2(l,x),(x+D+1)//2,22)
            if y+b.global_lower(t-l,q-x)>p:continue
            y=max(y,c.linklower(l,x,v-1))
            if y+b.global_lower(t-l,q-x)>p or x<b.C[3][y] or l<b.C[2][y]:continue
            if c.possible(t-l,q-x,p-y,v-1,l-v+2):
                out.append((l,x,y,p-b.global_lower(t-l,q-x)))
    return out

def main():
    base=core14();tops=[(p,D,e,t,q) for p,D,e,t,q in candidates79() if b.global_lower(t,q)<=p]
    assert len(tops)==54
    high=[x for x in tops if x[0]>147]
    assert high==[(469,1,154,544,937)]
    p,D,e,t,q=high[0]
    assert max(b.S5[1][p],b.S4[1][q],b.S3[1][t])==19
    assert [v for v in range(19,80) if c.possible(t,q,p,v,1)]==[19]
    assert t==b.T(5,19,3) and q!=b.T(5,19,4)
    for v in range(6,20):
        d=v-(v+4)//5
        assert 2*b.T(5,v,2)//v==d
        for k in (3,4,5):assert b.T(5,v,k)-b.T(5,v-1,k)==b.T(4,d,k-1)
    print('High-p candidate excluded by support recurrence and Turan triangle equality',flush=True)
    remain=[]
    for p,D,e,t,q in tops:
        if p>147:continue
        assert 130<=p<=147 and 201<=t<=222 and q<=293
        hits=[]
        for pp,qq,tt in base:
            if pp<=p and qq<=q and tt+c.growth(q-qq,p-pp)<=t:hits.append((pp,qq,tt,14))
        for pp in range(130,p+1):
            for qq in range(b.S5[4][pp],min(q,2*pp-1)+1):
                for tt in range(max(b.S5[3][pp],b.S4[3][qq]),t-c.growth(q-qq,p-pp)+1):
                    if b.global_lower(tt,qq)>pp:continue
                    for v in range(15,3*tt//30+1):
                        if c.mincore_possible(tt,qq,pp,v):hits.append((pp,qq,tt,v))
        if hits:remain.append((p,D,e,t,q,hits))
    assert remain==[(130,1,154,205,259,[(130,259,205,15)]),(131,1,154,206,261,[(131,261,206,15)]),(132,1,154,207,263,[(132,260,201,14),(132,263,207,15)]),(132,4,151,201,260,[(132,260,201,14)]),(135,1,154,210,269,[(135,269,210,15)])]
    for t,q,p,lo,hi in [(205,259,130,36,48),(206,261,131,36,46),(207,263,132,36,47),(210,269,135,39,49)]:
        target=(37,60,lo,hi) if t!=210 else (42,68,lo,hi)
        assert branches(t,q,p,15)==[target]
    for l,x,lo,hi,v0 in [(37,60,36,48,10),(42,68,39,49,11)]:
        assert [v for v in range(b.min_order(l,x),15) if b.lower_n(l,x,v,1)<=hi]==[v0]
        assert b.lower_n(l,x,v0,1)==lo
    assert b.T(4,10,2)==37 and b.T(4,10,3)==60 and b.T(4,10,4)==36
    print('PASS: exact 14-core type and only four v15 core cases; cone census completes exclusion',flush=True)
if __name__=='__main__':main()
