// Self-contained exact enumeration of 2-groups by central C2 extensions.
// A2, 2026-12-13. No group classification library is needed.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cstdio>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Row=vector<uint64_t>;
using Poly=array<int64_t,8>;
static constexpr int MAXN=128;
static int pop(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
static int first(Mask m){assert(m);return (uint64_t)m?__builtin_ctzll((uint64_t)m):64+__builtin_ctzll((uint64_t)(m>>64));}
static Mask bit(int i){return Mask(1)<<i;}
static Mask full(int n){return n==128?~Mask(0):bit(n)-1;}
static uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
static int lg(int n){assert(n>0 && (n&(n-1))==0);return __builtin_ctz((unsigned)n);}
struct Group {
  int n;
  vector<uint8_t> m;
  vector<uint8_t> inv,ord;
  vector<uint64_t> key,fp;
  mutable vector<int> cached_gens;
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
    for(int x=0;x<n;x++) key[x]=(((int(ord[x])*129+cent[x])*129+sq[x])*129+fr[x]);
    // Isomorphism-invariant color refinement. A hash collision can only
    // admit an extra exact isomorphism test, never remove a genuine one.
    if(n>=128)for(int round=0;round<2;round++){
      vector<uint64_t> next(n);for(int x=0;x<n;x++){
        uint64_t h=mix(key[x]);for(int y=0;y<n;y++)h+=mix(key[y]+0x9e3779b97f4a7c15ULL*key[at(x,y)]);
        next[x]=h;
      }key.swap(next);
    }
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
  if(!G.cached_gens.empty())return G.cached_gens;
  map<uint64_t,int> count;for(uint64_t k:G.key)count[k]++;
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
  G.cached_gens=gs;return gs;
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
struct Cohomology { vector<Row> basis, cob; vector<int> free; };
static Cohomology cohomology(const Group& Q){
  int n=Q.n,v=(n-1)*(n-1),w=(v+63)/64;
  if(n==1)return {};
  auto id=[&](int a,int b){return a&&b?(a-1)*(n-1)+(b-1):-1;};
  vector<Row> rows(v);Row r(w);
  // Associativity need only be imposed when the third entry is a
  // generator. The cocycle equation for c and g implies the equation
  // for cg by substituting the equations at (ab,c,g),(b,c,g),(a,bc,g).
  vector<int> third;if(n>=64)third=choose_gens(Q);else for(int c=1;c<n;c++)third.push_back(c);
  for(int a=1;a<n;a++)for(int b=1;b<n;b++)for(int c:third){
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
  return {move(basis),move(cob),move(free)};
}
// A full automorphism is obtained by mapping a generating set and checking
// every right-multiplication edge, exactly as in the isomorphism search.
static vector<int> automorphism(const Group& Q,const vector<int>& gs,const vector<int>& ts){
  vector<int> mp(Q.n,-1),rev(Q.n,-1),q{0};mp[0]=rev[0]=0;
  for(size_t i=0;i<q.size();i++)for(size_t j=0;j<gs.size();j++){
    int a=Q.at(q[i],gs[j]),b=Q.at(mp[q[i]],ts[j]);
    if(mp[a]>=0){if(mp[a]!=b)return {};}
    else if(rev[b]>=0 || Q.key[a]!=Q.key[b])return {};
    else{mp[a]=b;rev[b]=a;q.push_back(a);}
  }
  assert((int)q.size()==Q.n);return mp;
}
// Pull back a cocycle by an automorphism and reduce its free coordinates
// modulo the echelon coboundaries. Return its H^2 coordinate bit mask.
static uint32_t pullback(const Group& Q,const Cohomology& H,const Row& c,const vector<int>& a){
  int n=Q.n,f=H.free.size();Row s((f+63)/64);uint32_t out=0;int t=0;
  for(int j=0;j<f;j++){
    int x=a[1+H.free[j]/(n-1)],y=a[1+H.free[j]%(n-1)];
    if(test(c,(x-1)*(n-1)+(y-1)))toggle(s,j);
  }
  for(int j=f-1;j>=0;j--)if(!H.cob[j].empty() && test(s,j))xorr(s,H.cob[j]);
  for(int j=0;j<f;j++)if(H.cob[j].empty()){
    if(test(s,j))out|=1u<<t;
    t++;
  }
  assert(t==(int)H.basis.size());return out;
}
// Orbit pruning using a subgroup of Aut(Q). Completeness needs only that
// every used map is a verified automorphism, not that they generate Aut(Q).
static vector<uint32_t> orbit_reps(const Group& Q,const Cohomology& H){
  int h=H.basis.size();assert(h<32);uint32_t end=1u<<h;
  if(h==0)return {0};
  auto gs=choose_gens(Q);set<vector<uint32_t>> mats;vector<uint32_t> id(h);for(int j=0;j<h;j++)id[j]=1u<<j;
  auto use=[&](const vector<int>& ts){
    auto a=automorphism(Q,gs,ts);if(a.empty())return;
    vector<uint32_t> m;for(auto& c:H.basis)m.push_back(pullback(Q,H,c,a));
    if(m!=id)mats.insert(move(m));
  };
  for(size_t i=0;i<gs.size();i++)for(int x=1;x<Q.n;x++)if(x!=gs[i] && Q.key[x]==Q.key[gs[i]]){
    auto ts=gs;ts[i]=x;use(ts);
  }
  for(size_t i=0;i<gs.size();i++)for(size_t j=0;j<i;j++)if(Q.key[gs[i]]==Q.key[gs[j]]){
    auto ts=gs;swap(ts[i],ts[j]);use(ts);
  }
  // Table-based matrix multiplication, one lookup per eight coordinates.
  int nb=(h+7)/8;using Tab=array<uint32_t,256>;
  vector<vector<Tab>> tabs;for(auto& m:mats){
    vector<Tab> v(nb);for(int i=0;i<nb;i++)for(int x=1;x<256;x++){
      int j=__builtin_ctz((unsigned)x),k=8*i+j;
      v[i][x]=v[i][x&(x-1)]^(k<h?m[k]:0u);
    }tabs.push_back(move(v));
  }
  vector<uint8_t> seen(end);vector<uint32_t> reps,q;
  for(uint32_t x=0;x<end;x++)if(!seen[x]){
    reps.push_back(x);q.clear();q.push_back(x);seen[x]=1;
    for(size_t j=0;j<q.size();j++)for(auto& v:tabs){
      uint32_t a=q[j],b=0;for(int k=0;k<nb;k++){b^=v[k][a&255];a>>=8;}
      assert(b<end);if(!seen[b]){seen[b]=1;q.push_back(b);}
    }
  }
  return reps;
}
static Group extend(const Group& Q,const Row& c){
  int n=Q.n,N=2*n;vector<uint8_t> m(N*N);
  for(int a=0;a<n;a++)for(int b=0;b<n;b++){
    int z=(a&&b)?test(c,(a-1)*(n-1)+(b-1)):0,ab=2*Q.at(a,b);
    for(int i=0;i<2;i++)for(int j=0;j<2;j++)m[(2*a+i)*N+2*b+j]=ab+(i^j^z);
  }
  return Group(N,move(m));
}
// Elementary abelian quotients: reduce central extensions to canonical
// quadratic forms. This avoids enumerating 2^(r(r+1)/2) equivalent forms.
static vector<Group> extend_elementary(const Group& Q){
  int n=Q.n,r=lg(n),v=(n-1)*(n-1);auto gs=choose_gens(Q);assert((int)gs.size()==r);
  vector<int> label(n);for(int x=0;x<n;x++){
    int a=0;for(int j=0;j<r;j++)if((x>>j)&1)a=Q.at(a,gs[j]);label[a]=x;
  }
  vector<Group> ret;
  for(int s=0;2*s<=r;s++)for(int t=0;t<3;t++){
    // t=0 split, t=1 nonsplit (only nonzero rank), t=2 nonzero
    // linear form on the radical (only nontrivial radical).
    if((t==1 && s==0)||(t==2 && 2*s==r))continue;
    Row c((v+63)/64);int diag=t==1?3:(t==2?1<<(2*s):0);
    for(int a=1;a<n;a++)for(int b=1;b<n;b++){
      int x=label[a],y=label[b],z=__builtin_parity(x&y&diag);
      for(int j=0;j<s;j++)z^=((x>>(2*j))&(y>>(2*j+1))&1);
      if(z)toggle(c,(a-1)*(n-1)+(b-1));
    }
    ret.push_back(extend(Q,c));
  }
  return ret;
}
struct Sub{Mask mask;vector<int> gens;Poly gen{};};
// Enumerate all subgroups by repeatedly adjoining a single element. One
// representative per right coset of the known subgroup is sufficient.
static vector<Sub> subgroups(const Group& G){
  vector<Sub> s{{1,{},{}}};set<Mask> seen{1};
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
  for(auto& u:s){
    // The Frattini subgroup of a finite 2-group is generated by its
    // squares. Quotienting gives an elementary abelian group, and
    // spanning tuples have precisely the Frattini-lift multiplicity.
    vector<int> sq;Mask ph=1;
    for(Mask t=u.mask;t;t&=t-1){int x=first(t),a=G.at(x,x);if(!(ph&bit(a))){sq.push_back(a);ph=closure(G,sq);}}
    int a=lg(pop(ph)),r=lg(pop(u.mask))-a;u.gen[a]=1;
    for(int j=0;j<r;j++){
      Poly p{};for(int k=0;k<8;k++)if(u.gen[k]){assert(k+1<8);p[k+1]+=u.gen[k];p[k]-=(1LL<<j)*u.gen[k];}
      u.gen=p;
    }
  }
  Poly sum{};for(auto& u:s)for(int k=0;k<8;k++)sum[k]+=u.gen[k];
  for(int k=0;k<8;k++)assert(sum[k]==(k==lg(G.n)?1:0));
  return s;
}
static bool class_two(const Group& G,const vector<int>& gens){
  for(size_t i=0;i<gens.size();i++)for(size_t j=0;j<i;j++){
    int c=G.comm(gens[i],gens[j]);for(int x:gens)if(G.at(x,c)!=G.at(c,x))return false;
  }
  return true;
}
static array<Poly,6> spectra(const Group& G){
  // e=2,...,7. All possible element orders divide 128.
  array<Poly,6> out{};
  auto gs=choose_gens(G);
  int maxord=*max_element(G.ord.begin(),G.ord.end());
  if(class_two(G,gs) && maxord<=4){for(auto& p:out)p[lg(G.n)]=1;return out;}
  // Direct subgroup count is independent of the normal-Klein analytic proof.
  auto ss=subgroups(G);
  for(auto& u:ss){if(!class_two(G,u.gens))continue;
    int o=1;for(Mask t=u.mask;t;t&=t-1)o=max(o,(int)G.ord[first(t)]);
    for(int e=2;e<=7;e++)if(o<=(1<<e))for(int k=0;k<8;k++)out[e-2][k]+=u.gen[k];
  }
  return out;
}
static string polystr(const Poly& p){string s;for(int i=0;i<8;i++)s+=(i?",":"")+to_string(p[i]);return s;}
static void save_groups(const string& path,int pos,const vector<Group>& gs){
  ofstream f(path+".tmp",ios::binary);assert(f);int k=gs.size();
  f.write((char*)&pos,sizeof(pos));f.write((char*)&k,sizeof(k));
  for(auto& g:gs){f.write((const char*)&g.n,sizeof(g.n));f.write((const char*)g.m.data(),g.m.size());}
  f.close();assert(f);assert(rename((path+".tmp").c_str(),path.c_str())==0);
}
static int load_groups(const string& path,vector<Group>& gs){
  ifstream f(path,ios::binary);if(!f)return 0;int pos,k;f.read((char*)&pos,sizeof(pos));f.read((char*)&k,sizeof(k));assert(f && k>=0);
  for(int j=0;j<k;j++){int n;f.read((char*)&n,sizeof(n));assert(n>0 && n<=MAXN);vector<uint8_t> a(n*n);f.read((char*)a.data(),a.size());assert(f);gs.emplace_back(n,move(a));}
  return pos;
}
static void merge(int argc,char** argv){
  assert(argc>=4);string dest=argv[2];vector<Group> out;map<vector<uint64_t>,vector<int>> buckets;
  load_groups(dest,out);for(size_t i=0;i<out.size();i++)buckets[out[i].fp].push_back(i);
  for(int j=3;j<argc;j++){
    vector<Group> gs;int pos=load_groups(argv[j],gs);assert(pos>0 && !gs.empty());
    for(auto& G:gs){auto& ids=buckets[G.fp];bool dup=false;
      for(int i:ids)if(iso(out[i],G)){dup=true;break;}
      if(!dup){ids.push_back(out.size());out.push_back(move(G));}
    }cerr<<argv[j]<<" pos "<<pos<<" merged "<<out.size()<<"\n";save_groups(dest,pos,out);
  }
  
  cerr<<"ORDER 128 groups "<<out.size()<<"\n";
}
int main(int argc,char** argv){
  if(argc>1 && string(argv[1])=="merge"){merge(argc,argv);return 0;}
  if(argc>1 && string(argv[1])=="spectra"){
    vector<Group> gs;load_groups(argv[2],gs);int start=argc>3?stoi(argv[3]):0,stop=argc>4?stoi(argv[4]):gs.size();
    for(int i=start;i<stop;i++){auto ps=spectra(gs[i]);cout<<gs[i].n<<" "<<i;for(auto& p:ps)cout<<" "<<polystr(p);cout<<"\n";cout.flush();}return 0;
  }
  int maxN=argc>1?stoi(argv[1]):128;assert(maxN<=128 && maxN>=1 && (maxN&(maxN-1))==0);
  string checkpoint=argc>2?argv[2]:"";int chunk=argc>3?stoi(argv[3]):MAXN*MAXN;
  vector<Group> prev;prev.emplace_back(1,vector<uint8_t>{0});
  for(int N=1;;N*=2){
    cerr<<"ORDER "<<N<<" groups "<<prev.size()<<"\n";
    for(size_t i=0;i<prev.size();i++){
      auto ps=spectra(prev[i]);
      cout<<N<<" "<<i;for(auto& p:ps)cout<<" "<<polystr(p);cout<<"\n";
    }
    cout.flush();if(N==maxN)break;
    vector<Group> next;map<vector<uint64_t>,vector<int>> buckets;uint64_t total=0;
    bool last=2*N==maxN && !checkpoint.empty();
    int start=last?load_groups(checkpoint,next):0;
    if(last && next.empty() && start==0 && argc>4)start=stoi(argv[4]);
    int stop=last && argc>5?stoi(argv[5]):prev.size();
    for(size_t i=0;i<next.size();i++)buckets[next[i].fp].push_back(i);
    for(size_t qi=start;qi<(size_t)stop;qi++){
      if(last && (int)qi>=start+chunk){cerr<<"CHECKPOINT "<<qi<<"/"<<prev.size()<<" distinct "<<next.size()<<"\n";return 0;}
      auto& Q=prev[qi];
      if(*max_element(Q.ord.begin(),Q.ord.end())<=2){
        auto reps=extend_elementary(Q);
        for(auto& G:reps){auto& ids=buckets[G.fp];bool dup=false;
          for(int i:ids)if(iso(next[i],G)){dup=true;break;}
          if(!dup){ids.push_back(next.size());next.push_back(move(G));}
        }
        total+=reps.size();cerr<<"  Q "<<qi<<"/"<<prev.size()<<" elementary canonical "<<reps.size()<<" distinct "<<next.size()<<"\n";
        if(last)save_groups(checkpoint,qi+1,next);
        continue;
      }
      auto H=cohomology(Q);auto& bs=H.basis;auto reps=orbit_reps(Q,H);
      for(uint32_t j:reps){
        Row c(((N-1)*(N-1)+63)/64);for(uint32_t a=j;a;a&=a-1)xorr(c,bs[__builtin_ctz(a)]);
        Group G=extend(Q,c);auto& ids=buckets[G.fp];bool dup=false;
        for(int i:ids)if(iso(next[i],G)){dup=true;break;}
        if(!dup){ids.push_back(next.size());next.push_back(move(G));}
      }
      total+=reps.size();
      cerr<<"  Q "<<qi<<"/"<<prev.size()<<" H2dim "<<bs.size()<<" reps "<<reps.size()<<" distinct "<<next.size()<<"\n";
      if(last)save_groups(checkpoint,qi+1,next);
    }
    if(last && stop!=(int)prev.size())return 0;
    if(last && argc>4 && stoi(argv[4])!=0)return 0;
    cerr<<"EXTENSIONS "<<total<<" distinct "<<next.size()<<"\n";
    prev=move(next);
  }
}
