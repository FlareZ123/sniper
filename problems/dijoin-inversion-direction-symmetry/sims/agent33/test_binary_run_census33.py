"""Exhaustive word and matching diagnostics, no external dependencies."""
from collections import Counter,defaultdict
from itertools import product
from binary_run_census33 import word_counts,run_second,run_lengths,unmarked,marked
from signed_binary_smith33 import cycle_smith,weyr

def matchings(vs):
    if not vs:yield ();return
    x=vs[0]
    for j in range(1,len(vs)):
        y=vs[j]
        for p in matchings(vs[1:j]+vs[j+1:]):yield ((x,y),)+p

def cycles_of_matching(N,M):
    other={x:(y,e) for e,(a,b) in enumerate(M) for x,y in [(a,b),(b,a)]}
    used=set();out=[]
    for v in range(N):
        if v in used:continue
        start=v;word=[];edges=[];verts=[];cur=2*v
        while True:
            used.add(cur//2);verts.append(cur//2);word.append(cur%2)
            nxt,e=other[cur];edges.append(e);cur=nxt^1
            if cur//2==start:break
        assert cur%2==word[0]
        C=sum(word[i]==word[i-1] for i in range(len(word)))
        X=run_second(run_lengths(word))
        out.append((verts,edges,C,X))
    return out

def main():
    wc=0
    for s in range(1,17):
        hist=defaultdict(Counter)
        for word in product((0,1),repeat=s):
            C=sum(word[i]==word[i-1] for i in range(s));X=run_second(run_lengths(word))
            c=tuple((word[i],1-word[(i+1)%s]) for i in range(s));assert weyr(cycle_smith(c),2)==X
            hist[C][X]+=1;wc+=1
        for C,row in hist.items():assert dict(word_counts(s,C))==dict(row)
    print('cyclic words checked:',wc,flush=True)
    total=0;cells=0
    for N in range(1,7):
        U=defaultdict(Counter);B=defaultdict(Counter)
        for M in matchings(tuple(range(2*N))):
            cy=cycles_of_matching(N,M);l=len(cy);o=sum(len(v)%2 for v,e,c,x in cy);C=sum(c for v,e,c,x in cy);J=sum(c==0 for v,e,c,x in cy);X=sum(x for v,e,c,x in cy)
            U[l,o,C][J,X]+=1
            A=next(i for i,(v,e,c,x) in enumerate(cy) if 0 in v)
            for k,edge in enumerate(M):
                b=next(i for i,(v,e,c,x) in enumerate(cy) if k in e)
                cat=('s'+('o' if len(cy[A][0])%2 else 'e')) if A==b else ''.join(sorted('o' if len(cy[i][0])%2 else 'e' for i in (A,b)))
                q=sum(cy[i][2]==0 for i in {A,b});cross=edge[0]%2!=edge[1]%2
                kinds=['total','cross' if cross else 'same']
                if cross and b!=A and len(cy[b][0])%2 and cy[b][2]==1:kinds.append('special')
                for kind in kinds:B[l,o,cat,C,q,kind][J,X]+=1
            total+=1
        for key,row in U.items():assert dict(unmarked(N,*key))==dict(row);cells+=1
        for key,row in B.items():assert dict(marked(N,*key))==dict(row),(N,key,row,marked(N,*key));cells+=1
    print('matchings checked:',total,'nonempty histogram cells:',cells,flush=True)

if __name__=='__main__':main()
