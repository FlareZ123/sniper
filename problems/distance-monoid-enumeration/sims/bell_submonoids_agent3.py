#!/usr/bin/env python3
"""Exact independent diagnostics: gap criterion, embedding, tree formula."""


def codes(n):
    def go(mu, roots):
        t = len(mu)
        if t > n:
            yield mu + [n + 1]
        else:
            for b in roots:
                yield from go(mu + [b], roots)
            yield from go(mu + [t], roots + [t])
    yield from go([0], [])


def table(mu):
    n = len(mu)-2
    return [[next(z for z in range(max(x,y),n+1) if mu[z+1]>min(x,y))
             for y in range(n+1)] for x in range(n+1)]


def count_by_trees(mu):
    roots = [t for t in range(1,len(mu)) if mu[t]==t]
    classes = [list(range(a,b)) for a,b in zip(roots,roots[1:])]
    total=0
    for mask in range(1<<len(classes)):
        ways=1
        selected=[]
        for j,J in enumerate(classes):
            if not (mask>>j&1):continue
            heights=[sum(roots[i]<mu[y+1] for i in selected) for y in J]
            parent=[next((z for z in range(y+1,len(J)) if heights[z]>heights[y]),len(J)-1) for y in range(len(J)-1)]
            f=[1]*len(J)
            for y,z in enumerate(parent):
                f[z]*=1+f[y]
            ways*=f[-1]
            selected.append(j)
        total+=ways
    return total


def submonoid(mask,op):
    S=[x for x in range(1,len(op)) if mask>>(x-1)&1]
    return all(mask>>(op[x][y]-1)&1 for i,x in enumerate(S) for y in S[i:])


def predicted_closed(mask,mu):
    A=[0]+[x for x in range(1,len(mu)-1) if mask>>(x-1)&1]
    if len(A)==1:return True
    if mu[A[-1]+1]!=A[-1]+1:return False
    for u,v in zip(A[1:],A[2:]):
        if mu[u+1]>u:continue
        x=next(a for a in A if a>=mu[u+1])
        if any(mu[t]>x for t in range(u+2,v+1)):return False
    return True


def construction(k,m,R):
    widths=[2**r for r in range(R+1) for _ in range(m)]
    offsets=[0]
    for w in widths:offsets.append(offsets[-1]+w)
    L=len(widths)+2
    n=k*L
    roots=[1+j*L for j in range(k+1)]
    mu=[0]*(n+2)
    for j in range(1,k+1):
        b=roots[j-1]
        mu[b]=b
        for p,a in enumerate(reversed(offsets),1):
            mu[b+p]=roots[max(1,j-a)-1]
    mu[n+1]=n+1
    return mu,offsets,L


def check_construction(k,m,R):
    mu,A,L=construction(k,m,R)
    assert A[-1]<=k
    maximum=0
    for mask in range(1<<k):
        S={j for j in range(1,k+1) if mask>>(j-1)&1}
        missing=sum(not any(i in S for i in range(j-A[r],j-A[r-1]))
                    for j in S for r in range(1,len(A)))
        maximum=max(maximum,missing)
        gaps=[];start=1-A[-1]
        for j in sorted(S)+[k+1]:
            if j>start:gaps.append(j-start)
            start=j+1
        charge=sum(sum(min(d,A[r-1]+1) for r in range(1,len(A))
                       if A[r]-A[r-1]<=d) for d in gaps)
        assert missing<=charge
    print('construction',k,m,R,'ranks',k*L,'max missing',maximum,
          'submonoids',count_by_trees(mu),flush=True)


def main():
    tables=checks=closed_checks=hulls=0
    for n in range(0,9):
        best=2**n
        cnt=0
        for mu in codes(n):
            op=table(mu)
            brute=0
            for mask in range(1<<n):
                actual=submonoid(mask,op)
                assert actual==predicted_closed(mask,mu),(n,mu,mask)
                checks+=1
                A=[0]+[x for x in range(1,n+1) if mask>>(x-1)&1]
                if n<=7:
                    hull={op[x][y] for i,x in enumerate(A) for y in A[i:]}
                    assert submonoid(sum(1<<(x-1) for x in hull if x),op)
                    hulls+=1
                if actual:
                    brute+=1
                    nu=[0]+[next(j for j in range(1,i+1) if A[j]>=mu[A[i-1]+1]) for i in range(1,len(A))]+[len(A)]
                    small=table(nu)
                    assert all(A[small[i][j]]==op[x][y] for i,x in enumerate(A) for j,y in enumerate(A))
                    closed_checks+=1
            assert brute==count_by_trees(mu),(mu,brute,count_by_trees(mu))
            best=min(best,brute)
            cnt+=1
        tables+=cnt
        print(n,cnt,best,flush=True)
    print('PASS',tables,'tables;',checks,'subset decisions;',closed_checks,'embedded tables;',hulls,'pair hulls')
    for k,m,R in [(7,1,2),(15,1,3),(12,2,1),(14,2,2),(15,3,1)]:
        check_construction(k,m,R)

if __name__=='__main__':main()
