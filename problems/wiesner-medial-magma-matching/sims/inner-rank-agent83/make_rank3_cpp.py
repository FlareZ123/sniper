from pathlib import Path
from rank3_templates import FORMS
from rank3 import evalF
from itertools import combinations_with_replacement
src=Path('count_templates.cpp').read_text()
F=[]
for s,vals in FORMS:
    p=list(combinations_with_replacement(range(s),2));F.append([[evalF(vals,p,u,w) for w in range(8)]for u in range(8)])
head='int FT[11][8][8]='+str(F).replace('[','{').replace(']','}')+';\nint F(int u,int v,int mode){return FT[mode][u][v];}\nint H(int v,int w,int mode){return __builtin_popcount((unsigned)(v&w))&1;}\n'
src=src[:src.index('int F(')]+head+src[src.index('struct T'):]
# size changes, explicit array bounds
src=src.replace('mass[4]','mass[8]').replace('B[16]','B[64]').replace('A[4]','A[8]').replace('Bu[4]','Bu[8]').replace('Mv[4]','Mv[8]').replace('S[4]','S[8]')
src=src.replace('Ftot[4][4]','Ftot[8][8]').replace('Fmix[4][4]','Fmix[8][8]').replace('deg[4]','deg[8]').replace('base[12][12]','base[24][24]').replace('outside[4][12][12]','outside[8][24][24]').replace('b[4]{}','b[8]{}')
src=src.replace('ids[12]','ids[24]').replace('cand[12]','cand[24]').replace('good[12]','good[24]').replace('adj[12]','adj[24]')
for v in ('u','w','g','v','x'):
    src=src.replace(f'{v}<4',f'{v}<8')
src=src.replace('u==4','u==8').replace('i<16','i<64').replace('i%4','i%8').replace('i/4','i/8').replace('x/4','x/8').replace('x%4','x%8').replace('B+16','B+64').replace('A+4','A+8')
src=src.replace('templates.dat','rank3_templates.dat').replace('surv-','rank3-surv-')
# rank 3 and two-output inner-square: m<=R+1; if m>R, m<=4 (distinct degrees force rank>=m-1).
src=src.replace('m<=max(4,(n-1)/2)','m<=max(4,(n-1)/2)&&m<=(n-1)/2+1')
# additional necessary pair inner degree gap check (already mandatory lows but reject before many A choices)
src=src.replace('for(int v=0;v<8;++v)if(Mv[v]>=2&&m>R)return;agen', 'for(int v=0;v<8;++v)if(Mv[v]>=2&&m>R)return;if(m>R){int deg[8]{};for(int v=0;v<8;++v)for(int w=0;w<8;++w)deg[v]+=Mv[w]*H(v,w,t.mode);for(int v=0;v<8;++v)if(Mv[v])for(int w=0;w<v;++w)if(Mv[w]&&m-abs(deg[v]-deg[w])>R)return;}agen')
Path('rank3_count.cpp').write_text(src)
# Adapt exact layer solver to eight features. Supported n<=23 as in original.
src=Path('layer_filter.cpp').read_text()
src=src[:src.index('int F(')]+head+src[src.index('int C2('):]
src=src.replace('B[16]','B[64]').replace('A[4]','A[8]').replace('M[4]','M[8]').replace('Bu[4]','Bu[8]').replace('T[4]','T[8]').replace('deg[4]','deg[8]').replace('AAm[4]','AAm[8]').replace('mix[4][4]','mix[8][8]')
for v in ('u','w','g'):src=src.replace(f'{v}<4',f'{v}<8')
src=src.replace('x<16','x<64').replace('x/4','x/8').replace('x%4','x%8').replace('file.substr(5,2)','file.substr(11,2)')
src=src.replace('int dp[256]{},low[256]{},count[256]{},PP[256]{},TT[256][4]{};','vector<int> dp(all+1),low(all+1),count(all+1),PP(all+1);vector<array<int,8>> TT(all+1);').replace('TT[mask],M','TT[mask].data(),M')
Path('rank3_layer.cpp').write_text(src)
# Adapt exact histogram solver.
src=Path('hist_clique.cpp').read_text()
src=src[:src.index('int F(')]+head+src[src.index('struct R'):]
src=src.replace('B[16]','B[64]').replace('A[4]','A[8]').replace('M[4]','M[8]').replace('S[4]','S[8]').replace('deg[4]','deg[8]').replace('array<int,4>','array<int,8>')
for v in ('u','w','g','v'):src=src.replace(f'{v}<4',f'{v}<8')
src=src.replace('x<16','x<64').replace('x/4','x/8').replace('x%4','x%8').replace('r.B+16','r.B+64').replace('r.A+4','r.A+8')
Path('rank3_clique.cpp').write_text(src)
