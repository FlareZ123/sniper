// Exact finite search in six-color separated-column-palette class, C++17/GCC.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
using namespace std; using U=unsigned __int128;
int ctz(U z){uint64_t a=(uint64_t)z;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(z>>64));}
struct Solver {
 int W,n;const string&s;array<U,128> nb{};array<U,6> clr{};
 static constexpr int SZ=16384;
 array<int,SZ> mark{},prev{};array<unsigned char,SZ> blocked{};
 int stamp=0;vector<int> states;vector<int> adj[SZ];
 Solver(int w,const string& a):W(w),n(a.size()),s(a){assert(n<=128);for(int v=0;v<n;v++){clr[s[v]-'0']|=U(1)<<v;if(v>=W)nb[v]|=U(1)<<(v-W);if(v+W<n)nb[v]|=U(1)<<(v+W);if(v%W)nb[v]|=U(1)<<(v-1);if(v%W<W-1&&v+1<n)nb[v]|=U(1)<<(v+1);}}
 static int id(int a,int b){return 128*a+b;}static int x(int p){return p/128;}static int y(int p){return p%128;}
 template<class F> void each(U z,F f){while(z){int i=ctz(z);z&=z-1;f(i);}}
 void neighbors(int p,vector<int>&out){each(nb[x(p)],[&](int a){each(nb[y(p)]&clr[s[a]-'0']&~(U(1)<<a),[&](int b){out.push_back(id(a,b));});});}
 bool legal(int a,int b,const vector<int>&sources){++stamp;int st=stamp;vector<int>q;int end=-1;for(int p:sources)if(!blocked[p]&&x(p)!=b&&y(p)!=a){mark[p]=st;prev[p]=-1;q.push_back(p);}for(size_t k=0;k<q.size();++k){int p=q[k];if(x(p)==a){end=p;break;}for(int t:adj[p])if(mark[t]!=st&&!blocked[t]&&x(t)!=b&&y(t)!=a){mark[t]=st;prev[t]=p;q.push_back(t);}}if(end<0)return false;array<int,128>owner;owner.fill(-1);int c1=-1;for(int p=end;p!=-1;p=prev[p]){for(int v:{x(p),y(p)}){if(owner[v]>=0){c1=owner[v];break;}owner[v]=p;}if(c1>=0)break;}if(c1<0)return true;blocked[c1]=1;bool r=legal(a,b,sources);blocked[c1]=0;if(r)return true;vector<int>ex;int u=x(c1),v=y(c1);for(int t:states)if(t!=c1&&!blocked[t]&&(x(t)==u||x(t)==v||y(t)==u||y(t)==v)){blocked[t]=1;ex.push_back(t);}r=legal(a,b,sources);for(int t:ex)blocked[t]=0;return r;}
 bool bad(bool stroll,int first){array<unsigned char,SZ>seen{};for(int v=first;v<n;v++){U cand=clr[s[v]-'0']&~(U(1)<<v);while(cand){int w=ctz(cand);cand&=cand-1;int p=id(v,w);if(seen[p])continue;vector<int>q{p};seen[p]=1;U left=0,right=0;array<vector<int>,128>starts;for(size_t k=0;k<q.size();k++){int z=q[k];left|=U(1)<<x(z);right|=U(1)<<y(z);starts[y(z)].push_back(z);neighbors(z,adj[z]);for(int t:adj[z])if(!seen[t]){seen[t]=1;q.push_back(t);}}states=q;bool found=false;each(left,[&](int a){if(found)return;each(nb[a]&right,[&](int b){if(!found&&(stroll||legal(a,b,starts[b])))found=true;});});if(found)return true;}}return false;}
};
vector<string> rows;void gen(string s,int W){if((int)s.size()==W){rows.push_back(s);return;}for(char c='0';c<='2';c++){string t=s+c;bool ok=true;int n=t.size();for(int k=1;2*k<=n;k++)if(t.substr(n-2*k,k)==t.substr(n-k,k)){ok=false;break;}if(ok)gen(t,W);}}
string canonical(string s){string t;char a[3]={'x','x','x'};char next='0';for(char c:s){if(a[c-'0']=='x')a[c-'0']=next++;t+=a[c-'0'];}return t;}
int main(int argc,char**argv){
 int W=6;bool stroll=argc<2||string(argv[1])=="stroll";bool fixed=argc>2&&string(argv[2])=="fixed";int N=stroll?11:fixed?7:13;gen("",W);assert(rows.size()==42);
 vector<int> expected=stroll?vector<int>{7,49,570,414,152,64,14,14,14,14,14}:fixed?vector<int>{7,7,22,18,16,14,14}:vector<int>{7,49,1124,2310,3612,2532,1068,526,158,52,46,16,0};
 vector<string>prefixes{string()};for(int c=0;c<N;c++){vector<string>next;long long tests=0;for(auto&s:prefixes){for(auto t:rows){if(c<2&&t!=canonical(t))continue;if(fixed&&c>=1&&canonical(t)!=canonical(s.substr(0,W)))continue;for(char&x:t)x+=3*(c%2);string q=s+t;tests++;Solver ck(W,q);if(!ck.bad(stroll,c*W))next.push_back(q);}}
 cout<<"columns="<<c+1<<" prefixes="<<next.size()<<" tested="<<tests;if(!next.empty())cout<<" witness="<<next.front();cout<<endl;assert(next.size()==size_t(expected[c]));if(c==6&&(stroll||fixed)){for(auto&q:next)assert(q.substr(0,W)==q.substr(6*W,W));}prefixes.swap(next);}
 if(stroll){assert(!prefixes.empty());Solver ck(W,prefixes.front());assert(!ck.bad(true,0));}
 cout<<"PASS\n";
}
