// Exact radius-three census for cubic graphs of girth at least five.
// Build: g++ -std=c++17 -O3 fidom_girth_five80.cpp -o fidom5 && ./fidom5
// No stochastic computation or floating-point decisions.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using I=__int128_t; using U=uint32_t;
const int N=10,M=1<<N;
I fac=1,mx=-1; long long patterns=0,inner=0;
vector<int> best,blocks,types[6];
vector<pair<int,int>> ie,bestIe,possible;
int remv[6]; U adj[22]={};
string str(I x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
void add(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;}
void del(int a,int b){adj[a]^=1u<<b;adj[b]^=1u<<a;}
// Adding an edge may not make a cycle of length 3 or 4, or a duplicate edge.
bool allowed(int a,int b){
 if(adj[a]>>b&1)return false;
 if(adj[a]&adj[b])return false;
 for(U w=adj[a];w;w&=w-1)if(adj[__builtin_ctz(w)]&adj[b])return false;
 return true;
}
void eval(){
 U neigh[M];bool independent[M];I prob[M];
 neigh[0]=0;independent[0]=true;prob[0]=fac;
 for(int s=1;s<M;s++){
  int v=__builtin_ctz(s),t=s&(s-1);
  neigh[s]=neigh[t]|adj[v];independent[s]=independent[t]&&!(adj[v]&t);
  if(!independent[s]){prob[s]=0;continue;}
  I z=0;for(int a=s;a;a&=a-1)z+=prob[s^(a&-a)];
  int den=__builtin_popcount(s)+__builtin_popcount(neigh[s]);
  assert(z%den==0);prob[s]=z/den;
 }
 // Convert intersection probabilities to exact local-minimum-set counts.
 for(int v=0;v<N;v++)for(int s=0;s<M;s++)if(!(s>>v&1))prob[s]-=prob[s|(1<<v)];
 I sum=0,A=15*fac; // initial selected probability 1/4, scaled by 60
 int coef[4]={60,45,36,30};
 for(int s=0;s<M;s++){
  assert(prob[s]>=0);sum+=prob[s];
  if(s&15)continue; // root not residual
  int d=0;for(int b=0;b<3;b++)d+=((s>>(4+2*b)&3)==0);
  A+=coef[d]*prob[s];
 }
 assert(sum==fac);patterns++;
 if(A>mx){mx=A;best=blocks;bestIe=ie;}
}
void recL(){
 int i=0;while(i<6&&!remv[i])i++;
 if(i==6){eval();return;}
 auto valid=[](int mask){
  for(int k=0;k<6;k++)if(mask>>k&1 && remv[k]==0)return false;
  int l=10+blocks.size();vector<int> added;bool ok=true;
  for(int k=0;k<6;k++)if(mask>>k&1){
   if(!allowed(k+4,l)){ok=false;break;}add(k+4,l);added.push_back(k+4);
  }
  for(int k:added)del(k,l);return ok;
 };
 auto change=[](int mask,int d){
  int l=10+blocks.size()-(d==1);
  for(int k=0;k<6;k++)if(mask>>k&1){
   remv[k]+=d;if(d==-1)add(k+4,l);else del(k+4,l);
  }
 };
 int cnt=remv[i]; // one or two unfilled incidences
 for(int a:types[i]){
  if(!valid(a))continue;
  change(a,-1);blocks.push_back(a);
  if(cnt==1)recL();
  else for(int b:types[i])if(b>=a&&valid(b)){
   change(b,-1);blocks.push_back(b);recL();change(b,1);blocks.pop_back();
  }
  change(a,1);blocks.pop_back();
 }
}
void recI(int pos){
 if(pos==(int)possible.size()){inner++;recL();return;}
 recI(pos+1);auto [a,b]=possible[pos];
 if(remv[a]&&remv[b]&&allowed(a+4,b+4)){
  remv[a]--;remv[b]--;add(a+4,b+4);ie.push_back({a,b});recI(pos+1);
  ie.pop_back();del(a+4,b+4);remv[a]++;remv[b]++;
 }
}
int main(){
 for(int i=1;i<=22;i++)fac*=i;
 for(int i=0;i<6;i++)remv[i]=2;
 for(int a=1;a<64;a++){
  bool ok=true;for(int b=0;b<3;b++)if(__builtin_popcount((a>>(2*b))&3)>1)ok=false;
  if(ok)types[__builtin_ctz(a)].push_back(a);
 }
 for(int i=0;i<3;i++){add(0,i+1);add(i+1,4+2*i);add(i+1,5+2*i);}
 for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)if(a/2!=b/2)possible.push_back({a,b});
 recI(0);
 cout<<"patterns "<<patterns<<", internal "<<inner<<"\n";
 cout<<"max numerator "<<str(mx)<<", denominator "<<str(60*fac)<<"\n";
 cout<<"max leaf masks ";for(int b:best)cout<<b<<",";
 cout<<" internal ";for(auto [a,b]:bestIe)cout<<a<<"-"<<b<<",";cout<<"\n";
 assert(patterns==17058 && inner==283);
 assert(mx*58800==23479*60*fac);
 assert(mx*5<2*60*fac);
}
