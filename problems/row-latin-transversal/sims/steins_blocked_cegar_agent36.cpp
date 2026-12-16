// Exact sound witness-refinement CNF for dominant-row transversals.
// Link with the CaDiCaL C API (IPASIR). Generates a final DIMACS formula.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <sstream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
#ifdef REPLAY_ONLY
void* ipasir_init(){return nullptr;}void ipasir_release(void*){}void ipasir_add(void*,int){}int ipasir_solve(void*){throw runtime_error("replay-only build");}int ipasir_val(void*,int){throw runtime_error("replay-only build");}const char* ipasir_signature(){return "replay-only";}
#else
extern "C" {void* ipasir_init();void ipasir_release(void*);void ipasir_add(void*,int);int ipasir_solve(void*);int ipasir_val(void*,int);const char* ipasir_signature();}
#endif
struct Edge{int c,x,y;auto operator<=>(const Edge&)const=default;};
using Pattern=vector<Edge>;
struct Gen {
 int n,k,f,r,limit,all,fm,sm; vector<int> g;
 vector<vector<uint32_t>> allowed;
 void *solver=ipasir_init();FILE *out,*wlog;uint64_t clauses=0;
 set<Pattern> used_patterns;
 vector<vector<int>> p;
 int var(int c,int x,int y)const{return 1+(c*n+x)*n+y;}
 bool known(Edge e)const{return e.c>=r && e.x==e.c-r && e.y==g[e.c-r];}
 void clause(const vector<int>& a){for(int i:a){fprintf(out,"%d ",i);ipasir_add(solver,i);}fputs("0\n",out);ipasir_add(solver,0);++clauses;}
 void neg(const vector<int>& a){for(int i:a){fprintf(out,"-%d ",i);ipasir_add(solver,-i);}fputs("0\n",out);ipasir_add(solver,0);++clauses;}
 Gen(int n,int k,int f,string type,int limit,string path):n(n),k(k),f(f),r(k-f),limit(limit),all((1<<n)-1),fm((1<<f)-1),sm(all^fm),g(f),allowed(k,vector<uint32_t>(n,all)),p(k,vector<int>(n,-1)) {
   int s=0; for(char c:type){int l=c-'0';if(l<1||s+l>f)throw runtime_error("bad cycle type");for(int j=0;j<l;++j)g[s+j]=s+(j+1)%l;s+=l;}if(s!=f)throw runtime_error("bad cycle type");
   out=fopen(path.c_str(),"w+");wlog=fopen((path+".patterns").c_str(),"w");if(!out||!wlog)throw runtime_error("file");fprintf(out,"p cnf %d %020d\n",k*n*n,0);
 }
 ~Gen(){ipasir_release(solver);}
 void unit_forbid(int c,int x,int y){if(allowed[c][x]>>y&1){allowed[c][x]&=~(1u<<y);clause({-var(c,x,y)});}}
 void unit_force(int c,int x,int y){if(!(allowed[c][x]>>y&1))throw runtime_error("contradictory fixed arc");clause({var(c,x,y)});for(int a=0;a<n;++a)for(int b=0;b<n;++b)if((a==x)!=(b==y))unit_forbid(c,a,b);}
 void base(){
  for(int i=0;i<f;++i)unit_force(r+i,i,g[i]);
  // Maximum-cardinality rainbow cycle packing: no residual cycle in S.
  for(int c=0;c<r;++c)for(int x=f;x<n;++x)unit_forbid(c,x,x);
  bool tight=n==f*(r+1);
  int deficit=f*(r+1)-n;
  if(deficit<0)throw runtime_error("blocked packing violates union bound");
  if(tight){
    for(int c=0;c<r;++c)for(int x=0;x<f;++x)for(int y=0;y<f;++y)unit_forbid(c,x,y);
    // Safe relabeling of S, fixing F: first residual image P(F) = f,...,2f-1.
    for(int i=0;i<f;++i)unit_force(0,i,f+i);
  }else{
    // In a full residual order, the total excess of F-hits above one is
    // deficit. Adjacent pairs of F-hits are at most that excess. Hence
    // sum_c |P_c(F) intersect F| <= deficit. Choose a residual color with
    // at most floor(deficit/r) such returns as color zero.
    int b=deficit/r;
    if(b==0){for(int x=0;x<f;++x)for(int y=0;y<f;++y)unit_forbid(0,x,y);for(int i=0;i<f;++i)unit_force(0,i,f+i);}
    else{
      // Relabel S so that the images in S of F tails in increasing order
      // are the initial consecutive labels in S. At most b tails return.
      for(int x=0;x<f;++x)for(int y=f;y<n;++y)if(y-f>x||y-f<max(0,x-b))unit_forbid(0,x,y);
      for(int x=0;x<f;++x)for(int y=f;y<n;++y)if(allowed[0][x]>>y&1)for(int z=f;z<y;++z){vector<int>a{-var(0,x,y)};for(int u=0;u<x;++u)if(allowed[0][u]>>z&1)a.push_back(var(0,u,z));clause(a);}
    }
    auto budget=[&](int nc,int bound){vector<int> v,a;for(int c=0;c<nc;++c)for(int x=0;x<f;++x)for(int y=0;y<f;++y)if(allowed[c][x]>>y&1)v.push_back(var(c,x,y));auto rec=[&](auto&&self,size_t j,int need)->void{if(!need){neg(a);return;}for(size_t i=j;i+need<=v.size();++i){a.push_back(v[i]);self(self,i+1,need-1);a.pop_back();}};rec(rec,0,bound+1);};
    if(b>0)budget(1,b);
    budget(r,deficit);
  }
  for(int c=0;c<k;++c){
    for(int x=0;x<n;++x){vector<int>a;for(int y=0;y<n;++y)if(allowed[c][x]>>y&1)a.push_back(var(c,x,y));clause(a);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<i;++j)clause({-a[i],-a[j]});}
    for(int y=0;y<n;++y){vector<int>a;for(int x=0;x<n;++x)if(allowed[c][x]>>y&1)a.push_back(var(c,x,y));clause(a);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<i;++j)clause({-a[i],-a[j]});}
  }
  // For the smaller packed sets at n<=10, enumerate every (f+1)-arc
  // rainbow cycle packing. This is a finite strengthening of maximality.
  if(n<=10&&f<=3){
    for(int mask=0;mask<=all;++mask)if(popcount((unsigned)mask)==f+1){
      vector<int> v,w,a;for(int x=0;x<n;++x)if(mask>>x&1)v.push_back(x);w=v;
      do{auto rec=[&](auto&&self,int d,int used)->void{if(d==(int)v.size()){neg(a);return;}for(int c=0;c<k;++c)if(!(used>>c&1)&&(allowed[c][v[d]]>>w[d]&1)){a.push_back(var(c,v[d],w[d]));self(self,d+1,used|1<<c);a.pop_back();}};rec(rec,0,0);}while(next_permutation(w.begin(),w.end()));
    }
  }
  // No full residual walk in S; no residual cycle in S; at equality no
  // nonempty distinct-color word of length <=r from F back into F.
  vector<int> a;
  for(int start=f;start<n;++start){
   auto rec=[&](auto&&self,int cur,int used)->void{
      if((int)a.size()==r){neg(a);return;}
      for(int c=0;c<r;++c)if(!(used>>c&1))for(uint32_t m=allowed[c][cur]&sm;m;m&=m-1){int y=countr_zero(m);a.push_back(var(c,cur,y));if(y==start)neg(a);else self(self,y,used|1<<c);a.pop_back();}
   };rec(rec,start,0);
  }
  if(tight)for(int start=0;start<f;++start){
   auto rec=[&](auto&&self,int cur,int used)->void{
      if((int)a.size()==r)return;
      for(int c=0;c<r;++c)if(!(used>>c&1))for(uint32_t m=allowed[c][cur];m;m&=m-1){int y=countr_zero(m);a.push_back(var(c,cur,y));if(y<f)neg(a);else self(self,y,used|1<<c);a.pop_back();}
   };rec(rec,start,0);
  }
 }
 void matchings(int free){
  int t=0,h=0;vector<int> colors,a;
  for(int c=0;c<r;++c)colors.push_back(c);
  for(int i=0;i<f;++i)if(free>>i&1)colors.push_back(r+i);else {t|=1<<i;h|=1<<g[i];}
  auto rec=[&](auto&&self,int d,int tm,int hm)->void{
    int support=tm|hm;
    if(popcount((unsigned)support)>k+1)return;
    if(d==(int)colors.size()){neg(a);return;}
    int c=colors[d],maxnew=k+1-popcount((unsigned)support);
    uint32_t tails=(maxnew?all:support)&~tm;
    if(c>=r)tails&=~(1<<(c-r)); // changed packed arc (known arc handled by fewer free colors)
    for(uint32_t u=tails;u;u&=u-1){int x=countr_zero(u);int newv=support|1<<x;uint32_t heads=(maxnew>(int)!(support>>x&1)?all:newv)&~hm&allowed[c][x];
      for(uint32_t m=heads;m;m&=m-1){int y=countr_zero(m);a.push_back(var(c,x,y));self(self,d+1,tm|1<<x,hm|1<<y);a.pop_back();}
    }
  };rec(rec,0,t,h);
 }
 // Verify a complete witness BEFORE adding any orbit. An omitted packed arc
 // may be reinserted only for a full matching, never for a cycle-pack witness.
 void verify(Pattern a,char kind)const{
   if(kind=='M')for(int i=0;i<f;++i)if(none_of(a.begin(),a.end(),[&](Edge e){return e.c==r+i;}))a.push_back({r+i,i,g[i]});
   unsigned cm=0,tm=0,hm=0;
   for(auto [c,x,y]:a){if(c<0||c>=k||x<0||x>=n||y<0||y>=n||cm>>c&1||tm>>x&1||hm>>y&1)throw runtime_error("invalid witness");cm|=1<<c;tm|=1<<x;hm|=1<<y;}
   if(kind=='M'){if((int)a.size()!=k||popcount(tm|hm)>k+1)throw runtime_error("invalid full matching witness");}
   else if(kind=='C'){if((int)a.size()<=f||tm!=hm)throw runtime_error("invalid larger cycle packing");}
   else throw runtime_error("invalid witness kind");
 }
 Pattern canon(Pattern a)const{
    sort(a.begin(),a.end());vector<int> b(n,-1);int next=f;
    for(auto &e:a)for(int *x:{&e.x,&e.y})if(*x>=f){if(b[*x]<0)b[*x]=next++;*x=b[*x];}
    return a;
 }
 int noutside(const Pattern&a)const{int v=0;for(auto e:a)v|=(1<<e.x)|(1<<e.y);return popcount((unsigned)(v&sm));}
 // Every injective relabeling of the outside vertices preserves witness
 // validity and all frozen packed arcs. Clauses impossible under unit
 // restrictions may be skipped. Known packed arcs are omitted in the clause.
 uint64_t orbit(Pattern a,char kind){
    a=canon(a);if(used_patterns.count(a))return 0;verify(a,kind);used_patterns.insert(a);
    fprintf(wlog,"%c",kind);for(auto e:a)fprintf(wlog," %d,%d,%d",e.c,e.x,e.y);fputc('\n',wlog);fflush(wlog);
    int s=noutside(a);vector<int> map(n,-1);for(int i=0;i<f;++i)map[i]=i;uint64_t old=clauses;vector<int> v;
    auto rec=[&](auto&&self,int j,int used)->void{
      // Fail early if any fully instantiated arc violates a unit restriction.
      for(auto e:a)if(map[e.x]>=0&&map[e.y]>=0&&!(allowed[e.c][map[e.x]]>>map[e.y]&1))return;
      if(j==s){v.clear();for(auto e:a){Edge d{e.c,map[e.x],map[e.y]};if(!known(d))v.push_back(var(d.c,d.x,d.y));}neg(v);return;}
      for(unsigned m=sm&~used;m;m&=m-1){int x=countr_zero(m);map[f+j]=x;self(self,j+1,used|1<<x);map[f+j]=-1;}
    };rec(rec,0,0);return clauses-old;
 }
 bool model(){
    int code=ipasir_solve(solver);if(code==20)return false;if(code!=10)throw runtime_error("solver did not decide");
    for(int c=0;c<k;++c){int h=0;for(int x=0;x<n;++x){int y0=-1;for(int y=0;y<n;++y)if(ipasir_val(solver,var(c,x,y))>0){if(y0!=-1)throw runtime_error("nonfunctional model");y0=y;}if(y0<0||h>>y0&1||!(allowed[c][x]>>y0&1))throw runtime_error("nonpermutation model");p[c][x]=y0;h|=1<<y0;}}
    return true;
 }
 struct Candidate{int s,m;char kind;Pattern a;auto operator<=>(const Candidate&)const=default;};
 // Keep the most economical few structural witnesses, not every model leaf.
 set<Candidate> candidates;
 void consider(Pattern a,char kind,int cap){
   verify(a,kind);a=canon(a);if(used_patterns.count(a))throw runtime_error("model violates previously imposed orbit");
   int m=0;for(auto e:a)m+=!known(e);Candidate c{noutside(a),m,kind,a};
   candidates.insert(move(c));if((int)candidates.size()>cap)candidates.erase(prev(candidates.end()));
 }
 void find_matching(int cap){
   Pattern a;
   auto rec=[&](auto&&self,int c,int tm,int hm)->void{
      if(popcount((unsigned)(tm|hm))>k+1)return;
      if(c==k){consider(a,'M',cap);return;}
      for(int x=0;x<n;++x){int y=p[c][x];if(tm>>x&1||hm>>y&1)continue;a.push_back({c,x,y});self(self,c+1,tm|1<<x,hm|1<<y);a.pop_back();}
   };rec(rec,0,0,0);
 }
 // Enumerate all simple rainbow cycles. Combine vertex- and tag-disjoint
 // cycles until more than f arcs are covered. Each such witness is sound.
 struct Cycle{int cm,vm;Pattern a;};
 void find_cycles(int cap){
   vector<Cycle> cycles;Pattern a;
   for(int start=0;start<n;++start){
    auto rec=[&](auto&&self,int cur,int cm,int vm)->void{
       for(int c=0;c<k;++c)if(!(cm>>c&1)){
          int y=p[c][cur];if(y<start)continue;
          a.push_back({c,cur,y});if(y==start)cycles.push_back({cm|1<<c,vm,a});else if(!(vm>>y&1))self(self,y,cm|1<<c,vm|1<<y);a.pop_back();
       }
    };rec(rec,start,0,1<<start);
   }
   // This is a witness search, not a proof premise. We may stop once enough
   // small candidates found; every added clause still has a direct witness.
   sort(cycles.begin(),cycles.end(),[](auto const&a,auto const&b){return a.a.size()>b.a.size();});
   uint64_t steps=0;
   auto combine=[&](auto&&self,size_t first,int cm,int vm)->void{
      if(popcount((unsigned)cm)>f){consider(a,'C',cap);return;}
      if(++steps>1000000)return;
      for(size_t j=first;j<cycles.size();++j){auto &c=cycles[j];if(c.cm&cm||c.vm&vm)continue;size_t old=a.size();a.insert(a.end(),c.a.begin(),c.a.end());self(self,j+1,cm|c.cm,vm|c.vm);a.resize(old);if(steps>1000000)return;}
   };combine(combine,0,0,0);
 }
 void print_model(){for(int c=0;c<k;++c){for(int x:p[c])cerr<<x<<' ';cerr<<'\n';}}
 void finish(){fseek(out,0,SEEK_SET);fprintf(out,"p cnf %d %020llu\n",k*n*n,(unsigned long long)clauses);fclose(out);fclose(wlog);cout<<"clauses="<<clauses<<" vars="<<k*n*n<<" patterns="<<used_patterns.size()<<endl;}
 bool run(int cap,int maxiter){
    auto start=chrono::steady_clock::now();base();cerr<<"base="<<clauses<<" "<<ipasir_signature()<<endl;
    for(int m=0;m<(1<<f);++m)if(popcount((unsigned)m)<=limit){matchings(m);cerr<<"free="<<m<<" cumulative="<<clauses<<endl;}
    for(int i=0;i<maxiter;++i){
      if(!model()){cout<<"UNSAT after "<<i<<" models"<<endl;return true;}
      candidates.clear();find_cycles(cap);find_matching(cap);
      if(candidates.empty()){cerr<<"POSSIBLE COUNTEREXAMPLE (no direct matching or larger packing found)\n";print_model();return false;}
      uint64_t old=clauses;size_t np=used_patterns.size();
      vector<vector<int>> autos;vector<int> h(f);iota(h.begin(),h.end(),0);
      do{bool ok=true;for(int j=0;j<f;++j)if(h[g[j]]!=g[h[j]])ok=false;if(ok)autos.push_back(h);if(n>10)break;}while(next_permutation(h.begin(),h.end()));
      for(auto const&c:candidates){
        // Residual colors are interchangeable, even though first-color
        // symmetry was used to restrict this specific formula. An
        // automorphism of g simultaneously renames the packed vertices
        // and their tail-tagged colors.
        vector<int> perm(r);iota(perm.begin(),perm.end(),0);
        do{for(auto const&h:autos){Pattern a=c.a;for(auto &e:a){if(e.c<r)e.c=perm[e.c];else e.c=r+h[e.c-r];if(e.x<f)e.x=h[e.x];if(e.y<f)e.y=h[e.y];}orbit(a,c.kind);}}while(next_permutation(perm.begin(),perm.end()));
      }
      if(clauses==old)throw runtime_error("no separating clause added");
      if(i<10||i%10==9)cerr<<"model="<<i+1<<" newpatterns="<<used_patterns.size()-np<<" newclauses="<<clauses-old<<" total="<<clauses<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
      fflush(out);
    }
    cerr<<"ITERATION LIMIT (not a proof)\n";return false;
 }
};
int main(int argc,char**argv){try{
 if(argc==9&&string(argv[1])=="replay"){
   Gen g(atoi(argv[2]),atoi(argv[3]),atoi(argv[4]),argv[5],atoi(argv[6]),argv[8]);g.base();
   for(int m=0;m<(1<<g.f);++m)if(popcount((unsigned)m)<=g.limit)g.matchings(m);
   ifstream in(argv[7]);if(!in)throw runtime_error("cannot open patterns");string line;uint64_t count=0;
   while(getline(in,line)){istringstream ss(line);char kind;ss>>kind;Pattern a;string t;while(ss>>t){Edge e;char c1,c2;istringstream ts(t);if(!(ts>>e.c>>c1>>e.x>>c2>>e.y)||c1!=','||c2!=','||ts.peek()!=EOF)throw runtime_error("bad pattern token");a.push_back(e);}g.verify(a,kind);g.orbit(a,kind);++count;}
   if(count!=g.used_patterns.size())throw runtime_error("duplicate pattern");
   g.finish();return 0;
 }
 if(argc!=9){cerr<<"usage: blocked_cegar n k f cycle_type initial_free orbit_patterns_per_model max_models output.cnf\n       blocked_cegar replay n k f cycle_type initial_free patterns output.cnf\n";return 1;}
 Gen g(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),argv[4],atoi(argv[5]),argv[8]);bool solved=g.run(atoi(argv[6]),atoi(argv[7]));g.finish();return solved?0:2;
 }catch(exception const&e){cerr<<e.what()<<endl;return 1;}}
