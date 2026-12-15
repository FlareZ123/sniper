// Exhaustive symbolic residual graph verifier, dimension four.
// A pattern uses label 0 for an arbitrary unused label, and positive labels
// for distinguished equality classes. See the accompanying proof for semantics.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using P=uint16_t; using Pat=vector<P>; using Arr=array<int,4>; using Sig=vector<int>;
using U=boost::multiprecision::uint256_t;
int lab(P p,int i){return (p>>(4*(3-i)))&15;}
P encode(const Arr&x){P p=0;for(int a:x){assert(a>=0&&a<16);p=(p<<4)|a;}return p;}
Arr decode(P p){return {lab(p,0),lab(p,1),lab(p,2),lab(p,3)};}
Arr labels(const Pat&H){Arr m={};for(P p:H)for(int i=0;i<4;i++)m[i]=max(m[i],lab(p,i));return m;}
bool compatible(P p,P q,const Arr&free){for(int i=0;i<4;i++){int a=lab(p,i),b=lab(q,i);if(a==b&&(a!=0||free[i]<2))return false;}return true;}
bool exists(P p,const Arr&free){for(int i=0;i<4;i++)if(!lab(p,i)&&!free[i])return false;return true;}
Pat active(const Pat&H,const Arr&free={2,2,2,2}){Pat K;for(P p:H)if(exists(p,free))K.push_back(p);Pat L;for(P p:K){for(P q:K)if(compatible(p,q,free)){L.push_back(p);break;}}return L;}
Pat normalize(Pat H){array<array<int,16>,4> map{};Arr m={};for(P p:H)for(int j=0;j<4;j++)if(lab(p,j))map[j][lab(p,j)]=1;for(int j=0;j<4;j++)for(int a=1;a<16;a++)if(map[j][a])map[j][a]=++m[j];for(P&p:H){Arr x=decode(p);for(int j=0;j<4;j++)x[j]=map[j][x[j]];p=encode(x);}sort(H.begin(),H.end());H.erase(unique(H.begin(),H.end()),H.end());return H;}
struct PatHash{size_t operator()(const Pat&H)const{size_t h=H.size();for(P x:H)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
unordered_map<Pat,Pat,PatHash> canon_cache;
uint64_t canon_maps=0;
Pat canon(Pat H){H=normalize(move(H));auto found=canon_cache.find(H);if(found!=canon_cache.end())return found->second;Arr m=labels(H);int count[4][16]={},joint[4][16][4][16]={};for(P p:H){Arr x=decode(p);for(int j=0;j<4;j++){count[j][x[j]]++;for(int k=0;k<4;k++)if(j!=k)joint[j][x[j]][k][x[k]]++;}}
 array<vector<Sig>,4> ls;array<Sig,4> cs;
 for(int j=0;j<4;j++){
   for(int a=0;a<=m[j];a++){Sig s={count[j][a]};vector<Sig> blocks;for(int k=0;k<4;k++)if(k!=j){Sig b={m[k],joint[j][a][k][0]};vector<int> v;for(int z=1;z<=m[k];z++)v.push_back(joint[j][a][k][z]);sort(v.begin(),v.end());b.insert(b.end(),v.begin(),v.end());blocks.push_back(move(b));}sort(blocks.begin(),blocks.end());for(auto&b:blocks)s.insert(s.end(),b.begin(),b.end());ls[j].push_back(move(s));}
   cs[j]={m[j]};cs[j].insert(cs[j].end(),ls[j][0].begin(),ls[j][0].end());vector<Sig> ss(ls[j].begin()+1,ls[j].end());sort(ss.begin(),ss.end());for(auto&s:ss)cs[j].insert(cs[j].end(),s.begin(),s.end());
 }
 array<vector<vector<int>>,4> maps;
 for(int j=0;j<4;j++){
   vector<int> p(m[j]+1);for(int a=0;a<=m[j];a++)p[a]=a;sort(p.begin()+1,p.end(),[&](int a,int b){return ls[j][a]<ls[j][b]||(ls[j][a]==ls[j][b]&&a<b);});vector<pair<int,int>> groups;for(int l=1;l<=m[j];){int r=l+1;while(r<=m[j]&&ls[j][p[l]]==ls[j][p[r]])r++;if(r-l>1)groups.push_back({l,r});l=r;}
   auto gen=[&](auto&&self,int g)->void{if(g==(int)groups.size()){vector<int> mp(m[j]+1);for(int a=0;a<=m[j];a++)mp[p[a]]=a;maps[j].push_back(move(mp));return;}auto[l,r]=groups[g];do{self(self,g+1);}while(next_permutation(p.begin()+l,p.begin()+r));};gen(gen,0);
 }
 Arr order={0,1,2,3};Pat best;bool got=false;
 do{bool ok=true;for(int k=1;k<4;k++)if(cs[order[k-1]]>cs[order[k]])ok=false;if(!ok)continue;
   for(auto&p0:maps[order[0]])for(auto&p1:maps[order[1]])for(auto&p2:maps[order[2]])for(auto&p3:maps[order[3]]){Pat Z;Z.reserve(H.size());for(P p:H)Z.push_back(encode({p0[lab(p,order[0])],p1[lab(p,order[1])],p2[lab(p,order[2])],p3[lab(p,order[3])]}));sort(Z.begin(),Z.end());canon_maps++;if(!got||Z<best){best=move(Z);got=true;}}
 }while(next_permutation(order.begin(),order.end()));assert(got);canon_cache.emplace(move(H),best);return best;
}
// Introduce one new distinguished label in every wildcard coordinate of x,
// refine each wildcard pattern accordingly, then delete neighbors of x.
Pat select(const Pat&H,P p){Arr m=labels(H),x=decode(p),newlab={};for(int i=0;i<4;i++)if(!x[i]){x[i]=newlab[i]=m[i]+1;assert(x[i]<16);}Pat K;
 for(P q:H){Arr y=decode(q);auto expand=[&](auto&&self,int j)->void{if(j==4){for(int i=0;i<4;i++)if(y[i]&&y[i]==x[i]){K.push_back(encode(y));break;}return;}self(self,j+1);if(!y[j]&&newlab[j]){y[j]=newlab[j];self(self,j+1);y[j]=0;}};expand(expand,0);}
 return active(K);
}
Pat core(const vector<Arr>&A){Arr m={};for(auto&a:A)for(int i=0;i<4;i++)m[i]=max(m[i],a[i]);Pat H;for(int a=0;a<=m[0];a++)for(int b=0;b<=m[1];b++)for(int c=0;c<=m[2];c++)for(int d=0;d<=m[3];d++){Arr x={a,b,c,d};bool ok=true;for(auto&y:A){bool hit=false;for(int i=0;i<4;i++)hit|=x[i]!=0&&x[i]==y[i];ok&=hit;}if(ok)H.push_back(encode(x));}return active(H);}
// Rank of restriction of the tensor determinant form, over F_1009.
// We only need a rank upper bound for diagonal private-neighbor witnesses.
constexpr int MOD=1009;using Vec=array<int,16>;
int red(long long x){x%=MOD;return x<0?x+MOD:x;}
void insert_vec(array<Vec,16>&E,Vec x){for(int k=0;k<16;k++)if(x[k]){if(!E[k][k]){E[k]=x;return;}int a=E[k][k],b=x[k];for(int j=k;j<16;j++)x[j]=red(a*x[j]-b*E[k][j]);}}
int rank_bound(const Pat&H,const Arr&m,const Arr&free){array<Vec,16>E{};for(P p:H){Arr x=decode(p);auto gen=[&](auto&&self,int j)->void{if(j==4){Vec v;for(int k=0;k<16;k++){int a=1;for(int i=0;i<4;i++)if(k>>i&1)a=red(a*x[i]);v[k]=a;}insert_vec(E,v);return;}int old=x[j];if(old)self(self,j+1);else{assert(free[j]);for(int a=1;a<=min(free[j],2);a++){x[j]=m[j]+a;self(self,j+1);}x[j]=0;}};gen(gen,0);}
 array<Vec,16> F{};for(int i=0;i<16;i++)if(E[i][i]){Vec row{};for(int j=0;j<16;j++)if(E[j][j]){long long s=0;for(int k=0;k<16;k++)s+=(__builtin_popcount(k)&1?-1:1)*(long long)E[i][k]*E[j][15^k];row[j]=red(s);}insert_vec(F,row);}int r=0;for(int i=0;i<16;i++)r+=F[i][i]!=0;return r;
}
int slice_count(const Pat&H,const Arr&m,const Arr&free){int s[4][32]={};int best=0;for(P p:H){for(int i=0;i<4;i++){int k=1;for(int j=0;j<4;j++)if(j!=i&&!lab(p,j))k*=free[j];int a=lab(p,i);if(!a){assert(free[i]);a=m[i]+1;}s[i][a]+=k;best=max(best,s[i][a]);}}return best;}
// Concrete small residual graph search. Bitset only needed when the
// independent-slice bound is less than the rank bound (at most ten).
int pc(U x){int n=0;for(int i=0;i<4;i++)n+=__builtin_popcountll((uint64_t)(x>>(i*64)));return n;}
int first(U x){assert(x);for(int i=0;i<4;i++){uint64_t w=(uint64_t)(x>>(i*64));if(w)return 64*i+__builtin_ctzll(w);}abort();}
U bit(int i){return U(1)<<i;}
struct UHash{size_t operator()(U x)const{size_t h=0;for(int i=0;i<4;i++)h^=hash<uint64_t>{}((uint64_t)(x>>(64*i)))+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Concrete {
 vector<Arr> V;vector<U>N;U all;unordered_map<U,int,UHash> memo;
 uint64_t candidates=0,assignments=0;
 Concrete(const Pat&H,const Arr&m,const Arr&free){for(P p:H){Arr x=decode(p);auto gen=[&](auto&&self,int j)->void{if(j==4){V.push_back(x);return;}int old=x[j];if(old)self(self,j+1);else{for(int a=1;a<=free[j];a++){x[j]=m[j]+a;self(self,j+1);}x[j]=0;}};gen(gen,0);}int n=V.size();assert(n>0&&n<=256);all=n==256?~U(0):bit(n)-1;N.assign(n,0);for(int i=0;i<n;i++)for(int j=0;j<n;j++){bool adj=true;for(int k=0;k<4;k++)adj&=V[i][k]!=V[j][k];if(adj)N[i]|=bit(j);}}
 int alpha(U H,U D=0){if(!H)return 0;D&=H;if(!D){auto it=memo.find(H);if(it!=memo.end())return it->second;}int best=-1,i=-1;for(U p=H;p;){int j=first(p);p^=bit(j);int d=pc(N[j]&H);if(d>best){best=d;i=j;}}if(!best)return pc(H)+pc(D);U R=H^bit(i);int ans=max(alpha(R,D),1+int(bool(D&bit(i)))+alpha(R&~N[i],D));if(!D)memo[H]=ans;return ans;}
 int slice(U D){int s[4][32]={},best=0;for(int i=0;i<(int)V.size();i++)for(int j=0;j<4;j++){s[j][V[i][j]]+=1+bool(D&bit(i));best=max(best,s[j][V[i][j]]);}return best;}
 bool open_private(U S){for(U p=S;p;){int i=first(p);p^=bit(i);U P=N[i];for(U q=S^bit(i);P&&q;){int j=first(q);q^=bit(j);P&=~N[j];}if(!P)return false;}return true;}
 void print(U S){for(U p=S;p;){int i=first(p);p^=bit(i);for(int j:V[i])cout<<j<<",";cout<<" ";}cout<<"\n";}
 void check_assign(U S,const vector<U>&need,int k,U D){int b=pc(S);if(slice(D)>=b)return;if(k==(int)need.size()){assignments++;if(alpha(all,D)<b){cout<<"BAD concrete residual ";print(all);cout<<"social ";print(S);cout<<"double ";print(D);throw 1;}return;}for(U q=need[k];q;){int i=first(q);q^=bit(i);check_assign(S,need,k+1,D|bit(i));}}
 void check_set(U S){vector<U> need;for(U p=S;p;){int i=first(p);p^=bit(i);if(!(N[i]&S))return;U P=N[i];for(U q=S^bit(i);P&&q;){int j=first(q);q^=bit(j);P&=~N[j];}assert(P);if(!(P&~S))need.push_back(P);}candidates++;sort(need.begin(),need.end(),[](U a,U b){return pc(a)<pc(b);});check_assign(S,need,0,0);}
 void search(U S,U avail,int lo,int hi){int k=pc(S);if(k>=lo)check_set(S);if(k==hi||k+pc(avail)<lo)return;while(avail){int i=first(avail);avail^=bit(i);U T=S|bit(i);if(open_private(T))search(T,avail,lo,hi);if(k+pc(avail)<lo)break;}}
};
uint64_t states=0,regimes=0,expanded=0,alpha_checks=0,critical=0,social_sets=0,assignments=0;
map<pair<int,int>,int> critical_types;
unordered_set<Pat,PatHash> seen;
void check_regime(const Pat&H,const Arr&m,Arr free){Pat K=active(H,free);regimes++;if(K.empty())return;int r=rank_bound(K,m,free);if(r<2)return;Arr start=free;set<Arr> visited;
 auto expand=[&](auto&&self,Arr f)->void{if(!visited.insert(f).second)return;expanded++;if(slice_count(K,m,f)>=r)return;Concrete G(K,m,f);int a=G.alpha(G.all);alpha_checks++;if(a>=r)return;critical++;critical_types[{a,r}]++;G.search(0,G.all,a+1,r);social_sets+=G.candidates;assignments+=G.assignments;
   for(int j=0;j<4;j++)if(start[j]==2&&f[j]<r){bool wildcard=false;for(P p:K)wildcard|=lab(p,j)==0;if(wildcard){Arr g=f;g[j]++;self(self,g);}}
 };expand(expand,free);
}
void printpat(const Pat&H){for(P p:H){Arr a=decode(p);for(int x:a)cout<<x;cout<<" ";}cout<<"\n";}
void dfs(Pat H){if(H.empty())return;H=canon(move(H));if(!seen.insert(H).second)return;states++;if(states%1000==0)cerr<<"states="<<states<<" regimes="<<regimes<<" critical="<<critical<<" maps="<<canon_maps<<"\n";Arr m=labels(H);
 try{for(int a=0;a<=2;a++)for(int b=0;b<=2;b++)for(int c=0;c<=2;c++)for(int d=0;d<=2;d++)check_regime(H,m,{a,b,c,d});}catch(int){cout<<"BAD symbolic patterns ";printpat(H);throw;}
 for(P p:H)dfs(select(H,p));
}
int main(){try{dfs(core({{1,1,1,2},{1,1,2,1},{2,2,1,1}}));cerr<<"after repeated-pair core: "<<states<<"\n";dfs(core({{1,1,2,1},{1,2,1,2},{2,1,1,3}}));cerr<<"after distinct-fourth core: "<<states<<"\n";dfs(core({{2,1,1,1},{1,2,1,1},{1,1,2,1},{1,1,1,2}}));cerr<<"after star core: "<<states<<"\n";}catch(int){return 1;}cout<<"PASS states="<<states<<" regimes="<<regimes<<" expansions="<<expanded<<" alpha_checks="<<alpha_checks<<" critical="<<critical<<" social_sets="<<social_sets<<" assignments="<<assignments<<" canonical_maps="<<canon_maps<<"\n";for(auto&[ar,n]:critical_types)cout<<"alpha="<<ar.first<<" rank="<<ar.second<<" count="<<n<<"\n";}
