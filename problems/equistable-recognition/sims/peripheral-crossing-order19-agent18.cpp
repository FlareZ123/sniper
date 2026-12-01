// Exact anchored intersection-weakly-triangle frontier at order 18.
// Independent of previous full graph enumeration: only crossing good pairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using M=uint32_t; using U=uint64_t;
constexpr int N=19; constexpr M ALL=(1u<<N)-1;
int bit(M x){return __builtin_ctz(x);} int pc(M x){return __builtin_popcount(x);} M b(int x){return 1u<<x;} M full(int n){return b(n)-1;}
vector<int> list(M x){vector<int>o;for(;x;x&=x-1)o.push_back(bit(x));return o;}
struct Partial{
 array<M,N> e{},z{}; int assigned=0;
 bool set(int u,int v,bool a){assert(u!=v);M x=b(v),y=b(u);if((a?z:e)[u]&x)return false;if((a?e:z)[u]&x)return true;auto &q=a?e:z;q[u]|=x;q[v]|=y;++assigned;return true;}
 M possible(int u,bool a)const{return ALL&~b(u)&~(a?z:e)[u];}
 bool same(M K,bool a){auto L=list(K);for(int u:L)for(int v:L)if(u<v&&!set(u,v,a))return false;return true;}
};
bool anchored(Partial &g,M K,bool a){M out=ALL^K;for(M u0=out;u0;u0&=u0-1){int u=bit(u0);
 M w=g.possible(u,a)&K;if(!w)return false;if(pc(w)==1&&!g.set(u,bit(w),a))return false;
 for(M t=out&~full(u+1);t;t&=t-1){int v=bit(t);if((a?g.z:g.e)[u]&b(v))continue;
 M w2=g.possible(u,a)&g.possible(v,a)&K;
 if(!w2){if(!g.set(u,v,!a))return false;}
 else if(pc(w2)==1&&((a?g.e:g.z)[u]&b(v))){int x=bit(w2);if(!g.set(u,x,a)||!g.set(v,x,a))return false;}
 }
 }return true;}
bool p4(Partial&g,bool a){const auto &E=a?g.e:g.z;const auto &Z=a?g.z:g.e;
 for(int u=0;u<N;++u)for(M t=E[u]&~full(u+1);t;t&=t-1){int v=bit(t);
 M A=E[u]&Z[v],D=E[v]&Z[u];for(M aa=A;aa;aa&=aa-1){int x=bit(aa);for(M dd=D&Z[x];dd;dd&=dd-1){int y=bit(dd);
 M w=g.possible(u,a)&g.possible(v,a)&g.possible(x,!a)&g.possible(y,!a)&~(b(u)|b(v)|b(x)|b(y));
 if(!w)return false;
 if(pc(w)==1){int k=bit(w);if(!g.set(k,u,a)||!g.set(k,v,a)||!g.set(k,x,!a)||!g.set(k,y,!a))return false;}
 }}}
 return true;}
struct Anchors{M C,S,D,T;};
bool propagate(Partial&g,Anchors a){for(;;){int old=g.assigned;if(!anchored(g,a.C,false)||!anchored(g,a.S,true)||!anchored(g,a.D,false)||!anchored(g,a.T,true)||!p4(g,true)||!p4(g,false))return false;if(g.assigned==old)return true;}}
struct Graph{array<M,N>e;Graph comp()const{Graph g;for(int i=0;i<N;++i)g.e[i]=ALL^e[i]^b(i);return g;}};
void bk(const Graph&g,M R,M P,M X,vector<M>&v){if(!(P|X)){v.push_back(R);return;}int u=-1,best=-1;for(M t=P|X;t;t&=t-1){int i=bit(t),k=pc(P&g.e[i]);if(k>best)u=i,best=k;}for(M t=P&~g.e[u];t;t&=t-1){int i=bit(t);M x=b(i);bk(g,R|x,P&g.e[i],X&g.e[i],v);P^=x;X|=x;}}
vector<M> maximal(const Graph&g){vector<M>v;bk(g,0,ALL,0,v);return v;}
bool good(const Graph&g,M s){M out=ALL^s;for(M t=out;t;t&=t-1){int u=bit(t);for(M q=(t&(t-1))&g.e[u];q;q&=q-1)if(!(g.e[u]&g.e[bit(q)]&s))return false;}return true;}
vector<M> filter(const Graph&g,const vector<M>&s){vector<M>r;for(M x:s)if(good(g,x))r.push_back(x);return r;}
M unite(const vector<M>&s){M v=0;for(M x:s)v|=x;return v;}
bool cover(const Graph&g,const vector<M>&ss){array<M,N>c{};for(M s:ss)for(M t=s;t;t&=t-1)c[bit(t)]|=s;for(int u=0;u<N;++u)if((ALL^g.e[u]^b(u))&~c[u])return false;return true;}
bool normal(const vector<M>&K,const vector<M>&I,M done){if(unite(I)!=ALL)return false;if(done==ALL)return true;vector<M>choice;int best=100000;for(M t=ALL^done;t;t&=t-1){vector<M>v;for(M x:K)if(x&b(bit(t)))v.push_back(x);if(int(v.size())<best){best=v.size();choice=move(v);}}
 for(M k:choice){vector<M>j;for(M i:I)if(i&k)j.push_back(i);if(normal(K,j,done|k))return true;}return false;}
