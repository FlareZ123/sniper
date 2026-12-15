"""Exact unbounded central-fragment obstruction for the final 8-site orbit.

Only standard-library integer affine arithmetic and finite simple paths.
No LP, numerical optimization, weight search, or finite weight bound.
"""
from itertools import combinations, product

# Independent affine variables after the two block equalities; no unit assumption.
NAMES = ('w01','w67','w12','w56','w02','w23','w45','w07','w16','w34','d','alpha','beta','z','y','ell','one')
ZERO = (0,) * len(NAMES)
def add(*xs):
    return tuple(map(sum, zip(*xs))) if xs else ZERO
def scale(k,x):
    return tuple(k*t for t in x)
def sub(x,y):
    return add(x,scale(-1,y))
def v(name):
    return tuple(int(k==name) for k in NAMES)
ONE,DELTA,ELL,A,B,Z,Y = map(v,('one','d','ell','alpha','beta','z','y'))
W = {g:v('w'+g) for g in ('01','67','12','56','02','23','45','07','16','34')}
W.update({'57':sub(add(W['07'],W['12'],W['56']),add(W['02'],W['16'])),
          '24':add(W['23'],DELTA),'35':sub(W['45'],DELTA)})
RED=tuple('01 12 23 34 45 56 67 07'.split())
BLUE=tuple('01 16 67 57 35 34 24 02'.split())
CENTRAL={'23','24','35','45'}
UNIT={'07','16','34'}
ALLOWED={tuple(sorted((g,h))) for g,h in (
    list(product(('01','02','12'),('35','45')))
    +list(product(('02','12'),('56','57')))
    +list(product(('23','24'),('56','57','67')))
)}
assert len(ALLOWED)==16
C=add(*(W[g] for g in RED))
assert C==add(*(W[g] for g in BLUE))

def real_skeleton(F):
    # Red F is replaced by two actual real tails, attached at the two sites.
    edges={color+g:(g[0],g[1],W[g])
           for color,groups in (('R',RED),('B',BLUE)) for g in groups
           if (color,g)!=('R',F)}
    edges.update({'a':(F[0],'a',A),'b':(F[1],'b',B)})
    return edges

def groups(F):
    # Every potentially occupied actual track, with F's real tails separate.
    return [(color,g,None) for color,gs in (('R',RED),('B',BLUE)) for g in gs
            if g not in UNIT and (color,g)!=('R',F)]+[('R',F,'a'),('R',F,'b')]

def is_central(t):
    color,g,tail=t
    if g not in CENTRAL: return False
    if tail is None: return True
    return g[0 if tail=='a' else 1] in '34'

def split_skeleton(F,e,f):
    edges=real_skeleton(F)
    central=None
    for t,node,coord in ((e,'u',Z),(f,'v',Y)):
        color,g,tail=t
        tag=tail if tail else color+g
        a,b,weight=edges.pop(tag)
        edges[tag+'1']=(a,node,coord)
        edges[tag+'2']=(node,b,sub(weight,coord))
        if is_central(t):
            assert central is None
            central=coord if a in '34' else sub(weight,coord)
            if tail: assert a in '34'
    assert central is not None
    edges['Q']=('u','v',ELL)
    return edges,central

def simple_paths(edges,start,end):
    adj={k:[] for k in '01234567abuv'}
    for tag,(a,b,w) in edges.items():
        adj[a].append((b,tag,w));adj[b].append((a,tag,w))
    def walk(word,tags,weight):
        if word[-1]==end:
            yield word,tags,weight
            return
        for b,tag,w in adj[word[-1]]:
            if b not in word:
                yield from walk(word+b,tags+(tag,),add(weight,w))
    return walk(start,(),ZERO)

def augmented(F,edges):
    aug=dict(edges)
    aug['F']=('a','b',sub(W[F],add(A,B)))
    return aug

