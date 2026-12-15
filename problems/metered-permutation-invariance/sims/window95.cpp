// A95: exact cyclic transfer for nested sliding-window capacity language.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t;
static constexpr uint32_t CAP=65520;
struct Model{
 int n,t,j; vector<U> pow,off; vector<vector<uint32_t>> words;
 vector<vector<int32_t>> rank; vector<vector<uint32_t>> masks;
 vector<uint32_t> mr; vector<vector<uint8_t>> sat0,sat1;
 U N;
 Model(int n_,int t_,int j_):n(n_),t(t_),j(j_){
  assert(0<j&&j<=n&&j<=t&&t<=20&&j<=8);
  pow.assign(j+1,1); for(int k=1;k<=j;k++)pow[k]=pow[k-1]*j;
  words.resize(j+1);rank.resize(j+1);sat0.resize(j+1);sat1.resize(j+1);
  // A base-j digit a-1 encodes category a, 1..j.  Each length is separate.
  for(int k=0;k<=j;k++){
   rank[k].assign(pow[k],-1);
   for(U code=0;code<pow[k];code++){
    array<int,9> c{};U z=code;for(int u=0;u<k;u++){c[z%j+1]++;z/=j;}
    int s=0,h0=0,h1=0;bool ok=true;
    for(int a=1;a<=j;a++){s+=c[a];if(s>a){ok=false;break;}if(s==a)h0=a;if(s==a-1)h1=a;}
    if(ok){rank[k][code]=words[k].size();words[k].push_back(code);sat0[k].push_back(h0);sat1[k].push_back(h1);}
   }
  }
  masks.resize(j+1);mr.resize(1u<<t);
  for(uint32_t m=0;m<(1u<<t);m++){int k=__builtin_popcount(m);if(k<=j){mr[m]=masks[k].size();masks[k].push_back(m);}}
  off.resize(j+1);N=0;for(int k=0;k<=j;k++){off[k]=N;N+=(U)masks[k].size()*words[k].size();}
 }
 U index(uint32_t m,int k,U w)const{return off[k]+(U)mr[m]*words[k].size()+w;}
 template<class V> void step(vector<V>&f,int e,U div)const{
  assert(f.size()==N&&e>=0&&e<t&&div>0);
  U visited=0; uint32_t eb=1u<<e;
  // Each (survivor mask, survivor high word) is one disjoint fiber.
  #pragma omp parallel for reduction(+:visited) schedule(dynamic,1)
  for(int64_t x=0;x<(1u<<(t-1));x++){
   uint32_t m=(x&(eb-1))|((x&~(eb-1))<<1);
   int k=__builtin_popcount(m);if(k>j)continue;
   int p=__builtin_popcount(m&(eb-1)); U ix=index(m,k,0);
   U iy=k<j?index(m|eb,k+1,0):0;
   for(U w=0;w<words[k].size();w++){
    int h0=sat0[k][w],h1=sat1[k][w];
    V z[9]={};U dest[9]={};
    z[0]=f[ix+w]; dest[0]=ix+w;
    U code=words[k][w],lo=code%pow[p],hi=code-lo;
    if(k<j)for(int a=h0+1;a<=j;a++){
     U u=lo+(U)(a-1)*pow[p]+hi*j;
     int32_t r=rank[k+1][u]; assert(r>=0);
     dest[a]=iy+r;z[a]=f[dest[a]];
    }
    else assert(h0==j);
    U base=(U)(n-j)*z[0], row=base,row1=base;
    for(int a=h0+1;a<=j;a++){row+=z[a];if(a>max(h0,h1))row1+=z[a];}
    // Appending low leaves h0; appending an allowed high a can only
    // saturate a formerly deficit-one threshold >=a.
    f[dest[0]]=(row+div-1)/div;visited++;
    for(int a=h0+1;a<=j;a++){U r=a<=h1?row1:row;f[dest[a]]=(r+div-1)/div;visited++;}
   }
  }
  assert(visited==N);
 }
 U literal_index(const vector<int>&q)const{
  uint32_t m=0;U w=0;int k=0;for(int i=0;i<t;i++)if(q[i]){if(k==j)return UINT64_MAX;m|=1u<<i;w+=(q[i]-1)*pow[k++];}
  if(k>j||rank[k][w]<0)return UINT64_MAX;return index(m,k,rank[k][w]);
 }
 bool allowed(const vector<int>&q,int a)const{
  for(int h=1;h<=j;h++){int z=a>0&&a<=h;for(int x:q)z+=x>0&&x<=h;if(z>h)return false;}return true;
 }
 void oracle()const{
  assert(t<=5&&j<=4);
  vector<uint64_t> f(N),expect(N);for(U i=0;i<N;i++)f[i]=1+((i*937+913)%1901);
  U full=1;for(int x=0;x<t;x++)full*=j+1;
  for(int e=0;e<t;e++){
   U cnt=0;for(U a=0;a<full;a++){
    vector<int> q(t);U v=a;for(int i=0;i<t;i++){q[i]=v%(j+1);v/=j+1;}
    U ix=literal_index(q);if(ix==UINT64_MAX)continue;cnt++;
    U s=0;for(int b=0;b<=j;b++)if(allowed(q,b)){
      auto p=q;p[e]=b;U y=literal_index(p);assert(y<N);s+=(b?1:n-j)*f[y];
    }expect[ix]=(s+2)/3;
   }
   assert(cnt==N);auto g=f;step(g,e,3);assert(g==expect);f.swap(g);
  }
  cout<<"ORACLE PASS n="<<n<<" t="<<t<<" j="<<j<<" N="<<N<<"\n";
 }
};
cpp_int power(cpp_int b,int n){cpp_int p=1;for(int i=0;i<n;i++)p*=b;return p;}
int main(int argc,char**argv){
 if(argc==2&&string(argv[1])=="oracle"){
  for(int t=1;t<=5;t++)for(int j=1;j<=min(t,4);j++)for(int n=j+1;n<=j+3;n++)Model(n,t,j).oracle();
  return 0;
 }
 assert(argc==7);int n=atoi(argv[1]),t=atoi(argv[2]),j=atoi(argv[3]),H=atoi(argv[4]),num=atoi(argv[5]),den=atoi(argv[6]);
 assert(n<=100&&num>0&&den>0&&n>j);
 Model M(n,t,j);cout<<"INIT N="<<M.N<<" n="<<n<<" t="<<t<<" j="<<j<<endl;
 vector<uint16_t> f(M.N,CAP);cpp_int scale=1,cyc=1;string path="window95-anchor.bin";
 auto save=[&](){FILE *o=fopen(path.c_str(),"wb");assert(o);assert(fwrite(f.data(),2,M.N,o)==M.N);assert(!fclose(o));};
 auto ratio=[&](){FILE *o=fopen(path.c_str(),"rb");assert(o);vector<uint16_t> g(1<<20);U a=0,b=1;for(U i=0;i<M.N;){U k=min<U>(g.size(),M.N-i);assert(fread(g.data(),2,k,o)==k);for(U z=0;z<k;z++){assert(g[z]>0&&f[i+z]>0);if((U)f[i+z]*b>a*g[z])a=f[i+z],b=g[z];}i+=k;}assert(fgetc(o)==EOF);fclose(o);return pair<U,U>{a,b};};
 save();U mx=CAP;
 for(int h=1;h<=H;h++){
  double start=omp_get_wtime();U d=max<U>(1,(n*mx+CAP-1)/CAP);
  int e=(t-h%t)%t; // reverse oldest slot of the current successor phase
  M.step(f,e,d);scale*=d;cyc*=d;
  auto mm=minmax_element(f.begin(),f.end());mx=*mm.second;assert(mx<=CAP&&*mm.first>0);
  cout<<"h="<<h<<" d="<<d<<" min="<<*mm.first<<" max="<<mx<<" empty="<<f[0]<<" scale="<<scale<<" sec="<<(omp_get_wtime()-start)<<endl;
  if(h%t==0){auto [a,b]=ratio();bool cert=cyc*a*power(den,t)<=cpp_int(b)*power(num,t);
    cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<b<<" divprod="<<cyc<<" cert="<<cert<<endl;
    if(cert){cout<<"CERTIFIED UPPER "<<num<<"/"<<den<<" at phase-equal anchor "<<h-t<<endl;break;}
    save();cyc=1;
  }
 }
}
