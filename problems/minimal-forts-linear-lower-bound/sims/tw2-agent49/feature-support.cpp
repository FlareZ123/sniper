
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_set>
#include <unordered_map>
#include <chrono>
using namespace std;
using U=uint64_t;
template<int N>struct Bit{array<U,N>x{};bool operator==(const Bit&o)const{return x==o.x;}bool operator<(const Bit&o)const{return x<o.x;}};
template<int N>struct Hash{size_t operator()(const Bit<N>&b)const{U h=1469598103934665603ULL;for(U x:b.x){h^=x;h*=1099511628211ULL;}return h;}};
template<int N>bool sub(const Bit<N>&a,const Bit<N>&b){for(int j=0;j<N;j++)if(a.x[j]&~b.x[j])return false;return true;}
template<int N>void setb(Bit<N>&a,int i){a.x[i/64]|=1ULL<<(i%64);}
template<int N>void orb(Bit<N>&a,const Bit<N>&b){for(int j=0;j<N;j++)a.x[j]|=b.x[j];}
template<int N>vector<int> elems(const Bit<N>&a){vector<int>v;for(int z=0;z<N;z++){U m=a.x[z];while(m){int i=__builtin_ctzll(m);m&=m-1;v.push_back(64*z+i);}}return v;}
template<int N>struct MinSet{
 vector<Bit<N>>all;vector<char>active;unordered_set<Bit<N>,Hash<N>>seen;vector<int>act;
 long long candidates=0;
 bool insert(const Bit<N>&v){
  candidates++;if(!seen.insert(v).second)return false;
  for(int i:act)if(sub(all[i],v))return false;
  size_t k=0;for(int i:act){if(sub(v,all[i]))active[i]=0;else act[k++]=i;}act.resize(k);
  act.push_back(all.size());all.push_back(v);active.push_back(1);return true;
 }
 vector<Bit<N>>result()const{vector<Bit<N>>r;for(int i:act)r.push_back(all[i]);sort(r.begin(),r.end());return r;}
};
int K,L;array<Bit<3>,2>accept;vector<int16_t>T;
int at(int op,int i,int j){return T[(size_t(op)*K+i)*K+j];}
int main(int argc,char**argv){
 if(argc<4)return 2;ifstream in(argv[1]);assert(in);in>>K;assert(K<=192);
 int x;for(int i=0;i<K;i++)in>>x;
 for(int e=0;e<2;e++)for(int i=0;i<K;i++){in>>x;if(x)setb(accept[e],i);}
 for(int i=0;i<K;i++)in>>x;
 T.resize(size_t(5)*K*K);for(auto&x:T)in>>x;assert(in);
 ifstream din(argv[2]);din>>L;assert(L<=384);
 vector<Bit<3>>det(L);unordered_map<Bit<3>,int,Hash<3>>did;
 for(int f=0;f<L;f++){for(int i=0;i<K;i++){din>>x;if(x)setb(det[f],i);}assert(did.emplace(det[f],f).second);}
 assert(din);
 ifstream rin(argv[3]);int nr,nb;rin>>nr>>nb;vector<vector<int>>rr(nr);
 for(auto&r:rr)for(int i=0;i<K;i++){rin>>x;if(x)r.push_back(i);}
 assert(rin);
 vector<vector<int>>maps(10*K,vector<int>(L));
 for(int j=0;j<K;j++)for(int op=0;op<5;op++)for(int side=0;side<2;side++){
  auto&m=maps[(op*2+side)*K+j];
  for(int f=0;f<L;f++){
   Bit<3>b;for(int i=0;i<K;i++){int k=side==0?at(op,i,j):at(op,j,i);if(k>=0&&(det[f].x[k/64]>>(k%64)&1))setb(b,i);}
   m[f]=did.at(b);
  }
 }
 vector<vector<Bit<6>>>pre;pre.reserve(nr*10);
 for(const auto&r:rr)for(int z=0;z<10;z++){
  vector<Bit<6>>p(L);
  for(int f=0;f<L;f++)for(int j:r)setb(p[f],maps[z*K+j][f]);
  pre.push_back(move(p));
 }
 MinSet<6>B;
 for(int e=0;e<2;e++){Bit<6>b;setb(b,did.at(accept[e]));B.insert(b);}
 auto start=chrono::steady_clock::now();
 for(size_t p=0;p<B.all.size();p++){
  if(!B.active[p])continue;auto eb=elems(B.all[p]);
  for(const auto&m:pre){Bit<6>c;for(int k:eb)orb(c,m[k]);B.insert(c);}
  if(p%50==0)cerr<<"B "<<p<<" total "<<B.all.size()<<" min "<<B.act.size()<<" seen "<<B.seen.size()<<" cand "<<B.candidates<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(B.all.size()>100000){cerr<<"CAP"<<endl;return 3;}
 }
 auto bb=B.result();
 cerr<<"FINAL "<<bb.size()<<" candidates "<<B.candidates<<" seen "<<B.seen.size()<<endl;
 ofstream out(argc>4?argv[4]:"twdetcert.txt");out<<bb.size()<<endl;
 for(const auto&b:bb){for(int i=0;i<L;i++)out<<((b.x[i/64]>>(i%64))&1)<<" ";out<<endl;}
}
