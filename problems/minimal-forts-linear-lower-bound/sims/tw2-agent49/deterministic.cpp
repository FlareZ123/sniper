#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_set>
#include <chrono>
using namespace std;
using U=uint64_t;
struct Bit{array<U,3>x{};bool operator==(const Bit&o)const{return x==o.x;}bool operator<(const Bit&o)const{return x<o.x;}};
struct Hash{size_t operator()(const Bit&b)const{return hash<U>()(b.x[0]^(b.x[1]*0x9e3779b97f4a7c15ULL)^(b.x[2]*0x94d049bb133111ebULL));}};
bool sub(const Bit&a,const Bit&b){return !(a.x[0]&~b.x[0])&&!(a.x[1]&~b.x[1])&&!(a.x[2]&~b.x[2]);}
void setb(Bit&a,int i){a.x[i/64]|=1ULL<<(i%64);}
void orb(Bit&a,const Bit&b){for(int j=0;j<3;j++)a.x[j]|=b.x[j];}
vector<int> elems(const Bit&a){vector<int>v;for(int z=0;z<3;z++){U m=a.x[z];while(m){int i=__builtin_ctzll(m);m&=m-1;v.push_back(64*z+i);}}return v;}
int K;vector<int>perm;array<Bit,2>accept;Bit base;
vector<int16_t>T;
int at(int op,int i,int j){return T[(size_t(op)*K+i)*K+j];}
Bit merge(const Bit&a,const Bit&b,int op){Bit r;auto bj=elems(b);for(int i:elems(a))for(int j:bj){int k=at(op,i,j);if(k>=0)setb(r,k);}return r;}
struct MinSet{
 vector<Bit>all;vector<char>active;unordered_set<Bit,Hash>seen;vector<int>act;
 long long candidates=0;
 bool insert(const Bit&v){
  candidates++;if(!seen.insert(v).second)return false;
  for(int i:act)if(sub(all[i],v))return false;
  size_t k=0;for(int i:act){if(sub(v,all[i]))active[i]=0;else act[k++]=i;}act.resize(k);
  act.push_back(all.size());all.push_back(v);active.push_back(1);return true;
 }
 vector<Bit>result()const{vector<Bit>r;for(int i:act)r.push_back(all[i]);sort(r.begin(),r.end());return r;}
};

int main(int argc,char**argv){
 if(argc<2)return 2;ifstream in(argv[1]);assert(in);in>>K;assert(K<=192);
 perm.resize(K);for(int&i:perm)in>>i;
 for(int e=0;e<2;e++)for(int i=0,x;i<K;i++){in>>x;if(x)setb(accept[e],i);}
 for(int i=0,x;i<K;i++){in>>x;if(x)setb(base,i);}
 T.resize(size_t(5)*K*K);for(auto&x:T)in>>x;assert(in);
 vector<vector<Bit>>pre;
 for(int j=0;j<K;j++)for(int op=0;op<5;op++)for(int side=0;side<2;side++){
  vector<Bit>p(K);
  for(int i=0;i<K;i++){int k=side==0?at(op,i,j):at(op,j,i);if(k>=0)setb(p[k],i);}
  pre.push_back(move(p));
 }
 vector<Bit>all;unordered_set<Bit,Hash>seen;
 auto ins=[&](Bit b){if(seen.insert(b).second)all.push_back(b);};
 ins(accept[0]);ins(accept[1]);
 for(size_t p=0;p<all.size();p++){
  auto eb=elems(all[p]);
  for(const auto&m:pre){Bit c;for(int k:eb)orb(c,m[k]);ins(c);}
  if(p%10000==0)cerr<<"DETS "<<p<<" / "<<all.size()<<endl;
  if(all.size()>1000000){cerr<<"CAP"<<endl;return 3;}
 }
 cerr<<"FINAL "<<all.size()<<endl;
 ofstream out(argc>2?argv[2]:"twdet.txt");out<<all.size()<<endl;
 for(const Bit&b:all){for(int i=0;i<K;i++)out<<((b.x[i/64]>>(i%64))&1)<<" ";out<<endl;}
}
