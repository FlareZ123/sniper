// Exact finite certificate for the no-period-2 bound T_8 in Jalan's hierarchy.
// g++ -std=c++20 -O3 verify_pinwheel_no2.cpp -o verify_no2 && ./verify_no2 [cycles.txt]
// All acceptance paths are constructive. A cap failure is never accepted.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using ll=long long;
using U=__uint128_t;
using V=vector<int>;
constexpr ll L=232792560; // lcm(1,...,20)
constexpr ll NUM=3239543, DEN=2800512; // T_8 - 1/10
constexpr ll THRESH=(NUM*L+DEN-1)/DEN;
ll weight(int p){return L/(p>10?p-1:p);}
ll density(const V&s){ll d=0;for(int p:s)d+=L/p;return d;}
U encode(const V&s){U k=0;for(int p:s)k=k*32+p;return k;}
struct HashU {size_t operator()(U x)const {uint64_t l=x,h=x>>64;l^=h+0x9e3779b97f4a7c15ULL+(l<<6)+(l>>2);l=(l^(l>>30))*0xbf58476d1ce4e5b9ULL;l=(l^(l>>27))*0x94d049bb133111ebULL;return l^(l>>31);}};
V merge_largest(const V&s){assert(s.size()>=2);V v(s.begin(),s.end()-2);v.push_back(min(s[s.size()-2],(s.back()+1)/2));sort(v.begin(),v.end());return v;}

// Sound inexpensive sufficient tests. False is not a nonschedulability claim.
unordered_map<uint64_t,bool> cheap_cache;
bool cheap(const V&s){
 if(s.empty())return false;
 if(s[0]==1)return true;
 ll d=0;int last=0,n=0;for(int p:s){d+=L/p;if(p==last)++n;else{last=p;n=1;}if(n>=p)return true;}
 if(d<L)return false;
 bool cached=s.size()<=12;uint64_t key=0;
 if(cached){key=uint64_t(encode(s));auto it=cheap_cache.find(key);if(it!=cheap_cache.end())return it->second;}
 auto save=[&](bool result){if(cached&&cheap_cache.size()<15000000)cheap_cache.emplace(key,result);return result;};
 // Round each period up to a power of 2. Density >= 1 implies a dyadic cover.
 ll dd=0;for(int p:s){int q=1;while(q<p)q*=2;dd+=32/q;}
 if(dd>=32)return save(true);
 if(s.size()>=2&&cheap(merge_largest(s)))return save(true);
 // Balanced compression of one complete team, with exact integer ceiling.
 vector<array<int,3>> groups;
 for(int i=0;i<(int)s.size();){int j=i+1;while(j<(int)s.size()&&s[j]==s[i])j++;groups.push_back({i,j,s[i]});i=j;}
 sort(groups.begin(),groups.end(),[](auto a,auto b){return (a[1]-a[0])*b[2]>(b[1]-b[0])*a[2];});
 for(auto g:groups){int a=g[2],x=g[1]-g[0];V v;ll den=0;
  for(int i=0;i<(int)s.size();i++)if(i<g[0]||i>=g[1]){int h=(s[i]*(a-x)+a-1)/a;v.push_back(h);den+=L/h;}
  if(den>=L&&cheap(v))return save(true);
 }
 return save(false);
}

// Enumerate every minimal modified-density threshold crossing, except
// trivially covered instances (20 agents or p agents of period p).
// Period 10 may be replaced by 11 without changing modified density.
ll leaves=0,passed=0,nodes=0;
vector<V> remaining;
V prefix;
void enumerate(int p,ll d){
 ++nodes;
 if(d>=THRESH){++leaves;if(cheap(prefix))++passed;else remaining.push_back(prefix);return;}
 if(prefix.size()>=19)return;
 for(int q=p;q<=20;q++){
  if(q==10)continue;
  int count=0;for(auto it=prefix.rbegin();it!=prefix.rend()&&*it==q;it++)++count;
  if(count+1>=q)continue;
  prefix.push_back(q);enumerate(q,d+weight(q));prefix.pop_back();
 }
}

