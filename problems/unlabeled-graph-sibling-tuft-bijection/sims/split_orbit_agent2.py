"""Polynomial clique-star canonization and feature-stabilizer parity.
For graphs pruning to one vertex, or patches with a marked nonempty port set
pruning to one port. Integer adjacency rows; vertices 0,...,n-1.
"""
from collections import defaultdict
from itertools import permutations
from random import Random
import sys

def pruning_history(rows, ports=None, false=True):
    n=len(rows); active=(1<<n)-1; hist=[]
    while active.bit_count()>1:
        V=[u for u in range(n) if active>>u&1]
        step=None
        for u in V:
            if ports is not None and ports>>u&1: continue
            nbr=rows[u]&active
            if nbr.bit_count()==1:
                step=(u,nbr.bit_length()-1,'L');break
        if step is None:
            for i,u in enumerate(V):
                for v in V[i+1:]:
                    if ports is not None and (ports>>u^ports>>v)&1: continue
                    if (rows[u]^rows[v]) & active & ~((1<<u)|(1<<v)): continue
                    true=rows[u]>>v&1
                    if true or false:
                        step=(u,v,'T' if true else 'F');break
                if step is not None:break
        if step is None: raise ValueError('not singleton-pruning')
        u,v,kind=step;active^=1<<u;hist.append(step)
    root=active.bit_length()-1
    assert ports is None or ports>>root&1
    return root,hist

class Tree:
    def __init__(self, rows, ports=None, false=True):
        self.n=len(rows);self.ports=ports
        root,hist=pruning_history(rows,ports,false)
        self.adj={root:set()};self.kind={};self.center={};self.marker=None
        if ports is not None:
            self.marker=self.n;self.adj[self.marker]={root};self.adj[root].add(self.marker)
        new=self.n+1
        for u,v,kind in reversed(hist):
            if not self.adj[v]:
                assert kind!='F' and len(self.adj)==1
                self.adj[v].add(u);self.adj[u]={v};continue
            w=next(iter(self.adj[v]));assert len(self.adj[v])==1
            b=new;new+=1
            self.adj[v]={b};self.adj[u]={b};self.adj[w].remove(v);self.adj[w].add(b)
            if self.center.get(w)==v:self.center[w]=b
            self.adj[b]={u,v,w}
            if kind=='T':self.kind[b]='C'
            else:self.kind[b]='S';self.center[b]=v if kind=='L' else w
        # Reduce all permissible degenerate joins; each removes one bag.
        while True:
            pair=None
            for a,ka in self.kind.items():
                for b in self.adj[a]:
                    if b<=a or self.kind.get(b)!=ka:continue
                    if ka=='C' or ((self.center[a]==b) != (self.center[b]==a)):
                        pair=(a,b,ka);break
                if pair:break
            if pair is None:break
            a,b,ka=pair
            c=new;new+=1
            self.adj[c]=(self.adj[a]|self.adj[b])-{a,b}
            self.kind[c]=ka
            if ka=='S':self.center[c]=self.center[b] if self.center[a]==b else self.center[a]
            for w in self.adj[c]:
                self.adj[w]-={a,b};self.adj[w].add(c)
                if self.center.get(w) in (a,b):self.center[w]=c
            for q in (a,b):
                del self.adj[q];del self.kind[q];self.center.pop(q,None)
        assert all(len(self.adj[b])>=3 for b in self.kind)
        assert all(len(self.adj[v])<=1 for v in self.adj if v not in self.kind)
        self.root=self._roots()

    def _roots(self):
        if self.marker is not None:return (self.marker,)
        live=set(self.adj);deg={u:len(self.adj[u]) for u in live}
        leaves={u for u in live if deg[u]<=1}
        while len(live)>2:
            live-=leaves;nxt=set()
            for u in leaves:
                for v in self.adj[u]&live:
                    deg[v]-=1
                    if deg[v]<=1:nxt.add(v)
            leaves=nxt
        return tuple(sorted(live))

    def _role(self,u,v):
        return 'H' if self.center.get(u)==v and u in self.center else ('E' if u in self.center else 'N')

    def code(self,colors=None,marks=None):
        """colors tuples; marks counts per vertex (e.g. 0,1,2), encoded as part
        of color. For multiple mark sorts, caller must also encode each sort.
        Returns canonical code and whether an odd feature automorphism exists.
        """
        n=self.n
        if colors is None:colors=[()]*n
        if marks is None:marks=[0]*n
        def rec(u,parent):
            lab=self.kind.get(u,'V')
            if lab=='V':
                if u==self.marker:attrs=(1,);p=0
                else:attrs=(0,0 if self.ports is None else self.ports>>u&1)+tuple(colors[u])+(marks[u],);p=marks[u]&1
            else:attrs=();p=0
            keys=[];seen=set();odd=False
            for v in self.adj[u]:
                if v==parent:continue
                sub,par,bad=rec(v,u);key=(self._role(u,v),sub)
                odd|=bad or (key in seen and bool(par))
                seen.add(key);keys.append(key);p^=par
            return (lab,attrs,self._role(u,parent),tuple(sorted(keys))),p,odd
        if len(self.root)==1:
            key,p,odd=rec(self.root[0],None);return key,odd
        u,v=self.root;cu,pu,bu=rec(u,v);cv,pv,bv=rec(v,u)
        return ('R',tuple(sorted((cu,cv)))),bu or bv or (cu==cv and bool(pu))

    def reconstruct(self):
        """Exact accessibility rows, including marker if present."""
        n=self.n+(self.marker is not None);out=[0]*n
        for u in range(n):
            todo=[(u,None)]
            while todo:
                v,p=todo.pop()
                if v!=u and v not in self.kind:out[u]|=1<<v
                for w in self.adj[v]:
                    if w==p:continue
                    if v in self.center and p is not None and self.center[v] not in (p,w):continue
                    todo.append((w,v))
        return tuple(out)

