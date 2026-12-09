#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <deque>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using U=__uint128_t;
int ctz(U x){uint64_t lo=uint64_t(x);return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
ostream&operator<<(ostream&o,U x){if(!x)return o<<'0';string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return o<<s;}
struct G { vector<U> nb; vector<int> label,part; };
struct KResult { bool three; vector<U> kernel; vector<pair<int,int>> pairs; };

bool connected(const G&g){
 U reach=1,old=0;while(reach!=old){old=reach;U x=reach;while(x){int i=ctz(x);x&=x-1;reach|=g.nb[i];}}return reach==((U(1)<<g.nb.size())-1);
}
KResult kernel(const G&g,bool keep=false){
 int n=g.nb.size(),P=n*(n+1)/2;
 U full=(U(1)<<n)-1;
 vector<pair<int,int>> pairs; vector<vector<int>> idx(n,vector<int>(n));
 for(int a=0;a<n;a++)for(int b=a;b<n;b++){int p=pairs.size();pairs.push_back({a,b});idx[a][b]=idx[b][a]=p;}
 vector<U>K(P),reach(P);vector<vector<int>>moves(P);vector<int>seen(P,-1);
 for(int p=0;p<P;p++){
  auto[a,b]=pairs[p];K[p]=full&~(g.nb[a]|g.nb[b]);if(!K[p])return {false,{}, {}};
  U z=K[p];while(z){int r=ctz(z);z&=z-1;reach[p]|=g.nb[r];}
  U aa=g.nb[a];while(aa){int x=ctz(aa);aa&=aa-1;U bb=g.nb[b];while(bb){int y=ctz(bb);bb&=bb-1;int q=idx[x][y];if(seen[q]!=p){seen[q]=p;moves[p].push_back(q);}}}
 }
 deque<int>todo;vector<bool>queued(P,true);for(int p=0;p<P;p++)todo.push_back(p);
 while(!todo.empty()){
  int q=todo.front();todo.pop_front();queued[q]=false;
  for(int p:moves[q]){
   U old=K[p],now=old&reach[q];if(now==old)continue;K[p]=now;if(!now)return {false,{}, {}};
   U rr=0,z=now;while(z){int r=ctz(z);z&=z-1;rr|=g.nb[r];}
   if(rr!=reach[p]){reach[p]=rr;if(!queued[p]){todo.push_back(p);queued[p]=true;}}
  }
 }
 return {true,keep?K:vector<U>{},keep?pairs:vector<pair<int,int>>{}};
}
int mul4(int a,int b){int p=0;while(b){if(b&1)p^=a;b>>=1;a<<=1;if(a&4)a^=7;}return p;}
G fieldgraph(){G g;g.nb.resize(48);for(int v=0;v<48;v++){g.nb[v]=U(1)<<v;g.label.push_back(v);g.part.push_back(v/16);}
 for(int v=0;v<48;v++)for(int w=0;w<v;w++){
  int i=v/16,a=(v/4)%4,b=v%4,j=w/16,x=(w/4)%4,y=w%4;
  if(i==j || (b^y)==(mul4(a,x)^mul4(i,mul4(x,x))^mul4(j,mul4(a,a)))){g.nb[v]|=U(1)<<w;g.nb[w]|=U(1)<<v;}}
 return g;
}
G erase_vertex(const G&g,int v){G h;int n=g.nb.size();for(int i=0;i<n;i++)if(i!=v){U a=0;for(int j=0;j<n;j++)if(j!=v && (g.nb[i]>>j&1))a|=U(1)<<(j-(j>v));h.nb.push_back(a);h.label.push_back(g.label[i]);h.part.push_back(g.part[i]);}return h;}
void save(const G&g,const string&path){auto r=kernel(g,true);if(!r.three)throw runtime_error("not3");ofstream f(path);f<<"{\"order\":"<<g.nb.size()<<",\"adjacency_closed\":[";for(int i=0;i<(int)g.nb.size();i++){if(i)f<<",";f<<g.nb[i];}f<<"],\"labels\":[";for(int i=0;i<(int)g.label.size();i++){if(i)f<<",";f<<g.label[i];}f<<"],\"clique_parts\":[";for(int i=0;i<(int)g.part.size();i++){if(i)f<<",";f<<g.part[i];}f<<"],\"losing_robber_masks\":[";for(int i=0;i<(int)r.kernel.size();i++){if(i)f<<",";f<<r.kernel[i];}f<<"]}\n";}
#ifndef COP_KERNEL_NO_MAIN
int main(int argc,char**argv){
 int trials=argc>1?stoi(argv[1]):100;uint64_t seed=argc>2?stoull(argv[2]):7301;string prefix=argc>3?argv[3]:"cop-pruned";mt19937_64 rng(seed);G base=fieldgraph();int best=100;auto start=chrono::steady_clock::now();
 if(!kernel(base).three)throw runtime_error("base must be3");save(base,prefix+"-48.json");
 for(int t=0;t<trials;t++){
  G g=base;bool changed=true;int calls=0;
  while(changed){changed=false;vector<int>order(g.nb.size());iota(order.begin(),order.end(),0);shuffle(order.begin(),order.end(),rng);
   for(int v:order){G h=erase_vertex(g,v);calls++;if(connected(h)&&kernel(h).three){g=move(h);changed=true;break;}}
  }
  if((int)g.nb.size()<best){best=g.nb.size();save(g,prefix+"-"+to_string(best)+".json");}
  cout<<"{\"trial\":"<<t<<",\"order\":"<<g.nb.size()<<",\"best\":"<<best<<",\"oracle_calls\":"<<calls<<",\"seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"}"<<endl;
 }
}
#endif
