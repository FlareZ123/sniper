"""Independent exact labelled-construction diagnostic for the 2-tree theorem."""
from itertools import combinations

F=[0,1]
for _ in range(220): F.append(F[-1]+F[-2])

def pathsquare(adj, terminal=None):
    n=len(adj)
    def dfs(order,unused):
        if not unused: return terminal is None or set(order[-2:])==set(terminal)
        for v in unused:
            if any(bool(adj[v] & (1<<u)) != (k>=len(order)-2) for k,u in enumerate(order)):
                continue
            if dfs(order+[v],unused-{v}): return True
        return False
    return dfs([],set(range(n)))

def connected_masks(adj):
    n=len(adj)
    for mask in range(1,1<<n):
        seen=mask & -mask; todo=seen
        while todo:
            bit=todo & -todo; todo-=bit
            new=adj[bit.bit_length()-1] & mask & ~seen
            seen|=new; todo|=new
        if seen==mask: yield mask

def graphs(n):
    if n==2:
        yield (2,1); return
    for adj in graphs(n-1):
        for u,v in combinations(range(n-1),2):
            if not (adj[u] & (1<<v)): continue
            g=list(adj)+[(1<<u)|(1<<v)]
            g[u]|=1<<(n-1);g[v]|=1<<(n-1)
            yield tuple(g)

def main():
    num=roots=0
    for n in range(2,9):
        m=n-2;p=F[m+2];c=F[m+3]-1;t=p+c;s=p+2*c
        count=ties=0;least=1<<n
        for adj in graphs(n):
            count+=1
            masks=list(connected_masks(adj));N=len(masks)
            least=min(least,N);assert N>=F[n+4]-n-3
            if N==F[n+4]-n-3:
                ties+=1;assert pathsquare(adj)
            for u,v in combinations(range(n),2):
                if not adj[u]&(1<<v):continue
                roots+=1;A=B=C=0
                for mask in masks:
                    k=bool(mask&(1<<u))+2*bool(mask&(1<<v))
                    A+=k==1;B+=k==2;C+=k==3
                assert C>=c and A+C>=t and B+C>=t and A+B+C>=s
                if A+B+C==s:
                    assert (min(A,B),max(A,B),C)==(p,c,c)
                    assert pathsquare(adj,(u,v))
        assert least==F[n+4]-n-3 and ties>0
        num+=count
        print(f'n={n}: graphs={count} min={least} ties={ties}',flush=True)
    assert (num,roots)==(11465,146599)
    print(f'PASS {num} constructions, {roots} rooted signatures; analytic proof is all-order')
if __name__=='__main__':main()
