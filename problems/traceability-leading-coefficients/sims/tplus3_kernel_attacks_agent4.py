"""Literal score checks for n=t+3 sunflower attack templates.
Kernels use fixed symbols 0/1; all nonfixed labels are distinct by word.
This diagnoses the analytic proof, not an exhaustive code search.
"""
from itertools import product


def words(n,kernels):
    return [tuple(K.get(i,100+j) for i in range(n)) for j,K in enumerate(kernels)]


def attack(C,sup,t):
    assert len(set(C))==len(C) and len(C)==t+1
    assert len(sup)==len(C[0]) and all(1<=j<=t for j in sup)
    z=tuple(C[j][i] for i,j in enumerate(sup))
    scores=[sum(a==b for a,b in zip(x,z)) for x in C]
    assert scores[0]>=max(scores[1:]),(C,sup,z,scores)


def fill(sup, members, cap):
    rem=[i for i,j in enumerate(sup) if j==0]
    choices=[j for j in members for _ in range(cap)]
    assert len(rem)<=len(choices)
    for i,j in zip(rem,choices): sup[i]=j


def pure_attacks(t):
    n=t+3;count=0
    A={0:0,1:0};B={2:0,3:0};C={4:0,5:0}
    X=words(n,[A,A,B]+[C]*(t-2));s=[0]*n
    s[0]=s[1]=1;s[4]=s[5]=2
    fill(s,range(3,t+1),2);attack(X,s,t);count+=1
    for d in (1,2):
        D={3+i:0 for i in range(d)}
        for f0,f1,f2 in product((0,1),repeat=3):
            K=[{0:0,1:0},{0:f0,2:0},{1:f1,2:f2}]
            if not any((f0,f1,f2)):
                X=words(n,[K[0],K[1],K[2]]+[D]*(t-2));s=[0]*n
                s[0]=1;s[1]=2
                for l,i in enumerate(D):s[i]=1+l
            else:
                u,v=next((i,j) for i in range(3) for j in range(i+1,3)
                         if any(K[i][k]!=K[j][k] for k in K[i].keys() & K[j].keys()))
                X=words(n,[K[u],K[u],K[v]]+[D]*(t-2));s=[0]*n
                for i in K[u]:s[i]=1
                for i in D:s[i]=2
            fill(s,range(3,t+1),2);attack(X,s,t);count+=1
    S={4:0};X=words(n,[A,A,S]+[B]*(t-2));s=[0]*n
    s[0]=s[1]=1;s[2]=s[3]=2;fill(s,range(3,t+1),2);attack(X,s,t);count+=1
    S={2:0};T={3:0};X=words(n,[A,A,S]+[T]*(t-2));s=[0]*n
    s[0]=s[1]=1;s[3]=2;fill(s,range(3,t+1),2);attack(X,s,t);count+=1
    return count


def singleton_attacks(t):
    n=t+3;count=0;i=0;j=1
    A={i:0}
    for b in range(n):
        for beta in (0,1):
            B={b:beta}
            if B==A:continue
            for provider_i in (0,1):
                X=words(n,[A,{},A]+[B]*(t-2))
                x=list(X[0]);y=list(X[1]);x[j]=y[j]=9;y[i]=provider_i
                for k in range(2,n-1):y[k]=x[k]
                X[0]=tuple(x);X[1]=tuple(y)
                s=[0]*n;s[i]=2;s[j]=1
                if b not in (i,j):s[b]=2;fill(s,range(3,t+1),2)
                else:
                    k=next(k for k in range(n) if s[k]==0);s[k]=2
                    fill(s,range(3,t+1),2)
                attack(X,s,t);count+=1
    return count


def main():
    a=b=0
    for t in range(4,51):
        a+=pure_attacks(t);b+=singleton_attacks(t)
    print(f'PASS: {a} pure-kernel forbidden configurations and {b} singleton-provider attacks for t=4..50.')

if __name__=='__main__':main()
