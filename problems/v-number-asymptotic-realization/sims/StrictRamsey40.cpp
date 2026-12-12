// Exact all-field exclusion of strict-seed complements with alpha <= 3.
// g++ -O3 -std=c++17 StrictRamsey40.cpp -o /tmp/strict40 && /tmp/strict40
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using G=vector<unsigned>;using B=bitset<128>;using Ds=array<B,8>;
int pc(unsigned x){return __builtin_popcount(x);}int low(unsigned x){return __builtin_ctz(x);}unsigned full(int n){return (1u<<n)-1;}
vector<int> bits(unsigned s){vector<int> r;while(s){r.push_back(low(s));s&=s-1;}return r;}
int edgecount(const G&a,unsigned s){int z=0;for(int i:bits(s))z+=pc(a[i]&s);return z/2;}
bool indep(const G&a,unsigned s){for(int i:bits(s))if(a[i]&s)return false;return true;}
bool pairind(const G&a,unsigned s){for(int i:bits(s))if(s&~(a[i]|(1u<<i)))return true;return false;}
vector<unsigned> indep3(const G&a){vector<unsigned> r;int n=a.size();for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k){unsigned s=(1u<<i)|(1u<<j)|(1u<<k);if(indep(a,s))r.push_back(s);}return r;}
bool forest(const G&a,unsigned s){while(s){unsigned C=0,F=s&-s;while(F){C|=F;unsigned U=0;for(int i:bits(F))U|=a[i]&s;F=U&~C;}if(edgecount(a,C)!=pc(C)-1)return false;s&=~C;}return true;}
// All permutations, with degree-sorted ordering. This is a true canonical form.
G canon(const G&a){int n=a.size();vector<int> p(n);iota(p.begin(),p.end(),0);G best;bool init=false;do{bool ordered=true;for(int i=1;i<n;++i)if(pc(a[p[i-1]])>pc(a[p[i]])){ordered=false;break;}if(!ordered)continue;G b(n);for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(a[p[i]]>>p[j]&1u)b[i]|=1u<<j;if(!init||b<best){best=b;init=true;}}while(next_permutation(p.begin(),p.end()));return best;}
vector<vector<G>> ramsey34(){vector<vector<G>> R(10);R[0].push_back({});for(int n=0;n<9;++n){set<G> out;for(const G&a:R[n]){auto T=indep3(a);for(unsigned s=0;s<(1u<<n);++s){if(!indep(a,s))continue;bool ok=true;for(unsigned t:T)if(!(s&t)){ok=false;break;}if(!ok)continue;G b=a;b.push_back(s);for(int i:bits(s))b[i]|=1u<<n;out.insert(canon(b));}}R[n+1]=vector<G>(out.begin(),out.end());}return R;}
struct Stats{uint64_t roots=0,nodes=0,leaves=0,prunes=0;map<string,uint64_t> terminal;};
// Complete direct test.  Euler and common-neighbor forest are field-independent
// necessary consequences of injectivity of the triangle boundary.
string check(const G&a){int n=a.size();unsigned f=full(n);for(int i=0;i<n;++i){if(pc(a[i])<7||pc(a[i])>8)return "degree";for(int j=i+1;j<n;++j){unsigned C=a[i]&a[j];if(a[i]>>j&1u){if(pc(C)<2)return "codegree";if(!indep(a,C))return "K4";}else{if(!forest(a,C))return "pair_forest";for(int k=j+1;k<n;++k)if(!(a[i]>>k&1u)&&!(a[j]>>k&1u)){if(!pairind(a,C&a[k]))return "I3";for(int l=k+1;l<n;++l)if(!(a[i]>>l&1u)&&!(a[j]>>l&1u)&&!(a[k]>>l&1u))return "I4";}}}}
 int m=edgecount(a,f),t=0,c=0;for(auto u:a)t+=edgecount(a,u);assert(t%3==0);t/=3;unsigned S=f;while(S){++c;unsigned C=0,F=S&-S;while(F){C|=F;unsigned U=0;for(int i:bits(F))U|=a[i]&S;F=U&~C;}S&=~C;}if(t>m-n+c)return "Euler";return "survives";}