bool weakrec(const Graph&g,const vector<M>&K,const vector<M>&I,array<M,N>covered){if(!cover(g,I))return false;vector<M>choice;int best=100000;for(int u=0;u<N;++u)for(M t=g.e[u]&~covered[u]&~full(u+1);t;t&=t-1){M e=b(u)|b(bit(t));vector<M>now;for(M k:K)if((k&e)==e)now.push_back(k);if(int(now.size())<best){best=now.size();choice=move(now);}}if(best==100000)return true;for(M k:choice){auto z=covered;for(M t=k;t;t&=t-1)z[bit(t)]|=k;vector<M>J;for(M i:I)if(i&k)J.push_back(i);if(weakrec(g,K,J,z))return true;}return false;}
struct Count{U configs=0,profiles=0,nodes=0,prune=0,complete=0,biweak=0,full=0,normal=0,wcis=0,fullwcis=0,largepair=0;};
void print(const Count&c){cout<<"configs "<<c.configs<<" profiles "<<c.profiles<<" nodes "<<c.nodes<<" pruned "<<c.prune<<" complete "<<c.complete<<" biweak "<<c.biweak<<" full "<<c.full<<" normal "<<c.normal<<" wcis "<<c.wcis<<" fullwcis "<<c.fullwcis<<" largerpair "<<c.largepair<<endl;}
void dump(const Graph&g){for(M x:g.e)cerr<<x<<",";cerr<<endl;}
void leaf(const Partial&g,Anchors a,Count&ct){++ct.complete;Graph G{g.e},H=G.comp();auto K=maximal(G),I=maximal(H),GK=filter(H,K),GI=filter(G,I);assert(find(GK.begin(),GK.end(),a.C)!=GK.end()&&find(GK.begin(),GK.end(),a.D)!=GK.end());assert(find(GI.begin(),GI.end(),a.S)!=GI.end()&&find(GI.begin(),GI.end(),a.T)!=GI.end());if(!cover(G,GI)||!cover(H,GK)||unite(GI)!=ALL||unite(GK)!=ALL)return;++ct.biweak;
 // A larger disjoint good pair contradicts the maximal-anchor-size convention;
 // nevertheless check both desired properties directly for all survivors.
 bool larger=false;for(M k:GK)for(M i:GI)if(!(k&i)&&pc(k|i)>pc(a.C|a.S))larger=true;if(larger)++ct.largepair;
 bool f=GK.size()==K.size()&&GI.size()==I.size();if(f)++ct.full;
 bool n=normal(K,I,0);if(n)++ct.normal;else{cerr<<"NONNORMAL WITNESS ";dump(G);exit(2);}bool w=weakrec(G,GK,GI,{});if(w)++ct.wcis;if(f){if(w)++ct.fullwcis;else{cerr<<"FULL NOT WCIS WITNESS ";dump(G);exit(3);}}
}
void search(Partial g,Anchors a,Count&ct){++ct.nodes;if(!propagate(g,a)){++ct.prune;return;}if(g.assigned==N*(N-1)/2){leaf(g,a,ct);return;}int u=-1,v=-1;for(int i=0;i<N&&u<0;++i){M x=ALL&~(g.e[i]|g.z[i]|b(i));if(x){u=i;v=bit(x);}}assert(u>=0&&v>=0);for(bool val:{false,true}){auto h=g;assert(h.set(u,v,val));search(h,a,ct);}}
struct PairMask{int c;U all;vector<U> v;PairMask(int c):c(c),all((1ull<<(c*(c-1)/2))-1),v(b(c)){
 for(M m=0;m<b(c);++m){int t=0;for(int i=0;i<c;++i)for(int j=i+1;j<c;++j,++t)if((m&b(i))&&(m&b(j)))v[m]|=1ull<<t;}
}};
// Enumerate sorted multisets of column masks, then quotient row permutations.
vector<vector<M>> base_profiles(int c,int s){assert(c==6||c==7);PairMask pm(c);vector<M>opts;for(M m=0;m<b(c);++m)if(pc(m)<=c-3)opts.push_back(m);vector<M>col;vector<int>deg(c);set<vector<M>>seen;vector<vector<M>>reps;U labelled=0;
 auto dfs=[&](auto&&self,int lo,U pairs)->void{int left=s-col.size();if(__builtin_popcountll(pm.all^pairs)>(c-3)*(c-4)/2*left)return;int deficit=0;for(int d:deg){if(d+left<3)return;deficit+=max(0,3-d);}if(deficit>(c-3)*left)return;if(!left){if(pairs!=pm.all)return;++labelled;if(seen.count(col))return;reps.push_back(col);vector<int>p(c);iota(p.begin(),p.end(),0);do{vector<M>cc;for(M m:col){M z=0;for(M x=m;x;x&=x-1)z|=b(p[bit(x)]);cc.push_back(z);}sort(cc.begin(),cc.end());seen.insert(cc);}while(next_permutation(p.begin(),p.end()));return;}
 for(int j=lo;j<int(opts.size());++j){M m=opts[j];bool ok=true;for(M t:col)if((m|t)==full(c)){ok=false;break;}if(!ok)continue;col.push_back(m);for(M x=m;x;x&=x-1)++deg[bit(x)];self(self,j,pairs|pm.v[m]);for(M x=m;x;x&=x-1)--deg[bit(x)];col.pop_back();}};
 dfs(dfs,0,0);assert(seen.size()==labelled);assert((c==6&&s==6&&labelled==30&&reps.size()==1)||(c==6&&s==7&&labelled==3300&&reps.size()==14)||(c==6&&s==8&&labelled==88980&&reps.size()==200)||(c==7&&s==7&&labelled==2886300&&reps.size()==844));return reps;
}
vector<M> comp_transpose(int c,const vector<M>&col){vector<M>r(c);for(int i=0;i<c;++i)for(int j=0;j<int(col.size());++j)if(!(col[j]&b(i)))r[i]|=b(j);return r;}
Partial base_graph(int c,const vector<M>&cols){Partial g;M C=full(c),S=full(c+cols.size())^C;assert(g.same(C,true)&&g.same(S,false));for(int j=0;j<int(cols.size());++j)for(int i=0;i<c;++i)assert(g.set(i,c+j,cols[j]&b(i)));return g;}
vector<M> subsets(M set,int k){vector<M>r;if(k<0)return r;for(M x=set;;x=(x-1)&set){if(pc(x)==k)r.push_back(x);if(!x)break;}return r;}
// All compatible second profiles, with row/column masks of fixed overlap.
void second_profiles(Partial g,Anchors a,Count&ct){if(!propagate(g,a))return;auto D=list(a.D),T=list(a.T);int d=D.size(),t=T.size();PairMask pm(d);
 vector<vector<M>>opts(t);for(int j=0;j<t;++j){M yes=0,no=0;for(int i=0;i<d;++i){if(g.e[T[j]]&b(D[i]))yes|=b(i);if(g.z[T[j]]&b(D[i]))no|=b(i);}for(M m=0;m<b(d);++m)if(pc(m)<=d-3&&(m&yes)==yes&&!(m&no))opts[j].push_back(m);if(opts[j].empty())return;}
 vector<int>ord(t);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return opts[i].size()<opts[j].size();});vector<M>used;vector<int>deg(d);vector<M>cols(t);vector<U>possible(t+1);vector<array<int,8>> rowcap(t+1);vector<int>totalcap(t+1);
 for(int j=t-1;j>=0;--j){possible[j]=possible[j+1];rowcap[j]=rowcap[j+1];totalcap[j]=totalcap[j+1];M any=0;int maxpc=0;for(M m:opts[ord[j]]){possible[j]|=pm.v[m];any|=m;maxpc=max(maxpc,pc(m));}for(M x=any;x;x&=x-1)++rowcap[j][bit(x)];totalcap[j]+=maxpc;}
 auto dfs=[&](auto&&self,int j,U pairs)->void{if((pairs|possible[j])!=pm.all)return;int deficit=0;for(int i=0;i<d;++i){if(deg[i]+rowcap[j][i]<3)return;deficit+=max(0,3-deg[i]);}if(deficit>totalcap[j])return;
 if(j==t){assert(pairs==pm.all);
 // Sort exclusive D rows by incidence to nonexclusive T columns, then exclusive T columns by full masks.
 M prev=0;bool have=false;for(int i=0;i<d;++i)if(!(b(D[i])&(a.C|a.S))){M row=0;for(int k=0;k<t;++k)if((b(T[k])&(a.C|a.S))&&(cols[k]&b(i)))row|=b(k);if(have&&row<prev)return;prev=row;have=true;}
 prev=0;have=false;for(int k=0;k<t;++k)if(!(b(T[k])&(a.C|a.S))){if(have&&cols[k]<prev)return;prev=cols[k];have=true;}
 Partial h=g;for(int k=0;k<t;++k)for(int i=0;i<d;++i)assert(h.set(D[i],T[k],cols[k]&b(i)));++ct.profiles;search(h,a,ct);return;}
 for(M m:opts[ord[j]]){bool ok=true;for(M u:used)if((u|m)==full(d)){ok=false;break;}if(!ok)continue;used.push_back(m);cols[ord[j]]=m;for(M x=m;x;x&=x-1)++deg[bit(x)];self(self,j+1,pairs|pm.v[m]);for(M x=m;x;x&=x-1)--deg[bit(x)];used.pop_back();}};
 dfs(dfs,0,0);
}

