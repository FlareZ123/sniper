#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=uint32_t;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
vector<U> adj(int n,U g){vector<U>A(n);for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(g>>bit(i,j)&1)A[i]|=1u<<j,A[j]|=1u<<i;return A;}
U canon(int n,U g){
 auto A=adj(n,g);vector<int> p(n),d(n);iota(p.begin(),p.end(),0);
 for(int i=0;i<n;i++)d[i]=__builtin_popcount(A[i]);
 sort(p.begin(),p.end(),[&](int i,int j){return pair(d[i],i)<pair(d[j],j);});
 vector<pair<int,int>> groups;for(int a=0,b;a<n;a=b){b=a+1;while(b<n&&d[p[a]]==d[p[b]])b++;groups.push_back({a,b});}
 U best=~U(0);
 auto dfs=[&](auto&&self,int t)->void{
  if(t==int(groups.size())){U h=0;for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(A[p[i]]>>p[j]&1)h|=1u<<bit(i,j);best=min(best,h);return;}
  auto[a,b]=groups[t];do{self(self,t+1);}while(next_permutation(p.begin()+a,p.begin()+b));
 };
 dfs(dfs,0);return best;
}
bool connected(int n,const vector<U>&A){if(!n)return false;U s=1,old=0;while(s!=old){old=s;for(int i=0;i<n;i++)if(s>>i&1)s|=A[i];}return s==(1u<<n)-1;}
struct Info{int b,T;U core,corona;bool connected;};
Info info(int n,U g){auto A=adj(n,g);int b=-1,T=0;U core=0,corona=0;
 for(U S=0;S<(1u<<n);S++){bool ind=true;for(int i=0;i<n;i++)if((S>>i&1)&&(A[i]&S)){ind=false;break;}if(!ind)continue;int j=__builtin_popcount(S);
  if(j>b){b=j;T=1;core=corona=S;}else if(j==b){T++;core&=S;corona|=S;}
 }
 return {b,T,core,corona,connected(n,A)};
}
int main(){
 vector<U> G={0};vector<int> expected={1,1,2,4,11,34,156,1044,12346};
 map<tuple<int,int,int>,vector<U>> catalogue;map<int,set<int>> spectrum;map<pair<int,int>,int> counts;
 for(int n=0;n<=8;n++){
  assert(G.size()==size_t(expected[n]));cerr<<"order "<<n<<" graphs "<<G.size()<<'\n';
  for(U g:G){auto z=info(n,g);int a=n-z.b;
   if(a<=4&&z.b<=a&&z.core==0&&z.corona==(1u<<n)-1&&(a<4||z.connected))catalogue[{a,z.b,z.T}].push_back(g);
   if(a==4&&z.connected){spectrum[n].insert(z.T);counts[{n,z.T}]++;}
  }
  if(n==8)break;set<U> H;
  for(U g:G)for(U s=0;s<(1u<<n);s++)H.insert(canon(n+1,g|(s<<(n*(n-1)/2))));
  G.assign(H.begin(),H.end());
 }
 size_t total=0;
 for(auto&[key,gs]:catalogue){auto[a,b,T]=key;cout<<a<<' '<<b<<' '<<T<<' '<<gs.size();for(U g:gs)cout<<' '<<g;cout<<'\n';total+=gs.size();}
 cerr<<"catalogue "<<total<<" kernels in "<<catalogue.size()<<" groups\n";
 for(auto&[n,ss]:spectrum){cerr<<"spectrum "<<n<<":";for(int T:ss)cerr<<' '<<T<<'('<<counts[{n,T}]<<')';cerr<<'\n';}
}
