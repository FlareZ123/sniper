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
using Bit=vector<U>;
struct Hash{size_t operator()(const Bit&b)const{U h=1469598103934665603ULL;for(U x:b){h^=x;h*=1099511628211ULL;}return h;}};
bool sub(const Bit&a,const Bit&b){for(size_t i=0;i<a.size();i++)if(a[i]&~b[i])return false;return true;}
int main(int argc,char**argv){
 if(argc<2)return 2;ifstream in(argv[1]);assert(in);int K,O;in>>K>>O;assert(O==12);int W=(K+63)/64,x;
 for(int i=0;i<6*K+6*O;i++)in>>x;
 Bit a(W);for(int i=0;i<K;i++){in>>x;if(x)a[i/64]|=1ULL<<(i%64);}
 for(int i=0;i<64;i++)in>>x;
 vector<vector<array<int,2>>> T(O,vector<array<int,2>>(K));
 for(int i=0;i<K;i++)for(int o=0;o<O;o++)for(int b=0;b<2;b++)in>>T[o][i][b];assert(in);
 auto back=[&](const Bit&v,int op){Bit r(W);for(int i=0;i<K;i++){auto t=T[op][i];if((t[0]>=0&&(v[t[0]/64]>>(t[0]%64)&1))||(t[1]>=0&&(v[t[1]/64]>>(t[1]%64)&1)))r[i/64]|=1ULL<<(i%64);}return r;};
 vector<Bit>all;vector<int>act;vector<char>active;unordered_set<Bit,Hash>seen;
 auto ins=[&](Bit v){if(!seen.insert(v).second)return false;for(int i:act)if(sub(all[i],v))return false;size_t k=0;for(int i:act)if(sub(v,all[i]))active[i]=0;else act[k++]=i;act.resize(k);act.push_back(all.size());all.push_back(move(v));active.push_back(1);return true;};
 ins(a);auto start=chrono::steady_clock::now();
 for(size_t p=0;p<all.size();p++){
  if(!active[p])continue;Bit b=all[p];for(int o=0;o<O;o++)ins(back(b,o));
  if(p%100==0)cerr<<"BACK "<<p<<" total "<<all.size()<<" min "<<act.size()<<" seen "<<seen.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(seen.size()>100000){cerr<<"CAP"<<endl;return 3;}
 }
 cerr<<"FINAL "<<act.size()<<endl;
 ofstream out(argc>2?argv[2]:"zf3support.txt");out<<K<<" "<<act.size()<<endl;for(int j:act){for(U x:all[j])out<<x<<" ";out<<endl;}
}
