"""Complete local obstruction enumeration for the bipartite marked far sector.
Analytic coverage in leafed-fan-bipartite-complete-agent145.md.
Standard library only. Exact unrooted tree codes, exact simple-path tests.
"""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def trees(n):
    if n==1:return (((),),)
    found={}
    for t in trees(n-1):
        for v in range(n-1):
            a=[list(x) for x in t]+[[v]]
            a[v].append(n-1)
            T=tuple(tuple(sorted(x)) for x in a)
            def root_code(u,p):
                return '('+''.join(sorted(root_code(w,u) for w in T[u] if w!=p))+')'
            code=min(root_code(u,-1) for u in range(n))
            found.setdefault(code,T)
    return tuple(found[k] for k in sorted(found))

def parts(n):
    if n==0:yield ();return
    for p in parts(n-1):
        yield p+((n-1,),)
        for i in range(len(p)):
            yield p[:i]+(p[i]+(n-1,),)+p[i+1:]

def path(g,a,b,k):
    def go(v,left,seen):
        if not left:return v==b
        if v==b:return False
        return any(go(w,left-1,seen|{w}) for w in g[v]-seen)
    return go(a,k,{a})

def c6(g):
    for a in range(len(g)):
        def go(v,k,seen):
            if k==1:return a in g[v]
            return any(go(w,k-1,seen|{w}) for w in g[v]-seen if w>a)
        if go(a,6,{a}):return True
    return False

@lru_cache(None)
def opts(m):
    # q, group edges, port vertices, hues, leaves, charged port index or -1,
    # resource cost, marked residual M, local incidence rank R
    out=[]
    for q in range(1,5):
      for T in trees(q):
        E=tuple((a,b) for a in range(q) for b in T[a] if a<b)
        for ports in product(range(q),repeat=m):
          for leaves in product((False,True),repeat=q):
            l=sum(leaves)
            charges=range(m) if q==1 and l else (-1,)
            M=2*len(E)-l if q>1 else 0
            if M<0 or M>2:continue
            for c in charges:
              U=m-(c>=0);R=m-1
              cost=U+M+R
              if cost>4:continue
              for hues in product(range(4),repeat=q):
                if any(leaves[v] and hues[v]!=1 and not any(hues[w]==0 for w in T[v]) for v in range(q)):continue
                out.append((q,E,ports,hues,leaves,c,cost,M,R))
    return out

@lru_cache(None)
def filtered(parities,high,pat,budget,f):
    use=[]
    for o in opts(len(pat)):
        q,E,pv,hues,leaves,ch,cost,M,r=o
        if cost>budget or M+r>f:continue
        if len(set(zip(pat,pv)))!=len(pat):continue
        if any(leaves[pv[j]] and not high[j] for j in range(len(pat))):continue
        gp={pv[0]:1-parities[0]};ss=[pv[0]]
        while ss:
            aa=ss.pop()
            for u,v in E:
                if aa not in (u,v):continue
                vv=v if aa==u else u
                if vv not in gp:gp[vv]=1-gp[aa];ss.append(vv)
        if any(gp[pv[j]]==parities[j] for j in range(len(pat))):continue
        use.append(o)
    return use

