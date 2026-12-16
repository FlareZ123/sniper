#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
#include <map>
using U=uint64_t;
int root(int n){int r=0;while((r+1)*(r+1)<=n)++r;return r;}
int F(int m){return 1+(m+1)*(m+1)/4;}
bool prime(int n){if(n<2)return false;for(int i=2;i*i<=n;++i)if(n%i==0)return false;return true;}
struct Search{
 std::vector<int> dims,pairs,periods;
 std::vector<std::vector<std::pair<int,U>>> shifts;
 int M=1,m,lim;
 U nodes=0,periodic=0,kneser=0,nonmin=0,bad=0;
 Search(std::vector<int> d,int m_):dims(d),m(m_),lim(F(m_)){
  for(int x:dims) M*=x;
  assert(M<64);
  shifts.resize(M);
  for(int x=0;x<M;++x){std::map<int,U> masks;for(int y=0;y<M;++y)masks[add(x,y)-y]|=U(1)<<y;for(auto [k,v]:masks)shifts[x].push_back({k,v});}
  for(int x=1;x<M;++x)if(x<neg(x))pairs.push_back(x);
  std::vector<bool> used(M);
  for(int x=1;x<M;++x)if(!used[x]&&prime(order(x))){periods.push_back(x);int y=x;while(y){used[y]=true;y=add(x,y);}}
 }
 int add(int x,int y)const{int z=0,mul=1;for(int d:dims){z+=mul*((x%d+y%d)%d);mul*=d;x/=d;y/=d;}return z;}
 int neg(int x)const{int z=0,mul=1;for(int d:dims){z+=mul*((d-x%d)%d);mul*=d;x/=d;}return z;}
 int order(int x)const{int y=x,r=1;while(y){y=add(y,x);if(!y)break;++r;}return x?r+1:1;}
 U rot(U x,int a)const{U z=0;for(auto [k,v]:shifts[a]){U q=x&v;z|=k>=0?q<<k:q>>(-k);}return z;}
 bool aper(U x)const{for(int a:periods)if(rot(x,a)==x)return false;return true;}
 void dfs(int i,int n,U B){
  ++nodes;int z=__builtin_popcountll(B),r=m-n;
  if(n>0&&z+F(r)-1>=lim){++kneser;return;}
  if(!aper(B)){++periodic;return;}
  if(!r){++bad;printf("BAD %d %d %d\n",M,m,z);return;}
  if(z<F(n)){++nonmin;return;}
  for(int j=i;j<(int)pairs.size();++j){if(2*((int)pairs.size()-j)<r)break;U C=B|rot(B,pairs[j]);dfs(j+1,n+1,C);if(r>=2)dfs(j+1,n+2,C|rot(C,pairs[j]));}
 }
 void run(){
  bool elementary=dims.size()>1&&prime(dims[0])&&std::all_of(dims.begin(),dims.end(),[&](int a){return a==dims[0];});
  if(dims.size()==1||elementary){
   assert(pairs[0]==1);U C=1|rot(1,1);dfs(1,1,C);dfs(1,2,C|rot(C,1));
   if(!elementary){pairs.erase(std::remove_if(pairs.begin(),pairs.end(),[&](int x){return std::gcd(x,M)==1;}),pairs.end());dfs(0,0,1);}
  }else dfs(0,0,1);
  printf("type");for(int d:dims)printf(" %d",d);printf(" m%d nodes%llu kn%llu periodic%llu nonmin%llu bad%llu\n",m,(unsigned long long)nodes,(unsigned long long)kneser,(unsigned long long)periodic,(unsigned long long)nonmin,(unsigned long long)bad);fflush(stdout);assert(!bad);
 }
};
int main(){for(auto dims:std::vector<std::vector<int>>{{9},{3,3},{25},{5,5},{27},{9,3},{3,3,3},{35},{49},{7,7},{55}}){int M=1;for(int d:dims)M*=d;int m0=1;while(2*F(m0)<=M+1)++m0;for(int m=m0;m<=root(4*M-5);++m){Search S(dims,m);S.run();}}}