def direct_toggle(tree,optional,fixed,selected,basecolors=None):
    """One-toggle involution on admissible optional-subset orbits.
    No subset enumeration, automorphism enumeration, or matching search.
    fixed is a list of masks, one per fixed negative-feature sort.
    Returns a representative obtained by toggling one original vertex.
    """
    from functools import lru_cache
    n=tree.n
    assert optional and not selected&~optional
    if basecolors is None:basecolors=[()]*n
    attrs={};counts={};children={};leafmask={};base={}
    def make(u,p):
        if u not in tree.kind and u!=tree.marker:
            fs=tuple(f>>u&1 for f in fixed)
            a=(0,0 if tree.ports is None else tree.ports>>u&1)+tuple(basecolors[u])+(optional>>u&1,)+fs
            bit=1<<u;c=sum(fs)
        elif u==tree.marker:a=(1,);bit=0;c=0
        else:a=();bit=0;c=0
        attrs[u]=(tree.kind.get(u,'V'),a,tree._role(u,p));counts[u]=c
        children[u]=[(tree._role(u,v),v) for v in tree.adj[u] if v!=p]
        leafmask[u]=bit
        for role,v in children[u]:
            make(v,u);leafmask[u]|=leafmask[v];counts[u]+=counts[v]
        base[u]=attrs[u]+(tuple(sorted((role,base[v]) for role,v in children[u])),)
    if len(tree.root)==1:
        root=tree.root[0];make(root,None)
    else:
        u,v=tree.root;make(u,v);make(v,u);root=-1
        attrs[root]=('R',(),'N');children[root]=[('N',u),('N',v)]
        leafmask[root]=leafmask[u]|leafmask[v];counts[root]=counts[u]+counts[v]
        base[root]=attrs[root]+(tuple(sorted((role,base[v]) for role,v in children[root])),)
    @lru_cache(None)
    def deco(u,sel):
        # sel is restricted to the original leaves of this subtree.
        lab,a,role=attrs[u]
        bit=(sel>>u)&1 if 0<=u<n else 0
        return (lab,a+(bit,),role,tuple(sorted((r,deco(v,sel&leafmask[v])) for r,v in children[u])))
    def markpar(u,sel):return (counts[u]+(sel&leafmask[u]).bit_count())&1
    def admissible(u,sel):
        seen=set()
        for r,v in children[u]:
            k=(r,deco(v,sel&leafmask[v]))
            if k in seen and markpar(v,sel):return False
            seen.add(k)
            if not admissible(v,sel):return False
        return True
    assert admissible(root,selected)
    def toggle(u):
        if 0<=u<n and optional>>u&1:return u
        eligible=[(r,base[v]) for r,v in children[u] if optional&leafmask[v]]
        assert eligible
        key=min(eligible)
        pairs=[]
        for r,v in children[u]:
            if (r,base[v])!=key:continue
            j=toggle(v);s=selected&leafmask[v]
            now=deco(v,s);other=deco(v,s^(1<<j));odd=markpar(v,selected)
            pair=(other,now) if odd else (now,other)
            pairs.append((pair,-odd,j))
        # First occurring pair, preferring its odd member if present.
        # Ties are identical child states and hence equivalent choices.
        return min(pairs)[2]
    j=toggle(root);ans=selected^(1<<j)
    assert admissible(root,ans)
    return ans

