from itertools import combinations,product,permutations
from collections import Counter

R=4; a=0

def intergroups(cols):
    M=len(cols); es=[(i,j) for i,j in combinations(range(M),2) if cols[i]!=cols[j]]
    loss=[0]*M; H={}
    def rec(k):
        if k==len(es):yield dict(H),tuple(loss);return
        i,j=es[k]
        for c in range(R):
            di=c!=cols[i];dj=c!=cols[j]
            if loss[i]+di>2 or loss[j]+dj>2:continue
            loss[i]+=di;loss[j]+=dj;H[i,j]=c
            yield from rec(k+1)
            loss[i]-=di;loss[j]-=dj
    yield from rec(0)


def exception_sets(cols,loss):
    M=len(cols); S=sum(2-x for x in loss)
    yield {},0
    if S==0:return
    edges=[(i,c) for i in range(M) if loss[i]<2 for c in range(R) if c!=cols[i]]
    for i,c in edges:yield {(i,M):c},1
    if S<2:return
    # two distinct exception edges, possibly sharing their core endpoint
    for (i,c),(j,d) in product(edges,repeat=2):
        if i!=j and i<j:yield {(i,M):c,(j,M):d},1
        if i!=j or loss[i]==0:
            if (i,c)>(j,d):continue
            for e in range(R):yield {(i,M):c,(j,M+1):d,(M,M+1):e},2


def test(cols,H0,E,e):
    M=len(cols); N=M+e; g=N
    H=dict(H0)
    for i in range(M):
        for j in range(M,N+1):H[i,j]=E.get((i,j),cols[i])
    if e==2:H[M,M+1]=E[M,M+1]
    h=lambda i,j:H.get(tuple(sorted((i,j))))
    W=[[i for i in range(M) if cols[i]==c] for c in range(R)]
    cuts=[]
    for c in range(R):
        L=[]
        for k in (1,2):
            for A in combinations(W[c],k):
                S=tuple(j for j in range(N) if j not in A and any(h(i,j)!=c for i in A))
                if len(S)<=2:L.append((A,S))
        if set().union(*(set(A) for A,S in L))!=set(W[c]):return None
        if not any(len(S)<2 or h(*S)==a for A,S in L):return None
        cuts.append([(A,S) for A,S in L if len(S)<2 or h(*S)==a])
    fails=[]; certs={}
    for b in range(1,R):
        found=None
        for i,j in combinations(range(M),2):
            if h(i,j)!=b:continue
            P={(h(i,w),h(j,w)) for w in range(N+1) if w not in (i,j)}
            assert all(None not in p for p in P)
            for c,L in enumerate(cuts):
                good=True
                for A,S in L:
                    if len(S)<2:good=False;break
                    B=tuple(w for w in range(N+1) if w not in A and w not in S)
                    for X in (A,B):
                        # a known profile outside P is enough to rule out each orientation
                        Q={(h(S[0],x),h(S[1],x)) for x in X};Q={p for p in Q if None not in p}
                        if Q<=P or {(y,x) for x,y in Q}<=P:good=False;break
                    if not good:break
                if good:found=(i,j,c);break
            if found:break
        if found:certs[b]=found
        else:fails.append(b)
    return fails,certs,cuts,H

def main():
    counts=Counter(); bad=[];examples=[]
    for k in (1,2,3):
      for big in (range(4) if k>1 else (0,)):
        cols=[c for c in range(R) for _ in range(k if c==big else 1)]
        intra=[e for e in combinations(range(len(cols)),2) if cols[e[0]]==cols[e[1]]]
        for H0,loss in intergroups(cols):
          for ws in product(range(R),repeat=len(intra)):
            H0.update(zip(intra,ws))
            for E,e in exception_sets(cols,loss):
              ans=test(cols,H0,E,e)
              if ans is None:continue
              fails,certs,cuts,H=ans
              counts[k,big,'all']+=1
              if fails:
                counts[k,big,'bad']+=1
                bad.append((cols,dict(H),e,fails,cuts))
                if len(examples)<15:examples.append(bad[-1])
        print('k,big',k,big,counts[k,big,'all'],counts[k,big,'bad'],flush=True)
    print('total bad',len(bad))
    for ex in examples:print(ex)
    return bad
if __name__=='__main__':main()
