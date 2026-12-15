// Independent exact bounded bridge enumeration. No heuristic pruning.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
struct Literal {
 int q=1,u; vector<int> offsets{0}; Key wordMask;
 explicit Literal(int r){for(int i=0;i<r;++i){offsets.push_back(q);q*=3;}u=q/3;if(2*u+3>=64)throw runtime_error("unsupported width");wordMask=(Key(1)<<(2*u))-1;}
 // The newest site is the lowest pair of bits. Base-3 least nonzero digit.
 int canonical(int x) const {x%=q;if(!x)return 3;while(x%3==0)x/=3;return x%3==1?2:1;}
 int symbol(Key w,int distance) const{return (w>>(2*distance))&3;}
 Key append(Key w,int c) const{return ((w<<2)|c)&wordMask;}
 // The old suffix is legal. Adding the new site creates only edges incident
 // to its left flag (including its possible right flag at offset zero).
 // Check all such edges and each affected old right degree literally.
 bool permits(Key w,int c) const {
  if(!(c&1))return true;
  int degree=0;
  for(int s:offsets){
   int d=s?symbol(w,s-1):c;
   if(!(d&2))continue;
   if(++degree>1)return false;
   for(int t:offsets){if(t>=s)break;if(symbol(w,s-t-1)&1)return false;}
  }
  return true;
 }
 Key start()const{Key w=0;for(int x=q-u+1;x<=q;++x)w=append(w,canonical(x));return w;}
 bool closes(Key w)const{if(symbol(w,0)!=3)return false;for(int x=1;x<=u;++x){int c=canonical(x);if(!permits(w,c))return false;w=append(w,c);}return true;}
 Key state(Key w,bool h,int residue)const{return w|(Key(h)<<(2*u))|(Key(residue)<<(2*u+1));}
};
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: checker r cap\n";return 2;} Literal g(stoi(argv[1]));int cap=stoi(argv[2]);if(cap<0)return 2;
 vector<vector<Key>> layers(cap+1);unordered_set<Key> seen;seen.reserve(8000000);
 layers[0].push_back(g.state(g.start(),false,0));array<int,3> minima{0,-1,-1};uint64_t transitions=0;
 for(int cost=0;cost<=cap;++cost){
  auto& v=layers[cost];sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());
  for(Key k:v){if(!seen.insert(k).second)continue;Key w=k&g.wordMask;bool h=(k>>(2*g.u))&1;int residue=k>>(2*g.u+1);
   if(residue!=cost%3)throw runtime_error("residue mismatch");
   if(residue&&minima[residue]<0&&!h&&g.closes(w)){minima[residue]=cost;cout<<"FIRST residue="<<residue<<" cost="<<cost<<'\n';}
   for(int c=0;c<4;++c){if(c==3&&!h)continue;if(!g.permits(w,c))continue;int nc=cost+1+(c==0&&h?g.q:0);if(nc>cap)continue;bool hh=c==0?true:c==3?false:h;Key next=g.state(g.append(w,c),hh,(residue+1)%3);++transitions;if(!seen.count(next))layers[nc].push_back(next);}
  }
  vector<Key>().swap(v);
 }
 cout<<"EXACT cap="<<cap<<" best1="<<minima[1]<<" best2="<<minima[2]<<" states="<<seen.size()<<" transitions="<<transitions<<'\n';
 return 0;
}
