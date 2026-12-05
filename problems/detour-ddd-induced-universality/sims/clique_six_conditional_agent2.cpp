#include <bits/stdc++.h>
using namespace std; using R=array<int,6>;using E=pair<int,int>;
#ifdef WIDE_SUPPORT
// Fixed two-limb 256-bit support, with no external header dependency.
struct B {
 __uint128_t lo=0,hi=0;
 B(uint64_t a=0):lo(a){} B(__uint128_t a,__uint128_t b):lo(a),hi(b){}
 explicit operator bool() const{return lo||hi;}
 friend bool operator==(B a,B b){return a.lo==b.lo&&a.hi==b.hi;}
 friend bool operator!=(B a,B b){return !(a==b);}
 friend B operator&(B a,B b){return {a.lo&b.lo,a.hi&b.hi};}
 friend B operator|(B a,B b){return {a.lo|b.lo,a.hi|b.hi};}
 friend B operator~(B a){return {~a.lo,~a.hi};}
 friend B operator-(B a,uint64_t b){return {a.lo-b,a.hi-(a.lo<b)};}
 friend B operator<<(B a,unsigned s){if(s>=256)return {};if(s>=128)return {0,a.lo<<(s-128)};if(!s)return a;return {a.lo<<s,(a.hi<<s)|(a.lo>>(128-s))};}
 B& operator&=(B b){lo&=b.lo;hi&=b.hi;return *this;} B& operator|=(B b){lo|=b.lo;hi|=b.hi;return *this;}
}; constexpr int BCAP=256;
#else
using B=__uint128_t;constexpr int BCAP=128;
#endif
using V=uint64_t;using U=__uint128_t;
#ifdef WIDE_SUPPORT
int bit128(__uint128_t a){uint64_t lo=a;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(a>>64));}
int pop128(__uint128_t a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
int bit(B a){return a.lo?bit128(a.lo):128+bit128(a.hi);}int pop(B a){return pop128(a.lo)+pop128(a.hi);}
#else
int bit(B a){uint64_t lo=a;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(a>>64));}int pop(B a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
#endif
int vb(V a){return __builtin_ctzll(a);}int vc(V a){return __builtin_popcountll(a);}B eb(int i){return B(1)<<i;}V vv(int i){return V(1)<<i;}
struct Pack{array<array<U,2>,5> a{};void merge(const Pack&q){for(int d=0;d<5;d++)for(int k=0;k<2;k++)a[d][k]|=q.a[d][k];}};
struct Solver{
 int n; vector<int> g,s,out;vector<bool>sel;int rowid[40],selid[40],eno[40][40];V baseAdj[40]{},opAdj[40]{};vector<R> base;vector<E> edges;vector<Pack> singles;vector<vector<Pack>>pairs;vector<B>bad;B all;Pack bp;array<U,2>lsb{},guard{};vector<B> family,learned;map<array<int,3>,vector<B>> catalog;struct Conditional{B base;vector<B> supports;};map<array<int,3>,vector<Conditional>> conditional;uint64_t catcount=0,searchnodes=0;vector<tuple<B,vector<R>>>seed;int start,target,d,cap;uint64_t nodes=0,dead=0,rotprune=0,packprune=0,fulls=0,forced=0;bool verifyFull=false;
 Solver(vector<int> g):g(g){n=6+accumulate(g.begin(),g.end(),0);assert(n<=38);sel.resize(n);fill(rowid,rowid+40,-1);fill(selid,selid+40,-1);for(int i=0,p=0;i<6;i++){s.push_back(p);sel[p]=1;selid[p++]=i;for(int j=0;j<g[i];j++){rowid[p]=out.size();out.push_back(p++);}}for(int i=0;i<n;i++)baseAdj[i]=vv((i+1)%n)|vv((i+n-1)%n);for(int i:s)for(int j:s)if(i!=j)baseAdj[i]|=vv(j);for(int i=0;i<40;i++)for(int j=0;j<40;j++)eno[i][j]=-1;for(int i=0;i<(int)out.size();i++)lsb[i/16]|=U(1)<<(6*(i%16));for(int k=0;k<2;k++)guard[k]=lsb[k]<<3;}
 bool valid(R r){sort(r.begin(),r.end());for(int j=0;j<6;j++)if(r[j]<j)return false;return true;}
 // Weighted DP on selected vertices, current start, and extra-edge endpoints.
 R row(int w,const vector<E>& ex){vector<int>a=s;a.push_back(w);for(auto [u,v]:ex){a.push_back(u);a.push_back(v);}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());int k=a.size();vector<int> idx(n,-1);for(int j=0;j<k;j++)idx[a[j]]=j;int adj[40][40]={};V nb[40]{};auto add=[&](int u,int v,int z){u=idx[u];v=idx[v];adj[u][v]=adj[v][u]=max(adj[u][v],z);nb[u]|=vv(v);nb[v]|=vv(u);};for(int i=0;i<k;i++)add(a[i],a[(i+1)%k],(a[(i+1)%k]-a[i]+n)%n);for(auto u:s)for(auto v:s)if(u<v)add(u,v,1);for(auto [u,v]:ex)add(u,v,1);R r;r.fill(n);
 if(k<=17){vector<signed char>dp((1<<k)*k,-1);dp[(1<<idx[w])*k+idx[w]]=0;for(int mask=0;mask<(1<<k);mask++)if(mask>>idx[w]&1)for(int u=0;u<k;u++){int len=dp[mask*k+u];if(len<0)continue;for(V b=nb[u]&~V(mask);b;b&=b-1){int v=vb(b);auto&x=dp[(mask|(1<<v))*k+v];x=max<int>(x,len+adj[u][v]);}if(sel[a[u]])r[selid[a[u]]]=min(r[selid[a[u]]],n-1-len);}return r;}
 unordered_map<uint64_t,int>dp;bool fail=false;auto dfs=[&](auto&&self,V m,int u,int len)->void{uint64_t key=uint64_t(m)*k+u;auto it=dp.find(key);if(it!=dp.end()&&it->second>=len)return;dp[key]=len;if(sel[a[u]]){r[selid[a[u]]]=min(r[selid[a[u]]],n-1-len);if(!valid(r)){fail=true;return;}}for(V b=nb[u]&~m;b&&!fail;b&=b-1){int v=vb(b);self(self,m|vv(v),v,len+adj[u][v]);}};dfs(dfs,vv(idx[w]),idx[w],0);return r;}
 bool allrows(const vector<E>&ex,vector<R>&rs){rs.resize(n);for(int w:out){rs[w]=row(w,ex);if(!valid(rs[w]))return false;}return true;}
 Pack pack(const vector<R>&rs){Pack q;for(int w:out){int i=rowid[w];for(int j=0;j<6;j++)for(int d=rs[w][j];d<5;d++)q.a[d][i/16]|=U(1)<<(6*(i%16)+j);}return q;}
 bool packvalid(const Pack&p){for(int d=0;d<5;d++)for(int k=0;k<2;k++){U x=p.a[d][k],sum=0;for(int t=0;t<6;t++)sum+=(x>>t)&lsb[k];if((sum+lsb[k]*(6-d))&guard[k])return false;}return true;}
 unsigned knownRow(const Pack&p,int w,int d){if(d>=5)return 0;int i=rowid[w];return (p.a[d][i/16]>>(6*(i%16)))&63;}
 void setup(){assert(allrows({},base));bp=pack(base);assert(packvalid(bp));for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){if(baseAdj[u]&vv(v))continue;vector<R>rs;if(allrows({{u,v}},rs)){int i=edges.size();if(i>=BCAP-1){cerr<<"CAPACITY "<<i+1<<endl;exit(42);}eno[u][v]=eno[v][u]=i;opAdj[u]|=vv(v);opAdj[v]|=vv(u);edges.emplace_back(u,v);singles.push_back(pack(rs));seed.emplace_back(eb(i),move(rs));}}int p=edges.size();if(p>=BCAP){cerr<<"CAPACITY "<<p<<endl;exit(42);};all=eb(p)-1;bad.resize(p);pairs.assign(p,vector<Pack>(p));for(int i=0;i<p;i++)for(int j=0;j<i;j++){vector<R>rs;if(!allrows({edges[i],edges[j]},rs)){bad[i]|=eb(j);bad[j]|=eb(i);}else{pairs[i][j]=pairs[j][i]=pack(rs);seed.emplace_back(eb(i)|eb(j),move(rs));}}cerr<<"allowed="<<p<<" seeds="<<seed.size()<<endl;}
 bool subset(B a,B b){return(a&b)==a;}bool covered(B c){for(B x:family)if(subset(x,c))return true;return false;}void addFam(B c){if(covered(c))return;family.erase(remove_if(family.begin(),family.end(),[&](B x){return subset(c,x);}),family.end());family.push_back(c);}
 struct State{B C=0,avail=0;Pack known;V path[40]{},comp[40]{};unsigned char rem[40]{};int left=0,omitBudget=0;V active=0;};
 bool addOpt(State&st,int e){B b=eb(e);if(st.C&b)return true;if(!(st.avail&b))return false;st.known.merge(singles[e]);for(B x=st.C;x;x&=x-1)st.known.merge(pairs[e][bit(x)]);if(!packvalid(st.known)){packprune++;return false;}st.C|=b;st.avail&=~bad[e];for(B c:learned){B miss=c&~st.C;if(!miss)return false;if(pop(miss)==1)st.avail&=~miss;}return true;}
 bool canOmit(const State&st,int u){return st.omitBudget>0 && u!=start && u!=target && st.rem[u]==2 && !st.path[u];}
 void omit(State&st,int u){assert(canOmit(st,u));st.active&=~vv(u);st.comp[u]=0;st.rem[u]=0;--st.omitBudget;--st.left;}
 bool endpointJoin(const State&st,V c){if(!(c&vv(start))||!(c&vv(target))||c==st.active)return true;V rest=st.active&~c;if(vc(rest)>st.omitBudget)return false;for(V b=rest;b;b&=b-1)if(st.path[vb(b)])return false;return true;}
 bool join(State&st,int u,int v){if(!st.rem[u]||!st.rem[v]||(st.comp[u]&vv(v)))return false;V c=st.comp[u]|st.comp[v];if(!endpointJoin(st,c))return false;int e=eno[u][v];if(e>=0&&!addOpt(st,e))return false;assert(e>=0||(baseAdj[u]&vv(v)));st.path[u]|=vv(v);st.path[v]|=vv(u);--st.rem[u];--st.rem[v];--st.left;for(V b=c;b;b&=b-1)st.comp[vb(b)]=c;if((c&vv(start))&&(c&vv(target)))for(V b=st.active&~c;b;b&=b-1)omit(st,vb(b));return true;}
 V adjAvail(int u,const State&st){V b=opAdj[u]&st.active,x=baseAdj[u]&st.active;for(;b;b&=b-1){int v=vb(b);if(st.avail&eb(eno[u][v]))x|=vv(v);}return x;}
 V neigh(int u,const State&st,V free){V x=adjAvail(u,st)&free&~st.comp[u];V z=x;for(;z;z&=z-1){int v=vb(z);V c=st.comp[u]|st.comp[v];if(!endpointJoin(st,c))x&=~vv(v);}return x;}
 bool orientation(const State&st){if(d>=5)return true;unsigned targetbit=1u<<selid[target],fixed=knownRow(st.known,start,d)|targetbit;if(__builtin_popcount(fixed)>cap)return false;uint64_t masks=1ULL<<fixed;V tnb=baseAdj[target],wnb=baseAdj[start];for(V x=opAdj[target];x;x&=x-1){int v=vb(x);if(st.C&eb(eno[target][v]))tnb|=vv(v);}for(V x=opAdj[start];x;x&=x-1){int v=vb(x);if(st.C&eb(eno[start][v]))wnb|=vv(v);}for(V b=st.active;b;){int v=vb(b);V c=st.comp[v];b&=~c;if(vc(c)<=1)continue;int first=-1,last=-1;for(V z=c;z;z&=z-1){int u=vb(z);if(vc(st.path[u])==1){if(first<0)first=u;else last=u;}}assert(first>=0&&last>=0);vector<int> seq;for(int prev=-1,u=first;u>=0;){seq.push_back(u);V x=st.path[u]&~(prev<0?0:vv(prev));prev=u;u=x?vb(x):-1;}assert(seq.size()==(size_t)vc(c)&&seq.back()==last);
 bool af=true,ar=true;if(c&vv(start)){af=first==start;ar=last==start;}if(c&vv(target)){af=af&&last==target;ar=ar&&first==target;}assert(af||ar);
 auto orient=[&](vector<int>&q,bool&ok){if(!ok)return 0u;int k=q.size();unsigned suffix[40]={};for(int i=k-2;i>=0;i--){suffix[i]=suffix[i+1];if(sel[q[i+1]]&&(tnb&vv(q[i])))suffix[i]|=1u<<selid[q[i+1]];}unsigned rev=0;for(int i=0;i<k-1;i++){int x=q[i],y=q[i+1];if(x!=start&&!sel[x]&&(wnb&vv(y))){unsigned m=knownRow(st.known,x,d)|targetbit|rev|suffix[i+1];if(__builtin_popcount(m)>cap){ok=false;return 0u;}}if(sel[x]&&(tnb&vv(y)))rev|=1u<<selid[x];}return suffix[0];};unsigned fwd=orient(seq,af);reverse(seq.begin(),seq.end());unsigned rev=orient(seq,ar);uint64_t next=0;while(masks){int m=__builtin_ctzll(masks);masks&=masks-1;unsigned a=m|fwd,z=m|rev;if(af&&__builtin_popcount(a)<=cap)next|=1ULL<<a;if(ar&&__builtin_popcount(z)<=cap)next|=1ULL<<z;}masks=next;if(!masks)return false;}return true;}
 void output(B c){cout<<"SUPPORT";for(B b=c;b;b&=b-1){auto [u,v]=edges[bit(b)];cout<<" "<<u<<","<<v;}cout<<"\n";}
 void dfs(State st){++nodes;if(nodes%1000000==0)cerr<<"nodes="<<nodes<<" fam="<<family.size()<<" full="<<fulls<<" rot="<<rotprune<<" pack="<<packprune<<" forced="<<forced<<endl;if(covered(st.C))return;for(B c:learned)if(subset(c,st.C))return;if(!orientation(st)){++rotprune;return;}if(!st.left){++fulls;assert(st.comp[start]==st.active);if(verifyFull){vector<E>es;for(B b=st.C;b;b&=b-1)es.push_back(edges[bit(b)]);vector<R>rs;if(!allrows(es,rs)){learned.push_back(st.C);return;}}addFam(st.C);return;}
 V free=0;for(V b=st.active;b;b&=b-1)if(st.rem[vb(b)])free|=vv(vb(b));int best=-1,score=INT_MAX;V choices=0;for(V b=free;b;b&=b-1){int u=vb(b),r=st.rem[u];V x=neigh(u,st,free);int k=vc(x);bool can=canOmit(st,u);if(k<r&&!can){++dead;return;}int z=(r==1?k:k*(k-1)/2)+can;if(z<score){score=z;best=u;choices=x;}}assert(best>=0&&score>0);int r=st.rem[best];if(score==1)++forced;vector<int> cand;for(V b=choices&baseAdj[best];b;b&=b-1)cand.push_back(vb(b));for(V b=choices&~baseAdj[best];b;b&=b-1)cand.push_back(vb(b));for(int i=0;i<(int)cand.size();i++){State a=st;if(!join(a,best,cand[i]))continue;if(r==1)dfs(a);else for(int j=i+1;j<(int)cand.size();j++){State b=a;if(join(b,best,cand[j]))dfs(b);}}if(canOmit(st,best)){omit(st,best);dfs(st);}}

 void initSearch(int w,int t,int dd){start=w;target=t;d=dd;cap=d+1;assert(!sel[w]&&sel[t]);family.clear();for(auto& [b,r]:seed)if(r[w][selid[t]]<=d)addFam(b);for(int k=0;k<d;k++){auto it=catalog.find({w,t,k});if(it!=catalog.end())for(B b:it->second)addFam(b);}for(B c:learned)family.erase(remove_if(family.begin(),family.end(),[&](B b){return subset(c,b);}),family.end());}
 void solve(int w,int t,int dd){initSearch(w,t,dd);cerr<<"initial fam="<<family.size()<<endl;V full=vv(n)-1;State st;st.avail=all;st.known=bp;st.active=full;st.left=n-1;st.omitBudget=d;for(V b=st.active;b;b&=b-1){int u=vb(b);st.rem[u]=(u==w||u==t)?1:2;st.comp[u]=vv(u);}uint64_t old=nodes;dfs(st);cerr<<"DONE nodes="<<nodes-old<<" fam="<<family.size()<<" full="<<fulls<<" rot="<<rotprune<<" pack="<<packprune<<" forced="<<forced<<" learned="<<learned.size()<<endl;cout<<"FINAL\n";for(B b:family)output(b);}
 vector<B>& getCat(int w,int t,int dd){array<int,3>key{w,t,dd};auto it=catalog.find(key);if(it!=catalog.end())return it->second;assert(dd<base[w][selid[t]]);initSearch(w,t,dd);V full=vv(n)-1;State st;st.avail=all;st.known=bp;st.active=full;st.left=n-1;st.omitBudget=d;for(V b=st.active;b;b&=b-1){int u=vb(b);st.rem[u]=(u==w||u==t)?1:2;st.comp[u]=vv(u);}uint64_t old=nodes;dfs(st);auto out=family;for(B c:learned)out.erase(remove_if(out.begin(),out.end(),[&](B b){return subset(c,b);}),out.end());++catcount;cerr<<"CAT "<<catcount<<" "<<w<<","<<t<<","<<dd<<" nodes="<<nodes-old<<" fam="<<out.size()<<" cumulative="<<nodes<<" learned="<<learned.size()<<endl;return catalog.emplace(key,move(out)).first->second;}
 bool compatible(B C){Pack p=bp;B done=0;for(B b=C;b;b&=b-1){int e=bit(b);if(bad[e]&done)return false;p.merge(singles[e]);for(B x=done;x;x&=x-1)p.merge(pairs[e][bit(x)]);done|=eb(e);}if(!packvalid(p))return false;for(B c:learned)if(subset(c,C))return false;return true;}
 void learn(B C){for(B b:learned)if(subset(b,C))return;learned.erase(remove_if(learned.begin(),learned.end(),[&](B b){return subset(C,b);}),learned.end());learned.push_back(C);}
 void minimize(vector<B>&f,B c){for(B b:f)if(subset(b,c))return;f.erase(remove_if(f.begin(),f.end(),[&](B b){return subset(c,b);}),f.end());f.push_back(c);}
 vector<B> getCond(B C,int w,int t,int dd){
  array<int,3>key{w,t,dd};auto& bank=conditional[key];const Conditional* best=nullptr;
  for(const auto& z:bank)if(subset(z.base,C)&&(!best||z.supports.size()<best->supports.size()))best=&z;
  if(best){vector<B> f;for(B X:best->supports)if(compatible(C|X))minimize(f,X&~C);return f;}
  start=w;target=t;d=dd;cap=d+1;family.clear();
  for(auto& [x,r]:seed)if(r[w][selid[t]]<=d&&compatible(C|x))addFam(C|x);
  for(int k=0;k<d;k++){auto it=conditional.find({w,t,k});if(it!=conditional.end())for(const auto& z:it->second)if(subset(z.base,C))for(B x:z.supports)if(compatible(C|x))addFam(C|x);}
  State st;st.avail=all;st.known=bp;st.active=vv(n)-1;st.left=n-1;st.omitBudget=d;
  for(V b=st.active;b;b&=b-1){int u=vb(b);st.rem[u]=(u==w||u==t)?1:2;st.comp[u]=vv(u);}
  for(B b=C;b;b&=b-1)if(!addOpt(st,bit(b)))return {};
  for(B x:learned){B miss=x&~C;if(!miss)return {};if(pop(miss)==1)st.avail&=~miss;}
  uint64_t old=nodes;dfs(st);++catcount;vector<B> f;for(B x:family)if(compatible(x))minimize(f,x&~C);
  vector<B> full;for(B x:f)full.push_back(C|x);bank.push_back({C,move(full)});
  if(catcount%100==0||nodes-old>1000000)cerr<<"COND "<<catcount<<" "<<w<<","<<t<<","<<dd<<" C="<<pop(C)<<" nodes="<<nodes-old<<" fam="<<f.size()<<" learned="<<learned.size()<<endl;
  return f;
 }
 void learnRow(B C,int w){B Q=C;for(B b=C;b;b&=b-1){B X=Q&~eb(bit(b));vector<E>es;for(B z=X;z;z&=z-1)es.push_back(edges[bit(z)]);if(!valid(row(w,es)))Q=X;}learn(Q);}
 bool search(B C){++searchnodes;if(!compatible(C))return false;
  vector<R>rs;if(!C)rs=base;else{vector<E>es;for(B b=C;b;b&=b-1)es.push_back(edges[bit(b)]);if(!allrows(es,rs)){for(int w:out)if(!valid(rs[w])){learnRow(C,w);break;}return false;}}
  bool distinct=true;for(int w:out){R r=rs[w];sort(r.begin(),r.end());for(int j=1;j<6;j++)if(r[j]==r[j-1])distinct=false;}
  if(distinct){cout<<"FOUND ";output(C);for(int w:out){cout<<"ROW "<<w;for(int z:rs[w])cout<<" "<<z;cout<<"\n";}return true;}
  struct Req{int d,w,mask,k;};map<array<int,3>,int>uniq;
  for(int w:out)for(int U:rs[w])for(int dd=0;dd<U;dd++){int mask=0;for(int j=0;j<6;j++)if(dd<rs[w][j]&&rs[w][j]<=U)mask|=1<<j;int k=__builtin_popcount((unsigned)mask)-(U-dd);if(k>0)uniq[{dd,w,mask}]=max(uniq[{dd,w,mask}],k);}
  vector<Req>req;for(auto [key,k]:uniq)req.push_back({key[0],key[1],key[2],k});assert(!req.empty());
  sort(req.begin(),req.end(),[](Req a,Req b){return array<int,4>{a.d,__builtin_popcount((unsigned)a.mask)-a.k,a.w,a.mask}<array<int,4>{b.d,__builtin_popcount((unsigned)b.mask)-b.k,b.w,b.mask};});
  vector<B> best;bool first=true;map<array<int,3>,vector<B>> cache;auto get=[&](int w,int t,int dd)->vector<B>&{array<int,3>key{w,t,dd};auto it=cache.find(key);if(it!=cache.end())return it->second;return cache.emplace(key,getCond(C,w,s[t],dd)).first->second;};
  int nreq=0;for(auto r:req){if(!first&&nreq>=4)break;++nreq;vector<pair<int,int>>good;for(int t=0;t<6;t++)if(r.mask>>t&1){auto&f=get(r.w,t,r.d);if(!f.empty())good.emplace_back(f.size(),t);}int p=good.size();if(p<r.k){learn(C);return false;}sort(good.begin(),good.end());vector<B>f;for(int j=0;j<p-r.k+1;j++)for(B X:get(r.w,good[j].second,r.d))minimize(f,X);assert(!f.empty());if(first||f.size()<best.size()){best=move(f);first=false;}if(best.size()==1)break;}
  assert(!first);sort(best.begin(),best.end(),[](B a,B b){return pop(a)<pop(b);});for(B X:best){assert(X);if(search(C|X))return true;}learn(C);if(searchnodes%100==0)cerr<<"SEARCH "<<searchnodes<<" cats="<<catcount<<" learned="<<learned.size()<<endl;return false;
 }


};
int main(int argc,char**argv){if(argc!=7&&argc!=10&&argc!=11){cerr<<"usage: solver g0 g1 g2 g3 g4 g5 [w t d [verify]]\n";return 2;}vector<int>g;for(int i=1;i<=6;i++)g.push_back(atoi(argv[i]));if(*min_element(g.begin(),g.end())<2||accumulate(g.begin(),g.end(),0)>32)return 2;Solver S(g);S.setup();if(argc==7){bool yes=S.search(0);cout<<(yes?"FOUND":"EXCLUDED")<<" search="<<S.searchnodes<<" cats="<<S.catcount<<" cover="<<S.nodes<<" full="<<S.fulls<<" learned="<<S.learned.size()<<" rot="<<S.rotprune<<" pack="<<S.packprune<<endl;}else{S.verifyFull=argc>=11;S.solve(atoi(argv[7]),atoi(argv[8]),atoi(argv[9]));}}
