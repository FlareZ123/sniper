#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <set>
#include <vector>
using U=uint8_t; using V=std::array<U,5>;
U M[128][128], I[128], F[7][128];
U mul(U a,U b){int x=a,y=b,r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&128)x^=131;}return r;}
void init(){for(int a=0;a<128;a++)for(int b=0;b<128;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int x=0;x<128;x++){F[0][x]=x;for(int j=1;j<7;j++)F[j][x]=M[F[j-1][x]][F[j-1][x]];}}
std::vector<std::array<U,3>> spaces(){std::vector<std::array<U,3>> vs;for(int p=0;p<7;p++)for(int q=p+1;q<7;q++)for(int r=q+1;r<7;r++){std::array<int,3> piv{p,q,r};std::vector<std::pair<int,int>> free;for(int j=0;j<3;j++)for(int k=piv[j]+1;k<7;k++)if(k!=p&&k!=q&&k!=r)free.push_back({j,k});for(int bits=0;bits<(1<<free.size());bits++){std::array<U,3> u{U(1<<p),U(1<<q),U(1<<r)};for(size_t i=0;i<free.size();i++)if(bits>>i&1)u[free[i].first]^=1<<free[i].second;vs.push_back(u);}}assert(vs.size()==11811);return vs;}
U det(std::array<U,3> u,int s,int j){U a=u[0],b=u[1],c=u[2];return M[M[b][F[s][c]]^M[c][F[s][b]]][F[j][a]] ^ M[M[a][F[s][c]]^M[c][F[s][a]]][F[j][b]] ^ M[M[a][F[s][b]]^M[b][F[s][a]]][F[j][c]];}
std::vector<V> hyperplanes(int s,const std::vector<std::array<U,3>>&vs,std::array<int,5>&ex){int k=0;for(int j=1;j<7;j++)if(j!=s)ex[k++]=j;assert(k==5);std::set<V> seen;std::vector<V> hs;for(auto u:vs){V h;for(int j=0;j<5;j++)h[j]=det(u,s,ex[j]);auto it=std::find_if(h.begin(),h.end(),[](U x){return x!=0;});assert(it!=h.end());U a=I[*it];for(U &x:h)x=M[a][x];if(seen.insert(h).second)hs.push_back(h);}return hs;}
bool allowed(const std::vector<V>&hs,V f){for(auto h:hs){U d=0;for(int j=0;j<5;j++)d^=M[h[j]][f[j]];if(!d)return false;}return true;}
struct Mask {uint64_t lo=0,hi=0;bool all()const{return lo==~0ULL&&hi==~0ULL;}void set(U x){if(x<64)lo|=1ULL<<x;else hi|=1ULL<<(x-64);}bool get(U x)const{return x<64?(lo>>x&1):(hi>>(x-64)&1);}};
struct H {V h;U inv_last;};
void verify(int s,const std::vector<std::array<U,3>>&vs){std::array<int,5> ex;auto hs=hyperplanes(s,vs,ex);printf("s=%d, hyperplanes=%zu, ex=",s,hs.size());for(int j:ex)printf(" %d",j);printf("\nmonomials:");for(int a=0;a<5;a++){V f{};f[a]=1;if(allowed(hs,f))printf(" %d",ex[a]);}puts("");
std::vector<H> zs;for(auto h:hs){if(h[4]){U z=I[h[4]];for(U &v:h)v=M[z][v];zs.push_back({h,1});}else zs.push_back({h,0});}
uint64_t tested=0,total_surv=0;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++){uint64_t cnt=0,surv=0;V f{};f[a]=f[b]=1;if(b==4){cnt++;if(allowed(hs,f)){surv++;printf("SURV: ");for(U x:f)printf("%d ",x);puts("");}}
else {int n=3-b;uint64_t prefixes=1ULL<<(7*n);for(uint64_t u=0;u<prefixes;u++){uint64_t t=u;for(int j=b+1;j<4;j++){f[j]=t&127;t>>=7;}Mask forbid;bool bad=false;for(auto z:zs){U d=z.h[a]^z.h[b];for(int j=b+1;j<4;j++)d^=M[z.h[j]][f[j]];if(z.inv_last==0){if(!d){bad=true;break;}}else{forbid.set(d);if(forbid.all()){bad=true;break;}}}cnt+=128;if(!bad){for(int x=0;x<128;x++)if(!forbid.get(x)){f[4]=x;assert(allowed(hs,f));surv++;printf("SURV: ");for(U x:f)printf("%d ",x);puts("");}}}}
tested+=cnt;total_surv+=surv;printf("first two %d,%d: %llu reps, %llu survivors\n",ex[a],ex[b],(unsigned long long)cnt,(unsigned long long)surv);fflush(stdout);}printf("total %llu reps %llu nonmonomial survivors\n",(unsigned long long)tested,(unsigned long long)total_surv);}
int main(){init();auto vs=spaces();for(int s=1;s<=3;s++)verify(s,vs);}
