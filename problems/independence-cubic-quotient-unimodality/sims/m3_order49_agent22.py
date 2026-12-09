"""Integer-only certificate excluding n=49 for M=3, D>0.
External theorem inputs: Frohmader+FFK colored shadows, Turan/Zykov,
and the elementary signed symmetrization lemma in the accompanying proof.
No solver or floating arithmetic is needed in this replay.
"""
from bisect import bisect_right
from functools import lru_cache
from itertools import accumulate
from math import comb, prod
from m3_frontier_agent22 import shadows

# Candidate separating normals discovered numerically; their validity is
# checked below by exact integer evaluation over every multipartite partition.
COEFFS = {
    (6, 13): [(-245, 0, 0, 152, -252), (0, -1628, 0, 2581, -3916), (0, 0, -3, 6, -7), (0, 0, 0, -6, 17), (0, 0, 0, 0, -1), (0, 0, 0, 24, -41)],
    (6, 14): [(-2133, 0, 0, 1027, -1539), (0, -6, 0, 8, -11), (0, 0, -18, 33, -35), (0, 0, 0, -3, 8), (0, 0, 0, 0, -1), (0, 0, 0, 24, -37)],
    (6, 15): [(-297, 0, 0, 110, -147), (0, -2419, 0, 2688, -3304), (0, 0, -12, 20, -19), (0, 0, 0, -2, 5), (0, 0, 0, 0, -1), (0, 0, 0, 8, -11)],
    (6, 16): [(-54, 0, 0, 17, -22), (0, -27, 0, 27, -32), (0, 0, -36, 57, -52), (0, 0, 0, -3, 7), (0, 0, 0, 0, -1), (0, 0, 0, 3, -4)],
    (6, 17): [(-9118, 0, 0, 2425, -3008), (0, -1122, 0, 1005, -1139), (0, 0, -36, 54, -47), (0, 0, 0, -6, 13), (0, 0, 0, 0, -1), (0, 0, 0, 18, -23)],
    (6, 18): [(-6633, 0, 0, 1485, -1742), (0, -693, 0, 553, -594), (0, 0, -12, 17, -14), (0, 0, 0, -1, 2), (0, 0, 0, 0, -1), (0, 0, 0, 81, -98)],
    (5, 5): [(-2, 0, 9, -25), (0, -2, 7, -15), (0, 0, -1, 5), (0, 0, 0, -1), (0, 0, 1, -3)],
    (5, 6): [(-8, 0, 26, -61), (0, -2, 6, -11), (0, 0, -2, 9), (0, 0, 0, -1), (0, 0, 2, -5)],
    (5, 7): [(-4, 0, 9, -17), (0, -4, 10, -15), (0, 0, -1, 4), (0, 0, 0, -1), (0, 0, 1, -2)],
    (5, 8): [(-8, 0, 12, -17), (0, -4, 8, -9), (0, 0, -2, 7), (0, 0, 0, -1), (0, 0, 2, -3)],
    (5, 9): [(-4, 0, 5, -7), (0, -6, 11, -12), (0, 0, -1, 3), (0, 0, 0, -1), (0, 0, 2, -3)],
    (5, 10): [(-72, 0, 74, -95), (0, -3, 5, -5), (0, 0, -2, 5), (0, 0, 0, -1), (0, 0, 8, -11)],
    (5, 11): [(-18, 0, 15, -17), (0, -6, 9, -8), (0, 0, -3, 7), (0, 0, 0, -1), (0, 0, 24, -29)],
    (5, 12): [(-72, 0, 48, -47), (0, -36, 48, -37), (0, 0, -6, 13), (0, 0, 0, -1), (0, 0, 24, -25)],
    (5, 13): [(-1164, 0, 679, -636), (0, -12, 15, -11), (0, 0, -1, 2), (0, 0, 0, -1), (0, 0, 1, -1)],
    (5, 14): [(-7008, 0, 3552, -3139), (0, -36, 42, -29), (0, 0, -6, 11), (0, 0, 0, -1), (0, 0, 18, -17)],
    (5, 15): [(-368, 0, 161, -132), (0, -36, 39, -25), (0, 0, -3, 5), (0, 0, 0, -1), (0, 0, 81, -71)],
    (5, 16): [(-344, 0, 129, -96), (0, -12, 12, -7), (0, 0, -12, 19), (0, 0, 0, -1), (0, 0, 29, -23)],
    (5, 17): [(-400, 0, 135, -96), (0, -340, 323, -180), (0, 0, -2, 3), (0, 0, 0, -1), (0, 0, 54, -41)],
}

