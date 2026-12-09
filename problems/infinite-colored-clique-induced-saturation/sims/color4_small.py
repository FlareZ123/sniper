from itertools import combinations,product,permutations
from collections import Counter

R=4; a=0

def cuts(n):
    V=tuple(range(n)); E=list(combinations(V,2)); I={e:i for i,e in enumerate(E)}
    bit=lambda i,j:1<<I[tuple(sorted((i,j)))]
    ans=[]
    for s in range(3):
      for S in combinations(V,s):
        U=tuple(i for i in V if i not in S)
        for k in range(1,len(U)//2+1):
          for A in combinations(U,k):
            B=tuple(i for i in U if i not in A)
            if len(A)==len(B) and A>B:continue
            M=sum(bit(i,j) for i in A for j in B)
            F=bit(*S) if s==2 else 0
            ans.append((A,B,S,M,F))
    return E,I,ans


def patterns(n):
    E,I,C=cuts(n); full=(1<<len(E))-1
    bysize={}
    for cut in C:bysize.setdefault(tuple(map(len,cut[:3])),cut)
    # Fix an a-cut by vertex permutation, then exhaust other three cuts.
    seen=set(); leaves=0; stage=[0]*4
    def rec(masks,c):
        nonlocal leaves
        if c==R:
            leaves+=1
            free=full^sum(masks)
            idx=[i for i in range(len(E)) if free>>i&1]
            for col in product(range(R),repeat=len(idx)):
                h=list(masks)
                for i,d in zip(idx,col):h[d]|=1<<i
                seen.add(tuple(h))
            return
        used=sum(masks)
        # cross edges for this color cannot overlap already fixed other colors
        if (full^used).bit_count()<(R-c)*(n-3):return
        for A,B,S,M,F in C:
            if M&used or F&(used^masks[0]) or F&M:continue
            # At least n-3 free cross edges per remaining color
            if (full^(used|M|F)).bit_count()<(R-c-1)*(n-3):continue
            nxt=list(masks); nxt[0]|=F;nxt[c]=M
            stage[c]+=1; rec(nxt,c+1)
    for A,B,S,M,F in bysize.values():
        rec([M|F,0,0,0],1)
    print('patterns',n,'leaves',leaves,'distinct',len(seen),'stage',stage,flush=True)
    return E,I,C,seen


def find(n,E,I,C,ms):
    V=tuple(range(n)); h=lambda x,y:next(c for c,m in enumerate(ms) if m>>I[tuple(sorted((x,y)))]&1)
    H={e:h(*e) for e in E}
    T=[[] for _ in range(R)]
    for A,B,S,M,F in C:
        if F&ms[0]!=F:continue
        for c in range(R):
            if M&ms[c]==M:T[c].extend(((A,S),(B,S)))
    assert all(T)
    twin=[set() for _ in V]
    for x,y in E:
        if all(h(x,z)==h(y,z) for z in V if z not in (x,y)):
            twin[x].add(h(x,y));twin[y].add(h(x,y))
    for b in range(1,R):
        found=False
        for x,y in E:
            if H[x,y]!=b:continue
            D=tuple(z for z in V if z not in (x,y))
            for d in range(R):
                if d in twin[x] or d in twin[y]:continue
                def g(u,v):return d if u==v else a if {u,v}=={x,y} else h(u,v)
                for c in range(R):
                    def embeds(B,S):
                        for sr in permutations((x,y),len(S)):
                            def rec(f,i):
                                if i==len(B):return True
                                v=B[i]
                                for w in D:
                                    if all(h(v,z)==g(w,zz) for z,zz in f):
                                        if rec(f+[(v,w)],i+1):return True
                                return False
                            if rec(list(zip(S,sr)),0):return True
                        return False
                    if not any(embeds(B,S) for B,S in T[c]):found=True;break
                if found:break
            if found:break
        if not found:return b
    return None


def main():
  for n in (4,5,6,7):
    E,I,C,P=patterns(n); bad=[]
    for ms in P:
        b=find(n,E,I,C,ms)
        if b is not None:bad.append((ms,b))
    print('n',n,'bad',len(bad),'examples',bad[:10],flush=True)
if __name__=='__main__':main()
