// Exact first-input-direction covering obstruction for the first ternary cubic norm core.
// g++ -O3 -std=c++17 ternary_occupancy_agent9.cpp -o occupancy
// ./occupancy 16 0 1199 1   (max missing phases, begin, end, number of input directions)
// No input files or external solver. Compile WITHOUT -DNDEBUG.
#include <array>
#include <vector>
#include <cassert>
#include <algorithm>
#include <iostream>
#include <chrono>
#include <cstdint>
#include <unordered_set>
using namespace std;
using Mask=array<uint64_t,4>;
constexpr int N=243,Q=27,D=121,K=3596;
int p3[]={1,3,9,27,81,243};
int add[N][N],neg[N],sub[Q][Q],mul[Q][Q];
int power(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e/=2;}return r;}
int F(int a,int w){int a3=power(a,3),ws=power(w,3),ws2=power(w,9);return add[add[mul[a3][w]][mul[mul[power(6,9)][power(power(a,9),3)]][ws]]][add[mul[mul[14][a3]][ws2]][mul[mul[10][a3]][ws]]];}
int R(int a,int v){return add[mul[a][v%9]][F(a,v/9)]+27*(mul[a][v/9]/3);}
vector<Mask> forb[5];vector<array<int,5>> solutions;
uint64_t nodes[6]={};Mask full243={~0ull,~0ull,~0ull,(1ull<<51)-1};
int cols[5],evals[6][N];
void enumerate(int j){++nodes[j];if(j==5){solutions.push_back({cols[0],cols[1],cols[2],cols[3],cols[4]});return;}Mask m={};int sz=p3[j];for(int z=0;z<sz;z++){auto &f=forb[j][z*N+evals[j][z]];for(int u=0;u<4;u++)m[u]|=f[u];if(m==full243)return;}for(int k=0;k<4;k++){uint64_t ok=full243[k]&~m[k];while(ok){int bit=__builtin_ctzll(ok);ok&=ok-1;int c=64*k+bit;if(j==0&&c%27!=0)continue;cols[j]=c;for(int z=0;z<sz;z++){evals[j+1][z]=evals[j][z];evals[j+1][z+sz]=add[evals[j][z]][c];evals[j+1][z+2*sz]=add[evals[j][z]][neg[c]];}enumerate(j+1);}}}
uint8_t ev[K][2*D];uint32_t B[K][K],sh[Q][3][512];
void initialize(){
 for(int a=0;a<N;a++){int c=0;for(int j=0;j<5;j++)c+=((3-a/p3[j]%3)%3)*p3[j];neg[a]=c;for(int b=0;b<N;b++){int s=0;for(int j=0;j<5;j++)s+=((a/p3[j]+b/p3[j])%3)*p3[j];add[a][b]=s;}}
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=(c[i+j]+a/p3[i]%3*(b/p3[j]%3))%3;for(int j=4;j>=3;j--){c[j-3]=(c[j-3]+2*c[j])%3;c[j-2]=(c[j-2]+c[j])%3;}mul[a][b]=c[0]+3*c[1]+9*c[2];sub[a][b]=add[a][neg[b]];}
 for(int a=1;a<Q;a++)assert(power(a,26)==1);
 for(int j=0;j<5;j++){int sz=p3[j];forb[j].resize(sz*N);for(int z=0;z<sz;z++){int v=z+sz;vector<int> S;for(int a=0;a<Q;a++)S.push_back(R(a,v));sort(S.begin(),S.end());assert(unique(S.begin(),S.end())==S.end());for(int y=0;y<N;y++)for(int s:S){int t=add[s][neg[y]];forb[j][z*N+y][t/64]|=1ull<<(t%64);}}}
 enumerate(0);assert(solutions.size()==K);cerr<<"enumeration";for(auto n:nodes)cerr<<" "<<n;cerr<<"\n";
 int vi=0;for(int j=0;j<5;j++)for(int z=0;z<p3[j];z++,vi++){
  int v=z+p3[j],co[N],ph[N];fill(co,co+N,-1);int k=0;for(int w=0;w<N;w++)if(co[w]<0){for(int a=0;a<Q;a++){int u=add[w][R(a,v)];assert(co[u]<0);co[u]=k;ph[u]=a;}k++;}assert(k==9);
  for(int t=0;t<K;t++){auto &c=solutions[t];int y=0;for(int i=0;i<5;i++){int b=v/p3[i]%3;if(b)y=add[y][b==1?c[i]:neg[c[i]]];}assert(co[y]>0);ev[t][vi]=co[y];ev[t][D+vi]=ph[y];}
 }assert(vi==D);
 long long pairs=0;for(int i=0;i<K;i++)for(int j=0;j<i;j++){uint32_t b=0,c=0;for(int v=0;v<D;v++)if(ev[i][v]==ev[j][v]){b|=1u<<sub[ev[i][D+v]][ev[j][D+v]];c|=1u<<sub[ev[j][D+v]][ev[i][D+v]];}B[i][j]=b;B[j][i]=c;pairs+=!b;}assert(pairs==1798);
 for(int t=0;t<Q;t++)for(int k=0;k<3;k++)for(int mask=0;mask<512;mask++){uint32_t s=0;for(int j=0;j<9;j++)if(mask>>j&1)s|=1u<<add[t][9*k+j];sh[t][k][mask]=s;}
}
uint32_t shift(uint32_t s,int t){return sh[t][0][s&511]|sh[t][1][s>>9&511]|sh[t][2][s>>18&511];}
int pc(uint32_t s){return __builtin_popcount(s);}int m;long long calls;uint32_t witness;
vector<vector<uint32_t>> C;unordered_set<uint32_t> failed;
vector<uint32_t> minimal(vector<uint32_t> x){sort(x.begin(),x.end(),[](uint32_t a,uint32_t b){int x=pc(a),y=pc(b);return x!=y?x<y:a<b;});x.erase(unique(x.begin(),x.end()),x.end());vector<uint32_t> y;for(auto a:x){bool ok=true;for(auto b:y)if((a&b)==b){ok=false;break;}if(ok)y.push_back(a);}return y;}
uint32_t canon(uint32_t s){uint32_t best=s;for(int t=1;t<Q;t++)best=min(best,shift(s,t));return best;}
// Search subsets of missing phases. Every feasible superset must extend by one mask
// of an unsatisfied clause. An oversized clause can be skipped only as a heuristic.
bool dfs(uint32_t s){++calls;s=canon(s);if(failed.count(s))return false;vector<uint32_t> best;size_t lim=1000000,chosen=0;for(size_t ci=0;ci<C.size();ci++){auto &cl=C[ci];bool sat=false,over=false;vector<uint32_t> u;for(uint32_t a:cl){uint32_t t=a|s;if(t==s){sat=true;break;}if(pc(t)<=m){u.push_back(t);if(u.size()>lim){over=true;break;}}}if(sat||over)continue;if(u.empty()){if(ci)swap(C[ci],C[0]);failed.insert(s);return false;}if(u.size()<=lim){u=minimal(move(u));if(u.size()<lim){lim=u.size();best=move(u);chosen=ci;}}}if(lim==1000000){witness=s;return true;}if(chosen)swap(C[chosen],C[0]);for(auto t:best)if(dfs(t))return true;failed.insert(s);return false;}
void prepare(int i,int depth){C.clear();vector<int> js;for(int j=0;j<K;j++)if(pc(B[j][i])<=m)js.push_back(j);for(int v=0;v<depth;v++){vector<uint32_t> base[9];for(int j:js){auto b=B[j][i];base[ev[j][v]].push_back(shift(b,sub[0][ev[j][D+v]]));}for(int c=1;c<=8;c++){auto z=minimal(move(base[c]));if(z.empty()){C.clear();C.push_back({});return;}if(z[0]==0)continue;for(int p=0;p<Q;p++){vector<uint32_t> w;w.reserve(z.size());for(auto a:z)w.push_back(shift(a,p));C.push_back(move(w));}}}sort(C.begin(),C.end(),[](auto&a,auto&b){return a.size()<b.size();});}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):16;int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):K,depth=argc>4?atoi(argv[4]):1;assert(m>=0&&m<Q&&begin>=0&&begin<=end&&end<=K&&depth>=1&&depth<=D);initialize();int yes=0;long long tot=0,mx=0;auto st=chrono::steady_clock::now();for(int i=begin;i<end;i++){prepare(i,depth);failed.clear();calls=0;bool ok=dfs(0);tot+=calls;mx=max(mx,calls);if(ok){++yes;cout<<"SURVIVE "<<i<<" "<<witness<<" "<<pc(witness)<<" "<<calls<<"\n";}if((i+1-begin)%100==0)cerr<<i+1<<" yes="<<yes<<" nodes="<<tot<<" max="<<mx<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";}cerr<<"DONE m="<<m<<" depth="<<depth<<" range="<<begin<<","<<end<<" yes="<<yes<<" nodes="<<tot<<" max="<<mx<<"\n";}
