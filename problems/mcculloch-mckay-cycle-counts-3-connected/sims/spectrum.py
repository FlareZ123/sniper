"""Exact certificates for Section 6(a), McCulloch et al. (2026).
Python 3 standard library only. Run without -O (assertions are checks).
The analytic theta-cone formula and infinite-range argument are in the manuscript.
"""
from itertools import combinations
from collections import Counter
from functools import lru_cache
from math import isqrt, prod

CAP = 150_000
MISSING = set(range(1,7)) | set(range(8,13)) | set(range(16,21)) | {27,30,32,33,34}

def graph(n, edges):
    g=[0]*n
    for a,b in edges:
        assert 0<=a<n and 0<=b<n and a!=b and not (g[a]>>b)&1
        g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

def edges(g):
    return [(u,v) for u in range(len(g)) for v in range(u+1,len(g)) if (g[u]>>v)&1]

def cycles(g, cap):
    n=len(g);total=0
    def dfs(s,v,free,depth):
        nonlocal total
        if depth>=3 and (g[v]>>s)&1:
            total+=1
            if total>2*cap:return
        nxt=g[v]&free
        while nxt:
            b=nxt&-nxt;nxt-=b;dfs(s,b.bit_length()-1,free^b,depth+1)
            if total>2*cap:return
    for s in range(n):
        dfs(s,s,((1<<n)-1)^((1<<(s+1))-1),1)
        if total>2*cap:return cap+1
    assert total%2==0
    return total//2

def k_connected(g,k):
    n=len(g)
    if n<=k:return False
    for deleted in combinations(range(n),k-1):
        rem=((1<<n)-1)^sum(1<<v for v in deleted);seen=rem&-rem;front=seen
        while front:
            x=front&-front;front-=x;new=g[x.bit_length()-1]&rem&~seen;seen|=new;front|=new
        if seen!=rem:return False
    return True

def bg_children(g):
    n=len(g);ee=edges(g);E=set(ee)
    for e in combinations(range(n),2):
        if e not in E:yield graph(n,ee+[e])
    for i,(a,b) in enumerate(ee):
        base=ee[:i]+ee[i+1:]+[(a,n),(b,n)]
        for c in range(n):
            if c!=a and c!=b:yield graph(n+1,base+[(c,n)])
    for i,j in combinations(range(len(ee)),2):
        a,b=ee[i];c,d=ee[j]
        yield graph(n+2,[e for k,e in enumerate(ee) if k not in (i,j)]+[(a,n),(b,n),(c,n+1),(d,n+1),(n,n+1)])

def check_exclusions():
    # The BG theorem supplies completeness up to isomorphism; no canonical-labeling shortcut.
    cap=34;level={graph(4,combinations(range(4),2))};tot=Counter();sizes=[]
    while level:
        nxt=set();sizes.append(len(level))
        for g in level:
            c=cycles(g,cap);assert c<=cap and k_connected(g,3);tot[c]+=1
            for h in bg_children(g):
                if h not in nxt and cycles(h,cap)<=cap and k_connected(h,3):nxt.add(h)
        level=nxt
    assert sizes==[1,27,1704,240],sizes
    assert set(range(1,35))-set(tot)==MISSING
    print('BG levels',sizes,'possible <=34',sorted(tot),flush=True)

