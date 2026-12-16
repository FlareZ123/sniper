#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Result{uint64_t total=0,necessary=0,pack=0;vector<int>example;};
int E,b,h=4,r;Result res;vector<int>v;
void leaf(){++res.total;int c=v.size();if(c<=h)return;int ps=0,pw=0,ss=0;int ns[17]{};for(int a:v){ss+=a*a;++ns[a];}
 for(int a=1;a<17;a++)if(ns[a]){
  int sw=0,sp=0;for(int z=1;z<17;z++)if(ns[z]-(z==a)>0&&a+z<=17){int u=a+z==17?1:2;sw+=u*z*(ns[z]-(z==a));sp+=u*(ns[z]-(z==a));}
  if(E*max(0,17-b-a)>sw)return;
  if(a<17-b&&sp<E)return;
  ps+=ns[a]*sp;pw+=ns[a]*a*sw;
 }
 if(ps<2*E*(c-h))return;
 int q=r/h,t=r%h;int mn=(h-t)*q*q+t*(q+1)*(q+1);
 if(pw<E*(mn-ss))return;
 for(int k=1;k<=h&&k<c;k++){
  if(k>1 && v[k-1]+v[k-2]<=17)break;
  int W=0,S2=0,cross=0,cap=0,smallpair=0;
  for(int i=0;i<k;i++)cap+=17-v[i];
  for(int i=k;i<c;i++){int a=v[i];W+=a;S2+=a*a;for(int j=0;j<k;j++)if(v[j]+a<=17)cross+=(v[j]+a==17?1:2)*a;for(int j=k;j<i;j++)if(v[j]+a<=17)smallpair+=2*(v[j]+a==17?1:2)*v[j]*a;}
  cross=min(cross,E*cap);long long rem=max(0,E*W-cross);
  if(rem*rem>1LL*E*(h-k)*(E*S2+smallpair))return;
 }
 ++res.necessary;
 vector<int>bin(h);auto dfs=[&](auto&&self,int i)->bool{if(i==c){for(int w:bin)if(w<17-b||w>17)return false;return true;}int last=-1;for(int j=0;j<h;j++){if(bin[j]==last||bin[j]+v[i]>17)continue;last=bin[j];bin[j]+=v[i];if(self(self,i+1))return true;bin[j]-=v[i];if(!bin[j])break;}return false;};
 if(!dfs(dfs,0))return;++res.pack;if(E==14)assert(c>=8);if(E>=15)assert(false);if(res.example.empty())res.example=v;
}
void dfs(int left,int mx){if(!left){leaf();return;}for(int a=min(left,mx);a>=1;a--){v.push_back(a);dfs(left-a,a);v.pop_back();}}
int main(){const int cases[][2]={{12,8},{13,8},{14,8},{14,9},{14,10},{15,9},{15,10},{15,11},{16,11},{16,12},{17,13}};for(auto&eb:cases){E=eb[0];b=eb[1];r=17*h-b;res={};dfs(r,16);cout<<"E "<<E<<" b "<<b<<" h "<<h<<" total "<<res.total<<" necessary "<<res.necessary<<" pack "<<res.pack<<" example";for(int m:res.example)cout<<' '<<m;cout<<endl;}}
