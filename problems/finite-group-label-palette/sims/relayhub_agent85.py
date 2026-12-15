#!/usr/bin/env python3
"""Generate relay-extended A85 closure and separate verifier from pinned hubchain sources.
Usage: python relayhub_agent85.py /path/to/sims /writable/output/dir
The generator uses equality of the two middle incidence bits; the verifier enumerates
literal leaf-edge bits and checks center/leaf comparisons independently.
"""
import hashlib
from pathlib import Path
import sys

src, out = map(Path, sys.argv[1:])
out.mkdir(parents=True, exist_ok=True)
def replace(s, old, new):
    if old not in s:
        raise ValueError(f"missing source anchor: {old[:120]}")
    return s.replace(old, new)
def pinned(name, expected):
    raw = (src / name).read_bytes()
    blob = hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()
    if blob != expected:
        raise ValueError(f'{name}: unexpected Git blob {blob}')
    return raw.decode()
s = pinned('hubchain_agent85.cpp', 'a793a87bf1e2f947221c8fddb03a6e6d70f34750')
s = replace(s, 'void getser(T const&A,T const&B,int carry,int todo,array<T,3>&out){', '''// Relay: two genuine/passive single incidence bits at middle must agree.
void getrelay(T const&A,T const&B,int todo,array<T,3>&out){for(int s=0;s<4;s++)for(int t=0;t<4;t++){int m[2]={};for(int u=0;u<4;u++){U a=A.x[4*s+u],b=B.x[4*u+t];if(!a||!b)continue;for(int z=0;z<2;z++){int d=(u-1-2*z+8)&3;for(int nu=0;nu<2;nu++){if(!(todo>>nu&1))continue;int leafshift=(d-2*nu+4)&3;if(pi?leafshift>1:leafshift==0)continue;for(int x=0;x<4;x++)if(a>>(4*x+z)&1)m[nu]|=((b>>(4*z))&15)<<(4*x);}}}out[0].x[4*s+t]=m[0];out[1].x[4*s+t]=m[1];}}
void getser(T const&A,T const&B,int carry,int todo,array<T,3>&out){if(carry==2){getrelay(A,B,todo,out);return;}''')
s = replace(s, 'int keypar(K A,K B){', '''bool legalrelay(K A,K B){return A.q==1&&B.p==1&&(pi?A.n+B.m<=1:A.n+B.m==0)&&(A.g||B.g);}
int keyrelay(K A,K B){int c=A.c*(B.k&1);return tk({A.p,B.q,A.m,B.n,A.c^B.c,0,A.g&B.g,(A.k+B.k+2)%modk,A.a^B.a^c,A.b^B.b^c^(1-pi),A.f|B.f});}
int keypar(K A,K B){''')
s = replace(s, "put(F,c=='P'?1:c=='H'?2:0,key,t,false);", "put(F,c=='P'?1:c=='H'?2:0,key,t,c=='W');")
anchor = 'if(roots[1][a]>=0&&roots[0][b]>=0&&legalpar(A,B)&&paircount(nodes[roots[1][a]],nodes[roots[0][b]]))tasks.push_back({2,a,b});'
s = replace(s, anchor, anchor + 'if(roots[0][a]>=0&&roots[0][b]>=0&&legalrelay(A,B)&&(round==0||paircount(nodes[roots[0][a]],nodes[roots[0][b]])))tasks.push_back({3,a,b});')
s = replace(s, 'roots[t.mode==2?1:2][t.a]', 'roots[t.mode==2?1:t.mode==3?0:2][t.a]')
s = replace(s, 'else{array<int,3>ks;', 'else if(t.mode==3){int k=keyrelay(A,B);array<int,3>ks={k,k,0};serrec(out[z],stat[z],roots[0][t.a],roots[0][t.b],2,ks,3,0);}else{array<int,3>ks;')
s = replace(s, 'snapshot("hubchain_round"', 'snapshot("relayhub_round"')
(out / 'relayhub.cpp').write_text(s)

s = pinned('hubchain_verify_agent85.cpp', '39c7f716e48235b064f9acc983fdfb2f90c05840')
s = replace(s, 'Mask parallel(', '''// Direct physical enumeration of the new rigid pendant leaf at a W-W junction.
array<Mask,2> relay(Mask const&A,Mask const&B){array<Mask,2> out{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int u=0;u<4;u++)for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)if((A[4*s+u]>>(4*a+x)&1)&&(B[4*u+t]>>(4*y+b)&1))for(int nu=0;nu<2;nu++)for(int z=0;z<2;z++)for(int w=0;w<(pi?1:2);w++){int weight=1+2*x+1+2*y+1+2*z+(pi?0:1+2*w);int center=mod4((weight-pi)/2+2*nu);int leaf=mod4((1+2*z+(pi?0:1+2*w)-pi)/2+2*(1-nu));if(center==u&&center!=leaf)put(out[nu],s,t,a,b);}return out;}
K relaykey(K a,K b){int shift=a.c*b.k;return {a.p,b.q,a.m,b.n,(a.c+b.c)%2,0,a.g&&b.g,(a.k+b.k+2)%modk,(a.a+b.a+shift)%2,(a.b+b.b+shift+1-pi)%2,a.f||b.f};}
bool relaylegal(K a,K b){return a.q==1&&b.p==1&&(pi?a.n+b.m<=1:a.n+b.m==0)&&(a.g||b.g);}
Mask parallel(''')
s = replace(s, 'void pcheck(', '''void rcheck(int ia,int ib,K a,K b,int todo,Stats&st){auto const&A=tree[ia],&B=tree[ib];++st.blocks;auto z=relay(A.lower,B.lower);int rem=0;for(int l=0;l<2;l++)if(todo>>l&1){if(cover(0,relaykey(a,b),z[l]))st.pairs+=uint64_t(A.count)*B.count;else rem|=1<<l;}if(!rem)return;if(A.left<0&&B.left<0)throw runtime_error("uncovered relay");if(choose(A,B)){rcheck(A.left,ib,a,b,rem,st);rcheck(A.right,ib,a,b,rem,st);}else{rcheck(ia,B.left,a,b,rem,st);rcheck(ia,B.right,a,b,rem,st);}}
void pcheck(''')
s = replace(s, 'mode<3;mode++){int ka=mode==2?1:2,', 'mode<4;mode++){int ka=mode==2?1:mode==3?0:2,')
s = replace(s, 'mode==2?parallellegal(A,B):serieslegal(A,B)', 'mode==2?parallellegal(A,B):mode==3?relaylegal(A,B):serieslegal(A,B)')
s = replace(s, '(mode==2?1:3)', '(mode==2?1:mode==3?2:3)')
s = replace(s, 'else scheck(root[2][t.a]', 'else if(t.mode==3)rcheck(root[0][t.a],root[0][t.b],a,b,3,stats[z]);else scheck(root[2][t.a]')
(out / 'relayhub_verify.cpp').write_text(s)
for name, expected in [('relayhub.cpp','cbb893fc157dbbd8961fbf2940f78d6966312ad023544757c824cd5890a8502a'), ('relayhub_verify.cpp','42b50187add36c643eda2313045b4150fcd7fb535bc9ca4e4a14990b7234fc53')]:
    actual = hashlib.sha256((out / name).read_bytes()).hexdigest()
    if actual != expected:
        raise ValueError(f'{name}: generated hash {actual} != {expected}')
    print(name, actual)
