"""Generate the (11,2,4,3,11) fixed endpoint variant of the exact family checker.
Run: python sims/affine-p11-243-agent4.py > /tmp/243.cpp
     g++ -O3 -std=c++17 /tmp/243.cpp -o /tmp/243
     /tmp/243 62400
Expected DONE 62400 valid 12576 nodes 203476 caps 0, no FOUND.
This is a fixed endpoint result, not an unrestricted impossibility.
"""
from pathlib import Path
src=Path(__file__).with_name("affine-p11-endpoint-family-agent4.cpp").read_text()
src=src.replace("const int NV=15", "const int NV=13")
src=src[:src.index("int main(")]
src+=r'''int main(int argc,char**argv){uid=0;wx=8;wy=5;init();cosets();vector<array<int,3>> C;for(auto u:{I,U,mul(U,U)})C.push_back({hx(u),0,0});for(auto q:Q)C.push_back({hx(q),wx,wy});vector<array<int,4>> tests;for(int a=0;a<24;a++)for(int b=0;b<24;b++)for(int c=b;c<24;c++)for(int d=c;d<24;d++)tests.push_back({a,b,c,d});mt19937 rng(529);shuffle(tests.begin(),tests.end(),rng);long long valid=0,nodes=0,caps=0;int lim=argc>1?atoi(argv[1]):1000;int tested=0;for(auto T0:tests){if(tested++==lim)break;int a=T0[0];vector<int>B{0,T0[1],T0[2],T0[3]},P;for(int h:{0,a})for(int b:B)P.push_back(mt[h][b]);Project T(P);T.cap=2147483647;T.dfs();assert(!T.stop);for(auto&R:T.solutions){assert(R.size()==3);Row rows[24];int cnt[24]={};for(int i=0;i<2;i++)for(int j=0;j<4;j++)for(int l=0;l<3;l++){int h=i?a:0,k=B[j],pk=mt[h][k],g=mt[pk][R[l]];Form v{};if(i)v[0]=1;if(j){v[1+2*(j-1)]=H[h][0];v[2+2*(j-1)]=H[h][1];}v[7+2*l]=H[pk][0];v[8+2*l]=H[pk][1];for(auto c:C){int t=mt[g][c[0]];v[NV]=ax(g,c[1],c[2]);rows[t][cnt[t]++]=v;}}for(int c:cnt)assert(c==11);Sol S;S.cap=100000;valid++;if(S.solve(rows)){cout<<"FOUND "<<a<<" Bproj";for(int x:B)cout<<' '<<x;cout<<" Dproj";for(int x:R)cout<<' '<<x;cout<<" vars";for(int x:S.x)cout<<' '<<x;cout<<" cases "<<valid<<" nodes "<<S.nodes<<endl;return 0;}nodes+=S.nodes;caps+=S.capped;}if(tested%1000==0)cerr<<"tested "<<tested<<" valid "<<valid<<" nodes "<<nodes<<" caps "<<caps<<endl;}cerr<<"DONE "<<tested<<" valid "<<valid<<" nodes "<<nodes<<" caps "<<caps<<endl;}
'''
print(src,end="")