def generate(f=2):
    cnt=Counter()
    for c in range(f+1):
      for b in range(1,6):
        n=b+c
        for T in trees(n):
          parity={0:0};stack=[0]
          while stack:
            a=stack.pop()
            for v in T[a]:
                if v not in parity:parity[v]=1-parity[a];stack.append(v)
          for CC in combinations(range(n),c):
            C=set(CC);B=set(range(n))-C
            if any(len(T[v])<2 or not (set(T[v])&B) for v in C):continue
            for fl in range(max(0,1-c),f-c+1):
              for FL in combinations(sorted(B),fl):
                fpar=[parity[v] for v in C]+[1-parity[v] for v in FL]
                if len(fpar)==2 and fpar[0]==fpar[1]:continue
                for extra in range(2):
                  k=b+extra
                  if k>5:continue
                  budget=f+2-extra
                  doubles=[None] if extra==0 else sorted(B)
                  for double in doubles:
                    ports=tuple(sorted(B))+(() if double is None else (double,))
                    deg=[len(T[v])+ports.count(v) for v in range(n)]
                    if any(deg[v]<2 for v in B):continue
                    if any(any(deg[u]<3 for u in T[v]) for v in FL):continue
                    for part in parts(k):
                      R=sum(len(pp)-1 for pp in part)
                      if R>f:continue
                      options=[]
                      for pp in part:
                        ppp=[ports[i] for i in pp]
                        pat=tuple(ppp.index(v) for v in ppp)
                        use=filtered(tuple(parity[v] for v in ppp),tuple(deg[v]>=3 for v in ppp),pat,budget,f)
                        options.append(use)
                        if not use:break
                      if len(options)!=len(part) or any(not o for o in options):continue
                      def rec(i,left,p,MR,chosen,marked):
                        if i==len(part):
                          if not marked:return
                          cnt['configs']+=1
                          if not any(o[3][v]==0 for o in chosen for v in o[2]):return
                          if sum(h in (2,3) for o in chosen for h in o[3])<2:return
                          if sum(h in (0,1) for o in chosen for h in o[3])<2:return
                          cnt['colors']+=1
                          N=4+n+sum(o[0] for o in chosen)+len(FL)
                          g=[set() for _ in range(N)]
                          def edge(u,v):g[u].add(v);g[v].add(u)
                          edge(0,1);edge(2,3)
                          for a in range(n):
                            for v in T[a]:edge(4+a,4+v)
                          offset=4+n;mark_leaves=[]
                          for pp,o in zip(part,chosen):
                            q,E,pv,hues,leaves,ch,cost,M,r=o
                            for a,b0 in E:edge(offset+a,offset+b0)
                            for a,h in enumerate(hues):edge(offset+a,h)
                            for j,v in enumerate(pp):edge(4+ports[v],offset+pv[j])
                            mark_leaves.extend(offset+a for a,l in enumerate(leaves) if l)
                            offset+=q
                          FF=[4+v for v in C]
                          for i,v in enumerate(FL):edge(4+v,offset+i);FF.append(offset+i)
                          if any(not path(g,0,4+v,3) for v in B):return
                          if any(not path(g,0,v,3) for v in FF):return
                          cnt['y3']+=1
                          if any(not path(g,h,v,4) for h in range(4) for v in FF):return
                          cnt['far4']+=1
                          if c6(g):return
                          cnt['c6free']+=1
                          # All surviving local configurations exhaust the rank/charge budget.
                          # In that case every mark-to-far four-path must be local.
                          assert left==0,(T,C,FL,ports,part,chosen,left)
                          assert any(not path(g,a,v,4) for a in mark_leaves for v in FF),(T,C,FL,ports,part,chosen)
                          cnt['obstructed']+=1
                          return
                        for o in options[i]:
                          q,E,pv,hues,leaves,ch,cost,M,r=o
                          if cost>left or p+(ch>=0)>2 or MR+M+r>f:continue
                          rec(i+1,left-cost,p+(ch>=0),MR+M+r,chosen+(o,),marked or q>1)
                      rec(0,budget,0,0,(),False)
        print('b,c',b,c,cnt,flush=True)
    return cnt

if __name__=='__main__':
    assert [len(trees(i)) for i in range(1,8)]==[1,1,1,2,3,6,11]
    assert [len(opts(i)) for i in range(1,5)]==[472,142,3,0]
    cnt=generate(2)
    assert cnt==Counter(configs=361046,colors=89764,y3=400,far4=84,c6free=68,obstructed=68),cnt
    print('PASS: all 68 literal survivors fail a required four-path with exhausted budget',cnt)