def theta_coverage(cap):
    # P_m(N) contains q=sum_i binom(n_i,2), all n_i>=1.
    # m arms can have all positive interior lengths, or one length zero.
    cover=bytearray(cap+1);NMAX=isqrt(cap);prev=[0]*(NMAX+1);prev[0]=1
    for m in range(1,13):
        mx=isqrt(2*cap//max(2,m));cur=[0]*(mx+1)
        for N in range(m,mx+1):
            for k in range(1,N-m+2):cur[N]|=prev[N-k]<<(k*(k-1)//2)
        if m>=2:
            for N in range(m-1,mx+1):
                base=m*(m+1)//2+(m-1)*N*N+(m+1)*N
                x=cur[N]|prev[N]
                if m==2:
                    if x and base<=cap:cover[base]=1
                    continue
                for i,b in enumerate(x.to_bytes((x.bit_length()+7)//8,'little')):
                    while b:
                        j=b&-b;b-=j;q=8*i+j.bit_length()-1
                        C=base-(m-2)*q
                        if 1<=C<=cap:cover[C]=1
        prev=cur
    return {i for i in range(1,cap+1) if cover[i]}

def add_path(e,n,u,v,k):
    # append k new internal vertices, preserving independent paths
    for _ in range(k):e.append((u,n));u=n;n+=1
    e.append((u,v));return n

def theta_graph(lengths):
    n=2;ee=[]
    for k in lengths:n=add_path(ee,n,0,1,k)
    return graph(n,ee)

def triangle_graph(vec):
    n=3;ee=[]
    for (u,v),lengths in zip(((0,1),(1,2),(2,0)),vec):
        for k in lengths:n=add_path(ee,n,u,v,k)
    return graph(n,ee)

def cone_count(h):
    # Count all ordered nontrivial simple paths in h, divide by 2,
    # and add cycles inside h. Independent of polynomial formulas.
    n=len(h);paths=0
    def dfs(v,free):
        nonlocal paths
        nxt=h[v]&free
        while nxt:
            b=nxt&-nxt;nxt-=b;paths+=1;dfs(b.bit_length()-1,free^b)
    for u in range(n):dfs(u,((1<<n)-1)^(1<<u))
    assert paths%2==0
    return paths//2+cycles(h,10**9)

def check_theta_formula():
    from itertools import combinations_with_replacement
    for m in range(2,7):
        for v in combinations_with_replacement(range(5),m):
            if v.count(0)>1 or sum(v)==0:continue
            n=sum(v);q=sum(x*(x-1)//2 for x in v)
            h=theta_graph(v);assert k_connected(h,2)
            assert cone_count(h)==m*(m+1)//2+(m-1)*n*n+(m+1)*n-(m-2)*q

@lru_cache(None)
def states(m,maxN):
    # (sum of interior lengths, sum of squares) -> one explicit sorted tuple
    out={}
    def rec(k,left,lo,vec):
        if k==0:
            N=sum(vec);Q=sum(x*x for x in vec);out.setdefault((N,Q),vec);return
        for x in range(lo,left//k+1):rec(k-1,left-x,max(1,x),vec+(x,))
    rec(m,maxN,0,());return out

def triangle_fill(want):
    # Only existence is needed: enumerate a bounded, reproducible family;
    # independently check the actual graph for each newly filled count.
    want=set(want);found={};cap=max(want)
    for m1 in range(1,6):
      for m2 in range(m1,6):
       for m3 in range(m2,6):
        ms=(m1,m2,m3);M=[ms[i]+ms[(i+1)%3]*ms[(i+2)%3] for i in range(3)]
        C0=sum(m*(m-1)//2 for m in ms)+prod(ms)+sum(M)
        ss=[]
        for i in range(3):
            m=ms[i];q=M[i];a=2*q+m*(sum(ms)-m);S=[]
            for (N,Q),v in states(m,isqrt(2*cap//q)+1).items():
                C=(2*(q-1)*N*N+2*a*N-q*N-(q-2)*Q)//2
                if C+C0<=cap:S.append((C,N,v))
            ss.append(sorted(S))
        B={(i,j):ms[i]*ms[j]+ms[3-i-j]*(ms[i]+ms[j]-1) for i in range(3) for j in range(i+1,3)}
        for c1,n1,v1 in ss[0]:
         for c2,n2,v2 in ss[1]:
          d=C0+c1+c2+B[0,1]*n1*n2
          if d>cap:continue
          for c3,n3,v3 in ss[2]:
            c=d+c3+B[0,2]*n1*n3+B[1,2]*n2*n3
            if c in want:
                h=triangle_graph((v1,v2,v3));assert k_connected(h,2)
                assert cone_count(h)==c,(c,ms,v1,v2,v3)
                found[c]=(v1,v2,v3);want.remove(c)
    print('triangle bundle witnesses',len(found),'remaining',len(want),flush=True)
    return set(found)

def decode6(s):
    n=ord(s[0])-63;assert 1<=n<63
    bits=[(ord(c)-63)>>j&1 for c in s[1:] for j in range(5,-1,-1)]
    assert len(bits)>=n*(n-1)//2
    return graph(n,(e for e,b in zip(((i,j) for j in range(1,n) for i in range(j)),bits) if b))

from base64 import b64decode
LOW = b64decode('MTQgRXRUZwoxNSBFXW93CjIzIEV8ZFcKMjQgRnxfWVcKMjUgRm1ZX3cKMjYgR2BUbENjCjI4IEdVb1pASwoyOSBHcFNrYUsKMzcgRH57CjM4IEZ8YFlXCjM5IEdUTkFpVwo0MCBHYlRsQ2MKNDEgRn1ZX3cKNDIgR3hEW2NTCjQ0IEhgVExDZWMKNDUgSFREYVlSQAo0NiBJQFRsQ0Y/Q1cKNDcgSGpfYVtfTAo0OCBIcVlPaF9KCjQ5IEhnVWNoYUgKNTAgSGxfaU9MUAo1NSBHfF9NV2sKNTYgRnlcS3cKNTggSFRGQWlXdwo1OSBGfGBdVwo2MCBGTH5RZwo2MSBHVE5haVcKNjIgRm5Zb3cKNjMgRn5ZX3cKNjQgR2JcbENjCjY1IEdUTkFqVwo2NiBIfG9XUUNGCjY3IEdcZF0/cwo2OCBHbGlZYVMKNjkgSWJUaD9lQF9nCjcxIEhhVGxDZW8KNzUgSHdGSGFVUwo3NyBIal9he19MCjgyIEl5SENnb0RBZwo4MyBLQFRsQ0U/Q1FAP0YKODQgR1ROaWlXCjg1IElcYFk/Y0hfZwo4NiBJWGFBXT9UVT8KODcgR2pcbENjCjg4IElbYFU/c0tLRwo4OSBGfF5JVwo5MCBHfGNNV2sKOTMgSFZOQWlHTAo5NCBGflZMTwo5NyBIfG9XUURGCjEwMCBJc19Zb1tvV0cKMTAxIElUTl9nWEFPVwoxMDIgSHhhWVtgRAoxMDUgSWJUaD9lQF93CjEwNyBJYVRsQ2NvY0cKMTA5IEhhVGxEZW8KMTEwIEhsWV93aFAKMTE0IEhsTElbSWAKMTE2IElhUGxDZW9lPwoxMTggSHdGSGJVUwoxMjAgSnxfV1FDQ09ZRD8KMTI0IElpZ3FzX0hQRwoxMjggSVtdQWdHcE9XCjEyOSBKeGBTX29IQj9EXwoxMzAgSmRUSEdjQGNIUD8KMTMxIEliTEJMT0tjRwoxMzIgSFZOQWlnTAoxMzQgSGpcaENmQQoxMzUgS1BOP0lPRE9nY1FACjEzNyBLXF9XUUNFP10/R0IKMTM4IEphRGxDZV9RP2BfCjEzOSBJW1VBaUdwSV8KMTQzIEtTTT9hWENLR0tHUAoxNTIgSEB+UWphUQoxNjAgSnRvV1E/RndBRT8KMTYxIEh4ZF0/dVEKMTYyIEhwUkxhcGQKMTYzIEdcY31dTwoxNjQgSHxVSFVEYwoxNjYgSW5PYVhRSEhPCjE2NyBHWF5KbV8KMTY4IElhVGxDZW9lPwoxNzAgSlROP2lPRE9JS18KMTcxIElYZE0/dVFGPwoxNzMgSWtsWE9jYGdHCjE3NCBJZExJTFBTV18KMTc1IEdceF1HcwoxNzcgSExgXUd2bwoxNzkgSFROQXlZYAoyMDEgS1xvV1FDRT9ZP3dACjIwNCBKZFZIR2NAY0hQPwoyMDUgSVtdSWdHcE9XCjIxMyBJdVtAa1BESE8KMjE0IEthRGxDY19RP2BxQwoyMTUgSlRGYWFXQ0lLRD8KMjE2IEliVHg/ZUBjdwoyMjMgTF9Ua0NjT19IQGk/R2AKMjI3IEtQTl9pT0RPY18/RgoyMzggSVxkWT91UWFfCjI1MCBNZl9JUEdgP0dLRz8/Rj9GPwoyNTEgTGFEaz9lX1E/YGNPX1AKMjUzIExQTj9pT0RPX18/RmdBCjI1NCBLWE4/aU9ET2NfP0YKMjU3IElcXklhX0VAVwoyNTkgTVNNP2lPQ09fQj9GUD9LP18KMjYwIEtTX11dP0VLSEFLQAozMTQgSltfXVY/RUtPUF8KMzE5IEp1S2BrUGNRP0JfCjMyMiBLVEZhYUdFST9SQEUKMzI5IEpWTkFBa0xAX2NfCjM3NyBMWERVP1VRYT9BYUBCQAozNzkgSVddUmpHcHM/CjM5NyBNdF9HQUNFRD9bQEJXPz9XXwo0NDYgS2Zraj93QU9HR19kCjQ1MCBKUGR7P3VRd0FDXw==').decode('ascii')

def check_low():
    found=set()
    for line in LOW.splitlines():
        c,s=line.split();c=int(c);g=decode6(s)
        assert k_connected(g,3) and cycles(g,c)==c,(c,s)
        found.add(c)
    assert len(found)==115
    return found

def main():
    check_exclusions()
    check_theta_formula()
    theta=theta_coverage(CAP)
    assert len(theta)==149574,len(theta)
    want=set(range(1,CAP+1))-theta-MISSING
    assert len(want)==405 and max(want)==4505
    tri=triangle_fill(want)
    low=check_low()
    assert theta|tri|low==set(range(1,CAP+1))-MISSING, sorted(set(range(1,CAP+1))-MISSING-theta-tri-low)
    print('PASS: exact spectrum 1..',CAP,'except',sorted(MISSING),flush=True)
if __name__=='__main__':main()
