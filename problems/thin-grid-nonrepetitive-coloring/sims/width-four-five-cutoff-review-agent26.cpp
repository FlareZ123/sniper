#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
using namespace std;
using U=uint64_t;
struct Solver {
 int W,n; const string &s; array<U,64> nb{}; array<U,5> clr{};
 static constexpr int SZ=4096;
 array<int,SZ> mark{},prev{}; array<unsigned char,SZ> blocked{};
 int stamp=0; vector<int> states; vector<int> adj[SZ];
 Solver(int w,const string& a):W(w),n(a.size()),s(a){
  for(int v=0;v<n;v++){
   clr[s[v]-'0']|=1ULL<<v;
   if(v>=W)nb[v]|=1ULL<<(v-W);
   if(v+W<n)nb[v]|=1ULL<<(v+W);
   if(v%W)nb[v]|=1ULL<<(v-1);
   if(v%W<W-1&&v+1<n)nb[v]|=1ULL<<(v+1);
  }
 }
 static int id(int a,int b){return 64*a+b;}
 static int x(int p){return p/64;} static int y(int p){return p%64;}
 template<class F> void each(U z,F f){while(z){int i=__builtin_ctzll(z); z&=z-1; f(i);}}
 void neighbors(int p,vector<int>& out){each(nb[x(p)],[&](int a){each(nb[y(p)]&clr[s[a]-'0']&~(1ULL<<a),[&](int b){out.push_back(id(a,b));});});}
 bool legal(int a,int b,const vector<int>& sources){
  ++stamp; int st=stamp; vector<int> q; int end=-1;
  for(int p:sources)if(!blocked[p]&&x(p)!=b&&y(p)!=a){mark[p]=st;prev[p]=-1;q.push_back(p);}
  for(size_t k=0;k<q.size();++k){int p=q[k];if(x(p)==a){end=p;break;}for(int t:adj[p])if(mark[t]!=st&&!blocked[t]&&x(t)!=b&&y(t)!=a){mark[t]=st;prev[t]=p;q.push_back(t);}}
  if(end<0)return false;
  array<int,64> owner;owner.fill(-1);int c1=-1,c2=-1;
  for(int p=end;p!=-1;p=prev[p]){
   for(int v:{x(p),y(p)}){if(owner[v]>=0){c1=owner[v];c2=p;break;}owner[v]=p;}
   if(c1>=0)break;
  }
  if(c1<0)return true;
  blocked[c1]=1;bool r=legal(a,b,sources);blocked[c1]=0;if(r)return true;
  vector<int> excluded; int u=x(c1),v=y(c1); for(int t:states) if(t!=c1&&!blocked[t]&&(x(t)==u||x(t)==v||y(t)==u||y(t)==v)){blocked[t]=1;excluded.push_back(t);} r=legal(a,b,sources); for(int t:excluded)blocked[t]=0;return r;
 }
 bool bad(int v){
  array<unsigned char,SZ> seen{};
  U candidates=clr[s[v]-'0']&~(1ULL<<v);
  while(candidates){int w=__builtin_ctzll(candidates);candidates&=candidates-1;int p=id(v,w);if(seen[p])continue;
   vector<int> q{p};seen[p]=1;U left=0,right=0;array<vector<int>,64> starts;
   for(size_t k=0;k<q.size();k++){int z=q[k];left|=1ULL<<x(z);right|=1ULL<<y(z);starts[y(z)].push_back(z);neighbors(z,adj[z]);for(int t:adj[z])if(!seen[t]){seen[t]=1;q.push_back(t);}}
   states=q;bool found=false;each(left,[&](int a){if(found)return;each(nb[a]&right,[&](int b){if(!found&&legal(a,b,starts[b]))found=true;});});if(found)return true;
  }
  return false;
 }
};
void witness(int W,const string& s){for(int v=0;v<(int)s.size();v++){Solver c(W,s);assert(!c.bad(v));}for(int v=0;v<(int)s.size();v++){assert(!((v%W)&&s[v]==s[v-1]));assert(!(v>=W&&s[v]==s[v-W]));}}
struct Run {int W,N; vector<U> counts;U tests=0;string s;Run(int w,int n):W(w),N(n),counts(n+1){}
 void rec(int used){int v=s.size();counts[v]++;if(v==N)return;for(int c=0;c<=min(used,4);c++){char ch='0'+c;if((v%W&&s[v-1]==ch)||(v>=W&&s[v-W]==ch))continue;s+=ch;tests++;Solver ck(W,s);if(!ck.bad(v))rec(max(used,c+1));s.pop_back();}}
 void report(){cout<<"W="<<W<<" tests="<<tests<<" counts:";for(auto a:counts)cout<<" "<<a;cout<<endl;}
};
int main(int argc,char**argv){int W=argc>1?stoi(argv[1]):5;assert(W>=4&&W<=6);int N=W==4?52:W==5?40:41;string s=W==4?"010220301424034114043212402332420310412120340401":W==5?"01021203100424113402241433203110402":"010232203420040212121343314031101323";witness(W,s);cout<<"witness PASS "<<W<<endl;Run r(W,N);r.rec(0);r.report();assert(r.counts.back()==0);assert(r.tests==(W==4?523526:W==5?451954:1005574));}
