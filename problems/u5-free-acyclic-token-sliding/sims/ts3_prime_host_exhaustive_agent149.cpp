#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;

static bool arc(const vector<uint32_t>& o,int u,int v){return (o[u]>>v)&1U;}
static bool tri(const vector<uint32_t>&o,int a,int b,int c){
 return !((arc(o,a,b)&&arc(o,b,c)&&arc(o,c,a))||(arc(o,a,c)&&arc(o,c,b)&&arc(o,b,a)));
}
static int pos(int u,int v){if(u>v)swap(u,v);int k=0;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++,k++)if(a==u&&b==v)return k;return -1;}
static uint16_t base_u5(){
 uint16_t m=0;int k=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,k++){
  bool e=((j-i)%5==1||(j-i)%5==2);if(i==0&&j==1)e=false;if(e)m|=uint16_t(1U<<k);
 }
 return m;
}
static unordered_set<uint16_t> orbit_u5(){
 unordered_set<uint16_t> r;array<int,5> p={0,1,2,3,4};uint16_t base=base_u5();
 do{
  uint16_t m=0;
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
   bool e=(base>>pos(i,j))&1U;int a=p[i],b=p[j];if((a<b)?e:!e)m|=uint16_t(1U<<pos(a,b));
  }
  r.insert(m);
 }while(next_permutation(p.begin(),p.end()));
 return r;
}
static uint16_t mask5(const vector<uint32_t>&o,const array<int,5>&s){
 uint16_t m=0;int k=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,k++)if(arc(o,s[i],s[j]))m|=uint16_t(1U<<k);return m;
}
static bool u5free(const vector<uint32_t>&o,const unordered_set<uint16_t>&u){
 int n=o.size();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)
 for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++)if(u.count(mask5(o,{a,b,c,d,e})))return false;return true;
}
static bool prime(const vector<uint32_t>&o){
 int n=o.size();for(int m=0;m<(1<<n);m++){int sz=__builtin_popcount((unsigned)m);if(sz<2||sz==n)continue;bool h=true;
  for(int x=0;x<n&&h;x++)if(!(m>>x&1)){int v=-1;for(int y=0;y<n;y++)if(m>>y&1){int z=arc(o,x,y);if(v<0)v=z;else if(v!=z){h=false;break;}}}
  if(h)return false;
 }return true;
}
static bool strong_tournament(const vector<uint32_t>&o){
 int n=o.size();for(int rev=0;rev<2;rev++){vector<char>s(n);vector<int>q={0};s[0]=1;
  for(size_t h=0;h<q.size();h++)for(int v=0;v<n;v++)if(v!=q[h]&&!s[v]&&(rev?arc(o,v,q[h]):arc(o,q[h],v)))s[v]=1,q.push_back(v);
  if((int)q.size()!=n)return false;
 }return true;
}
static bool strong_ts3(const vector<uint32_t>&o){
 int n=o.size();vector<int>states,id(1<<n,-1);
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)if(tri(o,a,b,c)){id[(1<<a)|(1<<b)|(1<<c)]=states.size();states.push_back((1<<a)|(1<<b)|(1<<c));}
 if(states.empty())return false;vector<vector<int>>g(states.size()),rg(states.size());
 for(int i=0;i<(int)states.size();i++){int m=states[i];for(int u=0;u<n;u++)if(m>>u&1)for(int v=0;v<n;v++)if(!(m>>v&1)&&arc(o,u,v)){
  int z=(m^(1<<u))|(1<<v);if(id[z]>=0){int j=id[z];g[i].push_back(j);rg[j].push_back(i);}
 }}
 auto all=[&](const vector<vector<int>>&G){vector<char>s(states.size());vector<int>q={0};s[0]=1;for(size_t h=0;h<q.size();h++)for(int v:G[q[h]])if(!s[v])s[v]=1,q.push_back(v);return q.size()==states.size();};
 return all(g)&&all(rg);
}
static vector<uint32_t> build(int n,uint64_t m){
 vector<uint32_t>o(n);int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(m>>k&1ULL)o[i]|=1U<<j;else o[j]|=1U<<i;return o;
}
int main(){
 auto u=orbit_u5();
 for(int n=5;n<=7;n++){int e=n*(n-1)/2;uint64_t total=1ULL<<e,pc=0,sc=0,uc=0,fail=0;
  for(uint64_t m=0;m<total;m++){auto o=build(n,m);if(!prime(o))continue;pc++;if(!strong_tournament(o))continue;sc++;if(!u5free(o,u))continue;uc++;if(!strong_ts3(o))fail++;}
  cout<<"n="<<n<<" prime="<<pc<<" strong-prime="<<sc<<" U5-free-strong-prime="<<uc<<" TS3-fail="<<fail<<"\n";
 }
}