struct Solver{
 G L,X;int d=7,r,n;unsigned f=127;Stats&st;array<int,7>lo{},hi{};B contains[128];B comp[8][8][128];vector<unsigned> required;array<int,8> assign{};
 Solver(const G&l,const G&x,Stats&s):L(l),X(x),r(x.size()),n(r+8),st(s){assign.fill(-1);for(int t=0;t<128;++t)for(int u=0;u<128;++u)if((t&u)==t)contains[t].set(u);for(int i=0;i<7;++i){lo[i]=6-pc(L[i]);hi[i]=7-pc(L[i]);for(int j=i+1;j<7;++j)if(L[i]>>j&1u)required.push_back((1u<<i)|(1u<<j));}for(auto t:indep3(L)){unsigned C=127;for(int i:bits(t))C&=L[i];if(!pairind(L,C))required.push_back(t);}for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)for(int s=0;s<128;++s)for(int t=0;t<128;++t){bool ok;if(X[i]>>j&1u)ok=indep(L,s&t)&&pc(s&t)+pc(X[i]&X[j])>=2;else ok=pairind(L,s&t)&&!pairind(L,f&~(s|t));if(ok){comp[i][j][s].set(t);comp[j][i][t].set(s);}}}
 bool restrict_dom(B&x,const B&y,bool&changed){B z=x&y;if(z.none())return false;if(z!=x){x=z;changed=true;}return true;}
 bool propagate(Ds&dom){bool change=true;while(change){change=false;
  // Arc consistency for each pair of outside variables.
  for(int i=0;i<r;++i)for(int j=i+1;j<r;++j){B p,q;for(int s=0;s<128;++s)if(dom[i][s]&&(comp[i][j][s]&dom[j]).any()){p.set(s);q|=comp[i][j][s];}if(!restrict_dom(dom[i],p,change)||!restrict_dom(dom[j],q,change))return false;}
  // Exact degree intervals on each link vertex.
  for(int i=0;i<7;++i){B yes=contains[1<<i];int forced=0,possible=0;for(int j=0;j<r;++j){forced+=((dom[j]&~yes).none());possible+=((dom[j]&yes).any());}if(forced>hi[i]||possible<lo[i])return false;if(forced==hi[i])for(int j=0;j<r;++j)if((dom[j]&~yes).any()&&!restrict_dom(dom[j],~yes,change))return false;if(possible==lo[i])for(int j=0;j<r;++j)if((dom[j]&yes).any()&&!restrict_dom(dom[j],yes,change))return false;}
  // Every link edge has a second triangle, and each uncovered link triple
  // has an outside common neighbor.  Unit support forces a domain.
  for(auto t:required){int last=-1,k=0;for(int j=0;j<r;++j)if((dom[j]&contains[t]).any()){last=j;++k;}if(!k)return false;if(k==1&&!restrict_dom(dom[last],contains[t],change))return false;}
  // If a mask is fixed, use all codegree obligations on its cross edges.
  for(int i=0;i<r;++i)if(dom[i].count()==1){int s=0;while(!dom[i][s])++s;for(int a:bits(s)){int need=max(0,2-pc(L[a]&s)),possible=0;B yes=contains[1<<a];for(int j:bits(X[i]))possible+=(dom[j]&yes).any();if(possible<need)return false;if(possible==need)for(int j:bits(X[i]))if((dom[j]&yes).any()&&!restrict_dom(dom[j],yes,change))return false;}
   for(int j:bits(X[i]))if(dom[j].count()==1){int t=0;while(!dom[j][t])++t;for(int h:bits(X[i]&X[j]))for(int b:bits(s&t))if(!restrict_dom(dom[h],~contains[1<<b],change))return false;}
  }
 }
 // Optimistic I3 witness checks for triples with two link vertices and one
 // fixed outside mask, or one link vertex and two fixed outside masks.
 auto witness=[&](unsigned C,unsigned Y,unsigned requiredmask){if(pairind(L,C))return true;unsigned P=0;for(int j:bits(Y)){B poss=dom[j]&contains[requiredmask];if(poss.none())continue;P|=1u<<j;for(int c:bits(C))if((poss&~contains[1<<c]).any())return true;}return pairind(X,P);};
 for(int i=0;i<r;++i)if(dom[i].count()==1){int s=0;while(!dom[i][s])++s;for(int a=0;a<7;++a)if(!(s>>a&1))for(int b=a+1;b<7;++b)if(!(s>>b&1)&&!(L[a]>>b&1))if(!witness(s&L[a]&L[b],X[i],(1u<<a)|(1u<<b)))return false;
   for(int j=i+1;j<r;++j)if(!(X[i]>>j&1u)&&dom[j].count()==1){int t=0;while(!dom[j][t])++t;for(int a=0;a<7;++a)if(!((s|t)>>a&1))if(!witness(s&t&L[a],X[i]&X[j],1u<<a))return false;}
 }
 return true;}
 void dfs(Ds dom){++st.nodes;if(!propagate(dom)){++st.prunes;return;}int next=-1;size_t best=129;for(int i=0;i<r;++i)if(dom[i].count()>1&&dom[i].count()<best){best=dom[i].count();next=i;}
  if(next<0){++st.leaves;G A(n);A[0]=254;for(int j=0;j<r;++j){int s=0;while(!dom[j][s])++s;assign[j]=s;}for(int i=0;i<7;++i){A[1+i]=1|(L[i]<<1);for(int j=0;j<r;++j)if(assign[j]>>i&1)A[1+i]|=1u<<(8+j);}for(int j=0;j<r;++j)A[8+j]=(assign[j]<<1)|(X[j]<<8);auto status=check(A);++st.terminal[status];if(status=="survives"){cout<<"SURVIVOR";for(auto u:A)cout<<' '<<u;cout<<endl;}return;}
  for(int s=0;s<128;++s)if(dom[next][s]){Ds nd=dom;nd[next].reset();nd[next].set(s);dfs(nd);}
 }
 void run(){Ds dom;auto T=indep3(L);for(int i=0;i<r;++i){for(unsigned s=0;s<128;++s){if(pc(s)+pc(X[i])<7||pc(s)+pc(X[i])>8||!forest(L,s))continue;bool ok=true;for(unsigned t:T)if(!(s&t)){ok=false;break;}if(ok)dom[i].set(s);}if(dom[i].none())return;}++st.roots;dfs(dom);}
};
int main(int argc,char**argv){auto R=ramsey34();cout<<"Ramsey34 counts";for(int n=0;n<=9;++n)cout<<' '<<R[n].size();cout<<endl;assert(R[9].empty());cout<<"R8 edge counts";for(auto a:R[8]){int e=edgecount(a,255);cout<<' '<<e;assert(e>=10);}cout<<endl;vector<G> Ls;for(auto a:R[7])if(all_of(a.begin(),a.end(),[](auto u){return pc(u)>=2;}))Ls.push_back(a);cout<<"link types "<<Ls.size()<<endl;for(int n=11;n<=16;++n){if(argc>1&&n!=stoi(argv[1]))continue;Stats st;for(auto L:Ls)for(auto a:R[n-8]){for(int j=0;j<n-8;++j)a[j]^=full(n-8)^(1u<<j);Solver(L,a,st).run();}cout<<n<<" outside types "<<R[n-8].size()<<" roots "<<st.roots<<" nodes "<<st.nodes<<" prunes "<<st.prunes<<" leaves "<<st.leaves;for(auto [k,v]:st.terminal)cout<<' '<<k<<'='<<v;cout<<endl;if(st.terminal["survives"])return 1;}return 0;}
