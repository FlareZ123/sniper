// Exact certificate: no 35-point set meets all 325 queen lines of F_5^3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr U ALL=(1u<<25)-1;
int pc(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);}
int md(int x){return (x%5+5)%5;}
U lines[20]; int sh[5][9][25], invs[5][9][25];
struct Mask{U v; array<U,9> cov;};
vector<U> sets[9], reps[9];
U shift(U m,int z,int e){U ans=0;while(m){int i=low(m);m&=m-1;ans|=1u<<sh[z][e][i];}return ans;}
bool cover(U m){for(U l:lines)if(!(l&m))return false;return true;}
Mask mk(U m,int z){Mask a{m,{}};for(int e=0;e<9;e++)a.cov[e]=shift(m,z,e);return a;}
U sym(U m,int s,int sx,int sy,int tx,int ty){U n=0;while(m){int i=low(m);m&=m-1;int x=i/5,y=i%5;if(s)swap(x,y);x=md(sx*x+tx);y=md(sy*y+ty);n|=1u<<(5*x+y);}return n;}
void prep(){
 for(int i=0;i<25;i++){int x=i/5,y=i%5;lines[x]|=1u<<i;lines[5+y]|=1u<<i;lines[10+md(x+y)]|=1u<<i;lines[15+md(x-y)]|=1u<<i;
  for(int z=0;z<5;z++)for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++){int e=(a+1)*3+b+1,k=5*md(x-a*z)+md(y-b*z);sh[z][e][i]=k;invs[z][e][k]=i;}}
 for(U m=0;m<=ALL;m++){int k=pc(m);if(k<5||k>8||!cover(m))continue;sets[k].push_back(m);if(k<=7){bool ok=true;for(int s=0;s<2&&ok;s++)for(int a:{-1,1})for(int b:{-1,1})for(int x=0;x<5&&ok;x++)for(int y=0;y<5;y++)if(sym(m,s,a,b,x,y)<m){ok=false;break;}if(ok)reps[k].push_back(m);}}
 assert(sets[5].size()==10&&sets[6].size()==200&&sets[7].size()==2100&&sets[8].size()==27500);
 assert(reps[5].size()==1&&reps[6].size()==1&&reps[7].size()==14);
}
struct Graph{U adj[25]{};};
Graph makegraph(const array<U,9>& cov,int a,int b){Graph g;for(int e=0;e<9;e++){U m=ALL^cov[e];while(m){int i=low(m);m&=m-1;int u=invs[a][e][i],v=invs[b][e][i];g.adj[u]|=1u<<v;}}return g;}
bool augment(int u,const Graph& g,U& seen,int match[25]){U n=g.adj[u]&~seen;while(n){int v=low(n);n&=n-1;if(seen>>v&1)continue;seen|=1u<<v;if(match[v]<0||augment(match[v],g,seen,match)){match[v]=u;return true;}}return false;}
int matching(const Graph& g,int cap){int match[25];fill(match,match+25,-1);int c=0;U A=ALL;for(int u=0;u<25;u++){U n=g.adj[u];while(n){int v=low(n);n&=n-1;if(match[v]==-1){match[v]=u;c++;A&=~(1u<<u);break;}}if(c>cap)return c;}while(A){int u=low(A);A&=A-1;U seen=0;if(augment(u,g,seen,match)){c++;if(c>cap)return c;}}return c;}
vector<Mask> getsets(int k,int z,bool rep){vector<Mask> a;for(U m:rep?reps[k]:sets[k])a.push_back(mk(m,z));return a;}
array<int,5> norm(array<int,5> s){array<int,5> r=s;for(int a=1;a<5;a++)for(int b=0;b<5;b++){array<int,5> t;for(int i=0;i<5;i++)t[md(a*i+b)]=s[i];r=min(r,t);}return r;}
long long triples=0, quick=0, matches=0;
void search(array<int,5> s,int rs,int re){array<int,5> z{0,1,2,3,4};stable_sort(z.begin(),z.end(),[&](int a,int b){return s[a]<s[b];});assert(z[0]==0);auto A=getsets(s[z[0]],z[0],true),B=getsets(s[z[1]],z[1],false),C=getsets(s[z[2]],z[2],false);long long before=triples;int budget=s[z[3]]+s[z[4]];
 for(int ia=rs;ia<min(re,(int)A.size());ia++){auto a=A[ia];for(auto b:B){array<U,9> ab;for(int e=0;e<9;e++)ab[e]=a.cov[e]|b.cov[e];for(auto c:C){triples++;array<U,9> cov;bool ok=true;for(int e=0;e<9;e++){cov[e]=ab[e]|c.cov[e];if(25-pc(cov[e])>budget){ok=false;break;}}if(!ok){quick++;continue;}Graph g=makegraph(cov,z[3],z[4]);matches++;if(matching(g,budget)<=budget){cerr<<"UNRESOLVED triple "<<a.v<<" "<<b.v<<" "<<c.v<<" profile";for(int k:s)cerr<<" "<<k;cerr<<endl;exit(1);}}}}
 cerr<<"profile";for(int k:s)cerr<<" "<<k;cerr<<" triples "<<triples-before<<endl;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):35;assert(25<=N&&N<=36);int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000,rs=argc>4?atoi(argv[4]):0,re=argc>5?atoi(argv[5]):1000000;prep();set<array<int,5>> profiles;for(int a=5;a<=N-20;a++)for(int b=5;b<=N-a-15;b++)for(int c=5;c<=N-a-b-10;c++)for(int d=5;d<=N-a-b-c-5;d++){int e=N-a-b-c-d;profiles.insert(norm({a,b,c,d,e}));}int j=0;for(auto s:profiles){if(j>=start&&j<end)search(s,rs,re);j++;}cout<<"PASS "<<N<<" profiles "<<j<<" triples "<<triples<<" quick "<<quick<<" matches "<<matches<<endl;}