def partitions(n,k,lo=1):
    if k==0:
        if n==0: yield ()
        return
    for a in range(lo,n//k+1):
        for tail in partitions(n-a,k-1,a):
            yield (a,)+tail


def poly(parts,k):
    c=[1]+[0]*k
    for a in parts:
        for j in range(k,0,-1): c[j]+=a*c[j-1]
    return c


def dot(a,b): return sum(x*y for x,y in zip(a,b))


@lru_cache(None)
def hull(k,n):
    """Each row (a,b) asserts sum a_j c_j <= b, j=2..k."""
    if (k,n) not in COEFFS: return ()
    points=[poly(p,k)[2:] for i in range(1,k+1)
            for p in partitions(n,i)]
    out=[]
    for a in COEFFS[k,n]:
        assert len(a)==k-1 and all(x<=0 for x in a[:-2])
        assert sum(x!=0 for x in a[:-2])<=1
        b=max(dot(a,p) for p in points)
        out.append((a,b))
    return tuple(out)


def scalar():
    N=49; top=shadows(6,6,2048); emax=3*N-7
    assert top[2][-1]>emax
    pmax=bisect_right(top[2],emax)-1
    assert all(top[5][p]>=3*p for p in range(1,86))
    caps={2:emax,3:3*N-11+pmax,4:N-6+3*pmax,5:3*pmax-1,6:pmax}
    S={i:shadows(6,i,cap) for i,cap in caps.items()}
    out=[]
    for p in range(86,pmax+1):
        for D in range(1,min(3*N-6,3*p-S[6][5][p])+1):
            c=(1,N,3*N-6-D,3*N-8-3*D+p,N-3-3*D+3*p,3*p-D,p)
            if min(c)<0: continue
            if all(c[j]>=S[i][j][c[i]] for i in range(2,7) for j in range(1,i)):
                out.append(c)
    expected={(1,p) for p in (127,128,154,158,159,160,161,162,166,167,168,169,170,171,172)}|{(2,128),(2,172),(3,129)}
    assert {(3*N-6-c[2],c[6]) for c in out}==expected
    return S,out


def extend(dp,vals,cost):
    nxt=[-1]*len(dp)
    for x in vals:
        w=cost[x]
        for i in range(len(dp)-w):
            if dp[i]>=0:
                nxt[i+w]=max(nxt[i+w],dp[i]+x)
    return nxt


def heavy_cases(c,S,L):
    _,n,e,t,r,q,p=c
    pairs=[]
    # Vertex in the induced support of all K5s. Link counts x=c4,y=c5.
    for x in range(1,q+1):
        for y in range(p+1):
            if x<L[5][4][y] or q-x<S[6][5][p-y]: continue
            if any(max(L[4][j][x],L[5][j][y])+max(S[5][j+1][q-x],S[6][j+1][p-y])>c[j+1]
                   for j in range(1,4)): continue
            pairs.append((x,y))
    assert pairs
    lo=sorted({x for x,y in pairs if x<65})
    hi=sorted({x for x,y in pairs if x>=65})
    lowp=max((y for x,y in pairs if x<65),default=0)
    # An output of the pair screen, not an assumed structure.
    if p==166: assert lo==[1] and lowp==0
    else: assert lo==[] and lowp==0
    cap=3*t; cost=L[4][2]
    initial=[0]+[-1]*cap
    H=[initial]; B=[initial]
    for m in range(1,cap//cost[min(hi)]+1): H.append(extend(H[-1],hi,cost))
    for l in range(1,min(n-13,cap//6)+1): B.append(extend(B[-1],lo,cost))
    result=set(); raw=[]
    for m in range(13,min(n,len(H)-1)+1):
        for l in range(0,min(n-m,len(B)-1)+1):
            mx=max((a+b for a,b in zip(H[m],reversed(list(accumulate(B[l],max))))
                    if a>=0 and b>=0),default=-1)
            if mx<5*q or prod((m+i)//6 for i in range(6))+lowp*l<p: continue
            raw.append((m,l))
            # All light vertices lie in one K5 each and no K6. Delete them and
            # zero-incidence vertices. dq counts lost K5s; p is unchanged.
            for dq in range((l+4)//5,l+1):
                cc=(e-L[4][1][dq],t-L[4][2][dq],r-L[4][3][dq],q-dq,p)
                assert (6,m) in COEFFS, m
                if any(dot(a,cc)>b for a,b in hull(6,m)): continue
                result.add((m,p,q-dq,cc[2],cc[1],cc[0]))
    print('order49',3*n-6-e,p,'heavy/light candidates',len(raw),'surviving heavy cases',sorted(result),flush=True)
    return result


def ceildiv(a,b): return -((-a)//b)


def tighten(k,v,p,q,lower):
    """Improve independent lower bounds on c2,...,c_(k-2), or reject.
    p=c_k, q=c_(k-1); each row has at most one nonzero lower coordinate.
    """
    out=list(lower)
    for a,b in hull(k,v):
        rhs=a[-2]*q+a[-1]*p-b
        nz=[i for i,x in enumerate(a[:-2]) if x]
        if not nz:
            if rhs>0:return None
        else:
            j=nz[0];out[j]=max(out[j],ceildiv(rhs,-a[j]))
    return out


def rigidity(S,L):
    # K6-free graph with 77..80 K4s and at most 42 edges: K4 support
    # has min degree >=8 and exactly 10 vertices, hence Turan T_5(10).
    R=shadows(5,4,80);A=shadows(4,3,80)
    for x in range(77,81):
        assert R[1][x]==10
        for z in range(1,x+1):
            if A[1][z]+R[2][x-z]<=42:
                assert A[1][z]>=8
    assert 2*42//8==10
    assert poly((2,)*5,5)==[1,10,40,80,80,32]


def profiles(v,p,q,r,t,e,S,L):
    """Allowed relaxed local profiles (x,y,d,w,z) for a K5-supported graph.
    Actual x,y,d are exact; w,z are lower bounds on link edges/triangles.
    """
    for x in range(1,q+1):
        for y in range(p+1):
            if x+y>q or x<L[5][4][y] or q-x<S[6][5][p-y]:continue
            dmin=max(L[4][1][x],L[5][1][y])
            if max(dmin,S[5][1][q-x],S[6][1][p-y])>v-1:continue
            wmin=max(L[4][2][x],L[5][2][y])
            if 77<=x<=80 and (x,y)!=(80,32): wmin=max(wmin,43)
            zmin=max(L[4][3][x],L[5][3][y])
            R=[max(S[5][2][q-x],S[6][2][p-y],wmin),
               max(S[5][3][q-x],S[6][3][p-y],zmin),
               max(S[5][4][q-x],S[6][4][p-y],x)]
            if dmin+R[0]>e or wmin+R[1]>t or zmin+R[2]>r:continue
            R=tighten(6,v-1,p-y,q-x,R)
            if R is None:continue
            er,tr,rr=R
            if dmin+er>e or wmin+tr>t or zmin+rr>r:continue
            for d in range(dmin,v):
                if d+er>e:continue
                W=tighten(5,d,y,x,[wmin,zmin])
                if W is None:continue
                w,z=W
                if w+tr>t or z+rr>r or w+z>t or z+x>r:continue
                # The residual graph contains the entire link; its K6s all
                # use at least one of the s nonneighbors of the deleted vertex.
                s=v-1-d
                wmax=min(t-tr,e-d,comb(d,2))
                zmax=min(r-rr,t-w,comb(d,3))
                if wmax<w or zmax<z:continue
                C=[1,d,wmax,zmax,x,y]
                pmax=sum(comb(s,i)*C[6-i] for i in range(1,min(s,6)+1))
                qmax=sum(comb(s,i)*C[5-i] for i in range(1,min(s,5)+1))
                if p-y>pmax or q-x-y>qmax:continue
                yield (x,y,d,w,z)


CERTS={
    (17,154,461,505,290,140):(4,0,0,5,5),
    (18,154,461,505,290,140):(10,0,0,53,0),
    (17,166,497,541,302,140):(6,0,0,37,0),
    (17,166,496,537,296,136):(1,0,0,6,0),
}


def main():
    S,cs=scalar()
    L={k:shadows(5,k,max(c[k+1] for c in cs)) for k in (2,3,4,5)}
    assert all(L[5][4][y]>=3*y for y in range(1,22))
    assert L[5][4][22]==65
    rigidity(S,L)
    cases=set()
    for c in cs:cases.update(heavy_cases(c,S,L))
    assert cases==set(CERTS), cases
    for case in sorted(cases):
        v,p,q,r,t,e=case; a,b,u,w,z=CERTS[case]
        assert min(u,w,z)>=0
        vals=list(profiles(*case,S,L));assert vals
        C=max(a*x+b*y-u*d-w*ee-z*tt for x,y,d,ee,tt in vals)
        margin=a*5*q+b*6*p-u*2*e-w*3*t-z*4*r-v*C
        assert margin>0,(case,C,margin)
        print('integer separation',case,'profiles',len(vals),'weights',CERTS[case],'bound',C,'margin',margin,flush=True)
    print('PASS: all 18 order-49 vectors excluded; N(3)>=50')

if __name__=='__main__': main()
