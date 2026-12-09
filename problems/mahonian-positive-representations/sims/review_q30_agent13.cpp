// Independent Q30 checker. C++17, exact integer arithmetic, assertions required.
// Tables: choose five entries along a bipartite spanning path; literal
// histogram of permutations and independently generated pattern-position tuples.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Key = array<int,24>;
using Tab = array<int,9>;
using Hist = array<int,7>;
using Word = vector<int>;
struct Feature {array<int,24> c{}; int shift=0;};
vector<Word> perms(int n){Word p(n);iota(p.begin(),p.end(),0);vector<Word> out;do{out.push_back(p);}while(next_permutation(p.begin(),p.end()));return out;}
int rankword(const Word &w){int r=0; for(int i=0;i<(int)w.size();i++){int m=0;for(int j=i+1;j<(int)w.size();j++)m+=w[j]<w[i];r=r*((int)w.size()-i)+m;}return r;}
int trip(const Word &w,int i){return rankword({w[i],w[i+1],w[i+2]});}
int cat(int a,int x,int d){return (a<x)+(d<x);}
int cell(const Word &w,int i,int j){return 6+9*(w[i]>w[j])+3*cat(w[i],w[i+1],w[j])+cat(w[i],w[j-1],w[j]);}
Feature feat(const Word &w){Feature f;int n=w.size(); if(n==2){f.shift=w[0]>w[1];return f;}for(int i=0;i+2<n;i++)++f.c[trip(w,i)];for(int i=1;i+2<n;i++)f.shift-=w[i]>w[i+1];for(int i=0;i<n;i++)for(int j=i+3;j<n;j++)++f.c[cell(w,i,j)];return f;}
int eval(const Feature &f,const Key &k){int ans=f.shift;for(int i=0;i<24;i++)ans+=f.c[i]*k[i];return ans;}
vector<int> invhist(int n){vector<int> h(n*(n-1)/2+1);for(auto &w:perms(n)){int inv=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)inv+=w[i]>w[j];++h[inv];}return h;}
vector<Feature> features(int n){vector<Feature> fs;for(auto &w:perms(n))fs.push_back(feat(w));return fs;}
bool match(const Key&k,const vector<Feature>&fs,const vector<int>&h){vector<int> a(h.size());for(auto &f:fs){int v=eval(f,k);if(v<0||v>=(int)h.size()||++a[v]>h[v])return false;}return a==h;}
// Edges (0,0),(1,0),(1,1),(2,1),(2,2) form a spanning tree
// in the row/column bipartite graph. Every five integer values determine
// an additive table uniquely. Other four entries are forced by rectangles.
map<Hist,vector<Tab>> tables(const array<vector<int>,9>&b,const Hist &target){
  array<int,9> lo{},hi{};for(int i=0;i<9;i++){assert(!b[i].empty());lo[i]=-(*min_element(b[i].begin(),b[i].end()));hi[i]=6-*max_element(b[i].begin(),b[i].end());}
  map<Hist,vector<Tab>> out;Tab t{};Hist hist{};const array<int,5> order={0,3,4,7,8};
  auto put=[&](int i,int x){if(x<lo[i]||x>hi[i])return false;t[i]=x;for(int v:b[i])++hist[v+x];bool ok=true;for(int j=0;j<7;j++)ok&=hist[j]<=target[j];if(!ok)for(int v:b[i])--hist[v+x];return ok;};
  auto undo=[&](int i){for(int v:b[i])--hist[v+t[i]];};
  // Assign forced cells as soon as their defining tree path is available.
  function<void(int)> rec=[&](int depth){if(depth==5){out[hist].push_back(t);return;}int i=order[depth];for(int x=lo[i];x<=hi[i];x++){if(!put(i,x))continue;vector<pair<int,int>> forced;
    if(depth==2)forced={{1,t[0]-t[3]+t[4]}};
    if(depth==3)forced={{6,t[3]-t[4]+t[7]}};
    if(depth==4)forced={{5,t[4]-t[7]+t[8]},{2,t[1]-t[7]+t[8]}};
    size_t j=0;for(;j<forced.size();j++)if(!put(forced[j].first,forced[j].second))break;
    if(j==forced.size())rec(depth+1);
    while(j)undo(forced[--j].first);
    undo(i);
  }};rec(0);return out;
}
set<Key> census(){auto w4=perms(4);auto f5=features(5),f6=features(6);auto h4=invhist(4),h5=invhist(5),h6=invhist(6);Hist target{};copy(h4.begin(),h4.end(),target.begin());array<int,6> z={0,1,1,2,2,3};set<Key> out;long long nz=0,n4=0,n5=0,n6=0;
  do{++nz;array<array<vector<int>,9>,2> base;for(auto&w:w4){int c=cell(w,0,3)-6;base[c/9][c%9].push_back(z[trip(w,0)]+z[trip(w,1)]-(w[1]>w[2]));}auto a=tables(base[0],target),b=tables(base[1],target);
    for(auto &[h,ts]:a){Hist need{};for(int i=0;i<7;i++)need[i]=target[i]-h[i];auto it=b.find(need);if(it==b.end())continue;for(auto &t:ts)for(auto &u:it->second){++n4;Key k{};copy(z.begin(),z.end(),k.begin());copy(t.begin(),t.end(),k.begin()+6);copy(u.begin(),u.end(),k.begin()+15);if(!match(k,f5,h5))continue;++n5;if(!match(k,f6,h6))continue;++n6;assert(out.insert(k).second);}}
  }while(next_permutation(z.begin(),z.end()));cout<<"CENSUS "<<nz<<" "<<n4<<" "<<n5<<" "<<n6<<"\n";assert(nz==180&&n4==422876&&n5==95&&n6==91);return out;
}
struct Pattern{int k,mask,rank;};
int digit(char c){if(c>='0'&&c<='9')return c-'0';assert(c>='a'&&c<='v');return c-'a'+10;}
vector<Pattern> vocabulary(){vector<Pattern> ps;for(int k=1;k<=4;k++){int fact=perms(k).size();for(int r=0;r<fact;r++)for(int m=0;m<(1<<(k+1));m++)if(k-__builtin_popcount((unsigned)m)<=2)ps.push_back({k,m,r});}assert(ps.size()==734);return ps;}
struct Cert{Key k;vector<int> ids;};
vector<Cert> certificates(const char*path,const set<Key>&expected){ifstream in(path);assert(in);set<Key> seen;vector<Cert> cs;string a,b;int terms=0;while(in>>a>>b){assert(a.size()==24&&b.size()%2==0&&!b.empty());Cert c;for(int i=0;i<24;i++)c.k[i]=digit(a[i])-8;assert(seen.insert(c.k).second);for(size_t i=0;i<b.size();i+=2){int id=32*digit(b[i])+digit(b[i+1]);assert(id>=0&&id<734);c.ids.push_back(id);++terms;}cs.push_back(c);}assert(seen==expected&&terms==1227);cout<<"CERTS "<<cs.size()<<" terms "<<terms<<"\n";return cs;}
// Precompute allowed positional tuples directly from each adjacency/anchor
// constraint, independently of any occurrence accumulation or zeta transform.
struct Group{int k,mask;vector<int> id;vector<Word> positions;};
vector<Group> groups(int n,const vector<Pattern>&ps){map<pair<int,int>,Group> gs;for(int i=0;i<(int)ps.size();i++){auto p=ps[i];auto &g=gs[{p.k,p.mask}];g.k=p.k;g.mask=p.mask;g.id.push_back(i);}
 for(auto &[_,g]:gs){Word t;function<void(int)> rec=[&](int start){if((int)t.size()==g.k){if((g.mask&(1<<g.k))&&t.back()!=n-1)return;g.positions.push_back(t);return;}int left=t.size();for(int x=start;x<n;x++){if(left==0&&(g.mask&1)&&x!=0)continue;if(left>0&&(g.mask&(1<<left))&&x!=t.back()+1)continue;t.push_back(x);rec(x+1);t.pop_back();}};rec(0);}
 vector<Group> out;for(auto &[_,g]:gs)out.push_back(move(g));return out;}
void verify(const vector<Cert>&cs,int maxn){auto ps=vocabulary();long long total=0;for(int n=1;n<=maxn;n++){auto gs=groups(n,ps);Word w(n);iota(w.begin(),w.end(),0);long long count=0;do{array<int,734> occ{};for(auto &g:gs)for(auto &pos:g.positions){Word sub;for(int i:pos)sub.push_back(w[i]);++occ[g.id[rankword(sub)]];}Feature f=feat(w);for(auto &c:cs){int s=0;for(int id:c.ids)s+=occ[id];assert(s==eval(f,c.k));}++count;}while(next_permutation(w.begin(),w.end()));total+=count;cout<<"PASS n="<<n<<" words="<<total<<" comparisons="<<total*cs.size()<<"\n";}}
int main(int argc,char**argv){assert(argc==2||argc==3);auto keys=census();auto cs=certificates(argv[1],keys);verify(cs,argc==3?stoi(argv[2]):8);}
