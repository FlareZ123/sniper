
// Agent143: exact local four-row hole-repair proof search.
// C++17, no external dependencies. All arithmetic and search exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using State=array<Mask,4>;
constexpr int n=10;
constexpr Mask S=7, T=56, E=1<<9;
int pc(Mask x){return __builtin_popcount((unsigned)x);}
vector<int> elems(Mask x){vector<int> a; for(int i=0;i<n;++i)if(x>>i&1)a.push_back(i);return a;}
string ms(Mask x){string s="{";for(int a:elems(x)){if(s.size()>1)s+=",";s+=to_string(a);}return s+"}";}
string ss(const State &x){string s;for(auto a:x)s+=ms(a);return s;}
State canon(State x){sort(x.begin()+1,x.end());return x;}
uint64_t skey(const State &x){uint64_t r=0;for(int i=0;i<4;i++)r|=uint64_t(x[i])<<(10*i);return r;}
struct Mat {
 array<uint8_t,n> c;
 vector<Mask> lines;
 Mat(){iota(c.begin(),c.end(),0);}
 Mask image(Mask m) const {Mask z=0;for(int i=0;i<n;i++)if(m>>i&1)z|=1<<c[i];return z;}
 bool basis(Mask m)const{
   if(pc(m)!=3)return false;
   Mask z=image(m);if(pc(z)!=3)return false;
   for(Mask l:lines)if((l&z)==z)return false;
   return true;
 }
 void close(){
   for(auto &l:lines)l=image(l);
   lines.erase(remove_if(lines.begin(),lines.end(),[](Mask l){return pc(l)<3;}),lines.end());
   bool more=true;while(more){more=false;for(size_t i=0;i<lines.size()&&!more;i++)for(size_t j=i+1;j<lines.size();j++)if(pc(lines[i]&lines[j])>=2){
     lines[i]|=lines[j];lines.erase(lines.begin()+j);more=true;break;}}
   sort(lines.begin(),lines.end());
 }
 Mat parallel(int a,int b)const{
   Mat z=*this;int x=c[a],y=c[b];if(x>y)swap(x,y);
   for(auto &v:z.c)if(v==y)v=x;z.close();return z;
 }
 Mat collinear(Mask m)const{Mat z=*this;z.lines.push_back(image(m));z.close();return z;}
 string key()const{
   string s;for(int i:c)s.push_back(char(i));for(Mask l:lines){s.push_back(char(l&255));s.push_back(char(l>>8));}return s;
 }
 string desc()const{string s="classes:";for(int i=0;i<n;i++)s+=" "+to_string(c[i]);s+=" lines:";for(Mask l:lines)s+=" "+ms(l);return s;}
};
struct Neigh {State s;Mask a,b;};
vector<Neigh> neighbors(const State& st,const Mat& m,int rem){
 vector<Neigh> out;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int x:elems(st[i]&~st[j]))for(int y:elems(st[j]&~st[i])){
   Mask a=st[i]^(1<<x)^(1<<y),b=st[j]^(1<<y)^(1<<x);
   if(!m.basis(a)||!m.basis(b))continue;
   State t=st;t[i]=a;t[j]=b;t=canon(t);
   if(t==st||pc(T&~t[0])>rem-1)continue;
   out.push_back({t,a,b});
 }
 // deterministic, prefer immediate progress; tie by canonical state.
 sort(out.begin(),out.end(),[](auto const&a,auto const&b){return make_pair(pc(T&~a.s[0]),a.s)<make_pair(pc(T&~b.s[0]),b.s);});
 out.erase(unique(out.begin(),out.end(),[](auto const&a,auto const&b){return a.s==b.s;}),out.end());
 return out;
}
bool dfs(const State& st,const Mat&m,int rem,unordered_map<uint64_t,int>&vis,vector<State>&path){
 if(st[0]==T)return true;
 if(rem==0||pc(T&~st[0])>rem)return false;
 auto key=skey(st);auto it=vis.find(key);if(it!=vis.end()&&it->second>=rem)return false;
 vis[key]=rem;
 for(auto &nb:neighbors(st,m,rem)){path.push_back(nb.s);if(dfs(nb.s,m,rem-1,vis,path))return true;path.pop_back();}
 return false;
}
bool witness(const State& st,const Mat&m,vector<State>&path,int lim=4){
 unordered_map<uint64_t,int>vis;path={st};return dfs(st,m,lim,vis,path);
}
bool validpath(const State&start,const Mat&m,const vector<State>&path,int lim=4){
 if(path.empty()||path.front()!=start||path.back()[0]!=T||int(path.size())>lim+1)return false;
 for(size_t p=0;p<path.size();p++)for(Mask b:path[p])if(!m.basis(b))return false;
 for(size_t p=1;p<path.size();p++){
   bool good=false;auto st=path[p-1],dest=path[p];
   for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int x:elems(st[i]&~st[j]))for(int y:elems(st[j]&~st[i])){
     auto t=st;t[i]^=(1<<x)^(1<<y);t[j]^=(1<<x)^(1<<y);
     if(canon(t)==dest)good=true;
   }
   if(!good)return false;
 }
 return true;
}
bool pairable(vector<int> a,const Mat&m){
 if(a.empty())return true;
 int x=a[0];for(size_t j=1;j<a.size();j++)if(x!=a[j]&&m.basis(E|(1<<x)|(1<<a[j]))){
   vector<int>b;for(size_t z=1;z<a.size();z++)if(z!=j)b.push_back(a[z]);
   if(pairable(b,m))return true;
 }return false;
}
bool complete(const State&st,const Mat&m){
 array<int,n> cnt{};for(Mask r:st)for(int x:elems(r))cnt[x]++;
 for(int x:elems(T))if(--cnt[x]<0)return false;
 if(cnt[9]!=3)return false;
 vector<int>a;for(int x=0;x<9;x++)for(int j=0;j<cnt[x];j++)a.push_back(x);
 assert(a.size()==6);return pairable(a,m);
}
struct Proof {
 State st;set<Mask> known;unordered_set<string>memo;
 uint64_t calls=0,passed=0,vac=0,dup=0,branches=0;
 int depthmax=0,lim=4;bool failed=false;Mat bad;
 bool prove(const Mat&m,int depth=0){
  ++calls;depthmax=max(depthmax,depth);
  auto key=m.key();if(!memo.insert(key).second){++dup;return true;}
  for(Mask b:known)if(!m.basis(b)){++vac;return true;}
  if(!complete(st,m)){++vac;return true;}
  vector<State> path;
  if(!witness(st,m,path,lim)){failed=true;bad=m;return false;}
  assert(validpath(st,m,path,lim));++passed;
  set<Mask> uncertain;for(auto &u:path)for(Mask b:u)if(!known.count(b))uncertain.insert(b);
  // All actual matroids extending m either accept this path or reject
  // a triple in uncertain. Every such rejection has a parallel-pair
  // cause or a collinearity cause on distinct classes.
  unordered_set<string>children;
  for(Mask b:uncertain){
    auto a=elems(b);assert(a.size()==3&&m.basis(b));
    vector<Mat> next{m.parallel(a[0],a[1]),m.parallel(a[0],a[2]),m.parallel(a[1],a[2]),m.collinear(b)};
    for(const Mat &q:next){
      assert(!q.basis(b));
      if(!children.insert(q.key()).second)continue;
      ++branches;if(!prove(q,depth+1))return false;
    }
  }
  return true;
 }
};
vector<State> profiles(){
 vector<Mask> pairs;for(int x=0;x<9;x++)for(int y=x+1;y<9;y++)pairs.push_back((1<<x)|(1<<y));
 set<State> states;
 for(size_t i=0;i<pairs.size();i++)for(size_t j=i;j<pairs.size();j++)for(size_t l=j;l<pairs.size();l++){
   if(((pairs[i]|pairs[j]|pairs[l])&T)!=T)continue;
   State st{S,Mask(E|pairs[i]),Mask(E|pairs[j]),Mask(E|pairs[l])}, best=canon(st);
   array<int,3> perm{6,7,8};
   do{
     State t=st;for(auto &b:t){Mask c=b&~Mask((1<<6)|(1<<7)|(1<<8));for(int a=6;a<=8;a++)if(b>>a&1)c|=1<<perm[a-6];b=c;}
     best=min(best,canon(t));
   }while(next_permutation(perm.begin(),perm.end()));
   states.insert(best);
 }
 return vector<State>(states.begin(),states.end());
}
int main(int argc,char**argv){
 auto prof=profiles();cerr<<"profiles "<<prof.size()<<endl;
 int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):(int)prof.size(),lim=argc>3?stoi(argv[3]):4;
 uint64_t calls=0,passed=0,vac=0,dup=0,branches=0;int depthmax=0;
 for(int i=start;i<end;i++){
   Proof p;p.st=prof.at(i);p.lim=lim;p.known={S,T};for(Mask b:p.st)p.known.insert(b);
   if(!p.prove(Mat())){
     cout<<"FAIL profile "<<i<<" "<<ss(p.st)<<" "<<p.bad.desc()<<" calls "<<p.calls<<" depth "<<p.depthmax<<endl;
     // Exact independent no-path recheck at increased search depth for diagnosis.
     vector<State>w;for(int d=lim+1;d<=7;d++)if(witness(p.st,p.bad,w,d)){cout<<"path at "<<d<<": ";for(auto s:w)cout<<ss(s)<<" ";cout<<endl;break;}
     return 1;
   }
   calls+=p.calls;passed+=p.passed;vac+=p.vac;dup+=p.dup;branches+=p.branches;depthmax=max(depthmax,p.depthmax);
   if((i+1)%10==0||i+1==end)cout<<"progress "<<i+1<<" calls "<<calls<<" witnesses "<<passed<<" vac "<<vac<<" dup "<<dup<<" branches "<<branches<<" maxdepth "<<depthmax<<endl;
 }
 cout<<"PASS range ["<<start<<","<<end<<") calls "<<calls<<" witnesses "<<passed<<" vac "<<vac<<" dup "<<dup<<" branches "<<branches<<" maxdepth "<<depthmax<<endl;
}
