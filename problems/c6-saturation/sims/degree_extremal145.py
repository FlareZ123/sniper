#!/usr/bin/env python3
"""Afzaly--McKay extremal lists; completeness is an external input."""
from collections import Counter
from itertools import combinations
S19=":R__@_@A_@AB__D_DE_DEF``H`HIhIJddLdLMkLMNkOkOP :R__@_@A_@AB__D_DEdEFggHgHIgHIJ``L`LM`LMNhLhLP :R__@_@A_@AB__D_DEdEFggHgHIgHIJ``L`LMhLMNhOhOP :R__@_@A_@AB__D_DE_DEF``H`HIhIJkkLkLMdLMNdOdOP :R__@_@A_@AB__D_DEdEFggHgHIhIJ`KkLkLMkLMN`L`LP :R__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMlMNhOhOP :R__@_@A_@AbbDbDEdEFccHcHIgHIJgKgKLlM_N_NO_NOP :R__@_@A_@AB__D_DEdEF``H`HIhIJgKgKLlMaNaNOaNOP"
S18=":Q__@_@A_@AB__D_DE_DEF``H`HI`HIJaaLaLMaLMN_ :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJaaLaLMaLMNb :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJaaLaLMaLMNd :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMdLMN_ :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMdLMN` :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMdLMNa :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMdLMNh :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ``L`LM`LMN_ :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ``L`LM`LMN` :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ``L`LM`LMNa :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ``L`LM`LMNd :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ``L`LM`LMNl :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ__L_LM_LMN_ :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ__L_LM_LMN` :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJddLdLMlMNhO :Q__@_@A_@AB__D_DEdEFggHgHIhIJ`KkLkLMkLMN`L :Q__@_@A_@AB__D_DEdEFggHgHIgHIJ``L`LMhLMNhO :Q__@_@A_@AB__D_DE_DEF``H`HIhIJkkLkLMdLMNdO :Q__@_@A_@AB__D_DE_DEF``H`HIhIJddLdLMkLMNkO :Q__@_@A_@AB__D_DEdEFggHgHIgHIJ``L`LM`LMNhL :Q__@_@A_@AB__D_DEdEFggHgHIgHIJ`hLlMlMNlMNO :Q__@_@A_@AB__D_DE_DEF`hhIhIJhIJKddMdMNiMNO :Q__@_@A_@AB__D_DE_DEF`hhIhIJhIJKiiMiMNdMNO :Q__@_@A_@AB__D_DE_DEF`hhIhIJhIJKiiMiMNiMNO :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJallMlMNlMNO :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJdllMlMNlMNO :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJdhlMlMNlMNO :Q__@_@A_@AB__D_DE_DEF`hhIhIJhIJKhhMhMNhMNO :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ`llMlMNlMNO :Q__@_@A_@AB__D_DE_DEF``H`HI`HIJ_llMlMNlMNO :Q__@_@A_@AB__D_DE_DEF_hhIhIJhIJKhhMhMNhMNO :Q__@_@A_@AB__D_DE_DEF__H_HI_HIJ_llMlMNlMNO"

def decode(s):
    assert s[0]==':'
    n=ord(s[1])-63; k=(n-1).bit_length(); bits=''.join(f'{ord(c)-63:06b}' for c in s[2:]);v=0;A=[set() for _ in range(n)]
    for i in range(0,len(bits)-k,k+1):
        b=int(bits[i]);x=int(bits[i+1:i+1+k],2)
        v+=b
        if v>=n or x>=n:break
        if x>v:v=x
        else:
            assert x!=v and x not in A[v]
            A[x].add(v);A[v].add(x)
    return A

def paths(A,u,v,k):
    def dfs(x,seen,l):
        if l==0:return x==v
        if x==v:return False
        return any(dfs(y,seen|{y},l-1) for y in A[x]-seen)
    return dfs(u,{u},k)

def c6free(A):
    return not any(paths(A,u,v,5) for u in range(len(A)) for v in A[u] if u<v)

def profiles(A,r,added,maxd):
    states={tuple(sorted(map(len,A)))}
    for _ in range(r):
        new=set()
        for ds in states:
            for i,d in enumerate(ds):
                if d>=maxd:continue
                a=list(ds);a[i]+=1;new.add(tuple(sorted(a)))
        states=new
    out=[]
    for ds in states:
        C=Counter(ds+tuple(added))
        if max(C)<=maxd and all(C[i]==C[9-i] for i in range(10)):out.append(ds)
    return out

def main():
    gs19=list(map(decode,S19.split()));gs18=list(map(decode,S18.split()))
    assert len(gs19)==8 and len(gs18)==32
    for n,m,gs in [(19,44,gs19),(18,41,gs18)]:
        for A in gs:assert len(A)==n and sum(map(len,A))==2*m and c6free(A)
    for A in gs19:assert not profiles(A,1,[1],8)
    print('DEGREE_1_EXCLUDED all eight extremal 19-vertex graphs')
    survive=[(i,p) for i,A in enumerate(gs18) for p in profiles(A,4,[2,2],7)]
    assert len(survive)==1 and survive[0][0]==20
    A=gs18[20];D=Counter(map(len,A));assert D=={4:12,5:4,7:2}
    target=Counter(survive[0][1]);assert target=={4:8,5:8,7:2}
    pairs=list(combinations([u for u in range(18) if len(A[u])==4],2))
    assert len(pairs)==66 and all(paths(A,u,v,4) for u,v in pairs)
    print('TWO_DEGREE_2_EXCLUDED unique degree profile, all 66 length-four witnesses')
    assert all(not profiles(A,3,[2,3],7) for A in gs18)
    print('DEGREE_2_3_ADJACENCY_EXCLUDED all 32 extremal graphs')
if __name__=='__main__':main()