def orbit_matching(tree,optional,fixed,basecolors=None):
    """Return canonical admissible one-toggle perfect matching and reps.
    Fixed may be a list of masks (one per negative feature sort).
    """
    n=tree.n
    if basecolors is None:basecolors=[()]*n
    B=[u for u in range(n) if optional>>u&1]
    assert B
    keys={};reps={};par={};edges=defaultdict(set)
    for mask in range(1<<len(B)):
        S=sum(1<<u for j,u in enumerate(B) if mask>>j&1)
        bits=[tuple(f>>u&1 for f in fixed)+(S>>u&1,) for u in range(n)]
        colors=[tuple(basecolors[u])+(optional>>u&1,)+bits[u] for u in range(n)]
        key,bad=tree.code(colors,[sum(x) for x in bits])
        if not bad:keys[mask]=key;reps.setdefault(key,mask);par[key]=mask.bit_count()&1
    for mask,key in keys.items():
        if par[key]:continue
        for j in range(len(B)):
            target=keys.get(mask^(1<<j))
            if target is not None:edges[key].add(target)
    owner={}
    # Iterative augmenting paths: avoid recursion depth exponential in m.
    for root in sorted(k for k in reps if not par[k]):
        pending=[root];pred={root:None};prev={};tail=None
        while pending and tail is None:
            a=pending.pop()
            for b in sorted(edges[a]):
                if b in prev:continue
                prev[b]=a
                if b not in owner:tail=b;break
                c=owner[b]
                if c not in pred:pred[c]=b;pending.append(c)
        assert tail is not None
        b=tail
        while b is not None:
            a=prev[b];owner[b]=a;b=pred[a]
    assert len(owner)*2==len(reps)
    matching={}
    for b,a in owner.items():matching[a]=b;matching[b]=a
    return matching,reps,keys

def expand(rows,ports,u,kind):
    n=len(rows)
    if kind=='L':nbr=1<<u;newport=0
    elif kind=='T':nbr=rows[u]|(1<<u);newport=ports>>u&1 if ports is not None else 0
    else:nbr=rows[u];newport=ports>>u&1 if ports is not None else 0
    return tuple(r|(((nbr>>i)&1)<<n) for i,r in enumerate(rows))+(nbr,),None if ports is None else ports|(newport<<n)

def permute(rows,ports,p):
    n=len(rows)
    new=[0]*n;newports=None if ports is None else 0
    for i in range(n):
        new[p[i]]=sum(1<<p[j] for j in range(n) if rows[i]>>j&1)
        if ports is not None and ports>>i&1:newports|=1<<p[i]
    return tuple(new),newports

def parity(seq):return sum(seq[i]>seq[j] for i in range(len(seq)) for j in range(i+1,len(seq)))&1

def brute_odd(rows,ports,colors,features):
    n=len(rows)
    groups=defaultdict(list)
    for u in range(n):groups[(None if ports is None else ports>>u&1,colors[u],rows[u].bit_count())].append(u)
    blocks=list(groups.values())
    p=list(range(n))
    def go(i):
        if i==len(blocks):
            if not any((rows[u]>>v&1)!=(rows[p[u]]>>p[v]&1) for u in range(n) for v in range(u)):
                return sum(parity([p[u] for u in range(n) if f>>u&1]) for f in features)&1
            return False
        block=blocks[i]
        for order in permutations(block):
            for u,v in zip(block,order):p[u]=v
            if go(i+1):return True
        return False
    return bool(go(0))

