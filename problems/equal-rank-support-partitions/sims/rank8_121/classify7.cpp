#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <functional>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=__uint128_t; using V=std::array<uint8_t,7>;
struct Hash { size_t operator()(U x) const {uint64_t a=x,b=x>>64;return a^(b*0x9e3779b97f4a7c15ULL);}};
int pc(U u){return __builtin_popcountll(u)+__builtin_popcountll(u>>64);} int ctz(U u){uint64_t a=u;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(u>>64));}
constexpr int P=37; constexpr U ALL=(U(1)<<127)-1;
U bit(int x){return U(1)<<(x-1);}
U mask(V a,int type=1){int sum[128]={};U m=0;for(int x=1;x<128;x++){int v=sum[x&(x-1)]+a[__builtin_ctz(x)];if(v>=P)v-=P;sum[x]=v;if(v<=type)m|=bit(x);}return m;}
int inv[P];
int rank2(U u){int bs[7]={},r=0;while(u){int x=ctz(u)+1;u&=u-1;while(x){int i=31-__builtin_clz(x);if(bs[i])x^=bs[i];else{bs[i]=x;r++;if(r==7)return r;break;}}}return r;}
struct Span{std::array<V,7> a{};int r=0;
 bool has(int x) const {int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j])return false;int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}return true;}
 void add(int x){int v[7];for(int j=0;j<7;j++)v[j]=(x>>j)&1;for(int j=0;j<7;j++)if(v[j]){if(!a[j][j]){int k=inv[v[j]];for(int l=j;l<7;l++)a[j][l]=v[l]*k%P;r++;return;}int k=v[j];for(int l=j;l<7;l++)v[l]=(v[l]+P*P-k*a[j][l])%P;}}
};
int rank37(U u){if(pc(u)<7)return pc(u);if(rank2(u)==7)return 7;Span s;while(u){s.add(ctz(u)+1);u&=u-1;if(s.r==7)break;}return s.r;}
std::unordered_map<U,std::vector<V>,Hash> masks; uint64_t tested=0,big=0;
void rec(V& a,int j,int lo){if(j==7){if(a[3]==0)return;tested++;U m=mask(a);if(pc(m)<13)return;big++;masks[m].push_back(a);return;}for(int k=lo;k<P;k++){a[j]=k;rec(a,j+1,k);}}
std::vector<U> simple;
void gen(){std::unordered_set<U,Hash> seen;V a{};std::function<void(int)> f=[&](int i){if(i==7){if(std::all_of(a.begin(),a.end(),[](int j){return j==0;}))return;U m=mask(a,0);if(pc(m)>=6)seen.insert(m);return;}for(int j=-1;j<=1;j++){a[i]=(j+P)%P;f(i+1);}};f(0);simple.assign(seen.begin(),seen.end());std::sort(simple.begin(),simple.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});}
uint64_t nodes=0;bool dfs(U u,Span a,Span b){nodes++;while(u){int x=ctz(u)+1;u&=u-1;if(a.has(x)||b.has(x))continue;if(a.r==6&&b.r==6)return false;if(a.r==6){b.add(x);continue;}if(b.r==6){a.add(x);continue;}Span aa=a;aa.add(x);if(dfs(u,aa,b))return true;if(b.r==0&&a.r==0)return false;b.add(x);a=a; }return true;}
uint64_t simplepass=0,dfscases=0;bool cover(U s){if(rank37(s)<7)return true;for(U h:simple){U t=s&~h;if(pc(t)>63)continue;if(pc(t)<=6||rank37(t)<7){simplepass++;return true;}}dfscases++;return dfs(s,Span{},Span{});}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;V a{};rec(a,0,0);gen();std::cerr<<"tested "<<tested<<" big "<<big<<" unique "<<masks.size()<<" simple "<<simple.size()<<"\n";uint64_t i=0,hard=0,forms=0;std::ofstream f("hard7.txt");for(auto& [m,vs]:masks){if(!cover(m)){hard++;forms+=vs.size();for(auto v:vs){for(int j:v)f<<j<<" ";f<<"\n";}}if(++i%10000==0)std::cerr<<"progress "<<i<<" hard "<<hard<<" forms "<<forms<<" simple "<<simplepass<<" dfs "<<dfscases<<" nodes "<<nodes<<"\n";}std::cout<<"hard masks "<<hard<<" forms "<<forms<<" dfs "<<dfscases<<" nodes "<<nodes<<"\n";}
