#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Search {
 int n,s,rad,N,all; vector<int> unit,code,interior; vector<uint64_t> comp; vector<int> I;
 uint64_t antichains=0, proper=0, i_no=0, q_tests=0, endpoint_clear=0, mixed_socles=0, pairs_bad=0;
 uint64_t q_candidates[8]={}, q_endpoints[8]={}, q_bad[8]={};
 vector<vector<int>> seen;
 Search(int n_,int s_):n(n_),s(s_),rad(s+1),N(1),all((1<<n)-1) {
  for(int j=0;j<n;j++){unit.push_back(N);N*=rad;}
  for(int m=0;m<=all;m++){int c=0;uint64_t t=0;for(int j=0;j<n;j++)if(m>>j&1)c+=unit[j];code.push_back(c);for(int k=0;k<=all;k++)if((m&k)==m||(m&k)==k)t|=uint64_t(1)<<k;comp.push_back(t);}
  for(int a=0;a<N;a++){bool ok=true;for(int j=0;j<n;j++)if(a/unit[j]%rad==s)ok=false;if(ok)interior.push_back(a);}
 }
 vector<int> raw(const vector<int>& A,const vector<int>& B,int t) {
  vector<int> r{0};
  for(int z=0;z<s;z++) {auto &G=(z<t?A:B); vector<int> q;for(int x:r)for(int g:G)q.push_back(x+code[g]);sort(q.begin(),q.end());q.erase(unique(q.begin(),q.end()),q.end());r.swap(q);}
  return r;
 }
 vector<unsigned char> ideal(const vector<int>& A,const vector<int>& B,int t){
  vector<unsigned char> p(N);for(int z:raw(A,B,t))p[z]=1;
  for(int j=0;j<n;j++)for(int x=0;x<N;x++)if(x/unit[j]%rad!=0)p[x]|=p[x-unit[j]];
  return p;
 }
 vector<int> socle(const vector<unsigned char>& p,const vector<unsigned char>* next=nullptr){
  vector<int> r;for(int a:interior)if(!p[a]&&(!next||(*next)[a])){bool ok=true;for(int z:unit)if(!p[a+z]){ok=false;break;}if(ok)r.push_back(a);}
  return r;
 }
 vector<int> intersectq(int q){
  vector<int> b;for(int x:I)if(x&q)b.push_back(x);else for(int j=0;j<n;j++)if(q>>j&1)b.push_back(x|(1<<j));
  sort(b.begin(),b.end());b.erase(unique(b.begin(),b.end()),b.end());vector<int> c;for(int x:b){bool minimal=true;for(int y:b)if(y!=x&&(x&y)==y)minimal=false;if(minimal)c.push_back(x);}return c;
 }
 void printvec(const vector<int>& a){for(int x:a)cout<<x<<",";}
 void check(){
  antichains++;if(I.empty()||I[0]==0)return;proper++;
  auto pI=ideal(I,I,s);if(!socle(pI).empty())return;i_no++;
  for(int q=1;q<all;q++){if(__builtin_popcount((unsigned)q)<2)continue;
   if(all_of(I.begin(),I.end(),[&](int g){return (g&q)!=0;}))continue;
   q_tests++;q_candidates[__builtin_popcount((unsigned)q)]++;
   auto B=intersectq(q);auto pB=ideal(I,B,0);if(!socle(pB).empty())continue;
   endpoint_clear++;q_endpoints[__builtin_popcount((unsigned)q)]++;
   auto next=pI;bool bad=false;
   for(int t=s-1;t>=1;t--){auto p=ideal(I,B,t);auto w=socle(p,&next);if(!w.empty()){
    mixed_socles+=w.size();bad=true;if(pairs_bad<10){cout<<"WITNESS n="<<n<<" s="<<s<<" q="<<q<<" I=";printvec(I);cout<<" B=";printvec(B);cout<<" t="<<t<<" v=";for(int z:w){for(int a:unit)cout<<z/a%rad;cout<<",";}cout<<"\n";}}
    next.swap(p);
   }
   if(bad){pairs_bad++;q_bad[__builtin_popcount((unsigned)q)]++;}
  }
 }
 void dfs(uint64_t c){check();while(c){int m=__builtin_ctzll(c);c&=c-1;I.push_back(m);dfs(c&~comp[m]);I.pop_back();}}
 void run(){dfs(all==63?~uint64_t(0):((uint64_t(1)<<(all+1))-1));cout<<"n="<<n<<" s="<<s<<" antichains="<<antichains<<" proper="<<proper<<" pureIclear="<<i_no<<" qtests="<<q_tests<<" endpointsClear="<<endpoint_clear<<" mixedWitnesses="<<mixed_socles<<" counterexamplePairs="<<pairs_bad<<"\n";for(int k=2;k<n;k++)cout<<" qsize="<<k<<" tests="<<q_candidates[k]<<" clear="<<q_endpoints[k]<<" bad="<<q_bad[k]<<"\n";}
};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):5;int s=argc>2?atoi(argv[2]):3;assert(maxn<=5);for(int n=1;n<=maxn;n++)Search(n,s).run();}
