// Independent exact Q30 review. No author/reviewer code imported.
// g++ -O3 -std=c++17 review_q30_agent85.cpp -o q30b
// ./q30b q30_certificates.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using Key=array<int,24>;
using Table=array<int,9>;
using Hist=array<int,7>;
using Word=vector<int>;
struct Pat {int k, rank, mask;};
// Rank by explicit standardized ranks and a lookup (not Lehmer arithmetic).
int order_sig(const vector<int>& x) {
  int a=0, b=0;
  for(int j=1;j<(int)x.size();++j) for(int i=0;i<j;++i) {
    if(x[i]>x[j]) a|=1<<b;
    ++b;
  }
  return a;
}
array<array<int,64>,5> ranks;
vector<Pat> pats;
int ids[5][24][32];
int fact(int n) { int ans=1;for(int i=1;i<=n;++i)ans*=i;return ans; }
int inv(const Word& w) { int a=0; for(int j=1;j<(int)w.size();++j) for(int i=0;i<j;++i) a+=w[i]>w[j];return a; }
template<class F> void allwords(int n,F f) { Word w(n);iota(w.begin(),w.end(),0);do{f(w);}while(next_permutation(w.begin(),w.end())); }
void init() {
  for(auto& row:ranks)row.fill(-1);
  for(auto& a:ids)for(auto& b:a)for(int& x:b)x=-1;
  for(int k=1;k<=4;++k){int r=0;allwords(k,[&](const Word&w){ranks[k][order_sig(w)]=r++;});
    for(int r=0;r<fact(k);++r) for(int m=0;m<(1<<(k+1));++m)
      if(k-__builtin_popcount((unsigned)m)<=2){ids[k][r][m]=pats.size();pats.push_back({k,r,m});}
  }
  assert(pats.size()==734);
}
int rank3(int a,int b,int c){return ranks[3][(a>b) | ((a>c)<<1) | ((b>c)<<2)];}
int cat(int a,int b,int c){return (a<b)+(c<b);}
// Coefficients of the independent interval expansion at each permutation.
struct Features {
  Key x{};
  int offset=0, inversions=0;
  int eval(const Key& a) const {int z=offset;for(int j=0;j<24;++j)z+=a[j]*x[j];return z;}
};
Features feats(const Word& w){
  int n=w.size(); Features a; a.inversions=inv(w);
  if(n<=2){a.offset=a.inversions;return a;}
  for(int i=0;i+2<n;++i) ++a.x[rank3(w[i],w[i+1],w[i+2])];
  for(int i=1;i+2<n;++i) a.offset-=w[i]>w[i+1];
  for(int i=0;i+3<n;++i)for(int j=i+3;j<n;++j){int g=w[i]>w[j],r=cat(w[i],w[i+1],w[j]),c=cat(w[i],w[j-1],w[j]);++a.x[6+9*g+3*r+c];}
  return a;
}
vector<Features> featvec(int n){vector<Features> a;allwords(n,[&](const Word&w){a.push_back(feats(w));});return a;}
vector<int> ihist(int n){vector<int> h(n*(n-1)/2+1);allwords(n,[&](const Word&w){++h[inv(w)];});return h;}
bool ok(const Key& k,const vector<Features>& ff,const vector<int>& target){vector<int> h(target.size());for(auto& f:ff){int v=f.eval(k);if(v<0||v>=(int)h.size()||++h[v]>target[v])return false;}return h==target;}
// Independent enumeration: use a zig-zag spanning tree of the complete row/column
// bipartite graph: (0,0),(1,0),(1,1),(2,1),(2,2). All remaining entries forced.
// Enumerate direct integer cell values subject to range and partial histogram constraints.
using Cells=array<vector<int>,9>;
map<Hist,vector<Table>> enumerate_tables(const Cells& cells,const Hist& target){
  array<int,9> lo{},hi{};
  for(int c=0;c<9;++c){assert(!cells[c].empty());lo[c]=- *min_element(cells[c].begin(),cells[c].end());hi[c]=6- *max_element(cells[c].begin(),cells[c].end());}
  map<Hist,vector<Table>> out;
  constexpr int edge[5]={0,3,4,7,8};
  Table t{};
  auto go=[&](auto&&self,int s)->void{
    if(s<5){int c=edge[s];for(t[c]=lo[c];t[c]<=hi[c];++t[c])self(self,s+1);return;}
    // potentials r0=0, c0=t00, r1=t10-c0, c1=t11-r1, r2=t21-c1,c2=t22-r2.
    int c0=t[0],r1=t[3]-c0,c1=t[4]-r1,r2=t[7]-c1,c2=t[8]-r2;
    t[1]=c1;t[2]=c2;t[5]=r1+c2;t[6]=r2+c0;
    Hist h{};
    for(int c=0;c<9;++c){if(t[c]<lo[c]||t[c]>hi[c])return;for(int b:cells[c]){int v=b+t[c];assert(v>=0&&v<=6);if(++h[v]>target[v])return;}}
    out[h].push_back(t);
  };
  go(go,0);return out;
}
set<Key> census(){
  auto f4=featvec(4),f5=featvec(5),f6=featvec(6);auto h4=ihist(4),h5=ihist(5),h6=ihist(6);Hist target{};copy(h4.begin(),h4.end(),target.begin());
  array<int,6> z={0,1,1,2,2,3};set<Key> pass;long long n4=0,n5=0,n6=0,nz=0;
  do{
    ++nz;Key k{};copy(z.begin(),z.end(),k.begin());array<Cells,2> cells;
    for(auto& f:f4){int j=-1;for(int i=6;i<24;++i)if(f.x[i]){assert(j<0&&f.x[i]==1);j=i-6;}assert(j>=0);cells[j/9][j%9].push_back(f.eval(k));}
    auto t0=enumerate_tables(cells[0],target),t1=enumerate_tables(cells[1],target);
    for(auto& [a,aa]:t0){Hist b{};for(int i=0;i<7;++i)b[i]=target[i]-a[i];auto it=t1.find(b);if(it==t1.end())continue;
      for(auto& x:aa)for(auto& y:it->second){copy(x.begin(),x.end(),k.begin()+6);copy(y.begin(),y.end(),k.begin()+15);++n4;if(!ok(k,f5,h5))continue;++n5;if(!ok(k,f6,h6))continue;++n6;assert(pass.insert(k).second);}
    }
  }while(next_permutation(z.begin(),z.end()));
  cout<<"CENSUS "<<nz<<" "<<n4<<" "<<n5<<" "<<n6<<"\n";assert(nz==180&&n4==422876&&n5==95&&n6==91);return pass;
}
int digit(char c){auto p=string("0123456789abcdefghijklmnopqrstuv").find(c);assert(p!=string::npos);return p;}
struct Record { Key k; vector<pair<int,int>> pos, signed3; };
vector<Record> certs(const string& path,const set<Key>& keys){
  ifstream f(path);assert(f);string s,t;set<Key> decoded;vector<Record> recs;int terms=0;
  while(f>>s>>t){assert(s.size()==24&&t.size()%2==0&&!t.empty());Record r;for(int j=0;j<24;++j)r.k[j]=digit(s[j])-8;assert(decoded.insert(r.k).second);map<int,int> coeff;
    for(int j=0;j<(int)t.size();j+=2){int id=32*digit(t[j])+digit(t[j+1]);assert(id>=0&&id<(int)pats.size());++coeff[id];++terms;}
    for(auto [id,c]:coeff){assert(c>0);r.pos.push_back({id,c});}
    // Construct an explicit signed open length-three expression for the key.
    // Choose row summands T[i,0], column summands T[0,j]-T[0,0].
    map<int,int> left;left[ids[2][1][2]]=1;
    int rank=0;allwords(3,[&](const Word& w){int g=w[0]>w[2],i=cat(w[0],w[1],w[2]);int row=r.k[6+9*g+3*i],col=r.k[6+9*g+i]-r.k[6+9*g];
      left[ids[3][rank][2]]=row; left[ids[3][rank][4]]=col;
      left[ids[3][rank][6]]=r.k[rank]-(w[0]>w[1])-(w[1]>w[2])-row-col;++rank;
    });
    for(auto [id,c]:left)if(c) {assert(id>=0);r.signed3.push_back({id,c});}
    recs.push_back(r);
  }
  assert(decoded==keys&&recs.size()==91&&terms==1227);cout<<"CERTS "<<recs.size()<<" "<<terms<<"\n";return recs;
}
// Pattern-first literal occurrence evaluation. For each required mask independently,
// generate every increasing tuple satisfying its equalities. No exact-mask zeta
// transform, packed histogram, or author's rank implementation used.
struct Group {int k,mask;vector<array<int,4>> tuples;};
vector<Group> groups(int n,const vector<Record>& rr){
  set<pair<int,int>> used;for(auto&r:rr)for(auto* list:{&r.pos,&r.signed3})for(auto [id,c]:*list)used.insert({pats[id].k,pats[id].mask});
  vector<Group> out;
  for(auto [k,m]:used){Group g{k,m,{}};array<int,4> a{};
    auto gen=[&](auto&& self,int j,int lo)->void{
      if(j==k){if((m&(1<<k))&&a[k-1]!=n-1)return;g.tuples.push_back(a);return;}
      int hi=n-(k-j);if(j==0&&(m&1))hi=min(hi,0);if(j>0&&(m&(1<<j)))hi=min(hi,lo);
      if(j==k-1&&(m&(1<<k)))lo=max(lo,n-1);
      for(int p=lo;p<=hi;++p){a[j]=p;self(self,j+1,p+1);}
    };gen(gen,0,0);out.push_back(move(g));
  }
  return out;
}
vector<int> counts(const Word&w,const vector<Group>& gs){
  vector<int> out(pats.size());
  for(auto& g:gs)for(auto& a:g.tuples){int sig=0,b=0;for(int j=1;j<g.k;++j)for(int i=0;i<j;++i){if(w[a[i]]>w[a[j]])sig|=1<<b;++b;}
    int r=ranks[g.k][sig];assert(r>=0);int id=ids[g.k][r][g.mask];assert(id>=0);++out[id];
  }
  return out;
}
int eval(const vector<pair<int,int>>& coef,const vector<int>& count){int z=0;for(auto [id,c]:coef)z+=c*count[id];return z;}
void verify(const vector<Record>& rr,int limit){long long words=0,comparisons=0;for(int n=1;n<=limit;++n){auto gs=groups(n,rr);auto target=ihist(n);vector<vector<int>> hh(rr.size(),vector<int>(target.size()));
    allwords(n,[&](const Word& w){auto c=counts(w,gs);auto f=feats(w);++words;for(int i=0;i<(int)rr.size();++i){auto&r=rr[i];int v=f.eval(r.k);assert(v==eval(r.signed3,c));assert(v==eval(r.pos,c));assert(v>=0&&v<(int)target.size());++hh[i][v];++comparisons;}});
    for(auto& h:hh)assert(h==target);cout<<"PASS n="<<n<<" words="<<words<<" comparisons="<<comparisons<<" (both literal expressions + interval key + distributions)\n";
  }
}
int main(int argc,char** argv){assert(argc==2);init();auto k=census();auto r=certs(argv[1],k);verify(r,9);}
