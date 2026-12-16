#!/usr/bin/env python3
"""Direct bounded-stack-effect forest automaton for Stirling lucky masks.

Profiles are exact sets of nondominated control/stack-effect summaries.
Unrestricted and canonical-target profiles are computed together.  The
closure algorithm is finite (not a size cutoff) if it exhausts its queue.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import product
import argparse
import time


def descending(seq):
    return all(a >= b for a,b in zip(seq,seq[1:]))


@lru_cache(maxsize=500000)
def effects_compose(a,b):
    """Top-first stacks. (P,U,h) maps P+S to U+S, top(S)<=h."""
    p,u,h = a
    q,v,k = b
    t = min(len(u),len(q))
    if u[:t] != q[:t]:
        return None
    if len(q) <= len(u):
        rem = u[len(q):]
        if rem:
            if rem[0] > k:
                return None
            c = h
        else:
            c = min(h,k)
        out = v+rem
        # Caps of the operands ensure these are descending.
        assert descending(out)
        return p,out,c
    rem = q[len(u):]
    if rem[0] > h:
        return None
    newp = p+rem
    assert descending(newp)
    return newp,v,k


class Automaton:
    def __init__(self,d,canonical=True):
        self.d=d
        self.R=2*d+1
        self.full=(1<<d)-1
        self.canonical=canonical
        self.states=[]
        for seen in range(1<<d):
            for opened in range(1<<d):
                if opened & ~seen:continue
                for bad in range(1<<d):
                    self.states.append(self.enc(seen,opened,bad))
        self.id_effect=((),(),self.R)
        self.identity=tuple((s,s,(),(),self.R) for s in self.states)
        self.identity_c=tuple((s,s,(),(),self.R) for s in self.states if self.prefix_seen(s)) if canonical else ()
        self.open_u,self.open_c=self.symbol('L')
        self.exit_u,self.exit_c=self.symbol('X')
        self.profiles=[]
        self.profile_to_id={}
        self.by_v=defaultdict(list)
        self.back=[]
        self.transition_cache={}
        self.inner_cache={}
        self.empty=self.intern(0,self.identity,self.identity_c,None)
        self.calls=0

    def enc(self,seen,opened,bad):
        return seen | (opened<<self.d) | (bad<<(2*self.d))

    def dec(self,s):
        f=self.full;d=self.d
        return s&f,(s>>d)&f,(s>>(2*d))&f

    def prefix_seen(self,s):
        seen=s&self.full
        return seen == (1<<seen.bit_count())-1

    def xstep(self,s,rank,c):
        seen,opened,bad=self.dec(s);d=self.d
        if c<=d and (rank>=2*c or seen&(1<<(c-1))):
            return None
        for i in range(1,d+1):
            if rank<2*i and c>=i and not seen&(1<<(i-1)) and c!=i:
                return None
        if c<=d:seen |= 1<<(c-1)
        for p in range(1,d+1):
            if rank<2*p+1 and c>p:bad |= 1<<(p-1)
        return self.enc(seen,opened,bad)

    def symbol(self,ch):
        u=set();cset=set();d=self.d
        for s in self.states:
            seen,opened,bad=self.dec(s)
            canonical_ok=self.canonical and self.prefix_seen(s)
            expected=seen.bit_count()+1
            if ch=='L':
                for p in range(d+1):
                    if p and bad&(1<<(p-1)):continue
                    rank=2*p+1
                    rec=(s,s,(),(rank,),rank)
                    u.add(rec)
                    if canonical_ok:cset.add(rec)
                continue
            for rank in range(1,self.R+1):
                for c in range(1,d+2):
                    t=self.xstep(s,rank,c)
                    if t is not None:
                        rec=(s,t,(rank,),(),rank)
                        u.add(rec)
                        if canonical_ok and c==expected:cset.add(rec)
            for i in range(1,d+1):
                bit=1<<(i-1)
                if not seen&bit or opened&bit:continue
                rank=2*i
                mid=self.enc(seen,opened|bit,bad)
                for c in range(1,d+2):
                    t=self.xstep(mid,rank,c)
                    if t is not None:
                        rec=(s,t,(),(rank,),rank)
                        u.add(rec)
                        if canonical_ok and c==expected:cset.add(rec)
        return tuple(sorted(u)),tuple(sorted(cset))

    @staticmethod
    @lru_cache(maxsize=2000)
    def by_start(rel):
        d=defaultdict(list)
        for s,t,p,u,c in rel:
            d[s].append((t,(p,u,c)))
        return d

    @staticmethod
    def compose(a,b):
        if not a or not b:return ()
        bi=Automaton.by_start(b)
        res={}
        for s,t,p,u,h in a:
            e=(p,u,h)
            for z,f in bi.get(t,()):
                c=effects_compose(e,f)
                if c is None:continue
                q,v,k=c
                key=(s,z,q,v)
                if k>res.get(key,-1):res[key]=k
        return tuple(sorted(key+(h,) for key,h in res.items()))

    def intern(self,v,u,c,back):
        key=(v,u,c)
        if key in self.profile_to_id:return self.profile_to_id[key]
        i=len(self.profiles)
        self.profile_to_id[key]=i
        self.profiles.append(key)
        self.by_v[v].append(i)
        self.back.append(back)
        # Every complete padded forest has <=v unmatched pops and <=2b
        # unmatched pushes, b the number of B opens within this summary.
        for rel in (u,c):
            for s,t,p,w,h in rel:
                o0=self.dec(s)[1];o1=self.dec(t)[1]
                assert not o0&~o1
                assert len(p)<=v and len(w)<=2*(o1^o0).bit_count(), (v,s,t,p,w)
                assert descending(p) and descending(w)
                assert not p or h<=p[-1]
                assert not w or h<=w[-1]
        return i

    def inner(self,label,a):
        key=(label,a)
        if key in self.inner_cache:return self.inner_cache[key]
        v,u,c=self.profiles[a]
        if label=='R':
            u=self.compose(self.open_u,u)
            c=self.compose(self.open_c,c)
        else:
            # V opens occur only in the initial prefix, so every V-containing
            # forest is entered in initial control with an empty actual stack.
            u=tuple(x for x in u if x[0]==0 and not x[2])
            c=tuple(x for x in c if x[0]==0 and not x[2])
        u=self.compose(u,self.exit_u)
        c=self.compose(c,self.exit_c)
        self.inner_cache[key]=(u,c)
        return u,c

    def node(self,label,a,b):
        key=(label,a,b)
        if key in self.transition_cache:return self.transition_cache[key]
        va,ua,ca=self.profiles[a];vb,ub,cb=self.profiles[b]
        if vb or (label=='R' and va) or (label=='V' and va>=2*self.d):
            return None
        v=va+(label=='V')
        if not ua or not ub:
            return None
        u,c=self.inner(label,a)
        u=self.compose(u,ub)
        c=self.compose(c,cb)
        if v:
            u=tuple(x for x in u if not x[2])
            c=tuple(x for x in c if not x[2])
        if not u:
            self.transition_cache[key]=None
            return None
        i=self.intern(v,u,c,(label,a,b))
        self.transition_cache[key]=i
        self.calls+=1
        return i

    def accepts(self,i,canonical=False):
        v,u,c=self.profiles[i]
        if v!=2*self.d:return False
        rel=c if canonical else u
        for s,t,p,w,h in rel:
            if s==0 and not p and not w:
                seen,opened,bad=self.dec(t)
                if seen==opened==self.full:return True
        return False

    def padded(self,i):
        b=self.back[i]
        if b is None:return ''
        label,a,c=b
        return ('V' if label=='V' else 'L')+self.padded(a)+'X'+self.padded(c)

    def close(self,limit=0,verbose=True):
        """Exhaust all reachable profiles; limit=0 means no artificial cutoff."""
        start=time.monotonic();q=0
        # First close the pure-real language. V prefixes are then acyclic
        # by their number of virtual nodes.
        while q<len(self.by_v[0]):
            if limit and len(self.profiles)>limit:
                print('LIMIT',self.d,len(self.profiles),'processed',q,flush=True)
                return False,None
            a=self.by_v[0][q]
            for b in self.by_v[0][:q+1]:
                self.node('R',a,b)
                if a!=b:self.node('R',b,a)
            q+=1
            if verbose and q%20==0:
                print('pure progress',self.d,q,'of',len(self.by_v[0]),'seconds',round(time.monotonic()-start,2),flush=True)
        print('pure closed',self.d,len(self.by_v[0]),flush=True)
        for v in range(1,2*self.d+1):
            for a in self.by_v[v-1]:
                for b in self.by_v[0]:
                    i=self.node('V',a,b)
                    if i is not None and self.accepts(i) and self.canonical and not self.accepts(i,True):
                        print('COUNTEREXAMPLE',self.d,self.padded(i).replace('V',''),flush=True)
                        return False,i
            print('virtual layer',v,len(self.by_v[v]),flush=True)
        print('CLOSED',self.d,'profiles',len(self.profiles),'vcounts',dict((v,len(a)) for v,a in self.by_v.items()),'transitions',len(self.transition_cache),'seconds',round(time.monotonic()-start,2),flush=True)
        if self.canonical:
            assert all(not self.accepts(i) or self.accepts(i,True) for i in range(len(self.profiles)))
            print('PASS canonical-target equality for every order, defect',self.d,flush=True)
        return True,None

    def counts(self,N):
        """Count masks by internal nodes using profiles, no derivation duplicates."""
        rows=[{self.empty:1}]
        for m in range(1,N+self.d+1):
            out=defaultdict(int)
            for a in range(m):
                for i,x in rows[a].items():
                    for j,y in rows[m-1-a].items():
                        if self.profiles[j][0]:continue
                        v=self.profiles[i][0]
                        if not v:
                            z=self.node('R',i,j)
                            if z is not None:out[z]+=x*y
                        if v<2*self.d:
                            z=self.node('V',i,j)
                            if z is not None:out[z]+=x*y
            rows.append(dict(out))
            n=m-self.d
            if n>=0:
                count=sum(x for i,x in out.items() if self.accepts(i))
                can=sum(x for i,x in out.items() if self.accepts(i,True)) if self.canonical else None
                print('COUNT',self.d,n,count,can,'states at size',len(out),'total profiles',len(self.profiles),flush=True)
        return rows

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('d',type=int)
    ap.add_argument('--close',action='store_true')
    ap.add_argument('--limit',type=int,default=0)
    ap.add_argument('--counts',type=int,default=0)
    ap.add_argument('--no-canonical',action='store_true')
    a=ap.parse_args()
    A=Automaton(a.d,not a.no_canonical)
    if a.close:A.close(a.limit)
    if a.counts:A.counts(a.counts)
