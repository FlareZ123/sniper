#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using u64=uint64_t;using Key=tuple<int,int,int>;
int pc(unsigned x){return __builtin_popcount(x);}
int edgeidx(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
int fact(int n){int z=1;for(int i=1;i<=n;i++)z*=i;return z;}
bool edge(unsigned c,int i,int j){return i!=j && ((c>>edgeidx(i,j))&1);}
vector<unsigned> adj(int n,unsigned c){vector<unsigned> d(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(edge(c,i,j))d[i]|=1u<<j;return d;}
bool connected(const vector<unsigned>&d){if(d.empty())return false;unsigned s=1,old=0;while(old!=s){old=s;for(unsigned i=0;i<d.size();i++)if(s>>i&1)s|=d[i];}return s==(1u<<d.size())-1;}
unsigned permcode(unsigned code,const vector<int>&p){unsigned z=0;for(int j=1;j<(int)p.size();j++)for(int i=0;i<j;i++)if(edge(code,p[i],p[j]))z|=1u<<edgeidx(i,j);return z;}
map<Key,u64> expected,actual;
set<pair<int,unsigned>> seen;
void check_catalogue(const char*path){
 ifstream in(path);assert(in);int a,b,t,count,N=0;while(in>>a>>b>>t>>count){for(int z=0;z<count;z++){
  unsigned code;assert(in>>code);int n=a+b;assert(code<(1u<<(n*(n-1)/2)));assert(seen.insert({n,code}).second);N++;
  auto d=adj(n,code);if(a==4&&!connected(d)){cerr<<"bad connected "<<a<<" "<<b<<" "<<t<<" "<<code<<endl;abort();}int mx=-1,k=0;unsigned is=0,un=0;
  for(unsigned s=0;s<(1u<<n);s++){bool ok=true;for(int i=0;i<n;i++)if((s>>i&1)&&(d[i]&s)){ok=false;break;}if(!ok)continue;int m=pc(s);if(m>mx){mx=m;k=1;is=un=s;}else if(m==mx){k++;is&=s;un|=s;}}
  assert(mx==b && k==t && !is && un==(1u<<n)-1);
  vector<int> p(n),deg(n);iota(p.begin(),p.end(),0);for(int i=0;i<n;i++)deg[i]=pc(d[i]);assert(is_sorted(deg.begin(),deg.end()));
  int aut=0;unsigned mn=code;do{bool sorted=true;for(int i=1;i<n;i++)if(deg[p[i-1]]>deg[p[i]]){sorted=false;break;}if(!sorted)continue;unsigned c=permcode(code,p);mn=min(mn,c);if(c==code)aut++;}while(next_permutation(p.begin(),p.end()));
  assert(aut && mn==code);u64 num=(u64)t*fact(a)*fact(b);assert(num%aut==0);expected[{a,b,t}]+=num/aut;
 }}assert(N==225);cout<<"catalogue entries individually validated: "<<N<<endl;
}
struct Pre {unsigned code,ind;};
struct Enum {
 int a,b,N;unsigned full;vector<Pre> graphs;vector<unsigned> contains;vector<int> masks;set<int> spectrum;u64 multisets=0;
 Enum(int aa,int bb):a(aa),b(bb),N(1<<a),full(N-1),contains(a),masks(b){
  for(int s=0;s<N;s++)for(int i=0;i<a;i++)if(s>>i&1)contains[i]|=1u<<s;
  for(unsigned c=0;c<(1u<<(a*(a-1)/2));c++){auto d=adj(a,c);unsigned ind=0;for(int s=0;s<N;s++){bool ok=true;for(int i=0;i<a;i++)if((s>>i&1)&&(d[i]&s)){ok=false;break;}if(ok)ind|=1u<<s;}graphs.push_back({c,ind});}
 }
 void visit(){
  multisets++;unsigned bad=0,tight=0;for(int s=0;s<N;s++){int ns=0;for(int m:masks)ns+=!!(m&s);if(ns<pc(s))bad|=1u<<s;else if(ns==pc(s))tight|=1u<<s;}
  // Every A vertex must occur in a tight independent subset. Every B vertex
  // has a nonempty A-neighborhood, so this also removes it from some maximum set.
  for(int i=0;i<a;i++)if(!(tight&contains[i]))return;
  int multiplicity=fact(b);for(int i=0,j;i<b;i=j){j=i+1;while(j<b&&masks[j]==masks[i])j++;multiplicity/=fact(j-i);}
  for(auto [code,ind]:graphs){if(bad&ind)continue;unsigned ti=tight&ind;bool ok=true;for(int i=0;i<a;i++)if(!(ti&contains[i])){ok=false;break;}if(!ok)continue;int t=pc(ti);spectrum.insert(t);
   if(a<=4){if(a==4){vector<unsigned> d=adj(a,code);d.resize(a+b);for(int j=0;j<b;j++){d[a+j]=masks[j];for(int i=0;i<a;i++)if(masks[j]>>i&1)d[i]|=1u<<(a+j);}if(!connected(d))continue;}actual[{a,b,t}]+=multiplicity;}
  }
 }
 void rec(int i,int lo){if(i==b){visit();return;}for(int m=lo;m<N;m++){masks[i]=m;rec(i+1,m);}}
};
int main(int argc,char**argv){assert(argc>=2);check_catalogue(argv[1]);actual[{0,0,1}]=1;set<int> stable{1};int A=argc>2?atoi(argv[2]):5;assert(A<=5);
 for(int a=1;a<=A;a++){set<int> levels;for(int b=1;b<=a;b++){Enum e(a,b);e.rec(0,1);levels.insert(e.spectrum.begin(),e.spectrum.end());cout<<"a="<<a<<" b="<<b<<" multisets="<<e.multisets<<" counts:";for(int t:e.spectrum)cout<<" "<<t;cout<<endl;}stable.insert(levels.begin(),levels.end());cout<<"STABLE tau="<<a+1<<":";for(int t:stable)cout<<" "<<t;cout<<endl;}
 if(A>=4){assert(actual==expected);u64 total=0;for(auto [k,v]:actual)total+=v;cout<<"mass identity: all "<<actual.size()<<" strata agree; labelled cover representations="<<total<<endl;}
}
