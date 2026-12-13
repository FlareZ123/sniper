from collections import Counter, deque
import argparse

DIR = ((1,0),(-1,0),(0,1),(0,-1))  # D U R L
A = (3,12,8,2)
B = (3,12,13,7)
C = (6,9,8,2)

def add(a,b): return a[0]+b[0], a[1]+b[1]
def neigh(p): return tuple(add(p,d) for d in DIR)
def squares(p):
    r,c=p
    return ((r,c),(r-1,c),(r,c-1),(r-1,c-1))
def full(S,q):
    r,c=q
    return q in S and (r+1,c) in S and (r,c+1) in S and (r+1,c+1) in S
def blocks(S,x,y):
    S1=S|{x,y}
    return frozenset(q for q in set(squares(x)+squares(y)) if full(S1,q))
def nexts(S,h,P,hor):
    opts=[]
    for i,d in enumerate(DIR):
        x=add(h,d)
        if x in S: continue
        for j,e in enumerate(DIR):
            y=add(x,e)
            if y in S: continue
            N=blocks(S,x,y)
            if N:
                if P and any(all(p[0]==q[0] or p[1]==q[1] for q in P) for p in N): continue
            elif (j>=2)==hor: continue
            opts.append((i*4+j,x,y,N,j>=2))
    return [x for x in opts if x[3]] or opts
def good(S,h):
    ct=Counter(q for p in S-{h} for q in neigh(p) if q not in S)
    leaves=[]
    for q,k in ct.items():
        if k==4: return False
        if k==3:
            if (q[0]+q[1]-h[0]-h[1])%2: return False
            leaves.append(q)
    return len(leaves)<=1
def state(word,variant=False):
    S={(0,0),(0,1)}; h=(0,1); P=frozenset(); hor=True
    for k in word:
        x=add(h,DIR[k//4]); y=add(x,DIR[k%4])
        assert x not in S and y not in S and x!=y
        N=blocks(S,x,y)
        S.update((x,y)); h=y; P=N if variant or N else P; hor=k%4>=2
    return S,h,P,hor
def decomp(w):
    a=b=0
    while w[:4]==A: a+=1; w=w[4:]
    t=0
    if w[:4]==B: t=1
    elif w[:4]==C: t=2
    if t:
        v=(B,C)[t-1]
        while w[:4]==v: b+=1; w=w[4:]
    return a,t,b,w
def cap(w,n=12):
    a,t,b,r=decomp(w)
    return min(a,n),t,min(b,n),r
def expand(p):
    a,t,b,r=p
    return A*a+((),B,C)[t]*b+r
def bb(S):
    return tuple(max(p[i] for p in S)-min(p[i] for p in S)+1 for i in range(2))
def fmt(w): return ' '.join('DURL'[x//4]+'DURL'[x%4] for x in w)
def closure(variant=False,n=12,tail=8):
    start=cap((3,),n); todo=deque([start]); seen={start}; num=0; bad=[]
    while todo:
        p=todo.popleft(); w=expand(p); assert cap(w,n)==p
        S,h,P,hor=state(w,variant); assert good(S,h)
        for k,x,y,N,hor1 in nexts(S,h,P,hor):
            S1=S|{x,y}
            if not good(S1,y): continue
            q=cap(w+(k,),n); num+=1
            if len(q[3])>tail:
                print('ESCAPE',fmt(w+(k,)),q,bb(S1),flush=True); return
            if q not in seen: seen.add(q); todo.append(q)
        if p[0]==p[2]==0 and len(p[3])==7: bad.append((fmt(w),bb(S)))
    print('CLOSED',len(seen),num,'max tail',max(len(s[3]) for s in seen),'types',Counter(s[1] for s in seen),'side4',bad,flush=True)
    return seen

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--variant',action='store_true')
    p.add_argument('--cap',type=int,default=12)
    p.add_argument('--tail',type=int,default=8)
    a=p.parse_args()
    closure(a.variant,a.cap,a.tail)