// A positive explicit cyclic word is checked separately, without trusting
// the state encoding or the cycle-search implementation.
bool valid_word(const V&s,const V&w){
 if(w.empty())return false;
 int count[21]={};for(int p:s)++count[p];
 for(int p:w)if(p<1||p>20||!count[p])return false;
 for(int p=1;p<=20;p++)if(count[p]){
  int c=0;for(int j=0;j<p;j++)c+=w[j%w.size()]==p;
  for(size_t i=0;i<w.size();i++){
   if(c>count[p])return false;
   c-=w[i]==p;c+=w[(i+p)%w.size()]==p;
  }
 }
 return true;
}
struct Team{int period,count,shift,last;U mask;};
// 1: a cycle found; 0: graph exhausted; -1: search cap reached.
int cycle(const V&s,size_t cap,V&word,int mode,size_t&visited){
 assert(!s.empty()&&s.size()<=19);
 vector<Team>g;U G=0,O=0;
 for(int i=0;i<(int)s.size();i++){G|=U(32)<<(6*i);O|=U(1)<<(6*i);}
 for(int i=0;i<(int)s.size();){int j=i+1;while(j<(int)s.size()&&s[j]==s[i])j++;
  if(j-i>=s[i]){word.assign(1,s[i]);visited=0;return 1;}
  g.push_back({s[i],j-i,6*i,6*(j-1),((U(1)<<(6*(j-i)))-1)<<(6*i)});i=j;
 }
 if(mode==0)sort(g.begin(),g.end(),[](auto a,auto b){return a.count*b.period>b.count*a.period||(a.count*b.period==b.count*a.period&&a.period<b.period);});
 if(mode==2)reverse(g.begin(),g.end());
 if(mode==3)sort(g.begin(),g.end(),[](auto a,auto b){return a.count>b.count||(a.count==b.count&&a.period>b.period);});
 struct Frame{U state;int next,incoming;};
 unordered_map<U,uint8_t,HashU> seen;seen.reserve(min(cap,size_t(100000)));seen.emplace(0,1);
 vector<Frame>stack;stack.reserve(1024);stack.push_back({0,0,0});
 while(!stack.empty()){
  auto&f=stack.back();
  if(f.next==(int)g.size()){seen.find(f.state)->second=2;stack.pop_back();continue;}
  auto t=g[f.next++];U state=f.state;
  // Each group stores its cooldowns in decreasing order, one per agent.
  // 6-bit fields hold a 5-bit value and one guard bit for parallel decrement.
  if(((state>>t.last)&31)!=0)continue;
  U d=state-((((state|G)-O)&G)>>5);
  U n=(d&~t.mask)|(((d&t.mask)<<6)&t.mask)|(U(t.period-1)<<t.shift);
  auto it=seen.find(n);
  if(it!=seen.end()){
   if(it->second==1){
    visited=seen.size();size_t j=0;while(j<stack.size()&&stack[j].state!=n)++j;assert(j<stack.size());
    word.clear();for(++j;j<stack.size();j++)word.push_back(stack[j].incoming);word.push_back(t.period);return 1;
   }
   continue;
  }
  if(seen.size()>=cap){visited=seen.size();return -1;}
  seen.emplace(n,1);stack.push_back({n,0,t.period});
 }
 visited=seen.size();return 0;
}
unordered_map<U,int,HashU> exact_cache; // 1 verified cycle, 0 exhausted, -1 first search capped
ll calls=0,states=0,certificates=0,retries=0;
ofstream cert;
int search(const V&s,size_t cap,int mode){
 U key=encode(s);auto it=exact_cache.find(key);
 if(it!=exact_cache.end()&&(it->second>=0||mode==0))return it->second;
 V word;size_t visited=0;int r=cycle(s,cap,word,mode,visited);++calls;states+=visited;
 if(r==1){
  if(!valid_word(s,word)){cerr<<"INVALID CYCLE\n";exit(4);}
  ++certificates;
  if(cert.is_open()){for(int p:s)cert<<p<<' ';cert<<": ";for(int p:word)cert<<p<<' ';cert<<'\n';}
 }
 exact_cache[key]=r;return r;
}
bool exact(const V&s){
 vector<V>chain={s};V t=s;
 while(t.size()>=2){t=merge_largest(t);if(density(t)<L)break;chain.push_back(t);}
 for(int j=(int)chain.size()-1;j>=0;j--)if(search(chain[j],2000000,0)==1)return true;
 ++retries;
 // A capped attempt is not evidence. Try alternate deterministic orders.
 for(int mode=1;mode<=3;mode++)for(int j=(int)chain.size()-1;j>=0;j--)
  if(search(chain[j],2000000,mode)==1)return true;
 // Larger cap, still accepting only an independently validated positive word.
 for(int mode=1;mode<=3;mode++)for(int j=(int)chain.size()-1;j>=0;j--)
  if(search(chain[j],8000000,mode)==1)return true;
 return false;
}
int main(int argc,char**argv){
 if(argc>1)cert.open(argv[1]);
 enumerate(3,0);
 cout<<"threshold="<<THRESH<<"/"<<L<<" nodes="<<nodes<<" leaves="<<leaves<<" cheap_pass="<<passed<<" exact_remaining="<<remaining.size()<<endl;
 assert(nodes==63813596&&leaves==23614070&&passed==23503654&&remaining.size()==110416);
 cheap_cache.clear();cheap_cache.rehash(0);
 ll done=0;
 for(const auto&s:remaining){if(!exact(s)){cerr<<"UNRESOLVED: ";for(int p:s)cerr<<p<<' ';cerr<<'\n';return 2;}++done;
  if(done%10000==0)cout<<"exact_done="<<done<<" calls="<<calls<<" states="<<states<<" retries="<<retries<<endl;
 }
 cout<<"ALL NO-PERIOD-2 CASES PASS: exact_done="<<done<<" calls="<<calls<<" states="<<states<<" verified_cycles="<<certificates<<" retries="<<retries<<endl;
}
