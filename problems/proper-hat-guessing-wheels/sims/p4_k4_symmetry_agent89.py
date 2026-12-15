#!/usr/bin/env python3
"""Exact regular endpoint-equivariant K4 path search; optional full equivariance.
No third-party packages. DIMACS SAT results are independently checked literally.
"""
import argparse, itertools as it, json, pathlib, sys
Q=tuple(range(8)); H=tuple(range(4)); O=tuple(range(4,8))
I=tuple(range(4)); P=tuple(it.permutations(I))
def compose(p,q): return tuple(p[q[i]] for i in I)
def inverse(p): return tuple(p.index(i) for i in range(len(p)))
def powers(p): return [I,p,compose(p,p),compose(p,compose(p,p))]
def templates():
    # A regular C4 action on H: outsider action of generator and reflection bit.
    reps=[I,(1,0,2,3),(1,0,3,2),(1,2,3,0)]
    for k,p in enumerate(reps):
        for c in range(2):
            yield f"c{k}{c}", "c", powers(p), [0,c,0,c], k==3
    # Regular V4 on H, outsider commuting involutions and reflection character.
    invol=[p for p in P if compose(p,p)==I]
    found=set()
    for p,q in it.product(invol,repeat=2):
        if compose(p,q)!=compose(q,p): continue
        A=[I,p,q,compose(p,q)]
        for c,d in it.product(range(2),repeat=2):
            chi=[0,c,d,c^d]
            found.add(min((compose(s,compose(A[g],inverse(s))),
                           compose(s,compose(A[h],inverse(s))),chi[g],chi[h])
                          for s in P for g,h in it.permutations([1,2,3],2)))
    assert len(found)==13
    for k,(p,q,c,d) in enumerate(sorted(found)):
        A=[I,p,q,compose(p,q)]
        full=all(all(A[g][x]!=x for x in I) for g in [1,2,3]) and c==d==0
        yield f"v{k:02d}", "v", A, [0,c,d,c^d], full

class CNF:
    def __init__(self):
        self.ids={}; self.cs=[]
    def var(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*lits):
        s=set(lits)
        if any(-x in s for x in s):return
        self.cs.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def one(self,vs):
        vs=sorted(set(vs));self.add(*vs)
        for a,b in it.combinations(vs,2):self.add(-a,-b)
    def write(self,p):
        with open(p,"w") as f:
            f.write(f"p cnf {len(self.ids)} {len(self.cs)}\n")
            for c in self.cs:f.write(" ".join(map(str,c))+" 0\n")

def build(template,mode):
    name,group,A,chi,full=template
    F=CNF(); defined=set()
    acts=[]
    for g in H:
        hp=tuple((x+g)%4 if group=="c" else x^g for x in H)
        acts.append(hp+tuple(4+y for y in A[g]))
    inv=[inverse(a) for a in acts]
    def obs_key(h,s,v):
        if mode=="full" or s in (0,3):
            z=tuple(inv[h][x] for x in v)
            if chi[h]: z=z[::-1]
            return (0,3-s if chi[h] else s,z),inv[h]
        return (h,s,v),Q
    def guess(h,s,v,x):
        key,b=obs_key(h,s,v)
        if key not in defined:
            defined.add(key)
            hh,ss,vv=key
            F.one(F.var(("g",hh,ss,vv,y)) for y in Q if y!=hh and y not in vv)
        return F.var(("g",*key,b[x]))
    # Ensure literal tables for all legal observations; equal outer colours allowed.
    for h in H:
        D=[x for x in Q if x!=h]
        for s in range(4):
            for v in it.product(D,repeat=1 if s in (0,3) else 2):
                for x in D:
                    if x not in v:guess(h,s,v,x)
    def hits(h,w):
        a,b,c,d=w
        return [guess(h,0,(b,),a),guess(h,1,(a,c),b),
                guess(h,2,(b,d),c),guess(h,3,(c,),d)]
    # For fixed interior pair b,c, all left or all right outer observations
    # must be covered by at least one of the two hub worlds.
    for h,k in it.combinations(H,2):
        D=[x for x in Q if x not in (h,k)]
        for b,c in it.permutations(D,2):
            t=F.var(("side",h,k,b,c))
            for a in D:
                if a==b:continue
                F.add(-t,guess(h,0,(b,),a),guess(k,0,(b,),a),
                         guess(h,1,(a,c),b),guess(k,1,(a,c),b))
            for d in D:
                if d==c:continue
                F.add(t,guess(h,2,(b,d),c),guess(k,2,(b,d),c),
                        guess(h,3,(c,),d),guess(k,3,(c,),d))
    # Tight alternating-word count: exactly one all-miss eligible hub,
    # and at most one hit in each eligible hub world.
    for a,b in it.permutations(Q,2):
        ms=[]
        for h in H:
            if h in (a,b):continue
            hs=hits(h,(a,b,a,b))
            for x,y in it.combinations(hs,2):F.add(-x,-y)
            m=F.var(("miss",h,a,b));ms.append(m)
            F.add(m,*hs)
            for x in hs:F.add(-m,-x)
        F.one(ms)
    return F,guess

