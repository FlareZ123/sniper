"""Independent exact check: fair-draft menus (Agent 38).
All scores and defects are integer. Rankings best-first except K4 input scores.
"""
from itertools import product

def sincere(w,p):
    rem=set(range(len(w))); B=[[] for _ in p]
    for i in w:
        g=next(g for g in p[i] if g in rem); rem.remove(g); B[i].append(g)
    return B

def violations(w,p,edges):
    v=[{g:len(w)-k for k,g in enumerate(row)} for row in p]; B=sincere(w,p)
    ans=[]
    for i,j in edges:
        if B[j]:
            d=sum(v[i][g] for g in B[j])-min(v[i][g] for g in B[j])-sum(v[i][g] for g in B[i])
            if d>0:ans.append((i,j,d))
    return ans

def check_K4():
    raw=[
      ['654321','236145','564213','564213'],
      ['654321','645132','546213','564321'],
      ['654321','543162','563142','463251']]
    profiles=[[sorted(range(6),key=lambda j:-int(s[j])) for s in rows] for rows in raw]
    edges=[(i,j)for i in range(4)for j in range(4)if i!=j]
    W=[w for w in product(range(4),repeat=6)if len(set(w))==4]
    S=[{w for w in W if not violations(w,p,edges)} for p in profiles]
    assert len(W)==1560 and [len(s)for s in S]==[74,84,85]
    common={''.join(str(i+1)for i in w)for w in S[0]&S[1]}
    assert common=={'134224','134242','143223','314224','314242','413223'}
    assert not S[0]&S[1]&S[2]
    for w in [(0,1,2,3,2,3),(0,1,2,3,3,2)]:
        assert all(w not in s for s in S)
    print('K4:',len(W),*[len(s)for s in S],sorted(common),'PASS')

def max_defect(w,a,b):
    # Rank goods from worst to best. Own pick t must outrank all later goods.
    n=len(w); full=(1<<n)-1
    A=sum(1<<t for t,x in enumerate(w)if x==a)
    B=sum(1<<t for t,x in enumerate(w)if x==b)
    if not B:return 0
    dp=[-10**9]*(full+1);dp[0]=0
    for mask in range(full+1):
        if dp[mask]==-10**9:continue
        rank=mask.bit_count()+1
        for t in range(n):
            bit=1<<t
            if mask&bit:continue
            if A&bit and (full^((1<<(t+1))-1))&~mask:continue
            c=-rank if A&bit else rank if (B&bit and mask&B) else 0
            dp[mask|bit]=max(dp[mask|bit],dp[mask]+c)
    return dp[-1]

def check_C5():
    edges=[(i,j)for i in range(5)for j in [(i+1)%5,(i+4)%5]]
    words=[
      ('2430124100133',0,1,[1,-6,-5,0,-2,-2,-1,-1,-2,-2]),
      ('2401321400313',0,1,[1,-7,-6,0,-2,-2,0,0,-2,-2]),
      ('1034213400242',0,4,[-8,1,-2,-2,0,0,-2,-2,0,-5]),
      ('2410324011303',1,0,[0,-5,-7,1,-2,-2,0,0,-2,-2])]
    for w,a,b,want in words:
        w=list(map(int,w)); defects=[max_defect(w,i,j)for i,j in edges]
        assert defects==want
        assert [(i,j,d)for (i,j),d in zip(edges,defects)if d>0]==[(a,b,1)]
        p=[i+1 for i,t in enumerate(w)if t==a];q=[i+1 for i,t in enumerate(w)if t==b]
        assert len(p)==len(q)==3 and p[1:]==[9,10] and p[0]<q[0]<q[1]<9<q[2]
        print(''.join(map(str,w)),defects,'PASS')
    examples=[
      ((1,2,3),[[7,4,2,5,0,6,3,1],[2,7,4,3,5,1,0,6],[7,2,4,0,5,6,1,3],[4,7,2,5,6,1,0,3],[4,6,0,3,1,2,7,5]]),
      ((0,2,4),[[1,5,7,2,6,0,3,4],[1,0,5,3,2,4,6,7],[7,1,5,2,0,6,4,3],[7,0,1,5,6,3,4,2],[5,7,1,4,0,6,2,3]])]
    covered=set()
    for F,q in examples:
        p=[]
        for a in range(5):
            v=[a,(a+1)%5,q[a][0]+5]+[x for x in range(5)if x not in [a,(a+1)%5]]+[x+5 for x in q[a][1:]]
            assert sorted(v)==list(range(13));p.append(v)
        for a in F:
            w=[(int(t)+a)%5 for t in words[0][0]]
            assert violations(w,p,edges)==[(a,(a+1)%5,1)]
        for s in range(5):covered.add(tuple(sorted((a+s)%5 for a in F)))
        print('Three-rotation obstruction:',F,p,'PASS')
    assert len(covered)==10

if __name__=='__main__':
    check_K4();check_C5()
