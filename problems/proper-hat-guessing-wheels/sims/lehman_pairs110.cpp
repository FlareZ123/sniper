#include <array>
#include <vector>
#include <algorithm>
#include <set>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
using A=array<int,8>;
const array<A,2> US={A{7,56,70,100,112,131,137,152},A{7,50,76,100,112,131,137,152}};
int pop(int x){return __builtin_popcount((unsigned)x);}
int rank8(A L){const int p=10007;int M[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)M[i][j]=(L[i]>>j&1)?1:p-1;int r=0;for(int j=0;j<8;j++){int i=r;while(i<8&&!M[i][j])i++;if(i==8)continue;for(int k=0;k<8;k++)swap(M[i][k],M[r][k]);for(int i=r+1;i<8;i++)if(M[i][j]){int x=M[i][j],y=M[r][j];for(int k=j;k<8;k++)M[i][k]=((y*M[i][k]-x*M[r][k])%p+p)%p;}r++;}return r;}
A trans(A U){A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(U[i]>>j&1)a[j]|=1<<i;return a;}
A partner(A U){vector<int> b;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)for(int k=j+1;k<8;k++)if((U[i]|U[j]|U[k])==255)b.push_back((1<<i)|(1<<j)|(1<<k));if(b.size()!=8)abort();A a{};copy(b.begin(),b.end(),a.begin());sort(a.begin(),a.end());return a;}
set<A> orbit(A U){A p{0,1,2,3,4,5,6,7};set<A> S;do{A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(U[i]>>j&1)a[i]|=1<<p[j];sort(a.begin(),a.end());S.insert(a);}while(next_permutation(p.begin(),p.end()));return S;}
int main(){array<set<A>,2> Or{orbit(US[0]),orbit(US[1])};cout<<"orbits "<<Or[0].size()<<" "<<Or[1].size()<<endl;map<array<int,4>,uint64_t> counts;map<pair<int,int>,int> lh;set<pair<A,A>> pairs;
 for(int t=0;t<2;t++){
  A b=partner(US[t]);do{bool ok=true;A L{};for(int i=0;i<8;i++){if(b[i]>>i&1){ok=false;break;}L[i]=255^b[i]^(1<<i);}if(!ok)continue;int rank=rank8(L);lh[{t,rank}]++;if(rank>3)continue;
  A Lt=trans(L);bool allow[8][256]={};for(int j=0;j<8;j++)for(int x=0;x<256;x++)if(pop(x)==3&&!(x>>j&1)){int y=255^x^(1<<j);bool yes=true;for(int k=0;k<8;k++)if(pop(y&Lt[k])!=2){yes=false;break;}allow[j][x]=yes;}
  for(int s=0;s<2;s++)for(A Rb:Or[s]){
   int opts[8]={};bool viable=true;for(int j=0;j<8;j++){for(int k=0;k<8;k++)if(allow[j][Rb[k]])opts[j]|=1<<k;if(!opts[j]){viable=false;break;}}if(!viable)continue;
   A Rc{};auto dfs=[&](auto&&self,int j,int used)->void{if(j==8){A R=trans(Rc);int rr=rank8(R);if(rank+rr>7)abort();counts[{t,rank,s,rr}]++;pairs.insert({L,R});return;}for(int k=0;k<8;k++)if((opts[j]>>k&1)&&!(used>>k&1)){Rc[j]=255^Rb[k]^(1<<j);self(self,j+1,used|(1<<k));}};dfs(dfs,0,0);
  }
  }while(next_permutation(b.begin(),b.end()));
 }
 for(auto [k,v]:lh)cout<<"L type/rank "<<k.first<<" "<<k.second<<": "<<v<<endl;
 for(auto [k,v]:counts){cout<<"pair";for(int i:k)cout<<" "<<i;cout<<": "<<v<<endl;}cout<<"distinct pairs "<<pairs.size()<<endl;
 // Reduce by simultaneous permutation of the eight colour labels.
 map<A,pair<A,vector<A>>> cache;set<pair<A,A>> canonical;
 auto relabel=[](A M,A p){A a{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(M[i]>>j&1)a[p[i]]|=1<<p[j];return a;};
 for(auto [L,R]:pairs){
  if(!cache.count(L)){A p{0,1,2,3,4,5,6,7},best;best.fill(256);vector<A> ps;
   do{A a=relabel(L,p);if(a<best){best=a;ps.clear();}if(a==best)ps.push_back(p);}while(next_permutation(p.begin(),p.end()));cache[L]={best,ps};}
  auto& [C,ps]=cache[L];A best;best.fill(256);for(A p:ps)best=min(best,relabel(R,p));canonical.insert({C,best});
 }
 cout<<"canonical oriented pairs "<<canonical.size()<<endl;
 for(auto [L,R]:canonical){for(int x:L)cout<<x<<" ";cout<<"| ";for(int x:R)cout<<x<<" ";cout<<"\n";}
}
