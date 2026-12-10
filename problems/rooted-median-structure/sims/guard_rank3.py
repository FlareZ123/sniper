#!/usr/bin/env python3
"""Necessary rank-three CNF, normalized weak lift and actual three-tag root.
Read the associated mathematical proof for the conditions and scope.
All masks use ambient coordinates 0..d-1; a,b,c,t=1,2,4,8.
"""
import argparse,itertools,os

def subsets(m):
    a=m
    while True:
        yield a
        if not a:return
        a=(a-1)&m

def gen(d,r,S,out,*,firststep=False,all_lifts=False,oriented=False,guards=True,meet=False,boundary=False):
    n=1<<d; D=n-1; bits=[1<<i for i in range(d)]; tags=[b for b in bits if b&S]; outside=D^S; obits=[b for b in bits if b&outside]; contexts=list(subsets(outside)); B=((1<<r)-1)<<4; Z=(D^15)^B
    assert S.bit_count()==3 and S&8 and 2<=r<=d-6
    V=lambda x:x+1
    H=lambda i,x:n+i*(n//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
    Hbit=lambda b,x:H(b.bit_length()-1,x)
    nv=n+d*n//2; nc=0
    T={V(S)}; F=set()
    for x in range(n):
        ctx=x&~15;y=x&15
        if x.bit_count()<3:F.add(V(x))
        if ctx==B:
            if (not y&8 and y&2) or (y&8 and not (y&1 and not y&4)):T.add(V(x))
            else:F.add(V(x))
        if not y&10 and ((B&~ctx).bit_count()<2 or (ctx&~B).bit_count()<2):F.add(V(x))
    if T&F:
        with open(out,'w') as f:f.write('p cnf 1 1\n0\n')
        return
    for i,b in enumerate(bits):
        for x in range(n):
            if x&b:continue
            h=H(i,x)
            if V(x) in F or V(x|b) in F:F.add(h)
            elif V(x) in T and V(x|b) in T:T.add(h)
    f=open(out+'.body','w',buffering=2**20)
    def emit(c):
        nonlocal nc
        f.write(' '.join(map(str,c))+' 0\n');nc+=1
    def add(*c):
        if any(v in T or -v in F for v in c):return
        c=[v for v in c if v not in F and -v not in T];emit(c)
    def new():
        nonlocal nv
        nv+=1;return nv
    for v in sorted(T):emit([v])
    for v in sorted(F):emit([-v])
    for p,q in itertools.combinations(bits,2):add(*(V(x) for x in subsets(D^(p|q)) if x.bit_count()>=3))
    for i,b in enumerate(bits):
        for x in subsets(D^b):
            h=H(i,x);add(-h,V(x));add(-h,V(x|b));add(h,-V(x),-V(x|b))
    for tri in itertools.combinations(bits,3):
        mask=sum(tri); free=list(subsets(mask))
        for x in subsets(D^mask):
            for z in (0,*tri):add(V(x|z),*(-V(x|y) for y in free if y!=z))
    print('base',nv,nc,flush=True)
    # Absence of a fixed face, exact binary recursion.
    E={}
    for a in range(n):
        for b in subsets(D^a):E[a,b]=new()
    for (a,b),e in E.items():
        u=D^(a|b)
        if not u:add(-e,-V(a));add(e,V(a))
        else:
            t=u&-u;lo=E[a,b|t];hi=E[a|t,b]
            add(-e,lo);add(-e,hi);add(e,-lo,-hi)
    # Proven proper-face theorem in dimensions below d. Empty faces satisfy it.
    for a,b in E:
        if V(a) in T or not (a or b):continue
        u=[p for p in bits if p&~(a|b)]
        if len(u)>=2:add(V(a),*(E[a,b|p|q] for p,q in itertools.combinations(u,2)))
    # Balanced separation from every incomplete downward square.
    for p,q in itertools.combinations(bits,2):
        pair=p|q;u=D^pair
        for x in subsets(u):
            if V(x) in T or any(V(x|z) in F for z in (p,q,pair)):continue
            trig=(-V(x|p),-V(x|q),-V(x|pair),V(x))
            if x.bit_count()<2 or (u^x).bit_count()<2:add(*trig);continue
            for b in bits:
                if b&x:add(*trig,E[x^b,pair])
                elif b&u:add(*trig,E[0,pair|((u^x)^b)])
    # Upper-top lemma: any downward edge has a witness outside upper endpoint.
    for i,b in enumerate(bits):
        for x in subsets(D^b):
            if H(i,x) in F:continue
            add(-H(i,x),*(-E[b|j,0] for j in bits if not (x|b)&j))
    # Each coordinate occurs in a size-three minimal transversal, from proper lower facet.
    # Already a consequence of E proper-face clauses, written explicitly for propagation.
    for b in bits:add(*(E[0,b|p|q] for p,q in itertools.combinations([p for p in bits if p!=b],2)))
    print('face+escape',nv,nc,flush=True)
    if guards:
        # For each ordered deletion word w, choose unique least context g_w,
        # or inactive if the relevant cone has no lower vertex.
        words=[()] + [w for k in (1,2,3) for w in itertools.permutations(tags,k)]
        g={};active={};gb={};wordmask={w:S^sum(w) for w in words}
        true=new();add(true);false=new();add(-false)
        active[()]=true;g[()]={0:true};gb[()]={b:false for b in obits}
        def atmostone(lits):
            if len(lits)<=1:return
            p=lits[0]
            for x in lits[1:]:
                add(-p,-x);q=new();add(-p,q);add(-x,q);p=q
        for w in words[1:]:
            p=w[:-1];tag=wordmask[w];up=wordmask[p];b=w[-1]
            active[w]=new();g[w]={};gb[w]={q:new() for q in obits}
            add(-active[w],active[p])
            for z in contexts:
                if V(tag|z) in F or V(up|z) in F:continue
                q=new();g[w][z]=q
                add(-q,active[w]);add(-q,V(tag|z));add(-q,V(up|z))
                for bit in obits:add(-q,gb[w][bit] if z&bit else -gb[w][bit])
            add(-active[w],*g[w].values());atmostone(list(g[w].values()))
            for bit in obits:add(-active[w],-gb[p][bit],gb[w][bit])
            # Every actual target vertex in a parent's cone contains the child guard.
            for u,pu in g[p].items():
                for z in subsets(outside^u):
                    y=u|z
                    if V(tag|y) in F:continue
                    add(-pu,-V(tag|y),active[w])
                    for bit in obits:
                        if not bit&y:add(-pu,-V(tag|y),-gb[w][bit])
        # Cover in every sub-cone, not only the original root. Extend by all
        # permutations of additional deleted tags. The first path is monotone.
        for w in words:
            tag=wordmask[w]
            remaining=[b for b in tags if tag&b]
            for count in range(1,len(remaining)+1):
                for more in itertools.combinations(remaining,count):
                    target=tag^sum(more)
                    ws=[w+v for v in itertools.permutations(more)]
                    for u,pu in g[w].items():
                        for z in subsets(outside^u):
                            y=u|z
                            if V(target|y) in F:continue
                            choices=[q for v in ws for m,q in g[v].items() if m&y==m]
                            add(-pu,-V(target|y),*choices)
        # Pair feasibility is exactly feasibility on the guard witnesses.
        for p,q in itertools.combinations(bits,2):
            add(*(v for w in words for z,v in g[w].items() if not (wordmask[w]|z)&(p|q)))
        # Two-letter diamond: crossing both tag boundaries. See proof.
        for w in words:
            rem=[b for b in tags if wordmask[w]&b]
            for i,j in itertools.combinations(rem,2):
                wi=w+(i,);wj=w+(j,);wij=wi+(j,);wji=wj+(i,)
                add(-active[wi],-active[wj],-active[wij],active[wji])
                add(-active[wi],-active[wj],-active[wji],active[wij])
                trig=(-active[wij],-active[wji])
                A,Bb,U,W=gb[wi],gb[wj],gb[wij],gb[wji]
                ca=[];cb=[]
                for bit in obits:
                    a,b,u,v=A[bit],Bb[bit],U[bit],W[bit]
                    # B union U = A union V. A subset U, B subset V.
                    add(*trig,-b,a,v);add(*trig,-u,a,v)
                    add(*trig,-a,b,u);add(*trig,-v,b,u)
                    # Cross obstruction, exact auxiliary bits.
                    x=new();y=new();ca.append(x);cb.append(y)
                    add(-x,a);add(-x,v);add(-x,-b);add(x,-a,-v,b)
                    add(-y,b);add(-y,u);add(-y,-a);add(y,-b,-u,a)
                for bit in obits:
                    add(*trig,-U[bit],Bb[bit],*ca)
                    add(*trig,-W[bit],A[bit],*cb)
        print('guards',nv,nc,flush=True)
    # Pairwise first-step isometry (optional; otherwise lazy exact cuts).
    if firststep:
        for x in range(n):
            if V(x) in F:continue
            for y in range(n):
                if V(y) in F or (x^y).bit_count()<2:continue
                add(-V(x),-V(y),*(V(x^b) for b in bits if b&(x^y)))
        for i,b in enumerate(bits):
            labels=[x for x in subsets(D^b) if H(i,x) not in F]
            for x in labels:
                for y in labels:
                    if (x^y).bit_count()<2:continue
                    add(-H(i,x),-H(i,y),*(H(i,x^c) for c in bits if c&(x^y)))
        print('firststep',nv,nc,flush=True)
    if meet:
        for x in range(n):
            if V(x) in F:continue
            for y in range(x+1,n):
                if V(y) in F:continue
                m=x&y
                if m==x or m==y or V(m) in T:continue
                add(-V(x),-V(y),V(m),E[0,D^m])
                for b in bits:
                    if not (x|y)&b:add(-V(x),-V(y),V(m),E[b,D^(m|b)])
        print('meet',nv,nc,flush=True)
    if boundary:
        for i,b in enumerate(bits):
            u=D^b
            for x in subsets(u):
                if H(i,x) in F:continue
                for delta in subsets(u^x):
                    if delta.bit_count()<2:continue
                    y=x|delta
                    if H(i,y) in F:continue
                    for t in subsets(delta):
                        if not t or t==delta:continue
                        z=x|t;add(-H(i,x),-H(i,y),-V(z|b),H(i,z))
        print('boundary',nv,nc,flush=True)
    if oriented:
        # Prior all-orientation facet and rank-two theorem in full family.
        Q={}
        for tri in itertools.combinations(bits,3):
            t=sum(tri);free=list(subsets(t));u=D^t
            for B0 in subsets(u):
                for z in free:
                    if z.bit_count()<2:continue
                    m=V(B0|z);ps=[V(B0|s) for s in free if s!=z]
                    if m in T or any(v in F for v in ps):continue
                    p=new();add(-p,-m)
                    for v in ps:add(-p,v)
                    add(p,m,*(-v for v in ps))
                    for a,b in itertools.combinations(tri,2):
                        pair=a|b;A=z&pair;C=pair^A;Q.setdefault((0,0,A,C),[]).append(p)
                        for i in bits:
                            if u&i:Q.setdefault((B0&i,i^(B0&i),A,C),[]).append(p)
        for key,ps in list(Q.items()):
            q=new();Q[key]=q;add(-q,*ps)
            for p in ps:add(q,-p)
        def conditions(x,a,b):
            u=D^(a|b);cs=[]
            for p,q in itertools.combinations([p for p in bits if p&u],2):
                pair=p|q;R=x&pair;ss=pair^R;cs.append(E[a|R,b|ss]);qq=Q.get((a,b,R,ss))
                if qq is not None:cs.append(qq)
            return cs
        for b in bits:
            for x in range(n):
                if V(x) in T:continue
                a=x&b;add(V(x),*conditions(x,a,b^a))
        for x in range(n):
            if V(x) in T:continue
            ys=[V(x^m) for m in bits+[p|q for p,q in itertools.combinations(bits,2)] if V(x^m) not in F]
            if not ys:continue
            if any(v in T for v in ys):add(V(x),*conditions(x,0,0))
            else:
                q=new()
                for v in ys:add(-v,q)
                add(-q,*ys);add(-q,V(x),*conditions(x,0,0))
        print('oriented',nv,nc,flush=True)
    if all_lifts:
        for t in bits:
            if t==8:continue
            ss=[]
            for a,b,c in itertools.permutations([j for j in bits if j!=t],3):
                free=a|b|c|t;u=D^free
                for B0 in subsets(u):
                    # rank-three d10 context2 case already excluded.
                    if not 3<=B0.bit_count()<=d-6:continue
                    yes=[];no=[]
                    for z in subsets(free):
                        if (not z&t and z&b) or (z&t and not(z&a and not z&c)):yes.append(V(B0|z))
                        else:no.append(V(B0|z))
                    if any(v in F for v in yes) or any(v in T for v in no):continue
                    q=new();ss.append(q)
                    for v in yes:add(-q,v)
                    for v in no:add(-q,-v)
                    for i in bits:
                        if B0&i:add(-q,E[B0^i,t|b])
                        elif u&i:add(-q,E[0,t|b|((u^B0)^i)])
            add(*ss);print('lift',t,len(ss),nv,nc,flush=True)
    # Lex orbit reduction for permutations within fixed lift context and zeros,
    # also preserving the actual tag support S.
    for group in (B&S,B&~S,Z&S,Z&~S):
        for a,b in itertools.combinations([p for p in bits if p&group],2):
            p=new();add(p)
            for x in range(n):
                if not x&a or x&b:continue
                y=x^a^b;q=new();add(-p,-V(x),V(y));add(-p,V(x),V(y),q);add(-p,-V(x),-V(y),q);p=q
    f.close()
    with open(out,'wb') as g,open(out+'.body','rb') as f:
        g.write(f'p cnf {nv} {nc}\n'.encode())
        while True:
            chunk=f.read(2**20)
            if not chunk:break
            g.write(chunk)
    os.remove(out+'.body');print(out,nv,nc,flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('r',type=int);p.add_argument('S',type=int);p.add_argument('out');p.add_argument('--firststep',action='store_true');p.add_argument('--all-lifts',action='store_true');p.add_argument('--oriented',action='store_true');p.add_argument('--no-guards',action='store_true');p.add_argument('--meet',action='store_true');p.add_argument('--boundary',action='store_true');a=p.parse_args();gen(a.d,a.r,a.S,a.out,firststep=a.firststep,all_lifts=a.all_lifts,oriented=a.oriented,guards=not a.no_guards,meet=a.meet,boundary=a.boundary)
