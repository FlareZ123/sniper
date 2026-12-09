// Exploratory order-20 solver. Only maximum anchor union 15; NOT a complete order-20 certificate.
// Exact crossing-pair certificate, order 18 by default.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
#include <tuple>
using namespace std;using M=uint32_t;
int bit(M x){return __builtin_ctz(x);}int pc(M x){return __builtin_popcount(x);}M full(int n){return (1u<<n)-1;}
constexpr int N=20;constexpr M ALL=(1u<<N)-1;
using Arr=array<M,N>;
struct G{Arr a{};G comp()const{G b;for(int i=0;i<N;++i)b.a[i]=ALL^a[i]^(1u<<i);return b;}};
void bk(const G&g,M R,M P,M X,vector<M>&v){if(!(P|X)){v.push_back(R);return;}int u=-1,best=-1;for(M t=P|X;t;t&=t-1){int i=bit(t),k=pc(P&g.a[i]);if(k>best)u=i,best=k;}for(M t=P&~g.a[u];t;t&=t-1){int i=bit(t);M b=1u<<i;bk(g,R|b,P&g.a[i],X&g.a[i],v);P^=b;X|=b;}}
vector<M> maximal(const G&g){vector<M>v;bk(g,0,ALL,0,v);return v;}
vector<M> goodsets(const G&g,const vector<M>&v){vector<M>o;for(M s:v){bool ok=true;M out=ALL^s;for(M t=out;t&&ok;t&=t-1){int u=bit(t);for(M q=(t&(t-1))&g.a[u];q;q&=q-1)if(!(g.a[u]&g.a[bit(q)]&s)){ok=false;break;}}if(ok)o.push_back(s);}return o;}
bool cover(const G&g,const vector<M>&ss){Arr c{};for(M s:ss)for(M t=s;t;t&=t-1)c[bit(t)]|=s;for(int u=0;u<N;++u)if((ALL^g.a[u]^(1u<<u))&~c[u])return false;return true;}
bool weakrec(const G&g,const vector<M>&C,const vector<M>&S,Arr covered){if(!cover(g,S))return false;vector<int>choice;int best=100000;for(int u=0;u<N;++u)for(M t=g.a[u]&~covered[u]&~full(u+1);t;t&=t-1){M e=(1u<<u)|(1u<<bit(t));vector<int>now;for(int j=0;j<(int)C.size();++j)if((C[j]&e)==e)now.push_back(j);if((int)now.size()<best){best=now.size();choice=move(now);}}if(best==100000)return true;for(int j:choice){auto z=covered;M c=C[j];for(M t=c;t;t&=t-1)z[bit(t)]|=c;vector<M>T;for(M s:S)if(s&c)T.push_back(s);if(weakrec(g,C,T,z))return true;}return false;}
bool normalrec(const vector<M>&C,const vector<M>&S,M covered){M cov=0;for(M s:S)cov|=s;if(cov!=ALL)return false;if(covered==ALL)return true;vector<M>choice;int best=100000;for(M t=ALL^covered;t;t&=t-1){M b=t&-t;vector<M>now;for(M c:C)if(c&b)now.push_back(c);if((int)now.size()<best)best=now.size(),choice=move(now);}for(M c:choice){vector<M>T;for(M s:S)if(s&c)T.push_back(s);if(normalrec(C,T,covered|c))return true;}return false;}
vector<vector<M>> bases(int c,int s){
 vector<M>B;for(M b=0;b<(1u<<c);++b)if(pc(b)<=c-3)B.push_back(b);
 vector<uint64_t>pairmask(1u<<c);vector<uint64_t>rpair(c);
 for(int u=0,j=0;u<c;++u)for(int v=u+1;v<c;++v,++j){rpair[u]|=1ull<<j;rpair[v]|=1ull<<j;for(M b:B)if((b>>u&1)&&(b>>v&1))pairmask[b]|=1ull<<j;}
 uint64_t all=(1ull<<(c*(c-1)/2))-1;vector<vector<M>>reps;vector<M>cols;vector<int>rc(c);uint64_t ordered=0;
 auto dfs=[&](auto&&self,int lo,uint64_t pairs)->void{
  int left=s-cols.size(),deficit=0;uint64_t missing=all^pairs;
  if(__builtin_popcountll(missing)>(c-3)*(c-4)/2*left)return;
  for(int i=0;i<c;++i){int d=max(max(0,3-rc[i]),(__builtin_popcountll(missing&rpair[i])+c-5)/(c-4));if(d>left)return;deficit+=d;if(i+1<c&&rc[i]>rc[i+1]+left)return;}
  if(deficit>(c-3)*left)return;
  if(!left){if(pairs!=all)return;++ordered;assert(is_sorted(rc.begin(),rc.end()));
   vector<int>p(c);iota(p.begin(),p.end(),0);bool canonical=true;
   auto perm=[&](auto&&rec,int i,M used)->void{if(!canonical)return;if(i==c){vector<M>a;for(M b:cols){M z=0;for(M t=b;t;t&=t-1)z|=1u<<p[bit(t)];a.push_back(z);}sort(a.begin(),a.end());if(a<cols)canonical=false;return;}
    for(int j=0;j<c;++j)if(!(used>>j&1)&&rc[i]==rc[j]){p[i]=j;rec(rec,i+1,used|(1u<<j));if(!canonical)return;}
   };perm(perm,0,0);if(canonical)reps.push_back(cols);return;
  }
  for(int j=lo;j<(int)B.size();++j){M b=B[j];bool ok=true;for(M t:cols)if((b|t)==full(c)){ok=false;break;}if(!ok)continue;cols.push_back(b);for(M t=b;t;t&=t-1)++rc[bit(t)];self(self,j,pairs|pairmask[b]);for(M t=b;t;t&=t-1)--rc[bit(t)];cols.pop_back();}
 };dfs(dfs,0,0);cout<<"base "<<c<<"+"<<s<<" degree-ordered "<<ordered<<" orbits "<<reps.size()<<endl;return reps;
}
struct Profile{int c,s;vector<M>col;};vector<Profile> profiles;
M transpose_col(const vector<M>&col,int i){M r=0;for(int j=0;j<(int)col.size();++j)if(!(col[j]>>i&1))r|=1u<<j;return r;}
struct Partial{Arr y{},n{};bool put(int u,int v,bool w){assert(u!=v);M bu=1u<<u,bv=1u<<v;if(w){if(n[u]&bv)return false;y[u]|=bv;y[v]|=bu;}else{if(y[u]&bv)return false;n[u]|=bv;n[v]|=bu;}return true;}int val(int u,int v)const{return (y[u]>>v&1)?1:(n[u]>>v&1)?0:-1;}bool force(int u,int v,bool w,bool &changed){int a=val(u,v);if(a!=-1)return a==w;changed=true;return put(u,v,w);}M unknown(int i)const{return ALL&~(y[i]|n[i]|(1u<<i));}};
M mask(const vector<int>&xs){M t=0;for(int x:xs)t|=1u<<x;return t;}
vector<int> vec(M x){vector<int>v;for(;x;x&=x-1)v.push_back(bit(x));return v;}
struct Stats{uint64_t profiles=0,distinct=0,nodes=0,prune=0,complete=0,biweak=0,full=0,normal=0,wcis=0,shortcut=0;};Stats st;bool fail=false;
bool anchor(Partial&p,M S,bool comp,bool&change){auto &Y=comp?p.n:p.y;auto &Z=comp?p.y:p.n;M out=ALL^S;for(M t=out;t;t&=t-1){int u=bit(t);if(!(S&Y[u])){M cand=S&~Z[u];if(!cand)return false;if(pc(cand)==1&&!p.force(u,bit(cand),!comp,change))return false;}
for(M q=t&(t-1);q;q&=q-1){int v=bit(q);if(Z[u]>>v&1)continue;if(S&Y[u]&Y[v])continue;M cand=S&~(Z[u]|Z[v]);if(!cand){if(!p.force(u,v,comp,change))return false;}else if((Y[u]>>v&1)&&pc(cand)==1){int w=bit(cand);if(!p.force(u,w,!comp,change)||!p.force(v,w,!comp,change))return false;}}}return true;}
bool paths(Partial&p,bool comp,bool&change){auto &Y=comp?p.n:p.y;auto &Z=comp?p.y:p.n;for(int b=0;b<N;++b)for(int c=b+1;c<N;++c){if(Z[b]>>c&1)continue;bool mid=Y[b]>>c&1;M A=Y[b]&Z[c],D=Y[c]&Z[b];M W=Y[b]&Y[c],possible=ALL&~(Z[b]|Z[c]|(1u<<b)|(1u<<c));for(M t=A;t;t&=t-1){int a=bit(t);for(M q=D&~Y[a];q;q&=q-1){int d=bit(q);bool ends=Z[a]>>d&1;if(!mid&&!ends)continue;if(W&Z[a]&Z[d])continue;M cand=possible&~(Y[a]|Y[d]|(1u<<a)|(1u<<d));if(!cand){if(!mid){if(!p.force(b,c,comp,change))return false;}else if(!ends){if(!p.force(a,d,!comp,change))return false;}else return false;}else if(mid&&ends&&pc(cand)==1){int w=bit(cand);if(!p.force(w,b,!comp,change)||!p.force(w,c,!comp,change)||!p.force(w,a,comp,change)||!p.force(w,d,comp,change))return false;}}}}return true;}
void finish(const Partial&p){++st.complete;G g{p.y};auto h=g.comp();auto C=maximal(g),S=maximal(h);auto GC=goodsets(h,C),GS=goodsets(g,S);if(!cover(g,GS)||!cover(h,GC))return;++st.biweak;bool fulltri=GC.size()==C.size()&&GS.size()==S.size();st.full+=fulltri;for(M c:GC)for(M s:GS)if(!(c&s)&&pc(c|s)>=N-4){++st.shortcut;return;}if(!normalrec(C,S,0)){cerr<<"NONNORMAL ";for(M x:p.y)cerr<<x<<",";cerr<<endl;fail=true;return;}++st.normal;if(fulltri){if(!weakrec(g,GC,GS,{})){cerr<<"FULL NOT WCIS ";for(M x:p.y)cerr<<x<<",";cerr<<endl;fail=true;return;}++st.wcis;}}
// At a disjoint good pair every clique row has >=3 neighbors and every
// stable column has >=3 nonneighbors, including in an unfinished profile.
bool degs(Partial&p,M C,M S,bool&change){
 for(M a=C;a;a&=a-1){int u=bit(a);M poss=S&~p.n[u];if(pc(poss)<3)return false;if(pc(poss)==3)for(M b=poss;b;b&=b-1)if(!p.force(u,bit(b),true,change))return false;}
 for(M b=S;b;b&=b-1){int v=bit(b);M poss=C&~p.y[v];if(pc(poss)<3)return false;if(pc(poss)==3)for(M a=poss;a;a&=a-1)if(!p.force(v,bit(a),false,change))return false;}
 return true;
}
void solve(Partial p,M C,M S,M D,M T){++st.nodes;bool change=true;while(change){change=false;if(!degs(p,C,S,change)||!degs(p,D,T,change)||!anchor(p,S,false,change)||!anchor(p,C,true,change)||!anchor(p,T,false,change)||!anchor(p,D,true,change)||!paths(p,false,change)||!paths(p,true,change)){++st.prune;return;}}
int u=-1,v=-1,best=-1;for(int i=0;i<N;++i)for(M q=p.unknown(i)&~full(i+1);q;q&=q-1){int j=bit(q);int k=2*N-pc(p.unknown(i))-pc(p.unknown(j));if(k>best)best=k,u=i,v=j;}if(u<0){finish(p);return;}for(int w=0;w<2&&!fail;++w){Partial z=p;assert(z.put(u,v,w));solve(z,C,S,D,T);}}
void make_base(Partial&p,const Profile&pr){for(int i=0;i<pr.c+pr.s;++i)for(int j=i+1;j<pr.c+pr.s;++j){bool x=j<pr.c||(i<pr.c&&(pr.col[j-pr.c]>>i&1));assert(p.put(i,j,x));}}
// First assign the distinguished adjacent overlap row s and column c.
void embeddings(const Partial&base,const Profile&q,const vector<int>&dr,const vector<int>&tr,int rk,int tk,M C,M S,set<tuple<Arr,Arr,M,M>>&seen){
 int d=q.c,t=q.s;vector<int>rp(d,-1),cp(t,-1);vector<M>row(d);
 for(int j=0;j<t;++j)for(M z=q.col[j];z;z&=z-1)row[bit(z)]|=1u<<j;
 for(int rc=0;rc<d&&!fail;++rc)for(M z=row[rc];z;z&=z-1){int cc=bit(z);
  if(pc(q.col[cc])<rk || pc(row[rc])>t-tk+1)continue;
  rp[rk-1]=rc;cp[tk-1]=cc;
  auto rows=[&](auto&&self,int i,M used)->void{
   if(fail)return;
   if(i<rk-1){for(M u=q.col[cc]&~used;u;u&=u-1){int j=bit(u);rp[i]=j;self(self,i+1,used|(1u<<j));}return;}
   int k=rk;for(M u=full(d)^used;u;u&=u-1)rp[k++]=bit(u);
   vector<M>col(t);for(int j=0;j<t;++j)for(int a=0;a<d;++a)if(q.col[j]>>rp[a]&1)col[j]|=1u<<a;
   auto cols=[&](auto&&self2,int j,M used2)->void{
    if(fail)return;
    if(j<tk-1){set<M>skip;for(M u=full(t)&~(used2|row[rc]);u;u&=u-1){int k2=bit(u);if(!skip.insert(col[k2]).second)continue;bool ok=true;for(int a=0;a<rk;++a){int v=base.val(dr[a],tr[j]);if(v>=0&&v!=int(col[k2]>>a&1)){ok=false;break;}}if(ok){cp[j]=k2;self2(self2,j+1,used2|(1u<<k2));}}return;}
    vector<pair<M,int>>rem;for(M u=full(t)^used2;u;u&=u-1)rem.emplace_back(col[bit(u)],bit(u));sort(rem.begin(),rem.end());for(int b=0;b<t-tk;++b)cp[tk+b]=rem[b].second;
    Partial p=base;for(int a=0;a<d;++a)for(int b=a+1;b<d;++b)if(!p.put(dr[a],dr[b],true))return;for(int a=0;a<t;++a)for(int b=a+1;b<t;++b)if(!p.put(tr[a],tr[b],false))return;for(int a=0;a<d;++a)for(int b=0;b<t;++b)if(!p.put(dr[a],tr[b],col[cp[b]]>>a&1))return;
    ++st.profiles;if(!seen.insert({p.y,p.n,mask(dr),mask(tr)}).second)return;++st.distinct;solve(p,C,S,mask(dr),mask(tr));
   };cols(cols,0,1u<<cc);
  };rows(rows,0,1u<<rc);
 }
}
vector<vector<int>> aut(const Profile&p){vector<vector<int>>out;if(p.c>=10){vector<int>id(p.c+p.s);iota(id.begin(),id.end(),0);return {id};}vector<int>r(p.c);iota(r.begin(),r.end(),0);do{vector<int>perm(p.c+p.s);copy(r.begin(),r.end(),perm.begin());M used=0;bool ok=true;for(int j=0;j<p.s;++j){M x=0;for(M z=p.col[j];z;z&=z-1)x|=1u<<r[bit(z)];int k=0;while(k<p.s&&((used>>k&1)||p.col[k]!=x))++k;if(k==p.s){ok=false;break;}perm[p.c+j]=p.c+k;used|=1u<<k;}if(ok)out.push_back(perm);}while(next_permutation(r.begin(),r.end()));return out;}
M permute(M x,const vector<int>&p){M z=0;for(;x;x&=x-1)z|=1u<<p[bit(x)];return z;}
int main(int argc,char**argv){
for(int s:{6,7,8,9})for(auto v:bases(6,s)){profiles.push_back({6,s,v});if(s>6){vector<M>w;for(int i=0;i<6;++i)w.push_back(transpose_col(v,i));sort(w.begin(),w.end());profiles.push_back({s,6,w});}}
for(auto v:bases(7,7))profiles.push_back({7,7,v});
for(auto v:bases(7,8)){profiles.push_back({7,8,v});vector<M>w;for(int i=0;i<7;++i)w.push_back(transpose_col(v,i));sort(w.begin(),w.end());profiles.push_back({8,7,w});}
{vector<M>v;for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)v.push_back((1u<<i)|(1u<<j));sort(v.begin(),v.end());profiles.push_back({5,10,v});vector<M>w;for(int i=0;i<5;++i)w.push_back(transpose_col(v,i));sort(w.begin(),w.end());profiles.push_back({10,5,w});}
vector<pair<int,int>>sizes={{6,6},{6,7},{7,6},{6,8},{7,7},{8,6},{6,9},{7,8},{8,7},{9,6},{5,10},{10,5}};
int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):profiles.size();for(int pi=first;pi<last&&!fail;++pi){auto &pr=profiles[pi];int c=pr.c,s=pr.s,cs=c+s;M C=full(c),S=full(cs)^C;Partial base;make_base(base,pr);if(cs!=15)continue;auto aa=aut(pr);set<tuple<Arr,Arr,M,M>>seen;for(int u=0;u<c&&!fail;++u)for(int v=c;v<cs&&!fail;++v)if(base.val(u,v)==1){M A=base.y[v]&C&~(1u<<u),B=base.n[u]&S;for(M a=A;;a=(a-1)&A){for(M b=B;;b=(b-1)&B){bool canonical=true;for(auto&p:aa){auto x=make_tuple(p[u],p[v],permute(a,p),permute(b,p));if(x<make_tuple(u,v,a,b)){canonical=false;break;}}if(canonical)for(auto [d,t]:sizes){if(d+t>cs)continue;int x=d-1-pc(a),y=t-1-pc(b);if(x<3||y<2||x+y>N-cs)continue;vector<int>dr=vec(a),tr=vec(b);dr.push_back(v);tr.push_back(u);for(int j=0;j<x;++j)dr.push_back(cs+j);for(int j=0;j<y;++j)tr.push_back(cs+x+j);Partial p=base;bool ok=true;for(int i=0;i<d;++i)for(int j=i+1;j<d;++j)if(!p.put(dr[i],dr[j],true))ok=false;for(int i=0;i<t;++i)for(int j=i+1;j<t;++j)if(!p.put(tr[i],tr[j],false))ok=false;if(!ok)continue;M D=mask(dr),T=mask(tr);++st.profiles;if(!seen.insert({p.y,p.n,D,T}).second)continue;++st.distinct;solve(p,C,S,D,T);}if(!b)break;}if(!a)break;}}
cout<<"base "<<pi<<" "<<c<<"+"<<s<<" aut "<<aa.size()<<" profiles "<<st.profiles<<" distinct "<<st.distinct<<" nodes "<<st.nodes<<" prune "<<st.prune<<" complete "<<st.complete<<" biweak "<<st.biweak<<" full "<<st.full<<" normal "<<st.normal<<" wcis "<<st.wcis<<" shortcut "<<st.shortcut<<endl;}
if(fail)return 1;cout<<"PASS"<<endl;}
