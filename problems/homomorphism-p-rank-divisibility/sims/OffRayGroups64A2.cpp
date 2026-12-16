// Self-contained exact enumeration of 2-groups by central C2 extensions.
// A2, 2026-12-13. No group classification library is needed.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Row=vector<uint64_t>;
using Poly=array<int64_t,7>;
static constexpr int MAXN=64;
static int pop(Mask m){return __builtin_popcountll(m);}
static int first(Mask m){assert(m);return __builtin_ctzll(m);}
static Mask bit(int i){return Mask(1)<<i;}
static Mask full(int n){return n==64?~Mask(0):bit(n)-1;}
static int lg(int n){assert(n>0 && (n&(n-1))==0);return __builtin_ctz((unsigned)n);}
struct Group {
  int n;
  vector<uint8_t> m;
  vector<uint8_t> inv,ord;
  vector<int> key,fp;
  Group(int n_,vector<uint8_t> m_):n(n_),m(move(m_)),inv(n),ord(n),key(n) {
    assert(n<=MAXN && (int)m.size()==n*n);
    vector<int> sq(n),fr(n),cent(n);
    for(int x=0;x<n;x++){
      assert(at(0,x)==x && at(x,0)==x);
      int t=x,k=1;while(t){t=at(t,x);++k;assert(k<=n);}
      ord[x]=k;
      for(int y=0;y<n;y++){
        if(at(x,y)==0)inv[x]=y;
        if(at(x,y)==at(y,x))cent[x]++;
      }
      assert(at(inv[x],x)==0 && at(x,inv[x])==0);
      int y=at(x,x);sq[y]++;fr[at(y,y)]++;
    }
    for(int x=0;x<n;x++) key[x]=(((int(ord[x])*65+cent[x])*65+sq[x])*65+fr[x]);
    fp=key;sort(fp.begin(),fp.end());
  }
  int at(int a,int b)const{return m[a*n+b];}
  int comm(int a,int b)const{return at(at(at(a,b),inv[a]),inv[b]);}
  int conj(int a,int b)const{return at(at(a,b),inv[a]);}
};
// Positive-word closure from generators; in a finite group this is the subgroup.
static Mask closure(const Group& G,const vector<int>& gens){
  Mask out=1; vector<int> q{0};
  for(size_t i=0;i<q.size();i++)for(int x:gens){int y=G.at(q[i],x);if(!(out&bit(y))){out|=bit(y);q.push_back(y);}}
  return out;
}
static vector<int> choose_gens(const Group& G){
  map<int,int> count;for(int k:G.key)count[k]++;
  vector<int> gs;Mask have=1;
  while(have!=full(G.n)){
    int best=-1,bestsz=-1,bestrare=MAXN+1;
    for(int x=1;x<G.n;x++)if(!(have&bit(x))){
      int rare=count[G.key[x]];
      if(rare>bestrare)continue;
      auto ts=gs;ts.push_back(x);int sz=pop(closure(G,ts));
      if(rare<bestrare || sz>bestsz){best=x;bestsz=sz;bestrare=rare;}
    }
    assert(best>=0);gs.push_back(best);have=closure(G,gs);
  }
  return gs;
}
// Isomorphism via exact, injective partial maps preserving right multiplication
// by the currently mapped generators. Every genuine isomorphism appears in the
// backtracking; at a full map these tests imply preservation of all products.
static bool iso_rec(const Group& A,const Group& B,const vector<int>& gs,vector<int>& ts,
                    const vector<int>& mp,const vector<int>& rev){
  if(ts.size()==gs.size())return true;
  int next=gs[ts.size()];
  for(int x=1;x<B.n;x++)if(rev[x]<0 && A.key[next]==B.key[x]){
    ts.push_back(x);auto u=mp,v=rev;vector<int> q;
    for(int s=0;s<A.n;s++)if(u[s]>=0)q.push_back(s);
    bool ok=true;
    for(size_t i=0;i<q.size() && ok;i++)for(size_t j=0;j<ts.size();j++){
      int a=A.at(q[i],gs[j]),b=B.at(u[q[i]],ts[j]);
      if(u[a]>=0){if(u[a]!=b){ok=false;break;}}
      else if(v[b]>=0 || A.key[a]!=B.key[b]){ok=false;break;}
      else {u[a]=b;v[b]=a;q.push_back(a);}
    }
    if(ok && iso_rec(A,B,gs,ts,u,v))return true;
    ts.pop_back();
  }
  return false;
}
static bool iso(const Group& A,const Group& B){
  if(A.n!=B.n || A.fp!=B.fp)return false;
  auto gs=choose_gens(A);vector<int> ts,mp(A.n,-1),rev(B.n,-1);mp[0]=rev[0]=0;
  return iso_rec(A,B,gs,ts,mp,rev);
}
static int high(const Row& r){for(int i=(int)r.size()-1;i>=0;i--)if(r[i])return 64*i+63-__builtin_clzll(r[i]);return -1;}
static void toggle(Row& r,int k){if(k>=0)r[k/64]^=bit(k%64);}
static bool test(const Row& r,int k){return k>=0 && ((r[k/64]>>(k%64))&1);}
static void xorr(Row& a,const Row& b){assert(a.size()==b.size());for(size_t i=0;i<a.size();i++)a[i]^=b[i];}
static int parity_dot(const Row& a,const Row& b){unsigned p=0;for(size_t i=0;i<a.size();i++)p^=__builtin_parityll(a[i]&b[i]);return p;}
// Return basis of representatives for normalized H^2(Q,F2).
static vector<Row> cocycle_basis(const Group& Q){
  int n=Q.n,v=(n-1)*(n-1),w=(v+63)/64;
  if(n==1)return {};
  auto id=[&](int a,int b){return a&&b?(a-1)*(n-1)+(b-1):-1;};
  vector<Row> rows(v);Row r(w);
  for(int a=1;a<n;a++)for(int b=1;b<n;b++)for(int c=1;c<n;c++){
    fill(r.begin(),r.end(),0);
    toggle(r,id(a,b));toggle(r,id(Q.at(a,b),c));toggle(r,id(b,c));toggle(r,id(a,Q.at(b,c)));
    for(int p=high(r);p>=0;p=high(r)){
      if(rows[p].empty()){rows[p]=r;break;}
      xorr(r,rows[p]);
    }
  }
  vector<int> free;for(int k=0;k<v;k++)if(rows[k].empty())free.push_back(k);
  int f=free.size(),fw=(f+63)/64;vector<Row> cob(f);Row s(fw);
  // Project each elementary coboundary into the free-coordinate space.
  for(int x=1;x<n;x++){
    fill(s.begin(),s.end(),0);
    for(int j=0;j<f;j++){
      int a=1+free[j]/(n-1),b=1+free[j]%(n-1);
      if((a==x)^(b==x)^(Q.at(a,b)==x))toggle(s,j);
    }
    for(int p=high(s);p>=0;p=high(s)){
      if(cob[p].empty()){cob[p]=s;break;}
      xorr(s,cob[p]);
    }
  }
  vector<Row> basis;
  for(int j=0;j<f;j++)if(cob[j].empty()){
    Row z(w);toggle(z,free[j]);
    for(int k=0;k<v;k++)if(!rows[k].empty() && parity_dot(z,rows[k]))toggle(z,k);
    // In particular, reconstructed representative satisfies every echelon row.
    for(int k=0;k<v;k++)if(!rows[k].empty())assert(!parity_dot(z,rows[k]));
    basis.push_back(move(z));
  }
  return basis;
}
static Group extend(const Group& Q,const Row& c){
  int n=Q.n,N=2*n;vector<uint8_t> m(N*N);
  for(int a=0;a<n;a++)for(int b=0;b<n;b++){
    int z=(a&&b)?test(c,(a-1)*(n-1)+(b-1)):0,ab=2*Q.at(a,b);
    for(int i=0;i<2;i++)for(int j=0;j<2;j++)m[(2*a+i)*N+2*b+j]=ab+(i^j^z);
  }
  return Group(N,move(m));
}
struct Sub{Mask mask;vector<int> gens;Poly gen{};};
// Enumerate all subgroups by repeatedly adjoining a single element. One
// representative per right coset of the known subgroup is sufficient.
static vector<Sub> subgroups(const Group& G){
  vector<Sub> s{{1,{},{}}};unordered_set<Mask> seen{1};
  for(size_t i=0;i<s.size();i++){
    Mask h=s[i].mask,rem=full(G.n)^h;auto gs=s[i].gens;
    while(rem){int x=first(rem);for(Mask t=h;t;t&=t-1)rem&=~bit(G.at(first(t),x));
      auto ts=gs;ts.push_back(x);Mask k=closure(G,ts);
      if(seen.insert(k).second)s.push_back({k,move(ts),{}});
    }
  }
  sort(s.begin(),s.end(),[](auto& a,auto& b){int x=pop(a.mask),y=pop(b.mask);return x!=y?x<y:a.mask<b.mask;});
  // Exact generating-tuple polynomial by subgroup induction: |U|^d minus
  // all tuples generating proper subgroups. No Frattini theorem required.
  for(size_t i=0;i<s.size();i++){
    s[i].gen[lg(pop(s[i].mask))]=1;
    for(size_t j=0;j<i;j++)if((s[j].mask&s[i].mask)==s[j].mask)for(int k=0;k<7;k++)s[i].gen[k]-=s[j].gen[k];
  }
  Poly sum{};for(auto& u:s)for(int k=0;k<7;k++)sum[k]+=u.gen[k];
  for(int k=0;k<7;k++)assert(sum[k]==(k==lg(G.n)?1:0));
  return s;
}
static bool class_two(const Group& G,const vector<int>& gens){
  for(size_t i=0;i<gens.size();i++)for(size_t j=0;j<i;j++){
    int c=G.comm(gens[i],gens[j]);for(int x:gens)if(G.at(x,c)!=G.at(c,x))return false;
  }
  return true;
}
static array<Poly,5> spectra(const Group& G){
  // e=2,3,4,5,6. All possible element orders divide 64.
  array<Poly,5> out{};
  auto gs=choose_gens(G);
  int maxord=*max_element(G.ord.begin(),G.ord.end());
  if(class_two(G,gs) && maxord<=4){for(auto& p:out)p[lg(G.n)]=1;return out;}
  // Direct subgroup count is independent of the normal-Klein analytic proof.
  auto ss=subgroups(G);
  for(auto& u:ss){if(!class_two(G,u.gens))continue;
    int o=1;for(Mask t=u.mask;t;t&=t-1)o=max(o,(int)G.ord[first(t)]);
    for(int e=2;e<=6;e++)if(o<=(1<<e))for(int k=0;k<7;k++)out[e-2][k]+=u.gen[k];
  }
  return out;
}
static string polystr(const Poly& p){string s;for(int i=0;i<7;i++)s+=(i?",":"")+to_string(p[i]);return s;}
int main(int argc,char** argv){
  int maxN=argc>1?stoi(argv[1]):64;assert(maxN<=64 && maxN>=1 && (maxN&(maxN-1))==0);
  vector<Group> prev;prev.emplace_back(1,vector<uint8_t>{0});
  for(int N=1;;N*=2){
    cerr<<"ORDER "<<N<<" groups "<<prev.size()<<"\n";
    for(size_t i=0;i<prev.size();i++){
      auto ps=spectra(prev[i]);
      cout<<N<<" "<<i;for(auto& p:ps)cout<<" "<<polystr(p);cout<<"\n";
    }
    cout.flush();if(N==maxN)break;
    vector<Group> next;map<vector<int>,vector<int>> buckets;uint64_t total=0;
    for(size_t qi=0;qi<prev.size();qi++){
      auto& Q=prev[qi];auto bs=cocycle_basis(Q);
      assert(bs.size()<63);uint64_t end=uint64_t(1)<<bs.size();
      Row c(((N-1)*(N-1)+63)/64);
      for(uint64_t j=0;j<end;j++){
        if(j)xorr(c,bs[__builtin_ctzll(j)]); // successive Gray code
        Group G=extend(Q,c);auto& ids=buckets[G.fp];bool dup=false;
        for(int i:ids)if(iso(next[i],G)){dup=true;break;}
        if(!dup){ids.push_back(next.size());next.push_back(move(G));}
      }
      total+=end;
      cerr<<"  Q "<<qi<<"/"<<prev.size()<<" H2dim "<<bs.size()<<" ext "<<end<<" distinct "<<next.size()<<"\n";
    }
    cerr<<"EXTENSIONS "<<total<<" distinct "<<next.size()<<"\n";
    prev=move(next);
  }
}
