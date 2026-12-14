// Simple marked four-row star, at most two cubic rows, thin exterior mass <=12.
// Compile C++20 with assertions; this is a finite support certificate.
#include <array>
#include <cstdint>
#include <vector>
#include <map>
#include <set>
#include <unordered_map>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <cassert>
using namespace std; using R=array<int,4>; using U=uint64_t; constexpr U FULL=~U(0);
const R G[4]={{1,1,0,0},{1,0,1,0},{2,0,0,0},{1,1,1,1}};
R decode[64]; int encode[256],neg[64]; U low[2][4];
int ix(R x){return x[0]+4*x[1]+16*x[2]+64*x[3];}
int sm(R x){return accumulate(x.begin(),x.end(),0);}
R add(R x,R y){for(int i=0;i<4;i++)x[i]=(x[i]+y[i])&3;return x;}
R sub(R x,R y){for(int i=0;i<4;i++)x[i]=(x[i]-y[i])&3;return x;}
U shift(U a,int k){int x=k&3,y=(k>>2)&3; if(x)a=((a&low[0][x])<<x)|((a&~low[0][x])>>(4-x));if(y)a=((a&low[1][y])<<(4*y))|((a&~low[1][y])>>(4*(4-y)));if(k&16)a=((a&0x0000ffff0000ffffULL)<<16)|((a&0xffff0000ffff0000ULL)>>16);if(k&32)a=(a<<32)|(a>>32);return a;}
U canon(U a){U b=a;for(U s=a;s;s&=s-1){int k=__builtin_ctzll(s);b=min(b,shift(a,neg[k]));}return b;}
U conv(U a,U b){U c=0;for(;b;b&=b-1){c|=shift(a,__builtin_ctzll(b));if(c==FULL)break;}return c;}
U group(R g,int p){U a=0;R base{};bool first=true;for(int x=0;x<=g[0];x++)for(int y=0;y<=g[1];y++)for(int z=0;z<=g[2];z++)for(int w=0;w<=g[3];w++)if((x+y+z+w)%2==p){R q{x,y,z,w};if(first){base=q;first=false;}int k=encode[ix(sub(q,base))];assert(k>=0);a|=U(1)<<k;}return canon(a);}
void init(){fill(encode,encode+256,-1);for(int k=0;k<64;k++){int c[4]={k&3,(k>>2)&3,(k>>4)&1,k>>5};R q{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)q[i]=(q[i]+c[j]*G[j][i])&3;decode[k]=q;assert(encode[ix(q)]==-1);encode[ix(q)]=encode[ix(add(q,{2,2,2,2}))]=k;neg[k]=((-c[0])&3)+4*((-c[1])&3)+16*c[2]+32*c[3];}for(int j=0;j<2;j++)for(int x=0;x<4;x++)for(int k=0;k<64;k++)if(((k>>(2*j))&3)+x<4)low[j][x]|=U(1)<<k;
 for(int x=0;x<64;x++)for(int y=0;y<64;y++)assert(shift(U(1)<<x,y)==(U(1)<<encode[ix(add(decode[x],decode[y]))]));}
// Star edges are positive (by switching); other marked edges are simple.
vector<R> types,gs; R deg; int e[3]; const int P[3][2]={{1,2},{1,3},{2,3}};
long long shapes[5]{},profiles[5]{},bad[5]{},badShapes[5]{}; map<R,array<long long,3>> ds;
int cut(int s){int c=0;for(int j=1;j<4;j++)c+=((s&1)^((s>>j)&1));for(int j=0;j<3;j++)if(e[j])c+=((s>>P[j][0]&1)^(s>>P[j][1]&1));for(R g:gs){int a=0;for(int j=0;j<4;j++)if(s>>j&1)a+=g[j];c+=min(a,sm(g)-a);}return c;}
int nlow; bool badHere;
void check(U m,int j){if(j==(int)gs.size()){profiles[nlow]++;ds[deg][1]++;if(m!=FULL){bad[nlow]++;ds[deg][2]++;badHere=true;}return;}for(int p=0;p<2;p++)check(conv(m,group(gs[j],p)),j+1);}
void signs(U m,int j){if(j==3){check(m,0);return;}if(!e[j])signs(m,j+1);else{R g{};g[P[j][0]]=g[P[j][1]]=1;for(int p=0;p<2;p++)signs(conv(m,group(g,p)),j+1);}}
void shape(U base){for(int j=0;j<4;j++)if(deg[j]<3||deg[j]%2==0)return;for(int s=1;s<8;s++)if(cut(s)<3)return;nlow=count(deg.begin(),deg.end(),3);if(nlow>2)return;shapes[nlow]++;ds[deg][0]++;badHere=false;signs(base,0);badShapes[nlow]+=badHere;}
void rec(U base,int mass,int start){shape(base);for(int i=start;i<(int)types.size();i++){auto g=types[i];if(sm(g)>mass)continue;for(int j=0;j<4;j++)deg[j]+=g[j];gs.push_back(g);rec(base,mass-sm(g),i);gs.pop_back();for(int j=0;j<4;j++)deg[j]-=g[j];}}
int main(){init();for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++){R g{x,y,z,w};if(sm(g)>=3)types.push_back(g);}
 U base=1;for(int j=1;j<4;j++){R x{};x[0]=x[j]=1;base=conv(base,1|(U(1)<<encode[ix(x)]));}
 for(int E=0;E<8;E++){deg={3,1,1,1};for(int j=0;j<3;j++){e[j]=E>>j&1;if(e[j]){deg[P[j][0]]++;deg[P[j][1]]++;}}rec(base,12,0);}
 for(int n=0;n<3;n++)cerr<<n<<" cubic shapes "<<shapes[n]<<" profiles "<<profiles[n]<<" bad shapes "<<badShapes[n]<<" bad profiles "<<bad[n]<<"\n";
 assert(shapes[0]==4261&&profiles[0]==207728&&bad[0]==0);assert(shapes[1]==7084&&profiles[1]==234312&&bad[1]==20&&badShapes[1]==10);assert(shapes[2]==2412&&profiles[2]==49560&&bad[2]==210&&badShapes[2]==57);
 map<R,array<long long,3>> sortd;for(auto &[d,v]:ds){R dd=d;sort(dd.begin(),dd.end());for(int j=0;j<3;j++)sortd[dd][j]+=v[j];}for(auto [d,v]:sortd){if(v[2]){for(int j:d)cerr<<j<<",";cerr<<" "<<v[0]<<" "<<v[1]<<" "<<v[2]<<"\n";}}
}
