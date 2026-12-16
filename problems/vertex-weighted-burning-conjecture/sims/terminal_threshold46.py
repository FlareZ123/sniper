#!/usr/bin/env python3
"""Necessary cover implications for a hypothetical failed one-terminal word."""
import argparse
class CNF:
    def __init__(self):self.n=1;self.cs=[(1,)]
    def var(self):self.n+=1;return self.n
    def add(self,*a):
        if 1 in a:return
        z=set(a);z.discard(-1)
        if any(-i in z for i in z):return
        self.cs.append(tuple(sorted(z,key=lambda x:(abs(x),x))))
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.cs),file=f)
            for c in self.cs:print(*c,0,file=f)

def build(k,h,filename,orientation=False,strong=False,pairs=False):
    M=k*k-1; S=M+k;N=1<<k;g=CNF()
    cut=[-1]*(S+1);cut[0]=cut[M]=cut[S]=1
    for i in range(1,M):cut[i]=g.var()
    cap=[0]*N
    for z in range(1,N):
        m=z.bit_count()
        cap[z]=max([m*m if m<=h else 0]+[cap[z^(1<<r)]+r+1 for r in range(k) if z>>r&1])
        if pairs:
            for b in range(k):
                if not(z>>b&1):continue
                for a in range(b):
                    if z>>a&1:
                        cap[z]=max(cap[z],cap[z^(1<<a)^(1<<b)]+min(2*b+2,b+2*a+3))
    allA=[];allB=[]
    for rev in range(1+orientation):
        c=cut[::-1] if rev else cut
        # A[z,x]: vertices with end <= x covered, B[z,t]: vertices with start <= t covered.
        A=[];B=[]
        for z in range(N):
            A.append([1 if x<=cap[z] else (-1 if not z and x>=min(i for i in range(1,S+1) if c[i]==1) else g.var()) for x in range(S+1)])
            B.append([1 if x<cap[z] else (-1 if not z else g.var()) for x in range(S)])
        # Terminal cover failure in both orientations (same graph).
        g.add(-A[-1][-1])
        for z in range(N):
            az=A[z];bz=B[z]
            for x in range(1,S+1):
                # Monotonicity and no-cut carry.
                g.add(-az[x],az[x-1]);g.add(c[x],-az[x-1],az[x]);
                # B[x-1] => A[x] always, A[x] => B[x-1] at a cut.
                g.add(-bz[x-1],az[x]);g.add(-c[x],-az[x],bz[x-1])
                if x<S:
                    g.add(-bz[x],bz[x-1]);g.add(c[x],-bz[x-1],bz[x]);
            for r in range(k):
                if not(z>>r&1):continue
                y=z^(1<<r);ay=A[y];by=B[y]
                # Single last vertex ball; also direct gluing when a radius-r ball starts at c.
                for x in range(1,S+1):g.add(-ay[max(0,x-r-1)],az[x])
                # If c,d are cuts, d>c, a center starting c ends at e<=d.
                # It reaches all vertices starting <= c+r and ending >= e-r.
                for p in range(S):
                    if c[p]==-1:continue
                    t=min(S-1,p+r)
                    if bz[t]==1:continue
                    for d in range(p+1,min(S,p+r)+1):
                        if c[d]==-1:continue
                        g.add(-c[p],-c[d],-ay[max(0,d-r-1)],bz[t])
                if strong:
                    # Projection monotonicity in radius subset.
                    for x in range(S+1):g.add(-ay[x],az[x])
                    for x in range(S):g.add(-by[x],bz[x])
                # Terminal gluing: if a prefix through actual cut x is covered by y,
                # the next radius covers through start coordinate x+r by choosing next vertex.
                for x in range(S):
                    if c[x]==-1:continue
                    g.add(-c[x],-ay[x],bz[min(S-1,x+r)])
        allA.append(A);allB.append(B)
    if orientation:
        A0,A1=allA;B0,B1=allB
        # Any disjoint complementary prefix and suffix covers imply full success;
        # at actual cut x, suffix after x is reflected prefix end <= S-x.
        for z in range(N):
            y=(N-1)^z
            for x in range(S+1):
                if cut[x]!=-1:g.add(-cut[x],-A0[z][x],-A1[y][S-x])
        # The same constraint at arbitrary x using forward/backward B prefixes,
        # cover all starts <=x and all original ends >=x+1, no gap.
        for z in range(N):
            y=(N-1)^z
            for x in range(S):g.add(-B0[z][x],-B1[y][S-1-x])
    print('variables',g.n,'clauses',len(g.cs),'capfull',cap[-1],flush=True)
    g.write(filename)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('known',type=int);p.add_argument('output');p.add_argument('--both',action='store_true');p.add_argument('--subset',action='store_true');p.add_argument('--pairs',action='store_true');a=p.parse_args();build(a.k,a.known,a.output,a.both,a.subset,a.pairs)