def check(max_n=7):
    rng=Random(2594);rec_checks=0;par_checks=0;match_checks=0;direct_checks=0;types={}
    for tag,portstart,false in [('LT',1,False),('LTF',1,True),('DH',None,True)]:
        level=[((0,),portstart)];counts=[]
        for n in range(1,max_n+1):
            counts.append(len(level));nextlevel={}
            for rows,ports in level:
                t=Tree(rows,ports,false)
                expected=rows if ports is None else tuple(r|(((ports>>i)&1)<<n) for i,r in enumerate(rows))+(ports,)
                assert t.reconstruct()==expected
                rec_checks+=1
                # Several feature colors, with independent twists and relabeling.
                for _ in range(2 if n<=6 else 1):
                    features=[rng.randrange(1<<n),rng.randrange(1<<n)]
                    colors=[(rng.randrange(2),)+tuple(f>>u&1 for f in features) for u in range(n)]
                    marks=[sum(f>>u&1 for f in features) for u in range(n)]
                    code,bad=t.code(colors,marks)
                    assert bad==brute_odd(rows,ports,colors,features),(tag,rows,ports,features,code)
                    p=list(range(n));rng.shuffle(p);rr,pp=permute(rows,ports,p)
                    cc=[None]*n;mm=[None]*n
                    for u in range(n):cc[p[u]]=colors[u];mm[p[u]]=marks[u]
                    assert Tree(rr,pp,false).code(cc,mm)==(code,bad)
                    par_checks+=1
                if n<=6 or rng.random()<0.15:
                    optional=rng.randrange(1,1<<n);fixed=[rng.randrange(1<<n)]
                    def state(sel):
                        bits=[(fixed[0]>>u&1,sel>>u&1) for u in range(n)]
                        cc=[(optional>>u&1,)+bits[u] for u in range(n)]
                        return t.code(cc,[sum(x) for x in bits])
                    # Test all admissible optional subsets for small graphs, or a
                    # deterministic sample on larger inputs.
                    B=[u for u in range(n) if optional>>u&1]
                    masks=list(range(1<<len(B))) if n<=5 else rng.sample(range(1<<len(B)),min(12,1<<len(B)))
                    partners={}
                    for mask in masks:
                        sel=sum(1<<u for j,u in enumerate(B) if mask>>j&1)
                        key,bad=state(sel)
                        if bad:continue
                        ans=direct_toggle(t,optional,fixed,sel)
                        assert (sel^ans).bit_count()==1 and not (sel^ans)&~optional
                        out,bad2=state(ans);assert not bad2
                        inv=direct_toggle(t,optional,fixed,ans)
                        assert state(inv)==(key,False)
                        if key in partners:assert partners[key]==out
                        partners[key]=out
                        # Equivariance at orbit level under a fresh relabeling.
                        p=list(range(n));rng.shuffle(p);rr,pp=permute(rows,ports,p)
                        def pm(x):return sum(1<<p[u] for u in range(n) if x>>u&1)
                        tt=Tree(rr,pp,false)
                        ans2=direct_toggle(tt,pm(optional),[pm(fixed[0])],pm(sel))
                        bits=[(pm(fixed[0])>>u&1,ans2>>u&1) for u in range(n)]
                        assert tt.code([(pm(optional)>>u&1,)+bits[u] for u in range(n)],[sum(x) for x in bits])==(out,False)
                        direct_checks+=1
                if n<=5 or rng.random()<0.012:
                    optional=rng.randrange(1,1<<n);fixed=[rng.randrange(1<<n)]
                    matching,reps,keys=orbit_matching(t,optional,fixed)
                    assert all(matching[v]==k for k,v in matching.items())
                    assert all(any(keys.get(mask^(1<<j))==matching[key] for mask,kk in keys.items() if kk==key for j in range(optional.bit_count())) for key in matching)
                    match_checks+=1
                if n==max_n:continue
                for u in range(n):
                    for kind in ('LTF' if false else 'LT'):
                        if ports is None and n==1 and kind=='F':continue
                        rr,pp=expand(rows,ports,u,kind)
                        key,_=Tree(rr,pp,false).code();nextlevel.setdefault(key,(rr,pp))
            level=list(nextlevel.values())
        types[tag]=counts
        print(tag,counts,flush=True)
    assert types['LT']==[1,2,6,21,80,327,1395][:max_n]
    assert types['LTF']==[1,3,11,51,253,1373,7759][:max_n]
    assert types['DH']==[1,1,2,6,18,73,308][:max_n]
    print('PASS reconstructions',rec_checks,'parity+relabel',par_checks,'twisted matchings',match_checks,'direct orbit toggles',direct_checks,flush=True)

if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 7)
