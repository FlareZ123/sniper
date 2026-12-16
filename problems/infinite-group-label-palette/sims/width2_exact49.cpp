// Exact bounded-degree width-two closure, independently implemented from A14's grammar.
// g++ -std=c++17 -O3 -Wall -Wextra -Werror -DCAP=6 width2_exact49.cpp -o check
// Assertions enabled. CAP selects the theorem, never a graph-order bound.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <numeric>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
#ifndef CAP
#define CAP 6
#endif
constexpr int D=CAP;
constexpr int choose2(int n){return n*(n-1)/2;}
constexpr int choose3(int n){return n*(n-1)*(n-2)/6;}
constexpr int maxstates(){int v=0;for(int h=0;h<=D;h++){int z=choose2(h+2)*choose3(D-h+3);if(z>v)v=z;}return v;}
constexpr int N=maxstates(),W=(N+63)/64;
using V=array<int,3>;
int deg(V p){return p[0]+p[1]+p[2];}
V vplus(V p,V q){for(int c=0;c<3;c++)p[c]+=q[c];return p;}
V vminus(V p,V q){for(int c=0;c<3;c++)p[c]-=q[c];return p;}
bool le(V p,V q){for(int c=0;c<3;c++)if(p[c]>q[c])return false;return true;}
bool primitive(V p,V q){auto v=vminus(p,q);return gcd(gcd(abs(v[0]),abs(v[1])),abs(v[2]))==1;}
int vcode(V p){return (p[0]*(D+1)+p[1])*(D+1)+p[2];}
struct Bits{
 array<uint64_t,W>b{};
 void set(int j){b[j/64]|=1ULL<<(j%64);}
 bool get(int j)const{return b[j/64]>>(j%64)&1;}
 bool any()const{for(auto v:b)if(v)return true;return false;}
 bool sub(const Bits&o)const{for(int j=0;j<W;j++)if(b[j]&~o.b[j])return false;return true;}
 bool intersect(const Bits&o)const{for(int j=0;j<W;j++)if(b[j]&o.b[j])return true;return false;}
 bool operator==(const Bits&o)const{return b==o.b;}
 void merge(const Bits&o){for(int j=0;j<W;j++)b[j]|=o.b[j];}
 int count()const{int n=0;for(auto v:b)n+=__builtin_popcountll(v);return n;}
 template<class F> void each(F f)const{for(int j=0;j<W;j++)for(uint64_t v=b[j];v;v&=v-1)f(j*64+__builtin_ctzll(v));}
};
using Mat=vector<Bits>;
struct State{int t;V p;};
vector<V>targets,parts[D+1];vector<State>S[D+1];
vector<vector<int>>groups[D+1],sid[D+1];
using PairList=vector<vector<pair<int,int>>>;
PairList sums[D+1][D+1],junctions[D+1][D+1][D+1];
vector<int> completions[D+1][D+1];
int findstate(int h,int t,V p){if(!le({0,0,0},p)||!le(p,targets[t])||deg(p)!=h)return -1;return sid[h][t][vcode(p)];}
void prepare(){for(int h=0;h<=D;h++)for(int x=0;x<=h;x++)for(int y=0;y<=h-x;y++){V p{x,y,h-x-y};targets.push_back(p);parts[h].push_back(p);}
 for(int h=0;h<=D;h++){groups[h].resize(targets.size());sid[h].assign(targets.size(),vector<int>((D+1)*(D+1)*(D+1),-1));for(int t=0;t<(int)targets.size();t++)for(auto p:parts[h])if(le(p,targets[t])){int i=S[h].size();groups[h][t].push_back(i);sid[h][t][vcode(p)]=i;S[h].push_back({t,p});}}
 for(int h=0;h<=D;h++)for(int k=0;h+k<=D;k++){
  sums[h][k].resize(S[h].size());completions[h][k].assign(S[h].size(),-1);
  for(int i=0;i<(int)S[h].size();i++){auto[t,p]=S[h][i];if(deg(targets[t])==h+k)completions[h][k][i]=findstate(k,t,vminus(targets[t],p));for(int j:groups[k][t]){int z=findstate(h+k,t,vplus(p,S[k][j].p));if(z>=0)sums[h][k][i].push_back({j,z});}}
  for(int l=0;h+k+l<=D;l++){auto&J=junctions[h][k][l];J.resize(S[h].size());for(int i=0;i<(int)S[h].size();i++){auto[t,p]=S[h][i];if(deg(targets[t])!=h+k+l)continue;for(int j:groups[k][t]){int z=findstate(l,t,vminus(targets[t],vplus(p,S[k][j].p)));if(z>=0)J[i].push_back({j,z});}}}
 }
 printf("CAP %d targets %zu states",D,targets.size());for(auto&s:S)printf(" %zu",s.size());puts("");
}
Bits sumroot(int h,int k,const Bits&a,const Bits&b){Bits out;a.each([&](int i){for(auto[j,z]:sums[h][k][i])if(b.get(j))out.set(z);});return out;}
Bits finish(int h,int k,const Bits&b){Bits out;for(int i=0;i<(int)S[h].size();i++){int j=completions[h][k][i];if(j>=0&&b.get(j))out.set(i);}return out;}
bool accept(int h,const Bits&a){return finish(0,h,a).any();}
Mat direct(){Mat a(S[1].size());for(int i=0;i<(int)S[1].size();i++)for(int j=0;j<(int)S[1].size();j++)if(S[1][i].p==S[1][j].p&&primitive(targets[S[1][i].t],targets[S[1][j].t]))a[i].set(j);return a;}
Mat reverse(const Mat&a,int k){Mat z(S[k].size());for(int i=0;i<(int)a.size();i++)a[i].each([&](int j){z[j].set(i);});return z;}
Bits close(int k,const Mat&a,int l,const Bits&b){auto f=finish(k,l,b);Bits z;for(int i=0;i<(int)a.size();i++)if(a[i].intersect(f))z.set(i);return z;}
Mat series(int k,const Mat&a,int l,int m,const Mat&b,int f,const Bits&root){Mat J(S[k].size());for(int i=0;i<(int)S[k].size();i++)for(auto[j,z]:junctions[k][l][f][i])if(root.get(z))J[i].merge(b[j]);Mat z(a.size());for(int i=0;i<(int)a.size();i++)a[i].each([&](int j){z[i].merge(J[j]);});(void)m;return z;}
Mat parallel(int h,int k,const Mat&a,int l,int m,const Mat&b){Mat z(S[h+l].size());for(int i=0;i<(int)a.size();i++)if(a[i].any())for(auto[j,w]:sums[h][l][i])if(b[j].any())z[w].merge(sumroot(k,m,a[i],b[j]));return z;}
bool sub(const Mat&a,const Mat&b){assert(a.size()==b.size());for(int i=0;i<(int)a.size();i++)if(!a[i].sub(b[i]))return false;return true;}
int count(const Mat&a){int n=0;for(auto&b:a)n+=b.count();return n;}
struct Proof{string op;vector<shared_ptr<Proof>>args;};
using Pr=shared_ptr<Proof>;
Pr expr(string op,initializer_list<Pr>args={}){return make_shared<Proof>(Proof{op,args});}
void show(const Pr&e){printf("%s",e->op.c_str());if(!e->args.empty()){printf("(");bool first=true;for(auto&p:e->args){if(!first)printf(",");first=false;show(p);}printf(")");}}
struct RE{int id,h,s,n;Bits a;Pr e;};struct NE{int id,h,k,t,n;Mat a;Pr e;};
using RP=shared_ptr<RE>;using NP=shared_ptr<NE>;
vector<RP>R[D+1][3],B[D+1][3];vector<NP>F[2][D+1][D+1];NP base;int nextid=1;
bool addroot(bool attach,int h,int s,const Bits&a,Pr e){if(!attach&&s==2&&!accept(h,a)){printf("EXACT REJECT h=%d expr=",h);show(e);puts("");exit(2);}auto&v=(attach?B:R)[h][s];int n=a.count();for(auto&x:v)if(x->n<=n&&x->a.sub(a))return false;v.erase(remove_if(v.begin(),v.end(),[&](const RP&x){return n<=x->n&&a.sub(x->a);}),v.end());v.push_back(make_shared<RE>(RE{nextid++,h,s,n,a,e}));return true;}
bool addnet(int t,int h,int k,Mat a,Pr e){auto&v=F[t][h][k];int n=count(a);for(auto&x:v)if(x->n<=n&&sub(x->a,a))return false;v.erase(remove_if(v.begin(),v.end(),[&](const NP&x){return n<=x->n&&sub(a,x->a);}),v.end());v.push_back(make_shared<NE>(NE{nextid++,h,k,t,n,move(a),e}));return true;}
bool coverroot(bool attach,int h,int s,const Bits&a){auto&v=(attach?B:R)[h][s];return any_of(v.begin(),v.end(),[&](const RP&x){return x->a.sub(a);});}
bool covernet(int t,int h,int k,const Mat&a){auto&v=F[t][h][k];return any_of(v.begin(),v.end(),[&](const NP&x){return sub(x->a,a);});}
struct Key{int a,b,c;bool operator==(const Key&o)const{return a==o.a&&b==o.b&&c==o.c;}};
struct KH{size_t operator()(const Key&k)const{uint64_t x=(uint64_t)k.a*0x9e3779b97f4a7c15ULL+(uint64_t)k.b*0x94d049bb133111ebULL+(uint64_t)k.c*0xbf58476d1ce4e5b9ULL;return x^(x>>31);}};
unordered_set<Key,KH> seen[6];
struct All{vector<RP>r,b;vector<NP>n,p,a;};
All collect(){All v;for(int h=0;h<=D;h++)for(int s=0;s<3;s++){v.r.insert(v.r.end(),R[h][s].begin(),R[h][s].end());v.b.insert(v.b.end(),B[h][s].begin(),B[h][s].end());}for(int h=1;h<=D;h++)for(int k=1;k<=D;k++){v.n.insert(v.n.end(),F[0][h][k].begin(),F[0][h][k].end());v.p.insert(v.p.end(),F[1][h][k].begin(),F[1][h][k].end());}v.a.push_back(base);v.a.insert(v.a.end(),v.n.begin(),v.n.end());v.a.insert(v.a.end(),v.p.begin(),v.p.end());return v;}
// Discovery may retain only minimal representatives; replay checks all final obligations.
bool round(bool verify){auto v=collect();bool ch=false;long long cnt[7]{};auto test=[&](int op,int a,int b=0,int c=0){if(!verify&&!seen[op].insert({a,b,c}).second)return false;cnt[op]++;return true;};
 for(auto&a:v.r)if(a->s==2){assert(accept(a->h,a->a));cnt[6]++;}
 for(auto&a:v.r)for(auto&b:v.b)if(a->h+b->h<=D&&test(0,a->id,b->id)){int h=a->h+b->h,s=min(2,a->s+b->s);auto z=sumroot(a->h,b->h,a->a,b->a);if(verify)assert(coverroot(false,h,s,z));else ch|=addroot(false,h,s,z,expr("sum",{a->e,b->e}));}
 for(auto&a:v.a)for(auto&b:v.r)if(a->k+b->h<=D&&test(1,a->id,b->id)){int s=a->t==2&&b->s==0?1:2;auto z=close(a->k,a->a,b->h,b->a);if(verify)assert(coverroot(true,a->h,s,z));else ch|=addroot(true,a->h,s,z,expr("close",{a->e,b->e}));}
 for(auto&a:v.a)if(a->t!=2&&test(2,a->id)){auto z=reverse(a->a,a->k);if(verify)assert(covernet(a->t,a->k,a->h,z));else ch|=addnet(a->t,a->k,a->h,move(z),expr("rev",{a->e}));}
 for(auto&a:v.a)for(auto&b:v.n)if(a->h+b->h<=D&&a->k+b->k<=D&&test(a->t==0?3:4,a->id,b->id)){int t=a->t==0?0:1,h=a->h+b->h,k=a->k+b->k;auto z=parallel(a->h,a->k,a->a,b->h,b->k,b->a);if(verify)assert(covernet(t,h,k,z));else ch|=addnet(t,h,k,move(z),expr("par",{a->e,b->e}));}
 for(auto&a:v.a)for(auto&b:v.a)if(a->k+b->h<=D)for(auto&r:v.r)if(a->k+b->h+r->h<=D&&test(5,a->id,b->id,r->id)){auto z=series(a->k,a->a,b->h,b->k,b->a,r->h,r->a);if(verify)assert(covernet(0,a->h,b->k,z));else ch|=addnet(0,a->h,b->k,move(z),expr("ser",{a->e,r->e,b->e}));}
 printf("%s R/B/N/P %zu/%zu/%zu/%zu obligations",verify?"PASS":"ROUND",v.r.size(),v.b.size(),v.n.size(),v.p.size());for(auto n:cnt)printf(" %lld",n);printf(" total %lld\n",accumulate(cnt,cnt+7,0LL));return ch;}
int main(){setvbuf(stdout,nullptr,_IOLBF,0);prepare();Bits leaf;for(int i=0;i<(int)S[0].size();i++)leaf.set(i);base=make_shared<NE>(NE{nextid++,1,1,2,0,direct(),expr("D")});auto l=expr("L");addroot(false,0,0,leaf,l);auto b=close(1,base->a,0,leaf);addroot(true,1,1,b,expr("close",{base->e,l}));addroot(false,1,1,b,expr("close",{base->e,l}));while(round(false)){}assert(coverroot(false,0,0,leaf)&&coverroot(true,1,1,b)&&coverroot(false,1,1,b));assert(reverse(base->a,1)==base->a);round(true);}
