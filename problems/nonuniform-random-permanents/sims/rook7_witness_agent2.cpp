#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>
#include <random>
#include <thread>
#include <chrono>
#include <algorithm>
using namespace std;
constexpr int P=7, K=823543;
constexpr uint64_t NONE=UINT64_MAX;
template<int N> struct Eval {
 static constexpr int S=1<<N;
 uint8_t pop[S];
 struct Pair{uint16_t from,to;};
 vector<Pair> tr[S];
 Eval(){for(int j=0;j<S;j++)pop[j]=__builtin_popcount(j);for(int x=0;x<S;x++)for(int j=0;j<S;j++){unsigned m=x&~j;while(m){unsigned b=m&-m;tr[x].push_back({uint16_t(j),uint16_t(j|b)});m^=b;}}}
 int operator()(uint64_t board) const {
  alignas(32) uint16_t a[S]={}, b[S]; a[0]=1;
  for(int i=0;i<N;i++){
   unsigned x=(board>>(N*i))&(S-1);
   memcpy(b,a,sizeof a);
   for(auto [j,k]:tr[x])b[k]+=a[j];
   for(int j=0;j<S;j++)a[j]=b[j]%P;
  }
  int c[P]={};for(int j=0;j<S;j++)if(N-pop[j]<P)c[N-pop[j]]+=a[j];
  int key=0;for(int j=P-1;j>=0;j--)key=key*P+c[j]%P;return key;
 }
};
uint64_t next(uint64_t &x){x^=x>>12;x^=x<<25;x^=x>>27;return x*2685821657736338717ULL;}
template<int N>void run(long long trials,int seed,int mode,string path,int threads){
 auto start=chrono::steady_clock::now();
 Eval<N> ev; vector<uint64_t>w(K,NONE);{ifstream f(path,ios::binary);if(f)f.read((char*)w.data(),w.size()*8);}
 vector<vector<uint64_t>> local(threads,w);vector<thread> ts;
 uint64_t mask=~uint64_t(0);if(N<8)mask=(uint64_t(1)<<(N*N))-1;
 for(int t=0;t<threads;t++)ts.emplace_back([&,t]{uint64_t rng=0xa98f7cd53a22d1e5ULL*uint64_t(1+seed*threads+t);auto &v=local[t];for(long long j=0;j<trials/threads;j++){
  uint64_t b=next(rng);
  if(mode==1){b&=next(rng);if(j&1)b=~b;}
  else if(mode==2){if(j%3==0)b&=next(rng);else if(j%3==1)b|=next(rng);}
  b&=mask;int k=ev(b);if(v[k]==NONE&&b!=NONE)v[k]=b;
 }});
 for(auto&t:ts)t.join();int seen0=0,seen=0;for(int k=0;k<K;k++){seen0+=w[k]!=NONE;for(auto&v:local)if(w[k]==NONE&&v[k]!=NONE)w[k]=v[k];seen+=w[k]!=NONE;}
 ofstream f(path,ios::binary);f.write((char*)w.data(),w.size()*8);f.close();
 cerr<<"N="<<N<<" seed="<<seed<<" trials="<<trials<<" mode="<<mode<<" seen "<<seen0<<" -> "<<seen<<" missing="<<K-seen<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(K-seen<100){for(int k=0;k<K;k++)if(w[k]==NONE)cerr<<k<<" ";cerr<<"\n";}
}
int main(int argc,char**argv){int n=atoi(argv[1]);long long trials=atoll(argv[2]);int seed=atoi(argv[3]),mode=atoi(argv[4]),th=argc>6?atoi(argv[6]):4;if(n==7)run<7>(trials,seed,mode,argv[5],th);else if(n==8)run<8>(trials,seed,mode,argv[5],th);}