vector<vector<int>> autom(int c,const vector<M>&cols){int s=cols.size();vector<vector<int>>out;vector<int>p(c);iota(p.begin(),p.end(),0);do{vector<int>q(c+s);copy(p.begin(),p.end(),q.begin());vector<bool>used(s);bool ok=true;for(int j=0;j<s;++j){M z=0;for(M t=cols[j];t;t&=t-1)z|=b(p[bit(t)]);int k=0;while(k<s&&(used[k]||cols[k]!=z))++k;if(k==s){ok=false;break;}used[k]=true;q[c+j]=c+k;}if(ok)out.push_back(q);}while(next_permutation(p.begin(),p.end()));return out;}
M perm(M x,const vector<int>&p){M z=0;for(;x;x&=x-1)z|=b(p[bit(x)]);return z;}
void onebase(int c,const vector<M>&cols,Count&ct){int s=cols.size(),r=N-c-s;M C=full(c),S=full(c+s)^C;Partial base=base_graph(c,cols);auto aut=autom(c,cols);
 for(int u=0;u<c;++u)for(int v=c;v<c+s;++v)if(base.e[u]&b(v)){
 for(int d=6;d<=8;++d)for(int t=6;t<=8;++t)if(d+t<=c+s){
 for(int x=3;x<=r-2;++x)for(int y=2;y<=r-x;++y){M X=full(c+s+x)^full(c+s),Y=full(c+s+x+y)^full(c+s+x);
 for(M A:subsets(base.e[v]&C&~b(u),d-1-x))for(M B:subsets(S&~base.e[u],t-1-y)){
 array<M,4> tag={M(u),M(v),A,B};bool canon=true;for(auto&p:aut){array<M,4> z={M(p[u]),M(p[v]),perm(A,p),perm(B,p)};if(z<tag){canon=false;break;}}if(!canon)continue;
 M D=A|b(v)|X,T=B|b(u)|Y;assert(pc(D)==d&&pc(T)==t&&!(D&T));Partial g=base;if(!g.same(D,true)||!g.same(T,false))continue;++ct.configs;second_profiles(g,{C,S,D,T},ct);
 }}}}
}
int main(int argc,char**argv){int family=argc>1?atoi(argv[1]):-1,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):1000000000;Count ct;
 auto run=[&](int c,const vector<vector<M>>&vv,int f){if(family>=0&&family!=f)return;for(int i=lo;i<int(vv.size())&&i<hi;++i){onebase(c,vv[i],ct);cout<<"family "<<f<<" base "<<i<<" cumulative ";print(ct);}};
 auto tr=[](int c,const vector<vector<M>>&v){vector<vector<M>>w;for(auto&x:v)w.push_back(comp_transpose(c,x));return w;};
 if(family<0||family==0)run(6,base_profiles(6,6),0);
 if(family<0||family==1||family==2){auto z=base_profiles(6,7);run(6,z,1);run(7,tr(6,z),2);}
 if(family<0||family==3||family==4){auto z=base_profiles(6,8);run(6,z,3);run(8,tr(6,z),4);}
 if(family<0||family==5)run(7,base_profiles(7,7),5);
 cout<<"PASS ";print(ct);
}
