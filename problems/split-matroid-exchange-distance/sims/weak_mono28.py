"""Weak disjoint quotas: W bound with monochromatic present movers;
cheap marked cycles with row-wise monochromatic active repeats.
Each physical exchange and exact endpoint checked. Python 3, stdlib.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
from random import Random
import argparse
from monochrome_repeats28 import (shortest_label_cycle, mono_support, active_repeats,
    Sharp, phase, discrepancy, occurrence_edges, components, slot_cycles, split_labels, dynamic_fixture, slot_fixture, merge_slot_repeat)
from periodic_quota28 import Router


class Weak(Router):
    def __init__(self, rows, colors, caps):
        self.rows=[set(b) for b in rows];self.c=colors;self.u=caps
        self.r=len(self.rows[0]);self.log=[];self.stats=Counter()
        assert self.r>=3 and all(caps[c]+caps[d]>=self.r for c,d in combinations(caps,2))
        assert all(self.ok(b) for b in self.rows)

    def tight(self,b):
        n=Counter(self.c[a] for a in b)
        return {c for c,u in self.u.items() if n[c]==u}

    def mark(self,i,a):
        return self.tight(self.rows[i])<={self.c[a]}

    def check_cycle(self,I,A,ordinary=False,monochrome=True):
        s=len(A); assert s>=2 and len(I)==s and len(set(A))==s
        positions=defaultdict(list)
        for j,i in enumerate(I):
            assert self.legal(i,A[j],A[j-1]),(I,A,j,self.rows)
            positions[i].append(j)
        target=[set(b) for b in self.rows]
        mult=Counter(a for row in self.rows for a in row) if monochrome else None
        for i,P in positions.items():
            assert len(P)<=2
            if len(P)==2:
                x,y=P; assert self.c[A[x]]!=self.c[A[y]]
                assert self.c[A[x]]==self.c[A[x-1]] or self.c[A[y]]==self.c[A[y-1]]
                if ordinary:
                    assert self.c[A[x]]==self.c[A[x-1]] and self.c[A[y]]==self.c[A[y-1]]
                    # A split can leave one of these rows single in another child.
                    assert self.tight(self.rows[i])=={self.c[A[x]],self.c[A[y]]}
            if monochrome:
                present=self.rows[i]&set(A)
                if len(P)==1:present-={A[P[0]]}
                else:present={a for a in present if mult[a]>1}
                assert len({self.c[a] for a in present})<=1,(I,A,i,self.rows[i],present)
            target[i].difference_update(A[j] for j in P)
            target[i].update(A[j-1] for j in P)
            assert self.ok(target[i])
        return positions,target

    def ordinary(self,I,A,monochrome=True):
        s=len(A); P,target=self.check_cycle(I,A,ordinary=True,monochrome=monochrome)
        start=len(self.log)
        if s==2:
            self.swap(I[0],I[1],A[0],A[1]);self.stats['two']+=1
        else:
            if any(len(p)==2 for p in P.values()):self.stats['double_cycles']+=1
            found=False
            # Forward first. If none exists, a colour change propagates all
            # around the cycle; hence every slot is singleton.
            for j in sorted({1,s-2}):
                if j!=1: assert len(I)==len(set(I))
                for i in range(s):
                    if len(P[I[i]])!=1:continue
                    J=I[i:]+I[:i];B=A[i:]+A[:i];p=J[0];q=B[j]
                    if self.legal(p,B[0],q):
                        self.stats['absent_chord']+=1
                        self.ordinary(J[:j+1],B[:j+1],monochrome);self.ordinary([p]+J[j+1:],B[j:],monochrome);found=True;break
                    if self.legal(p,q,B[-1]):
                        self.stats['present_chord']+=1
                        self.ordinary([p]+J[j+1:],B[j:],monochrome);self.ordinary(J[:j+1],B[:j+1],monochrome);found=True;break
                if found:break
            if not found:
                assert len(I)==len(set(I)) and s%3==0
                C=[self.c[a] for a in A]
                assert len(set(C[:3]))==3 and all(C[i]==C[i%3] for i in range(s))
                assert all(A[(i+1)%s] not in self.rows[j] and A[i-2] not in self.rows[j] and C[(i+1)%s] in self.tight(self.rows[j]) for i,j in enumerate(I))
                self.periodic(I,A,monochrome)
        assert self.rows==target and len(self.log)-start<=s,(I,A,len(self.log)-start,target,self.rows)

    def two_color(self,I,A):
        """Two mover colours, two independent visits allowed."""
        s=len(A); P,target=self.check_cycle(I,A,monochrome=False);start=len(self.log)
        assert len({self.c[a] for a in A})<=2
        if s==2:self.swap(I[0],I[1],A[0],A[1])
        else:
            # In a genuine two-colour cycle with a double row and distinct
            # outgoing colours, its two moves must both be same-colour,
            # unless a downshift receives a colour slack at that row.
            # The shortcut invocation below is row-simple; no general
            # marked double-row theorem is asserted by this helper.
            assert len(I)==len(set(I))
            for i in range(s):
                J=I[i:]+I[:i];B=A[i:]+A[:i];p=J[0];q=B[1]
                if self.legal(p,B[0],q):
                    self.two_color(J[:2],B[:2]);self.two_color([p]+J[2:],B[1:]);break
                if self.legal(p,q,B[-1]):
                    self.two_color([p]+J[2:],B[1:]);self.two_color(J[:2],B[:2]);break
            else:raise AssertionError(('no two-colour chord',I,A))
        assert self.rows==target and len(self.log)-start==s-1

    def marked(self,I,A,allow_shortcut=True):
        """Fixed singleton universal pivot, block reversal or shortcut.
        Every remaining anchor donor is untouched after shortcuts.
        Caller establishes the active-repeat support hypothesis, or uses
        allow_shortcut=False for the periodic head (no bad block).
        """
        s=len(A);p=I[0];P,target=self.check_cycle(I,A,monochrome=False)
        assert len(P[p])==1 and self.mark(p,A[0]);start=len(self.log)
        if any(len(q)==2 for q in P.values()):self.stats["marked_double"]+=1
        B=self.rows[p];anchors=[j for j in range(1,s-1) if A[j] in B]
        if allow_shortcut:assert len({self.c[A[j]] for j in anchors})<=1
        blocks=[]
        for j in anchors:
            if blocks and j==blocks[-1][1]+1:blocks[-1]=(blocks[-1][0],j)
            else:blocks.append((j,j))
        core=B-{A[0]};n=Counter(self.c[a] for a in core)
        for j,l in blocks:
            H=self.c[A[j-1]]
            if H==self.c[A[l+1]] and n[H]+1==self.u[H] and any(self.c[A[t]]!=H for t in range(j,l+1)):
                assert allow_shortcut
                # The first and last have colour-changing moves C->H
                # and H->C. A double row containing both H and C as
                # outgoing colours cannot legally receive C at the latter
                # if it is double-tight. For the generalized marked
                # invariant, the donor separation below is also checked.
                assert A[l+1] not in self.rows[I[j]]
                assert self.legal(I[j],A[j],A[l+1])
                assert len(set(I[j:l+2]))==l-j+2
                self.two_color(I[j:l+2],A[j:l+2]);self.stats['shortcut']+=1
                self.marked(I[:j+1]+I[l+2:],A[:j]+[A[l+1]]+A[l+2:],allow_shortcut)
                break
        else:
            j=1
            while j<s:
                if A[j] not in self.rows[p]:
                    self.swap(p,I[j],A[j-1],A[j]);j+=1
                else:
                    l=j
                    while l+1<s and A[l+1] in self.rows[p]:l+=1
                    assert l+1<s
                    for t in range(l+1,j-1,-1):self.swap(p,I[t],A[t-1],A[t])
                    self.stats['block']+=1;j=l+2
        assert self.rows==target and len(self.log)-start==s-1

    def periodic(self,I,A,monochrome=True):
        """Chordless period three; mono support or arbitrary rank <=5."""
        s=len(A);special=False
        if not monochrome and s>3:
            # Select a maximum-cap blocker. For rank 5 with caps (3,3,2),
            # choose the high blocker whose incoming colour is also high.
            maxcap=max(self.u[self.c[a]] for a in A)
            assert maxcap>=self.r-2
            candidates=[i for i in range(s) if self.u[self.c[A[(i+1)%s]]]==maxcap]
            def safe(i):
                b=self.rows[I[i]];X,Z=self.c[A[i]],self.c[A[i-1]]
                nX=sum(self.c[a]==X for a in b)
                return nX==1 or (nX==2 and self.u[Z]>=3)
            q=next((i for i in candidates if safe(i)),None)
            if q is None:
                assert self.r==4 and all(self.u[self.c[a]]==2 for a in A)
                assert all(len(self.tight(self.rows[i]))==2 for i in I)
                q=0;special=True
            I=I[q:]+I[:q];A=A[q:]+A[:q]
        p=I[0];B=self.rows[p];H=self.c[A[1]];X=self.c[A[0]];Z=self.c[A[-1]]
        u,v=self.u[H],self.u[Z];nZ=sum(self.c[a]==Z for a in B)
        assert H in self.tight(B) and nZ<v
        self.stats['periodic']+=1
        if nZ+1<v:
            # Last donor receives H; open a slot in H and install the
            # final Z label, then the head has a universal outgoing A.
            j=s-1;h,y=A[j-1],A[j];donor=I[j]
            assert h not in B and y not in B
            cand=[a for a in sorted(B-self.rows[donor]) if self.c[a]==H];assert cand
            if special:
                # Only one other X label can be an anchor. Remove its
                # adjacent H anchor if there is a bad mixed block.
                bad=[A[t+1] for t in range(1,s-3) if self.c[A[t]]==X and self.c[A[t+1]]==H and A[t] in B and A[t+1] in B]
                assert len(bad)<=1 and all(a in cand for a in bad)
                b=bad[0] if bad else cand[0]
                self.stats['rank4_special']+=1;self.stats['rank4_bad']+=bool(bad)
            else:b=cand[0]
            self.swap(p,donor,b,y)
            assert self.mark(p,A[0])
            self.marked(I[:-1],A[:-1],allow_shortcut=False)
            self.swap(p,donor,h,b)
            self.stats['open_last']+=1
            return
        # H+Z=r, pivot has exactly one A and no other outside colour.
        assert u+v==self.r and sum(self.c[a]==X for a in B)==1 and self.u[X]>=2
        assert all(A[t] not in B for t in range(3,s,3))
        # Earliest absent Z endpoint; all prefix Z anchors are present.
        j=next(t for t in range(2,s,3) if A[t] not in B)
        h,y,x=A[j-1],A[j],A[j-2];donor=I[j]
        def edge(t):self.swap(p,I[t],A[t-1],A[t])
        if h in B:
            b=None;edge(j);self.stats['near_direct']+=1
        else:
            b=next(a for a in sorted(B-self.rows[donor]) if self.c[a]==H)
            self.swap(p,donor,b,y)
        def pair(t):
            # A_(t-2) -> H_(t-1) -> Z_t: before, one Z vacancy
            # and two A labels. The H middle may be present or absent.
            if A[t-1] in self.rows[p]:edge(t);edge(t-1)
            else:edge(t-1);edge(t)
        # Prefix A->H->Z->A triples: remove initially present Z first.
        for t in range(2,j,3):
            assert A[t] in self.rows[p]
            edge(t+1);pair(t)
            self.stats['prefix_triple']+=1
        # Suffix Z->A->H->Z triples. Topological ordering over Z boundaries.
        zz=list(range(j,s,3));m=len(zz)-1
        out=[[] for _ in range(m)];indeg=[0]*m
        for k in range(1,m):
            a,c=(k,k-1) if A[zz[k]] in self.rows[p] else (k-1,k)
            out[a].append(c);indeg[c]+=1
        Q=deque(k for k in range(m) if indeg[k]==0);done=0
        while Q:
            k=Q.popleft();t=zz[k]
            assert A[t] in self.rows[p] and A[t+3] not in self.rows[p]
            edge(t+1);pair(t+3);done+=1;self.stats['suffix_triple']+=1
            for c in out[k]:
                indeg[c]-=1
                if indeg[c]==0:Q.append(c)
        assert done==m
        edge(j-1)
        if b is not None:self.swap(p,donor,h,b)
        self.stats['near_double']+=1

    def graph(self,target):
        adj=defaultdict(list)
        for i,(b,t) in enumerate(zip(self.rows,target)):
            for a in sorted(b-t):
                for z in sorted(t-b):
                    if self.legal(i,a,z):adj[a].append((z,i))
        return adj

    def route(self,target,marks=True,monochrome=True):
        target=[set(t) for t in target]
        if monochrome:assert mono_support(self.rows,target,self.c)
        else:assert not marks and (self.r<=5 or len(self.rows)<=5 or sum(u<self.r-2 for u in self.u.values())<=2 or sum(len(b-t) for b,t in zip(self.rows,target))<=5)
        assert Counter(a for b in self.rows for a in b)==Counter(a for b in target for a in b)
        W=sum(len(b-t) for b,t in zip(self.rows,target));saved=0
        while self.rows!=target:
            adj=self.graph(target)
            C=shortest_label_cycle(adj,lambda a,b,i:self.mark(i,a)) if marks else None
            if C is not None:
                p=next(j for j,(i,a) in enumerate(C) if self.mark(i,a))
                C=C[p:]+C[:p];I,A=map(list,zip(*C))
                self.marked(I,A);saved+=1;self.stats['marked_cycles']+=1
            else:
                C=shortest_label_cycle(adj);assert C
                I,A=map(list,zip(*C));self.ordinary(I,A,monochrome);self.stats['ordinary_cycles']+=1
        assert len(self.log)<=W-saved


def periodic_fixture(r,s,rng,near,repeat_color):
    # cap(1)+cap(2)=r, cap(0) high enough; row 0 is the chosen pivot.
    u=rng.randrange(1,r);caps={1:u,2:r-u,0:max(u,r-u)}
    if not near and caps[2]==1:caps[2]=2
    c={i:i%3 for i in range(s)};x=[];label=s
    for i in range(s):
        A,H,Z=i%3,(i+1)%3,(i-1)%3
        room=r-caps[H];lo=max(1,room-(caps[Z]-1));hi=min(caps[A],room)
        nA=lo if i==0 and near else hi if i==0 else rng.randint(lo,hi)
        counts={A:nA,H:caps[H],Z:room-nA}
        if i==0 and near:assert nA==1 and counts[Z]==caps[Z]-1
        if i==0 and not near:assert counts[Z]+1<caps[Z]
        row={i};n=Counter([c[i]])
        for a in range(repeat_color,s,3):
            if a in {i,(i-1)%s,(i+1)%s,(i-2)%s} or n[repeat_color]>=counts[repeat_color] or rng.randrange(3)==0:continue
            row.add(a);n[repeat_color]+=1
        for z,ct in counts.items():
            while n[z]<ct:c[label]=z;row.add(label);n[z]+=1;label+=1
        assert len(row)==r;x.append(row)
    y=[(row-{i})|{(i-1)%s} for i,row in enumerate(x)]
    return x,y,c,caps



def arbitrary_periodic(r,s,rng,all_double=False,high=False):
    if all_double:assert r==4;caps={0:2,1:2,2:2}
    else:
        u=rng.randrange(1,r);caps={1:u,2:r-u,0:max(u,r-u,r-2 if high else 1)}
    c={i:i%3 for i in range(s)};x=[];label=s
    for i in range(s):
        A,H,Z=i%3,(i+1)%3,(i-1)%3
        room=r-caps[H];lo=max(1,room-(caps[Z]-1));hi=min(caps[A],room)
        nA=hi if all_double else rng.randint(lo,hi);counts={A:nA,H:caps[H],Z:room-nA}
        row={i};n=Counter([c[i]])
        cand=[a for a in range(s) if a not in {i,(i-1)%s,(i+1)%s,(i-2)%s}]
        rng.shuffle(cand)
        for a in cand:
            z=c[a]
            if n[z]<counts[z] and rng.randrange(3):row.add(a);n[z]+=1
        for z,ct in counts.items():
            while n[z]<ct:c[label]=z;row.add(label);n[z]+=1;label+=1
        assert len(row)==r;x.append(row)
    y=[(row-{i})|{(i-1)%s} for i,row in enumerate(x)]
    return x,y,c,caps


def arbitrary_global(r,k,nc,rng,high=False):
    u0=rng.randint(1,r);caps={0:u0}
    for c in range(1,nc):caps[c]=rng.randint(max(1,r-u0,(r+1)//2),r)
    if u0<=r//2:caps[1]=r-u0
    elif r%2==0 and rng.randrange(2):caps={c:r//2 for c in range(nc)}
    if high:
        for c in range(2,nc):caps[c]=max(caps[c],r-2)
    colors={a:c for c in caps for a in range(c*(r+2),(c+1)*(r+2))};pool=list(colors);x=[]
    for _ in range(k):
        b=set();n=Counter();rng.shuffle(pool)
        for a in pool:
            c=colors[a]
            if n[c]<caps[c]:b.add(a);n[c]+=1
            if len(b)==r:break
        assert len(b)==r;x.append(b)
    S=Weak(x,colors,caps)
    if rng.randrange(3)==0:y=x.copy();rng.shuffle(y)
    else:
        for _ in range(6*r*k):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(S.rows[i]));b=rng.choice(sorted(S.rows[j]))
            if S.legal(i,a,b) and S.legal(j,b,a):S.swap(i,j,a,b)
        y=S.rows
    return x,y,colors,caps


def rank6_obstruction():
    r=6;u={0:3,1:3,2:3};c={i:i%3 for i in range(6)};x=[];F=[];z=6
    for i in range(6):
        f=set(range(z,z+3));z+=3;c.update((a,(i+1)%3) for a in f);F.append(f);x.append(f|{i,(i+2)%6,(i+3)%6})
    y=[(row-{i})|{(i-1)%6} for i,row in enumerate(x)];b=min(F[0]);f=min(F[3]);S=Weak(x,c,u)
    for i,j,a,d in [(0,5,b,5),(0,1,0,1),(3,2,f,2),(3,4,3,4),(3,5,4,b),(0,2,1,f),(0,3,f,b)]:S.swap(i,j,a,d)
    assert S.rows==y and len(S.log)==7

def random_instance(r,k,nc,rng,groups):
    u0=rng.randint(1,r);caps={0:u0}
    for c in range(1,nc):caps[c]=rng.randint(max(1,r-u0,(r+1)//2),r)
    if u0<=r//2:caps[1]=r-u0
    elif r%2==0 and rng.randrange(2):caps={c:r//2 for c in range(nc)}
    rc=[rng.randrange(nc) for _ in range(k)] if groups else [rng.randrange(nc)]*k
    colors={};pools={};nextid=0
    for c in set(rc):
        pools[c]=list(range(nextid,nextid+r+2));nextid+=r+2
        colors.update((a,c) for a in pools[c])
    x=[]
    eq=[(a,b) for a,b in combinations(caps,2) if caps[a]+caps[b]==r]
    for i in range(k):
        n=Counter();row=set()
        if eq and rng.randrange(2):
            a,b=rng.choice(eq);seq=[a]*caps[a]+[b]*caps[b]
        else:
            seq=[]
            for _ in range(r):
                c=rng.choice([c for c in caps if n[c]<caps[c]]);n[c]+=1;seq.append(c)
        for c in seq:
            if c==rc[i]:a=rng.choice([a for a in pools[c] if a not in row])
            else:a=nextid;nextid+=1;colors[a]=c
            row.add(a)
        x.append(row)
    gen=Weak(x,colors,caps);rep={a for a,m in Counter(a for row in x for a in row).items() if m>1}
    if not groups and rng.randrange(3)==0:
        y=x.copy();rng.shuffle(y)
    else:
        for _ in range(6*r*k):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(gen.rows[i]));b=rng.choice(sorted(gen.rows[j]))
            if a in rep and colors[a]!=rc[j] or b in rep and colors[b]!=rc[i]:continue
            if gen.legal(i,a,b) and gen.legal(j,b,a):gen.swap(i,j,a,b)
        y=gen.rows
    assert mono_support(x,y,colors)
    return x,y,colors,caps


def forced_double(r,rng,marked=False):
    # Two distinct visits to a double-tight physical row. The second
    # visit can be a downshift in a shortest marked walk.
    u=r//2;v=r-u;caps={0:u,1:v,2:v,3:r};A=list(range(6));I=[0,1,2,1,3,4]
    C=[0,0,2 if marked else 1,1,2,2];c=dict(enumerate(C));label=6
    x=[]
    rc=rng.randrange(4)
    for i in range(5):
        slots=[j for j in range(6) if I[j]==i];row={A[j] for j in slots};incoming={A[j-1] for j in slots}
        if len(slots)==2:
            profile={0:u,1:v}
        else:
            # Fill with unconstrained private colour 3 for guaranteed slack.
            profile=Counter(c[a] for a in row);profile[3]=r-len(row)
            if i==0 and rc!=3:
                for a in A:
                    if c[a]==rc and a not in row|incoming and profile[rc]<caps[rc]-1 and profile[3]>0 and rng.randrange(2):
                        row.add(a);profile[rc]+=1;profile[3]-=1
        n=Counter(c[a] for a in row)
        for d,ct in profile.items():
            while n[d]<ct:c[label]=d;row.add(label);n[d]+=1;label+=1
        x.append(row)
    y=[row.copy() for row in x]
    for j,i in enumerate(I):y[i].remove(A[j]);y[i].add(A[j-1])
    assert mono_support(x,y,c)
    return x,y,c,caps,I,A



def bad_double_fixture(r,rng,first=True,two_blocks=True):
    m=r//2;assert r%2==0 and m>=4
    caps={0:m+1,1:m,2:m,3:r};C=[0,1,1,0]+([1,0] if two_blocks else [])+[2,2,3]
    A=list(range(len(C)));I=list(range(len(C)));I[-2]=1 if first else 2
    c=dict(enumerate(C));label=len(A);x=[set() for _ in I]
    for i in sorted(set(I)):
        slots=[j for j in range(len(I)) if I[j]==i];row={A[j] for j in slots}
        if i==0:
            row.update(j for j in range(1,len(C)-2) if C[j]==1)
            n=Counter(c[a] for a in row);profile={0:caps[0],1:r-caps[0]}
            assert n[1]<=profile[1]
        elif len(slots)==2:profile={1:m,2:m}
        else:profile=Counter(c[a] for a in row);profile[3]+=r-len(row)
        n=Counter(c[a] for a in row)
        for d,ct in profile.items():
            while n[d]<ct:c[label]=d;row.add(label);n[d]+=1;label+=1
        x[i]=row
    # Remove the unused row index and compress row identifiers.
    old=sorted(set(I));rename={i:j for j,i in enumerate(old)};I=[rename[i] for i in I];x=[x[i] for i in old]
    y=[row.copy() for row in x]
    for j,i in enumerate(I):y[i].remove(A[j]);y[i].add(A[j-1])
    assert mono_support(x,y,c)
    return x,y,c,caps,I,A


def union_nodouble(x,y,c,u):
    r=len(x[0]);eq=[(a,b) for a,b in combinations(u,2) if u[a]+u[b]==r]
    for row,t in zip(x,y):
        n=Counter(c[a] for a in row|t)
        if any(n[a]>=u[a] and n[b]>=u[b] for a,b in eq):return False
    return True


class SharpUnion(Sharp):
    def __init__(self,x,y,c,u):
        self.rows=[set(b) for b in x];self.y=[set(b) for b in y]
        self.c=c;self.u=u;self.r=len(x[0]);self.log=[];self.stats=Counter()
        assert self.r>=3 and all(u[a]+u[b]>=self.r for a,b in combinations(u,2))
        assert all(self.ok(b) for b in self.rows+self.y)
        assert Counter(a for b in x for a in b)==Counter(a for b in y for a in b)
        assert mono_support(x,y,c) and union_nodouble(x,y,c,u)
        self.union=[a|b for a,b in zip(self.rows,self.y)];self.rep=active_repeats(x,y)

    def rotate(self,C,cheap=False):
        I,A=map(list,zip(*C));assert len(set(I))==len(I)
        S=Weak(self.rows,self.c,self.u)
        if cheap:
            p=next(j for j,(i,a) in enumerate(C) if self.mark(i,a))
            S.marked(I[p:]+I[:p],A[p:]+A[:p]);assert len(S.log)==len(C)-1
        else:S.ordinary(I,A)
        self.rows=S.rows;self.log+=S.log;self.stats.update(S.stats)
        assert all(b<=u for b,u in zip(self.rows,self.union))
        assert all(len(S.tight(b))<=1 for b in self.rows)


def solve_union(x,y,c,u,first=None,force=None):
    # The strict proof's global planning, now with the union-safe weak
    # band lemma. No intermediate physical swap is forced to stay in
    # an endpoint union; exact correction endpoints do stay there.
    S=SharpUnion(x,y,c,u);r=S.r;k=len(x);W=discrepancy(S.rows,S.y);T=r*k-W
    plan,states=phase(S,first=first,force=force);g=len(plan)
    active=[i for i in range(k) if S.rows[i]!=S.y[i]];H=[S.tight(row) for row in S.rows]
    assert all(H[i] is not None and S.tight(S.y[i])==H[i] and all(c[a]!=H[i] for a in S.rows[i]-S.y[i]) for i in active)
    P=SharpUnion(S.rows,S.y,c,u);R=[]
    while P.rows!=P.y:
        C=P.shortest();assert C;P.exact(C);R.append(C)
    if len(active)<k or T+g>=r or len({H[i] for i in active})<=1:
        for C in R:
            start=len(S.log);S.rotate(C)
            if len({H[i] for i in active})<=1:assert len(S.log)-start==len(C)-1
        branch='ordinary'
    else:
        tau=[max([t+1 for t in range(g) if sum(c[a]==H[i] for a in states[t][i])<u[H[i]]]+[0]) for i in range(k)]
        if any(tau):
            moved=defaultdict(list)
            for C in R:moved[max(tau[i] for i,a in C)].append(C)
            S=SharpUnion(x,y,c,u)
            for t,C in enumerate(plan,1):
                for D in moved[t]:S.rotate(D,cheap=True)
                S.rotate(C,cheap=True)
            for D in moved[0]:S.rotate(D)
            branch='dynamic'
        else:
            assert first is None;S=SharpUnion(x,y,c,u)
            E=occurrence_edges(S.rows,S.y,c,H);ids=components(E)
            if any((i,True) in ids and (i,False) in ids and ids[i,True]==ids[i,False] for i in range(k)):
                D=S.shortest(down=H);assert D is not None
                branch,result=solve_union(x,y,c,u,first=D);return 'slot-'+branch,result
            p=[sum(c[a]==H[i] for a in S.rows[i]-S.y[i]) for i in range(k)]
            assert any(n==0 for n in p) or any(H[i]!=H[j] and ids[i,True]!=ids[j,True] for i,j in combinations(range(k),2))
            for C in slot_cycles(E):
                assert len({i for i,a in C})==len(C)
                for D in split_labels(C):S.rotate(D,cheap=any(c[a]==H[i] for i,a in D))
            branch='separated'
    assert S.rows==S.y and len(S.log)<=min(W,r*(k-1)),(branch,W,T,g,len(S.log),r,k,x,y,c,u)
    return branch,S


def union_fixture(r,k,rng,groups):
    # Both equality colours can occur globally, but each row's allowed
    # colour support omits one of them. Other quotas may bind strictly.
    u=rng.randint(1,r//2);caps={0:u,1:r-u,2:r,3:r}
    if u>1:caps[2]=rng.randint(r-u+1,r)
    allowed=[{2,3,rng.randrange(2)} for _ in range(k)]
    rc=[rng.choice(sorted(a)) for a in allowed] if groups else [3]*k
    colors={};pools={};nextid=0
    for c in set(rc):
        pools[c]=list(range(nextid,nextid+r+2));nextid+=r+2
        colors.update((a,c) for a in pools[c])
    x=[]
    for i in range(k):
        n=Counter();row=set()
        for _ in range(r):
            c=rng.choice([c for c in sorted(allowed[i]) if n[c]<caps[c]]);n[c]+=1
            if c==rc[i]:a=rng.choice([a for a in pools[c] if a not in row])
            else:a=nextid;nextid+=1;colors[a]=c
            row.add(a)
        x.append(row)
    S=Weak(x,colors,caps);rep={a for a,m in Counter(a for row in x for a in row).items() if m>1}
    for _ in range(8*r*k):
        i,j=rng.sample(range(k),2);a=rng.choice(sorted(S.rows[i]));b=rng.choice(sorted(S.rows[j]))
        if colors[a] not in allowed[j] or colors[b] not in allowed[i]:continue
        if a in rep and colors[a]!=rc[j] or b in rep and colors[b]!=rc[i]:continue
        if S.legal(i,a,b) and S.legal(j,b,a):S.swap(i,j,a,b)
    assert union_nodouble(x,S.rows,colors,caps) and mono_support(x,S.rows,colors)
    return x,S.rows,colors,caps

def main(seed=281229,trials=1000):
    rng=Random(seed);stats=Counter();n=0
    for r in range(3,13):
        for s in (3,6,9,12,15,18):
            for near in (False,True):
                for rc in range(3):
                    for _ in range(5):
                        x,y,c,u=periodic_fixture(r,s,rng,near,rc)
                        S=Weak(x,c,u);S.ordinary(list(range(s)),list(range(s)));assert S.rows==y
                        stats.update(S.stats);n+=1
    for r in range(3,13):
        for marked in (False,True):
            for _ in range(30):
                x,y,c,u,I,A=forced_double(r,rng,marked)
                S=Weak(x,c,u)
                if marked:S.marked(I,A)
                else:S.ordinary(I,A)
                assert S.rows==y;stats.update(S.stats);n+=1
    for r in (8,10,12,14):
        for first in (False,True):
            for two_blocks in (False,True):
                x,y,c,u,I,A=bad_double_fixture(r,rng,first,two_blocks)
                S=Weak(x,c,u);S.marked(I,A);assert S.rows==y and S.stats['shortcut']==(2 if two_blocks else 1)
                stats.update(S.stats);n+=1
    local=n
    for t in range(trials):
        r=rng.randint(3,12);k=rng.randint(2,10);nc=rng.randint(2,6)
        x,y,c,u=random_instance(r,k,nc,rng,bool(t%2));S=Weak(x,c,u);S.route(y,marks=bool(t%3));stats.update(S.stats);n+=1
    print('PASS',n,'cases',local,'local',n-local,'global',seed,dict(sorted(stats.items())))
    branches=Counter();total=0;ss=Counter()
    for t in range(trials):
        r=rng.randint(3,12);k=rng.randint(2,10)
        x,y,c,u=union_fixture(r,k,rng,bool(t%2));branch,S=solve_union(x,y,c,u)
        branches[branch]+=1;ss.update(S.stats);total+=1
    for r in range(3,10):
        for k in (4,5,7,9):
            for repeat in (False,True):
                x,y,c,u,force=dynamic_fixture(r,k,repeat);u[max(u)+1]=1
                branch,S=solve_union(x,y,c,u,force=force);assert branch=='dynamic';branches[branch]+=1;ss.update(S.stats);total+=1
    for repeat in (False,True):
        x,y,c,u,force=slot_fixture()
        if repeat:x,y,c,force=merge_slot_repeat(x,y,c,force)
        # Introduce a weak equality without changing active row supports:
        # reduce the unused quota of a newly introduced colour.
        u[max(u)+1]=2
        branch,S=solve_union(x,y,c,u,force=force);assert branch.startswith('slot-');branches[branch]+=1;ss.update(S.stats);total+=1
    print('UNION SHARP PASS',total,dict(branches),dict(sorted(ss.items())))
    small=Counter();n=0
    for r in (3,4,5):
        for s in (3,6,9,12,15,18,21):
            for _ in range(40):
                x,y,c,u=arbitrary_periodic(r,s,rng);S=Weak(x,c,u);S.ordinary(list(range(s)),list(range(s)),False);assert S.rows==y
                small.update(S.stats);n+=1
                if r==4:
                    x,y,c,u=arbitrary_periodic(r,s,rng,True);S=Weak(x,c,u);S.ordinary(list(range(s)),list(range(s)),False);assert S.rows==y
                    small.update(S.stats);n+=1
    local=n
    for _ in range(trials):
        r=rng.randint(3,5);k=rng.randint(2,12);nc=rng.randint(2,6)
        x,y,c,u=arbitrary_global(r,k,nc,rng);S=Weak(x,c,u);S.route(y,marks=False,monochrome=False);small.update(S.stats);n+=1
    rank6_obstruction()
    print('SMALL-RANK PASS',n,local,'local',n-local,'global',dict(sorted(small.items())),'rank6 witness PASS')
    high=Counter();n=0
    for r in range(6,16):
        for s in (3,6,9,12,15,18):
            for _ in range(20):
                x,y,c,u=arbitrary_periodic(r,s,rng,high=True);S=Weak(x,c,u);S.ordinary(list(range(s)),list(range(s)),False);assert S.rows==y
                high.update(S.stats);n+=1
    for t in range(trials):
        r=rng.randint(6,15);k=rng.randint(2,5) if t%2 else rng.randint(2,10);nc=rng.randint(2,6)
        x,y,c,u=arbitrary_global(r,k,nc,rng,high=not bool(t%2));S=Weak(x,c,u);S.route(y,marks=False,monochrome=False);high.update(S.stats);n+=1
    print('HIGH-CAP/SHORT-LENGTH PASS',n,dict(sorted(high.items())))


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=1000);p.add_argument('--seed',type=int,default=281229);a=p.parse_args();main(a.seed,a.trials)
