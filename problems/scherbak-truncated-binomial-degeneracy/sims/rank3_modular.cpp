#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint32_t;using V=vector<U>;
const U p=1000000007; U inv[20001];
U mul(U a,U b){return uint64_t(a)*b%p;} U add(U a,U b){U s=a+b;return s>=p?s-p:s;} U sub(U a,U b){return a>=b?a-b:a+p-b;}
U power(U a,U e){U z=1;for(;e;e>>=1,a=mul(a,a))if(e&1)z=mul(z,a);return z;}
void trim(V&a){while(a.size()&&a.back()==0)a.pop_back();}
void monic(V&a){if(a.empty()||a.back()==1)return;U c=power(a.back(),p-2);for(U&x:a)x=mul(x,c);}
int gcddeg(V a,V b){while(b.size()>1){monic(b);for(int i=int(a.size())-int(b.size());i>=0;--i){U c=a[i+b.size()-1];if(c)for(size_t j=0;j<b.size();++j)a[i+j]=sub(a[i+j],mul(c,b[j]));}trim(a);swap(a,b);}return b.empty()?int(a.size())-1:0;}
uint64_t total=0,hits=0;vector<int> ms;
V extend(int d,int m,const V& b){int k=ms.size()+1,D=d-k+1,M=m-k+1;int g=ms.empty()?m+1:m-ms.back();V a(M+1);for(int i=M;i>=0;--i){U t=i<M?mul(i+1,a[i+1]):0;if(i>=g-1)t=add(t,b[i-g+1]);a[i]=mul(t,inv[D-i]);}U fac=D-M;for(U& x:a)x=mul(x,fac);assert(a.back()==1);return a;}
int cap=30;
void dfs(int d,int m,const V& b){for(;m<d&&m<=cap;++m){V a=extend(d,m,b);ms.push_back(m);++total;if(gcddeg(a,b)>0){++hits;cout<<"HIT d="<<d<<" ms=";for(int u:ms)cout<<u<<",";cout<<endl;}if(ms.size()<3)dfs(d,m+1,a);ms.pop_back();}}
int main(int argc,char**argv){
 for(int i=1;i<20001;++i)inv[i]=power(i,p-2);
 int lo=argc>1?stoi(argv[1]):3,hi=argc>2?stoi(argv[2]):80;
 if(argc>3)cap=stoi(argv[3]);
 assert(lo>=1&&lo<=hi&&hi<20001&&cap>=0);
 uint64_t count=0,allhits=0;
 for(int d=lo;d<=hi;++d){
  total=hits=0;dfs(d,0,{1});
  count+=total;allhits+=hits;
  cerr<<"d="<<d<<" checked="<<total<<" modp hits="<<hits<<endl;
 }
 cout<<"TOTAL prefixes="<<count<<" hits="<<allhits<<endl;
 return allhits?1:0;
}
