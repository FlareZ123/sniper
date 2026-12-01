#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <filesystem>
#include <string>
#include <iostream>
#include <vector>
using namespace std;
constexpr uint32_t P=1000000007, V=123456789;
constexpr int MAX=23;
uint32_t fac[2][MAX+1];
struct Poly{uint32_t a[2][MAX+1]{};};
struct Layer{vector<uint32_t> data;size_t count=0;} L[MAX+1];
uint64_t counts[MAX+1];
uint32_t pw(uint32_t a,uint32_t b){uint64_t z=1;for(;b;b>>=1,a=(uint64_t)a*a%P)if(b&1)z=z*a%P;return z;}
Poly complement(const Poly& p,int n){Poly q;for(int j=0;j<2;j++)for(int k=0;k<=n;k++)q.a[j][k]=(uint64_t)p.a[1-j][k]*fac[j][k]%P;return q;}
const uint32_t* get(int n,size_t i){return L[n].data.data()+i*2*(n+1);}
Poly multiply(const Poly& a,int n,const uint32_t* b,int m){Poly r;for(int j=0;j<2;j++)for(int k=0;k<=n+m;k++){uint64_t acc=0;for(int i=max(0,k-m);i<=min(n,k);i++)acc+=(uint64_t)a.a[j][i]*b[j*(m+1)+k-i];r.a[j][k]=acc%P;}return r;}
Poly multiply(const Poly& a,int n,const Poly& b,int m){Poly r;for(int j=0;j<2;j++)for(int k=0;k<=n+m;k++){uint64_t acc=0;for(int i=max(0,k-m);i<=min(n,k);i++)acc+=(uint64_t)a.a[j][i]*b.a[j][k-i];r.a[j][k]=acc%P;}return r;}
uint64_t hashp(const Poly& p,int n){uint64_t h=0x9e3779b97f4a7c15ULL;for(int j=0;j<2;j++)for(int k=0;k<=n;k++){h^=p.a[j][k]+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);h*=0xbf58476d1ce4e5b9ULL;}return h;}
uint64_t estimate(int n){vector<__int128> a(n+1);a[0]=1;for(int s=1;s<n;s++){vector<__int128> b(n+1);__int128 coeff=1;for(int k=0;k*s<=n;k++){if(k)coeff=coeff*(counts[s]+k-1)/k;for(int i=0;i+k*s<=n;i++)b[i+k*s]+=a[i]*coeff;}a=b;}return a[n];}
// enumerate unordered multisets of stored connected types; cap is max component size.
template<class Emit> void dfs(int remain,int minsize,size_t minid,int cap,const Poly& p,int used,Emit& emit){if(remain==0){emit(p);return;}for(int s=minsize;s<=min(remain,cap);s++){if(remain-s && remain-s<s)continue;size_t start=s==minsize?minid:0;for(size_t i=start;i<L[s].count;i++){Poly q=multiply(p,used,get(s,i),s);dfs(remain-s,s,i,cap,q,used+s,emit);}}}
template<class Emit> void unions(int n,int cap,Emit& emit){Poly p;p.a[0][0]=p.a[1][0]=1;dfs(n,1,0,cap,p,0,emit);}
int CAP;
// Emit all disconnected graphs of order n, recursively streaming any unique large component.
// A non-template std::function avoids unbounded template instantiation.
#include <functional>
void stream(int n,const function<void(const Poly&)>& emit){
    unions(n,min(CAP,n-1),emit);
    for(int s=CAP+1;s<n;s++){
        assert(2*s>n);int r=n-s;vector<Poly> rest;
        auto collect=[&](const Poly&p){rest.push_back(p);};unions(r,r,collect);
        stream(s,[&](const Poly& d){Poly c=complement(d,s);for(auto& p:rest)emit(multiply(p,r,c,s));});
    }
}

// A disconnected graph has delta+Delta<=n-2: a smallest and a largest
// component have sizes summing to at most n, and bound delta and Delta.
// A connected cograph has disconnected complement and delta+Delta>=n.
// P determines the degree multiset from its n-1 layer. Thus no cross-type
// collision; complement transports all connected collisions to disconnected.
int main(int argc,char**argv){
 int maxn=argc>1?atoi(argv[1]):21;
 CAP=argc>2?atoi(argv[2]):17;
 int first=argc>3?atoi(argv[3]):20;
 string prefix=argc>4?argv[4]:"/tmp/cograph-shards";
 assert(maxn<MAX&&CAP*2>=maxn&&CAP<maxn);
 uint32_t inv=pw(V,P-2);
 for(int k=0;k<=MAX;k++){fac[0][k]=pw(V,k*(k-1)/2);fac[1][k]=pw(inv,k*(k-1)/2);}
 L[1].count=counts[1]=1;L[1].data={1,1,1,1};
 filesystem::create_directories(prefix);
 for(int n=2;n<=maxn;n++){
  auto t=chrono::steady_clock::now();counts[n]=estimate(n);
  cerr<<"n="<<n<<" expected disconnected="<<counts[n]<<endl;
  auto &l=L[n];if(n<=CAP)l.data.reserve(counts[n]*2*(n+1));
  bool compare=n>=first;
  if(n>CAP&&!compare)continue;
  constexpr size_t NS=256, BUF=1<<18;
  array<FILE*,NS> outs{};vector<char> buffers;
  auto path=[&](size_t i){return prefix+"/"+to_string(n)+"-"+to_string(i)+".bin";};
  if(compare){buffers.resize(NS*BUF);for(size_t i=0;i<NS;i++){outs[i]=fopen(path(i).c_str(),"wb");assert(outs[i]);assert(setvbuf(outs[i],buffers.data()+i*BUF,_IOFBF,BUF)==0);}}
  uint64_t emitted=0;
  auto emit=[&](const Poly& p){
   emitted++;
   if(n<=CAP){Poly q=complement(p,n);for(int j=0;j<2;j++)for(int k=0;k<=n;k++)l.data.push_back(q.a[j][k]);}
   if(compare){uint64_t h=hashp(p,n);assert(fwrite(&h,8,1,outs[h>>56])==1);}
  };
  if(n<=CAP)unions(n,n-1,emit);else stream(n,emit);
  if(n<=CAP)l.count=emitted;
  assert(emitted==counts[n]);
  if(compare){
   for(auto f:outs)assert(fclose(f)==0);
   cerr<<"n="<<n<<" wrote "<<emitted<<" hashes, generation elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<" sec"<<endl;
   uint64_t hits=0,readcount=0;
   for(size_t i=0;i<NS;i++){
    auto bytes=filesystem::file_size(path(i));assert(bytes%8==0);vector<uint64_t> hashes(bytes/8);
    FILE* f=fopen(path(i).c_str(),"rb");assert(f);assert(fread(hashes.data(),8,hashes.size(),f)==hashes.size());assert(fclose(f)==0);
    readcount+=hashes.size();for(uint64_t h:hashes)assert(h>>56==i);
    sort(hashes.begin(),hashes.end());
    for(size_t j=1;j<hashes.size();j++)if(hashes[j]==hashes[j-1]){hits++;cout<<"duplicate hash "<<n<<" "<<hashes[j]<<endl;}
    filesystem::remove(path(i));
   }
   assert(readcount==emitted);
   cerr<<"n="<<n<<" duplicate hashes="<<hits<<endl;
   if(hits)return 2;
  }
  cerr<<"elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<" sec"<<endl;
 }
}
