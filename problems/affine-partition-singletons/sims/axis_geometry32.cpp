// Search normalized affine bad configurations, using marked profile prefixes.
#include <array>
#include <vector>
#include <unordered_set>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
using namespace std;
using U=uint64_t;using M=uint32_t;
int inv[17];int mod(int x){x%=17;return x<0?x+17:x;}
int slope[289][289];int pop(M m){return __builtin_popcount(m);}
int bitcount(U a){int r=0;for(int i=0;i<16;i++,a>>=3)r+=bool(a&7);return r;}
int total(U a){int r=0;for(int i=0;i<16;i++,a>>=3)r+=a&7;return r;}
U digit(int d){return 1ULL<<(3*(d-1));}
int get(U a,int d){return (a>>(3*(d-1)))&7;}
vector<U> prof;
unordered_set<U> pref[12];
void genpref(U a,int i,U b,int n,int c){if(c+16-i<6)return;if(i==16){if(c>=6)pref[n].insert(b);return;}int e=(a>>(3*i))&7;for(int j=0;j<=e;j++)genpref(a,i+1,b+(U(j)<<(3*i)),n+j,c+bool(j));}
U canon(U a){U b=a;for(int k=2;k<17;k++){U c=0;for(int i=1;i<17;i++)c+=U(get(a,i))*digit(mod(k*i));b=min(b,c);}return b;}
struct Search{
 vector<int> p={0};vector<U> st={0};vector<M> masks={0};M xs=1,ys=1; vector<pair<int,int>> groups;U target;int infdir;uint64_t nodes=0,sol=0;uint64_t depths[13]={};bool allowlow=true;
 Search(U a,int d=0):target(a),infdir(d){for(int i=1;i<17;i++){int j=get(a,i)-(i==d);assert(j>=0);if(j)groups.push_back({i,j});}sort(groups.begin(),groups.end(),[](auto a,auto b){return a.second==b.second?a.first<b.first:a.second>b.second;});if(d){st[0]=digit(d);masks[0]=1u<<d;}}
 bool valid(U a,M mask,int n){int c=pop(mask);if(c<=5)return true;if(c>7)return false;return pref[n].count(a);}
 bool add(int d,int x){int y=mod(d*x);if((xs>>x&1)||(ys>>y&1))return false;int a=17*y+x,n=p.size();U zz=0;M mm=0;if(infdir){zz=digit(infdir);mm=1u<<infdir;}
  U z[12];M mask[12];for(int i=0;i<n;i++){int u=slope[p[i]][a];assert(u>=1&&u<=16);U v=digit(u);if(get(st[i],u)==5||get(zz,u)==5)return false;z[i]=st[i]+v;mask[i]=masks[i]|(1u<<u);if(!valid(z[i],mask[i],n+bool(infdir)))return false;zz+=v;mm|=1u<<u;}
  if(!valid(zz,mm,n+bool(infdir)))return false;
  for(int i=0;i<n;i++){st[i]=z[i];masks[i]=mask[i];}st.push_back(zz);masks.push_back(mm);p.push_back(a);xs|=1u<<x;ys|=1u<<y;return true;
 }
 void remove(){int a=p.back();p.pop_back();st.pop_back();masks.pop_back();xs^=1u<<(a%17);ys^=1u<<(a/17);for(int i=0;i<(int)p.size();i++){int d=slope[p[i]][a];st[i]-=digit(d);if(!get(st[i],d))masks[i]^=1u<<d;}}
 void dfs(int gi,int left,int start){nodes++;depths[p.size()]++;if(!left){gi++;if(gi==(int)groups.size()){assert(p.size()==size_t(12-bool(infdir)));sol++;if(sol<=5){cerr<<"witness "<<target<<" inf="<<infdir<<" ";for(int a:p)cerr<<a<<",";cerr<<"\n";}return;}left=groups[gi].second;start=1;}int d=groups[gi].first;
  for(int x=start;x<=17-left;x++){if(add(d,x)){dfs(gi,left-1,x+1);remove();}}
 }
 void run(){int d=groups[0].first;assert(add(d,1));dfs(0,groups[0].second-1,2);}
};
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(mod(i*j)==1)inv[i]=j;for(int a=0;a<289;a++)for(int b=0;b<289;b++)if(a%17!=b%17)slope[a][b]=mod((a/17-b/17)*inv[mod(a%17-b%17)]);for(int c:{6,7}){ifstream f("axis-c"+to_string(c)+".txt");int x;while(f>>x){U a=x;for(int i=1;i<16;i++){f>>x;a+=U(x)<<(3*i);}assert(total(a)==11&&bitcount(a)==c);prof.push_back(a);genpref(a,0,0,0,0);}}
 for(int i=6;i<=11;i++)cerr<<"prefix "<<i<<" "<<pref[i].size()<<"\n";
 int C=argc>1?atoi(argv[1]):7;int off=argc>2?atoi(argv[2]):0;int len=argc>3?atoi(argv[3]):10000;int withInf=argc>4?atoi(argv[4]):0;
 vector<U> todo;for(U a:prof)if(bitcount(a)==C&&canon(a)==a)todo.push_back(a);sort(todo.begin(),todo.end());cerr<<"todo "<<todo.size()<<"\n";uint64_t n=0,s=0;for(int i=off;i<(int)todo.size()&&i<off+len;i++){if(withInf){for(int d=1;d<17;d++)if(get(todo[i],d)){Search q(todo[i],d);q.run();n+=q.nodes;s+=q.sol;cerr<<"i="<<i<<" d="<<d<<" nodes="<<q.nodes<<" sol="<<q.sol<<"\n";}}else{Search q(todo[i]);q.run();n+=q.nodes;s+=q.sol;cerr<<"i="<<i<<" nodes="<<q.nodes<<" sol="<<q.sol<<"\n";}}cout<<"nodes="<<n<<" sol="<<s<<"\n";}
