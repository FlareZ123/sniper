#!/usr/bin/env python3
"""Direct polynomial-duality cover extraction and rank-three intervals.
No inverse cover recurrence or triangular forest-basis expansion is used.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
import argparse, json

# A tree is None for a leaf, otherwise a pair of trees. A forest is a tuple.
@lru_cache(None)
def trees(leaves):
    if leaves==1:return (None,)
    return tuple((a,b) for i in range(1,leaves) for a,b in product(trees(i),trees(leaves-i)))

@lru_cache(None)
def forests(leaves):
    if not leaves:return ((),)
    return tuple((t,)+fs for i in range(1,leaves+1) for t,fs in product(trees(i),forests(leaves-i)))

@lru_cache(None)
def size(t):return 1 if t is None else size(t[0])+size(t[1])

def code(fs,n):
    c=[0]*n
    def visit(t,i):
        if t is not None:
            c[i]+=1;visit(t[0],i);visit(t[1],i+size(t[0]))
    p=0
    for t in fs:visit(t,p);p+=size(t)
    assert p==n+1
    return tuple(c)

def rank(fs):return sum(size(t)-1 for t in fs)

def cut_first(t,i):
    if t is None:return None,None
    a,b=t
    if a is None and b is None:return i,None
    j,aa=cut_first(a,i)
    if j is not None:return j,(aa,b)
    j,bb=cut_first(b,i+size(a))
    assert j is not None
    return j,(a,bb)

def trimword(fs):
    fs=list(fs);word=[]
    while True:
        p=0
        for i,t in enumerate(fs):
            if t is not None:
                j,tt=cut_first(t,p);word.append(j);fs[i]=tt;break
            p+=1
        else:return tuple(word)

@lru_cache(None)
def labelled_tree(t,i,lo):
    """Monomials as sorted tuples of 0-based variable labels."""
    if t is None:return Counter({():1})
    out=Counter();a,b=t
    for label in range(lo,i+1):
        for p,ap in labelled_tree(a,i,label).items():
            for q,aq in labelled_tree(b,i+size(a),label+1).items():
                out[tuple(sorted((label,)+p+q))]+=ap*aq
    return out

def polynomial(fs,n):
    p=Counter({():1});i=0
    for t in fs:
        q=labelled_tree(t,i,0);new=Counter()
        for a,ca in p.items():
            for b,cb in q.items():new[tuple(sorted(a+b))]+=ca*cb
        p=new;i+=size(t)
    return p

def dual(fs,n):
    """Backward monomial rule for a product of trimming operators.
    Starting at the constant, invert T_j by adding one to coordinate j,
    then inserting zero before j (minus) or after j (plus).
    """
    word=trimword(fs);ans=Counter({(0,)*(n-len(word)):1})
    for j in reversed(word):
        new=Counter()
        for a,c in ans.items():
            b=a[:j]+(a[j]+1,)+a[j+1:]
            new[b[:j+1]+(0,)+b[j+1:]]+=c
            new[b[:j]+(0,)+b[j:]]-=c
        ans=new
    assert all(len(a)==n for a in ans)
    return {tuple(i for i,e in enumerate(a) for _ in range(e)):c for a,c in ans.items() if c}


def allcovers(n):
    fs=forests(n+1);byrank=defaultdict(list);index=defaultdict(lambda:defaultdict(list));fbycode={}
    for f in fs:
        c=code(f,n);r=rank(f);assert c not in fbycode;fbycode[c]=f;byrank[r].append(c)
        for m,a in polynomial(f,n).items():index[r][m].append((c,a))
    down={};down[(0,)*n]=set()
    for r in range(1,n+1):
        for c in byrank[r]:
            d=dual(fbycode[c],n+1)
            # Independently check the coefficient functional on the whole same-rank basis.
            same=Counter()
            for m,sign in d.items():
                for e,v in index[r].get(m,()):same[e]+=sign*v
            assert {e:v for e,v in same.items() if v}=={c:1}
            # Coefficient increments as h_i adds a variable. Use the dual
            # sparse functional directly, not forest-basis elimination.
            val=defaultdict(lambda:[0]*(n+1))
            for m,sign in d.items():
                for j,label in enumerate(m):
                    if j and m[j-1]==label:continue
                    for e,v in index[r-1].get(m[:j]+m[j+1:],()):val[e][label]+=sign*v
            result=set()
            for e,inc in val.items():
                s=0
                for v in inc:
                    s+=v;assert s in (0,1)
                    if s:result.add(e)
            down[c]=result
    return byrank,down,fbycode

def components(vertices,edges):
    adj={u:set() for u in vertices}
    for a,b in edges:adj[a].add(b);adj[b].add(a)
    unseen=set(vertices);out=[]
    while unseen:
        v=min(unseen);q=[v];unseen.remove(v)
        for u in q:
            for w in sorted(adj[u]&unseen):unseen.remove(w);q.append(w)
        out.append(sorted(q))
    return sorted(out)

def zigzag(f):
    if len(f)!=1:return False
    t=f[0]
    while t is not None:
        a,b=t
        if a is not None and b is not None:return False
        t=b if a is None else a
    return True

def interval3(Y,down):
    """Group all saturated rank-three paths by their bottom endpoint."""
    paths=defaultdict(set)
    for B in down[Y]:
        for A in down[B]:
            for X in down[A]:paths[X].add((A,B))
    out={}
    for X,e in paths.items():
        vs={v for edge in e for v in edge};comps=components(vs,e)
        if len(comps)>1:out[X]=(e,comps)
    return out

def short(c):return ''.join(map(str,c))

def orientation(c):
    return 'R'.join('L'*(i-1) for i in c if i)

def bound_certificate(records):
    old={'RLRLLR','RLRLLL','LRLRRR','LRLRRL'}
    new={orientation(tuple(map(int,z['Y']))) for z in records if z['rank']==8 and z['kind']=='zigzag'}
    assert len(new)==46
    inherited={''.join(x) for x in product('LR',repeat=7) if any(w in ''.join(x) for w in old)}
    assert len(inherited)==16 and inherited<=new
    S=[''.join(x) for x in product('LR',repeat=6) if ''.join(x) not in old]
    adj=[[S.index((a+x)[1:]) for x in 'LR' if a+x not in new and (a+x)[1:] in S] for a in S]
    v=[257643,128619,77147,115579,115083,435,1059,172107,172107,315,
       315,135,1071,315,315,257643,257643,315,135,135,135,135,345,1059,
       135,135,135,135,128619,257643,257643,128619,135,135,135,135,1059,
       345,135,135,135,135,315,257643,257643,315,315,1071,135,315,315,
       172107,172107,1059,435,115083,115579,77147,128619,257643]
    assert len(S)==len(v)==60 and sum(map(len,adj))==82
    assert min(v)==135 and sum(v)==3893184
    assert all(3*v[i]-2*sum(v[j] for j in row)==405 for i,row in enumerate(adj))
    print('rank-8 forbidden words',sorted(new))
    print('60-state exact positive-vector certificate PASS; shellable tops O((3/2)^r)')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--window',type=int,default=7);ap.add_argument('--json');args=ap.parse_args()
    n=args.window;byrank,down,f=allcovers(n)
    print('window',n,'forests',len(f),'cover edges',sum(map(len,down.values())),flush=True)
    if n==7:
        X=(0,1,0,1,1,0,1);Y=(1,2,3,1,0,0,0)
        assert X in interval3(Y,down)
        e,comps=interval3(Y,down)[X]
        assert len(down[Y])==30 and len(e)==16 and sorted(map(len,comps))==[7,7]
        print('exact author interval, all 30 coatom rows:')
        for B in sorted(down[Y]):print(short(B),','.join(short(A) for A in sorted(down[B]) if X in down[A]) or '-')
        print('components',[[short(v) for v in c] for c in comps])
    records=[]
    for r in range(3,n+1):
        tops=Counter();intervals=Counter();shapes=Counter()
        for Y in byrank[r]:
            bad=interval3(Y,down)
            if bad:
                kind='zigzag' if zigzag(f[Y]) else 'other'
                tops[kind]+=1;intervals[kind]+=len(bad)
                for X,(e,comps) in sorted(bad.items()):
                    shape=tuple(sorted(map(len,comps)));shapes[shape]+=1
                    records.append(dict(rank=r,kind=kind,X=short(X),Y=short(Y),edges=len(e),components=[[short(v) for v in c] for c in comps]))
        print('rank',r,'tops',dict(tops),'intervals',dict(intervals),'shapes',dict(shapes),flush=True)
    if n==7:
        bad={orientation(tuple(map(int,z['Y']))) for z in records if z['rank']==7 and z['kind']=='zigzag'}
        assert bad=={'RLRLLR','RLRLLL','LRLRRR','LRLRRL'}
        assert len(records)==12
    if n==8:
        bound_certificate(records)
        assert sum(z['rank']==8 for z in records)==386
    if args.json:
        with open(args.json,'w') as fp:json.dump(records,fp,indent=2);fp.write('\n')

if __name__=='__main__':main()
