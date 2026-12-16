#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
constexpr uint64_t MOD=(1ULL<<61)-1;
uint64_t red(__uint128_t x){uint64_t t=(uint64_t(x)&MOD)+uint64_t(x>>61); return t>=MOD?t-MOD:t;}
uint64_t mul(uint64_t a,uint64_t b){return red((__uint128_t)a*b);}
uint64_t add(uint64_t a,uint64_t b){uint64_t t=a+b;return t>=MOD?t-MOD:t;}
constexpr int MAX=120;
int M;
array<uint64_t,MAX+1> w;
array<array<uint64_t,MAX+1>,MAX/2+1> p;
array<int,MAX/2> parts;
struct Rec { uint64_t fp, id; bool operator<(const Rec&o)const{return fp<o.fp||(fp==o.fp&&id<o.id);} };
vector<Rec> vals;
uint64_t idx;
vector<vector<int>> hits;
vector<uint64_t> target;
void dfs(int left,int lo,int depth,int parity,bool gather=false){
 if(left==0){if(!parity)return;
  if(gather){if(binary_search(target.begin(),target.end(),idx))hits.emplace_back(parts.begin(),parts.begin()+depth);++idx;return;}
  uint64_t h=0; for(int j=0;j<(M+1)/2;++j)h=add(h,mul(p[depth][j],w[j]));
  vals.push_back({h,idx++});return;}
 if(left<lo)return;
 int used=M-left;
 auto &a=p[depth],&b=p[depth+1];
 auto step=[&](int l){parts[depth]=l;if(!gather){
  int end=min(used+l,(M-1)/2),old=min(used,(M-1)/2);
  for(int j=0;j<=end;++j){uint64_t x=j<=old?a[j]:0;uint64_t y=(j>=l&&j-l<=old)?a[j-l]:0;b[j]=add(x,(l&1)?y:(y?MOD-y:0));}}
  dfs(left-l,l,depth+1,parity^(l%2==0),gather);};
 for(int l=lo;l<=left/2;++l)step(l);step(left);
}
cpp_int exact(const vector<int>& a){vector<cpp_int> p(1,1);for(int l:a){int m=p.size();p.resize(m+l);for(int j=m+l-1;j>=l;--j)p[j]+=(l%2?1:-1)*p[j-l];}vector<cpp_int> fact(M+3,1);for(int j=1;j<=M+2;++j)fact[j]=fact[j-1]*j;cpp_int n=0;for(int j=0;j<=M;++j)n+=p[j]*(M-2*j)*fact[j]*fact[M-j];return n;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):100;if(lo<2||hi>MAX||lo>hi)return 2;for(M=lo;M<=hi;++M){
 array<uint64_t,MAX+3> fac;fac[0]=1;for(int j=1;j<=M+2;++j)fac[j]=mul(fac[j-1],j);for(int j=0;j<(M+1)/2;++j)w[j]=mul(mul(fac[j],fac[M-j]),M-2*j);
 vals.clear();p[0][0]=1;idx=0;dfs(M,2,0,0);sort(vals.begin(),vals.end());
 size_t candidates=0;for(size_t i=0;i<vals.size();){size_t j=i+1;while(j<vals.size()&&vals[j].fp==vals[i].fp)++j;if(j-i>1){++candidates;target.clear();hits.clear();for(size_t k=i;k<j;++k)target.push_back(vals[k].id);sort(target.begin(),target.end());idx=0;dfs(M,2,0,0,true);if(hits.size()!=target.size())abort();vector<cpp_int> ex;for(auto&a:hits)ex.push_back(exact(a));for(size_t k=0;k<ex.size();++k)for(size_t l=k+1;l<ex.size();++l)if(ex[k]==ex[l]){cout<<"EXACT COLLISION mass "<<M<<": ";for(int a:hits[k])cout<<a<<',';cout<<" vs ";for(int a:hits[l])cout<<a<<',';cout<<" numerator "<<ex[k]<<'\n';return 0;}}i=j;}
 cout<<"mass "<<M<<" odd lists "<<vals.size()<<" modular groups "<<candidates<<" NO EXACT COLLISION\n"<<flush;
 }}