def witness_rows(F,e,f):
    edges,h=split_skeleton(F,e,f)
    P=add(C,A,B,scale(-1,W[F]))
    rows={}
    for word,tags,w in simple_paths(edges,'a','b'):
        if 'Q' in tags:
            rows.setdefault(sub(w,P),('P',word,tags))
    aug=augmented(F,edges);del aug['Q']
    for word,tags,w in simple_paths(aug,'u','v'):
        rows.setdefault(sub(add(w,ELL),C),('C',word,tags+('Q',)))
    return rows,h

def replay(F,e,f,proof):
    # Independently check the literal witness word, actual edge labels, and
    # affine excess; do not rely on the search's accumulated row.
    edges,_=split_skeleton(F,e,f)
    kind,word,tags=proof
    assert len(set(word))==len(word) and tags.count('Q')==1
    if kind=='P':
        assert word[0]=='a' and word[-1]=='b'
        cap=add(C,A,B,scale(-1,W[F]))
    else:
        assert kind=='C' and word[0]=='u' and word[-1]=='v' and tags[-1]=='Q'
        edges=augmented(F,edges)
        word+=word[0]
        cap=C
    assert len(tags)==len(word)-1 and len(set(tags))==len(tags)
    total=ZERO
    for a,b,tag in zip(word,word[1:],tags):
        u,v,w=edges[tag]
        assert {a,b}=={u,v}, (a,b,tag)
        total=add(total,w)
    return sub(total,cap)

def find(F,e,f):
    rows,h=witness_rows(F,e,f)
    for sign in (-1,1):
        target=add(scale(2,ELL),scale(2,h),scale(-1,W['34']),scale(sign,DELTA))
        for row,proof in rows.items():
            other=sub(target,row)
            if other in rows:
                p,q=proof,rows[other]
                assert add(replay(F,e,f,p),replay(F,e,f,q))==target
                return p,q,sign
    raise AssertionError((F,e,f,'missing central-fragment identity'))

def reflect(g):
    return ''.join(sorted(str(7-int(x)) for x in g))

def main():
    assert {reflect(g) for g in RED}==set(RED)
    assert {reflect(g) for g in BLUE}==set(BLUE)
    assert {reflect(g) for g in UNIT}==UNIT
    assert {reflect(g) for g in CENTRAL}==CENTRAL
    assert {tuple(sorted((reflect(g),reflect(h)))) for g,h in ALLOWED}==ALLOWED
    assert {'01','12','23'}|{reflect(g) for g in ('01','12','23')}==set(RED)-UNIT
    counts={}
    for F in ('01','12','23'):
        count=0
        for e,f in combinations(groups(F),2):
            if tuple(sorted((e[1],f[1]))) not in ALLOWED: continue
            if not (is_central(e) or is_central(f)): continue
            p,q,sign=find(F,e,f)
            print('PAIR',F,e,f,'sign',sign,p,q)
            count+=1
        counts[F]=count
    assert counts=={'01':18,'12':18,'23':16}
    print('counts',counts,'total',sum(counts.values()))
    # After non-A groups unit, the six-site A cycle weighs 2c-10.
    # 0-2-1-6-5-7-0: w02+w12+w16+w56+w57+w07.
    a_cycle=add(*(W[g] for g in ('02','12','16','56','57','07')))
    # all remaining non-A w01,w67,w23,w45=1 and d=0
    def unit_nonA(x):
        q=list(x)
        for name in ('w01','w67','w23','w45','w07','w16','w34'):
            i=NAMES.index(name);q[-1]+=q[i];q[i]=0
        q[NAMES.index('d')]=0
        return tuple(q)
    assert unit_nonA(a_cycle)==unit_nonA(sub(scale(2,C),scale(10,ONE)))
    for word,sign in [('0167532',-1),('0167542',1)]:
        seq=word+word[0]
        cycle=add(*(W[''.join(sorted((a,b)))] for a,b in zip(seq,seq[1:])))
        assert cycle==add(C,scale(-1,W['34']),scale(sign,DELTA))
    print('PASS: 52 raw identities without unit assumptions; two near-balance cycles; ell+h<=w34')
if __name__=='__main__':main()
