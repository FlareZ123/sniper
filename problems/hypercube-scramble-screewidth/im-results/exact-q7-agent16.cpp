#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
const int N=7;
vector<int> ev,od;
vector<int> decode(Key k,int t){
 vector<int> out(t,0); int mask=(1<<(t-1))-1;
 for(int j=0;j<N;j++){int c=k&mask;k>>=t-1;for(int i=1;i<t;i++)if(c>>(i-1)&1)out[i]|=1<<j;}
 sort(out.begin(),out.end());return out;
}
Key canon(const vector<int>& v){
 int t=v.size(); if(t==1)return 0;
 vector<pair<vector<int>,int>> sig;
 for(int i=1;i<t;i++){
  vector<int> s={popcount((unsigned)v[i])};vector<int> d;
  for(int j=1;j<t;j++)if(j!=i)d.push_back(popcount((unsigned)(v[i]^v[j])));
  sort(d.begin(),d.end());s.insert(s.end(),d.begin(),d.end());sig.push_back({s,i});
 }
 sort(sig.begin(),sig.end());
 vector<vector<int>> groups;
 for(int i=0;i<t-1;i++){if(i==0||sig[i].first!=sig[i-1].first)groups.push_back({});groups.back().push_back(sig[i].second);}
 Key best=~Key(0);vector<int> p;
 auto dfs=[&](auto&& self,int g)->void{
  if(g==(int)groups.size()){
   array<int,N> c{};for(int i=0;i<t-1;i++)for(int j=0;j<N;j++)c[j]|=((v[p[i]]>>j)&1)<<i;
   sort(c.begin(),c.end());Key k=0;for(int j=0;j<N;j++)k=(k<<(t-1))|c[j];best=min(best,k);return;
  }
  auto &a=groups[g];sort(a.begin(),a.end());do{p.insert(p.end(),a.begin(),a.end());self(self,g+1);p.resize(p.size()-a.size());}while(next_permutation(a.begin(),a.end()));
 };
 dfs(dfs,0);return best;
}
int sg(int e,int o){int d=e^o;assert(popcount((unsigned)d)==1);return popcount((unsigned)(e&(d-1)))%2?-1:1;}
int rankmod(vector<array<int,7>> a,int t){int r=0;for(int j=0;j<t;j++){
 int i=r;while(i<(int)a.size()&&(a[i][j]%101+101)%101==0)i++;if(i==(int)a.size())continue;swap(a[r],a[i]);
 int p=(a[r][j]%101+101)%101;for(i=r+1;i<(int)a.size();i++){int x=(a[i][j]%101+101)%101;if(!x)continue;for(int k=j;k<t;k++)a[i][k]=(p*a[i][k]-x*a[r][k])%101;}
 r++;
 }return r;}
long long cand=0, tests=0, survives=0;
void checkE(const vector<int>& E){
 int t=E.size();if(t<2)return;
 vector<int> unique,multi;vector<array<int,7>> rows;
 for(int o:od){array<int,7> row{};int deg=0;for(int i=0;i<t;i++)if(popcount((unsigned)(o^E[i]))==1){row[i]=sg(E[i],o);deg++;}
 if(deg==1)unique.push_back(o);else if(deg>=2){multi.push_back(o);rows.push_back(row);}}
 if(t<=4)assert(t+(int)unique.size()>9);
 int cap=14-t-(int)unique.size();if(cap<0)return;cand++;
 int keep=min(cap,(int)multi.size());
 int excl=multi.size()-keep;vector<int> idx;
 auto dfs=[&](auto&& self,int k,int left)->void{
  if(left==0){tests++;vector<array<int,7>> mat;for(int i:idx)mat.push_back(rows[i]);if(rankmod(mat,t)>t-2)return;
   survives++;vector<int> O=unique;for(int i=0;i<(int)multi.size();i++)if(!binary_search(idx.begin(),idx.end(),i))O.push_back(multi[i]);
   int ed=0;for(int x:E)for(int y:O)ed+=popcount((unsigned)(x^y))==1;
   assert(t+(int)O.size()==14);assert(N*(t+(int)O.size())-2*ed>=56);
   for(int o:O){array<int,7> row{};for(int i=0;i<t;i++)if(popcount((unsigned)(o^E[i]))==1)row[i]=sg(E[i],o);auto mat2=mat;mat2.push_back(row);assert(rankmod(mat2,t)>=t-1);}
   cout<<"survive t="<<t<<" E";for(int x:E)cout<<" "<<x;cout<<" O";for(int x:O)cout<<" "<<x;cout<<" edges "<<ed<<" boundary "<<N*(E.size()+O.size())-2*ed<<" rank "<<rankmod(mat,t)<<"\n";return;
  }
  for(int i=k;i<=(int)multi.size()-left;i++){idx.push_back(i);self(self,i+1,left-1);idx.pop_back();}
 };
 dfs(dfs,0,excl);
}
void bounds(){
 vector<vector<int>> E(8),F(8); E[0]={0,0};F[0]={-1,0};
 for(int d=1;d<=7;d++){
  int n=1<<d;E[d].assign(n+1,-1);F[d].assign(n+1,-1);
  for(int s=0;s<=n;s++)for(int a=max(0,s-n/2);a<=min(s,n/2);a++){
   int b=s-a;E[d][s]=max(E[d][s],E[d-1][a]+E[d-1][b]+min(a,b));}
  for(int s=1;s<=n;s++){
   for(int t=1;t<=s/2;t++)if(s-t<=n/2&&F[d-1][s-t]>=0)F[d][s]=max(F[d][s],F[d-1][s-t]+E[d-1][t]+t);
   if(F[d][s]>=0)F[d][s]=min(F[d][s],E[d][s]);}
 }
 for(int s=18;s<=64;s++)assert(7*s-2*E[7][s]>=56);
 for(int s=15;s<=17;s++)assert(7*s-2*F[7][s]>=56);
 for(int s=8;s<=17;s++)cout<<s<<" "<<F[7][s]<<" "<<7*s-2*F[7][s]<<"\n";
 vector<int> centers={0,15,51,60,85,90,102,105};set<int> balls;
 for(int x:centers){assert(popcount((unsigned)x)%2==0);for(int y:centers)if(x!=y)assert(popcount((unsigned)(x^y))>=4);assert(balls.insert(x).second);for(int j=0;j<7;j++)assert(balls.insert(x^(1<<j)).second);}
 assert(balls.size()==64);
}
int main(){bounds();for(int i=0;i<(1<<N);i++)(popcount((unsigned)i)%2?od:ev).push_back(i);
 unordered_set<Key> curr={0};
 for(int t=1;t<=7;t++){
  cerr<<"t "<<t<<" orbits "<<curr.size()<<"\n";
  for(Key k:curr)checkE(decode(k,t));
  cerr<<"candidates "<<cand<<" tests "<<tests<<" survives "<<survives<<"\n";
  if(t==7){assert(cand==3&&tests==170665&&survives==8);break;}unordered_set<Key> next;
  for(Key k:curr){auto E=decode(k,t);for(int x:ev){if(binary_search(E.begin(),E.end(),x))continue;bool adj=false;for(int y:E)if(popcount((unsigned)(x^y))==2){adj=true;break;}if(!adj)continue;auto F=E;F.push_back(x);sort(F.begin(),F.end());next.insert(canon(F));}}
  curr=move(next);
 }
}