def decode(F,guess,model):
    positive=set()
    for line in pathlib.Path(model).read_text().splitlines():
        if line.startswith("v "): positive.update(int(x) for x in line.split()[1:] if int(x)>0)
    assert all(any((x>0)==(abs(x) in positive) for x in cl) for cl in F.cs), "CNF model fails"
    tab={}
    for h in H:
        D=[x for x in Q if x!=h]
        for s in range(4):
            for v in it.product(D,repeat=1 if s in (0,3) else 2):
                out=[x for x in D if x not in v and guess(h,s,v,x) in positive]
                assert len(out)==1
                tab[h,s,v]=out[0]
    return tab

def path_hit(tab,h,w):
    a,b,c,d=w
    return (tab[h,0,(b,)]==a or tab[h,1,(a,c)]==b or
            tab[h,2,(b,d)]==c or tab[h,3,(c,)]==d)
def words(D,n):
    for w in it.product(D,repeat=n):
        if all(a!=b for a,b in zip(w,w[1:])):yield w
def check_clique(tab):
    n=0
    for h,k in it.combinations(H,2):
        D=[x for x in Q if x not in (h,k)]
        for w in words(D,4):
            assert path_hit(tab,h,w) or path_hit(tab,k,w),(h,k,w)
            n+=1
    assert n==4500
    return n

# Agent69's exact P3 witness (15 cross edges, missing 04).
L=[12579920,14675970,12049443,12013956,14615129,8914139,86747,1204817]
R=[12055792,14641411,9597465,9588818,4391641,14442499,10743809,1332306]
M=list(map(int,"10384593 12021522 12019809 12018681 12001273 9495761 8910033 3282129 4793554 11817347 12782085 12804418 11796870 7079298 4268227 610499 10383961 12581891 13787693 14671916 12553270 9462299 8646683 1200667 10383953 9568263 1179649 2093124 2064385 9437265 8646673 37140 2397401 14090242 14090753 14090306 14090241 2360538 1242 34010 10285649 12586759 13632001 14446660 14417921 9437761 8392697 6436 6599249 10735619 10506753 10735682 10715137 6292050 6533138 86617 2761433 1465731 1465398 745836 1507329 812050 111633 676059".split()))
def digit(row,h):return (row>>(3*h))&7
def p3_hit(h,w,invp):
    h=invp[h];a,b,c=(invp[x] for x in w)
    return digit(L[b],h)==a or digit(M[8*a+c],h)==b or digit(R[b],h)==c
def combine(tab,output):
    # A second K4 component is obtained by arbitrary shore-swapping relabeling
    # and optional path reflection. A P3 witness may be independently relabeled
    # within shores to put its missing edge at any separated cross pair.
    for po,ph in it.product(it.permutations(O),it.permutations(H)):
        p=po+ph;iv=inverse(p)
        for reflect in (False,True):
            def right(h,w):
                ww=tuple(iv[x] for x in w)
                return path_hit(tab,iv[h],ww[::-1] if reflect else ww)
            for h,k in it.product(H,O):
                D=[x for x in Q if x not in (h,k)]
                if not all(path_hit(tab,h,w) or right(k,w) for w in words(D,4)):continue
                p3=(h,)+tuple(x for x in H if x!=h)+(k,)+tuple(x for x in O if x!=k)
                ip3=inverse(p3)
                for u,v in it.combinations(Q,2):
                    D=[x for x in Q if x not in (u,v)]
                    for w in words(D,7):
                        if w[-1]==w[0]:continue
                        if p3_hit(u,w[:3],ip3) or p3_hit(v,w[:3],ip3):continue
                        hu=path_hit(tab,u,w[3:]) if u in H else right(u,w[3:])
                        hv=path_hit(tab,v,w[3:]) if v in H else right(v,w[3:])
                        assert hu or hv,(u,v,w)
                data=dict(right_relabel=p,reflect=reflect,p3_relabel=p3,missing_edge=[h,k])
                pathlib.Path(output).write_text(json.dumps(data,indent=2))
                print("FULL W7 LITERAL VERIFIED",json.dumps(data));return True
    print("No cross edge in tested copies (not impossibility).");return False

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("command",choices=["list","generate","verify"])
    ap.add_argument("--template");ap.add_argument("--mode",choices=["endpoint","full"],default="endpoint")
    ap.add_argument("--out");ap.add_argument("--model")
    a=ap.parse_args();ts=list(templates())
    assert len(ts)==21 and sum(t[-1] for t in ts)==3
    if a.command=="list":
        for t in ts:
            print(t[0],"endpoint")
            if t[-1]:print(t[0],"full")
        return
    t=next(t for t in ts if t[0]==a.template)
    if a.mode=="full":assert t[-1]
    F,guess=build(t,a.mode)
    if a.command=="generate":
        F.write(a.out);print("DIMACS",len(F.ids),len(F.cs));return
    tab=decode(F,guess,a.model);n=check_clique(tab)
    pathlib.Path(a.out).write_text(json.dumps([{"h":h,"s":s,"view":v,"guess":x} for (h,s,v),x in sorted(tab.items())]))
    print("LITERAL K4 VERIFIED",n)
    combine(tab,a.out+".wheel.json")
if __name__=="__main__":main()
