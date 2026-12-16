#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <cstdint>
using Z=__uint128_t;
using P=std::vector<Z>;
const int N=74;
P H[N+1],K[N+1],J[N+1];
P multiply(const P&a,const P&b){P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)c[i+j]+=a[i]*b[j];return c;}
void trim(P& a){while(a.size()>1&&a.back()==0)a.pop_back();}
P leg(int l,int hub,int first){
 std::array<P,4>d,e;for(auto&f:d)f.resize(l+1);d[hub][0]=1;
 for(int i=0;i<l;i++){
  for(auto&f:e)f.assign(l+1,0);
  for(int s=0;s<4;s++)for(int b=0;b<2;b++){
   if(s==3&&b==1)continue;
   if(i==0&&first>=0&&first!=b)continue;
   for(int j=0;j<=i;j++)e[2*(s%2)+b][j+b]+=d[s][j];
  }
  d.swap(e);
 }
 P f(l+1);for(int s=0;s<3;s++)for(int j=0;j<=l;j++)f[j]+=d[s][j];trim(f);return f;
}
Z at(const P&f,int i){return i>=0&&i<int(f.size())?f[i]:0;}
P reversed(const P&u,const P&k,const P&j){P f(std::max(u.size(),k.size()+1));for(int i=0;i<int(f.size());i++){Z a=at(k,i-1),b=at(j,i-1);assert(a>=b);f[i]=at(u,i)+(a-b);}trim(f);return f;}
P brute(const std::vector<int>& ls){int n=1;std::vector<unsigned> adj(1,1);for(int l:ls){int p=0;for(int z=0;z<l;z++){adj.push_back((1u<<n)|(1u<<p));adj[p]|=1u<<n;p=n++;}}P a(n+1);for(unsigned x=0;x<(1u<<n);x++){bool ok=true;for(unsigned y:adj)if((x&y)==0){ok=false;break;}if(ok)++a[n-__builtin_popcount(x)];}trim(a);return a;}
int cap1[]={0,49,45,41,38,34,30,27,23,23,19,16};
bool included(int n,int h,int r){return h==0?n<=(r<3?74:r==3?60:56):h<=11&&n<=cap1[h];}
std::uint64_t counts[N+1][N+1]{};
std::vector<int> ls;
uint64_t total=0,brutes=0;
void check(int n,int h,const P&u,const P&k,const P&j){P f=reversed(u,k,j);bool fell=false;for(size_t i=1;i<f.size();i++){if(f[i]<f[i-1])fell=true;else assert(!fell||f[i]==f[i-1]);}++counts[n][h];++total;if(n<=12){assert(f==brute(ls));++brutes;}}
P ones[N+1],twos[N/2+1];
void visit(int n,int lmin,const P&u,const P&k,const P&j){
 for(int r=0;n+2*r<=N;r++){
  int s=n+2*r;
  if(s>0&&included(s,0,r)){
   auto uu=multiply(u,twos[r]),kk=multiply(k,twos[r]);P jj(r,0);jj.insert(jj.end(),j.begin(),j.end());
   ls.insert(ls.end(),r,2);check(s,0,uu,kk,jj);ls.resize(ls.size()-r);
  }
  for(int h=1;h<=11&&s+h<=N;h++)if(included(s+h,h,r)){
   auto uu=multiply(multiply(u,twos[r]),ones[h]),kk=multiply(k,twos[r]);ls.insert(ls.end(),r,2);ls.insert(ls.end(),h,1);check(s+h,h,uu,kk,P{0});ls.resize(ls.size()-h-r);
  }
 }
 for(int l=lmin;n+l<=N;l++){ls.push_back(l);visit(n+l,l,multiply(u,H[l]),multiply(k,K[l]),multiply(j,J[l]));ls.pop_back();}
}
int main(){for(int l=1;l<=N;l++){H[l]=leg(l,0,-1);K[l]=leg(l,1,-1);J[l]=leg(l,1,1);}ones[0]=twos[0]={1};for(int i=1;i<=N;i++)ones[i]=multiply(ones[i-1],H[1]);for(int i=1;i<=N/2;i++)twos[i]=multiply(twos[i-1],H[2]);visit(0,3,P{1},P{1},P{1});uint64_t p[N+1]={1};for(int l=3;l<=N;l++)for(int n=l;n<=N;n++)p[n]+=p[n-l];uint64_t one=0,zero=0;for(int n=1;n<=N;n++)for(int h=0;h<=n;h++){uint64_t want=0;for(int r=0;2*r+h<=n;r++)if(included(n,h,r))want+=p[n-h-2*r];assert(want==counts[n][h]);(h?one:zero)+=want;}assert(total==4509577&&one==255974&&zero==4253603);std::cout<<"PASS independent sparse bit-state replay "<<total<<"; direct graph-mask checks "<<brutes<<"; with ones "<<one<<"; without ones "<<zero<<"\n";}
