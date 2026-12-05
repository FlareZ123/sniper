#include <bits/stdc++.h>
using namespace std;
using V=uint64_t; using U=__uint128_t; using R=array<int,6>; using E=pair<int,int>;
struct B {
 U lo=0,hi=0; B(uint64_t a=0):lo(a){} B(U a,U b):lo(a),hi(b){}
 explicit operator bool()const{return lo||hi;}
 friend bool operator==(B a,B b){return a.lo==b.lo&&a.hi==b.hi;}
 friend bool operator!=(B a,B b){return !(a==b);}
 friend B operator&(B a,B b){return {a.lo&b.lo,a.hi&b.hi};}
 friend B operator|(B a,B b){return {a.lo|b.lo,a.hi|b.hi};}
 friend B operator~(B a){return {~a.lo,~a.hi};}
 friend B operator-(B a,uint64_t b){return {a.lo-b,a.hi-(a.lo<b)};}
 friend B operator<<(B a,unsigned s){if(s>=256)return {};if(s>=128)return {0,a.lo<<(s-128)};if(!s)return a;return {a.lo<<s,(a.hi<<s)|(a.lo>>(128-s))};}
 B& operator&=(B b){lo&=b.lo;hi&=b.hi;return *this;} B& operator|=(B b){lo|=b.lo;hi|=b.hi;return *this;}
};
int bit128(U a){uint64_t x=a;return x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(a>>64));}
int pop128(U a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
int bit(B a){return a.lo?bit128(a.lo):128+bit128(a.hi);} int pop(B a){return pop128(a.lo)+pop128(a.hi);}
int vb(V a){return __builtin_ctzll(a);} int vc(V a){return __builtin_popcountll(a);} B eb(int i){return B(1)<<i;} V vv(int i){return V(1)<<i;}
int pc(unsigned a){return __builtin_popcount(a);} bool subset(B a,B b){return (a&b)==a;}
struct Pack{array<array<U,2>,5> a{};void merge(const Pack&q){for(int d=0;d<5;d++)for(int k=0;k<2;k++)a[d][k]|=q.a[d][k];}};
struct Solver{
 int n,flags;vector<int> g,s,out;bool sel[40]{};int rowid[40],selid[40],eno[40][40];V baseAdj[40]{},opAdj[40]{};unsigned baseSn[40]{};
 vector<R> base;vector<E> edges;vector<Pack> singles;vector<vector<Pack>>pairs;vector<B>bad;B all;Pack bp;array<U,2>lsb{},guard{};
 vector<B> learned;vector<tuple<B,vector<R>>>seed;map<array<int,3>,vector<B>>seedCache;
 int start,target,d,cap;uint64_t nodes=0,dead=0,rotprune=0,orderprune=0,packprune=0,cutprune=0,cutforced=0,pairprune=0,fulls=0,forced=0,closureprune=0,closurestates=0,searchnodes=0,cats=0,seedtries=0;
 Solver(vector<int> g,int flags):flags(flags),g(g){n=6+accumulate(g.begin(),g.end(),0);assert(n<=38);fill(rowid,rowid+40,-1);fill(selid,selid+40,-1);for(int i=0,p=0;i<6;i++){s.push_back(p);sel[p]=1;selid[p++]=i;for(int j=0;j<g[i];j++){rowid[p]=out.size();out.push_back(p++);}}for(int i=0;i<n;i++)baseAdj[i]=vv((i+1)%n)|vv((i+n-1)%n);for(int i:s)for(int j:s)if(i!=j)baseAdj[i]|=vv(j);for(int i=0;i<n;i++)for(int j=0;j<6;j++)if(baseAdj[i]&vv(s[j]))baseSn[i]|=1u<<j;for(int i=0;i<40;i++)for(int j=0;j<40;j++)eno[i][j]=-1;for(int i=0;i<(int)out.size();i++)lsb[i/16]|=U(1)<<(6*(i%16));for(int k=0;k<2;k++)guard[k]=lsb[k]<<3;}
 bool valid(R r){sort(r.begin(),r.end());for(int j=0;j<6;j++)if(r[j]<j)return false;return true;}
 // Exact path lengths after contracting unmarked degree-two cycle segments.
 R row(int w,const vector<E>& ex){vector<int>a=s;a.push_back(w);for(auto [u,v]:ex){a.push_back(u);a.push_back(v);}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());int k=a.size();int idx[40];fill(idx,idx+40,-1);for(int j=0;j<k;j++)idx[a[j]]=j;int adj[40][40]={};V nb[40]{};auto add=[&](int u,int v,int z){u=idx[u];v=idx[v];adj[u][v]=adj[v][u]=max(adj[u][v],z);nb[u]|=vv(v);nb[v]|=vv(u);};for(int i=0;i<k;i++)add(a[i],a[(i+1)%k],(a[(i+1)%k]-a[i]+n)%n);for(auto u:s)for(auto v:s)if(u<v)add(u,v,1);for(auto [u,v]:ex)add(u,v,1);R r;r.fill(n);
 if(k<=17){vector<signed char>dp((1<<k)*k,-1);dp[(1<<idx[w])*k+idx[w]]=0;for(int mask=0;mask<(1<<k);mask++)if(mask>>idx[w]&1)for(int u=0;u<k;u++){int len=dp[mask*k+u];if(len<0)continue;for(V b=nb[u]&~V(mask);b;b&=b-1){int v=vb(b);auto&x=dp[(mask|(1<<v))*k+v];x=max<int>(x,len+adj[u][v]);}if(sel[a[u]]){r[selid[a[u]]]=min(r[selid[a[u]]],n-1-len);}}return r;}
 unordered_map<uint64_t,int>dp;bool fail=false;auto dfs=[&](auto&&self,V m,int u,int len)->void{uint64_t key=uint64_t(m)*k+u;auto it=dp.find(key);if(it!=dp.end()&&it->second>=len)return;dp[key]=len;if(sel[a[u]]){r[selid[a[u]]]=min(r[selid[a[u]]],n-1-len);if(!valid(r)){fail=true;return;}}for(V b=nb[u]&~m;b&&!fail;b&=b-1){int v=vb(b);self(self,m|vv(v),v,len+adj[u][v]);}};dfs(dfs,vv(idx[w]),idx[w],0);return r;}
 bool allrows(const vector<E>&ex,vector<R>&rs){rs.resize(n);for(int w:out){rs[w]=row(w,ex);if(!valid(rs[w]))return false;}return true;}
 Pack pack(const vector<R>&rs){Pack q;for(int w:out){int i=rowid[w];for(int j=0;j<6;j++)for(int d=rs[w][j];d<5;d++)q.a[d][i/16]|=U(1)<<(6*(i%16)+j);}return q;}
 bool packvalid(const Pack&p){for(int d=0;d<5;d++)for(int k=0;k<2;k++){U x=p.a[d][k],sum=0;for(int t=0;t<6;t++)sum+=(x>>t)&lsb[k];if((sum+lsb[k]*(6-d))&guard[k])return false;}return true;}
 unsigned knownRow(const Pack&p,int w,int d){if(d>=5)return 0;int i=rowid[w];return (p.a[d][i/16]>>(6*(i%16)))&63;}
 bool setup(){if(!allrows({},base))return false;bp=pack(base);assert(packvalid(bp));for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){if(baseAdj[u]&vv(v))continue;vector<R>rs;if(allrows({{u,v}},rs)){int i=edges.size();if(i>=255){cerr<<"CAPACITY "<<i+1<<endl;exit(42);}eno[u][v]=eno[v][u]=i;opAdj[u]|=vv(v);opAdj[v]|=vv(u);edges.emplace_back(u,v);singles.push_back(pack(rs));seed.emplace_back(eb(i),move(rs));}}int p=edges.size();all=eb(p)-1;bad.resize(p);pairs.assign(p,vector<Pack>(p));cerr<<"single allowed="<<p<<endl;for(int i=0;i<p;i++)for(int j=0;j<i;j++){vector<R>rs;if(!allrows({edges[i],edges[j]},rs)){bad[i]|=eb(j);bad[j]|=eb(i);}else{pairs[i][j]=pairs[j][i]=pack(rs);seed.emplace_back(eb(i)|eb(j),move(rs));}}cerr<<"allowed="<<p<<" seeds="<<seed.size()<<endl;return true;}
 struct State{B C=0,avail=0;Pack known;V path[40]{},comp[40]{},adj[40]{};unsigned sn[40]{};unsigned char rem[40]{};int left=0,omitBudget=0;V active=0;};
 bool compatible(B C){Pack p=bp;B done=0;for(B b=C;b;b&=b-1){int e=bit(b);if(bad[e]&done)return false;p.merge(singles[e]);for(B x=done;x;x&=x-1)p.merge(pairs[e][bit(x)]);done|=eb(e);}if(!packvalid(p))return false;for(B c:learned)if(subset(c,C))return false;return true;}
 void learn(B C){for(B b:learned)if(subset(b,C))return;learned.erase(remove_if(learned.begin(),learned.end(),[&](B b){return subset(C,b);}),learned.end());learned.push_back(C);}
 bool addOpt(State&st,int e){B b=eb(e);if(st.C&b)return true;if(!(st.avail&b))return false;st.known.merge(singles[e]);for(B x=st.C;x;x&=x-1)st.known.merge(pairs[e][bit(x)]);if(!packvalid(st.known)){packprune++;return false;}st.C|=b;st.avail&=~bad[e];auto [u,v]=edges[e];st.adj[u]|=vv(v);st.adj[v]|=vv(u);if(sel[v])st.sn[u]|=1u<<selid[v];if(sel[u])st.sn[v]|=1u<<selid[u];for(B c:learned){B miss=c&~st.C;if(!miss)return false;if(pop(miss)==1)st.avail&=~miss;}return true;}
 bool canOmit(const State&st,int u){return st.omitBudget>0 && u!=start && u!=target && st.rem[u]==2 && !st.path[u];}
 void omit(State&st,int u){assert(canOmit(st,u));st.active&=~vv(u);st.comp[u]=0;st.rem[u]=0;--st.omitBudget;--st.left;}
 bool endpointJoin(const State&st,V c){if(!(c&vv(start))||!(c&vv(target))||c==st.active)return true;V rest=st.active&~c;if(vc(rest)>st.omitBudget)return false;for(V b=rest;b;b&=b-1)if(st.path[vb(b)])return false;return true;}
 bool join(State&st,int u,int v){if(!st.rem[u]||!st.rem[v]||(st.comp[u]&vv(v)))return false;V c=st.comp[u]|st.comp[v];if(!endpointJoin(st,c))return false;int e=eno[u][v];if(e>=0&&!addOpt(st,e))return false;assert(e>=0||(baseAdj[u]&vv(v)));st.path[u]|=vv(v);st.path[v]|=vv(u);--st.rem[u];--st.rem[v];--st.left;for(V b=c;b;b&=b-1)st.comp[vb(b)]=c;if((c&vv(start))&&(c&vv(target)))for(V b=st.active&~c;b;b&=b-1)omit(st,vb(b));return true;}
 V adjAvail(int u,const State&st){V b=opAdj[u]&st.active,x=baseAdj[u]&st.active;for(;b;b&=b-1){int v=vb(b);if(st.avail&eb(eno[u][v]))x|=vv(v);}return x;}
 V neigh(int u,const State&st,V free){V x=adjAvail(u,st)&free&~st.comp[u];for(V z=x;z;z&=z-1){int v=vb(z);V c=st.comp[u]|st.comp[v];if(!endpointJoin(st,c))x&=~vv(v);}return x;}
 using A=array<unsigned,6>;
 struct Choice{bool ok=false;unsigned m=0;A f{},r{};array<int,6>pred{},succ{},pos{};};
 struct Info{V c=0;vector<int>q;bool af=false,ar=false;A f{},r{},both{};Choice opt[2];};
 // Cross-component partial-order relaxation of clique pivots and double terminal rotations.
 bool orderCompatible(const State&st,const vector<Info>& qv,unsigned fixed,int head,int tail){
  int tid=selid[target];unsigned tb=1u<<tid;vector<int>ids;for(int i=0;i<(int)qv.size();i++){bool has=false;for(int u:qv[i].q)if(sel[u])has=true;if(has)ids.push_back(i);}
  int m=ids.size();if(m<2)return true;assert(m<=6);
  for(unsigned M=0;M<64;M++)if((M&fixed)==fixed&&pc(M)==cap){
   unsigned dom[6]{};bool possible=true;for(int i=0;i<m;i++){for(int o=0;o<2;o++){auto &a=qv[ids[i]].opt[o];if(a.ok&&!(a.m&~M))dom[i]|=1u<<o;}if(!dom[i])possible=false;}if(!possible)continue;
   // Relation 1 = i before j, 2 = j before i. Both -> contradiction.
   unsigned rel[6][6][2][2]{};
   for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int a=0;a<2;a++)if(dom[i]>>a&1)for(int b=0;b<2;b++)if(dom[j]>>b&1){
    const Choice &X=qv[ids[i]].opt[a],&Y=qv[ids[j]].opt[b];unsigned r=0;
    if(ids[i]==head||ids[j]==tail)r|=1;if(ids[j]==head||ids[i]==tail)r|=2;
    auto adjacent=[&](int u,int v){return u>=0&&v>=0&&(st.adj[u]&vv(v));};
    for(int p=0;p<6;p++)if(p!=tid&&X.succ[p]>=0)for(int q=0;q<6;q++)if(q!=tid&&Y.pos[q]>=0){
     if(adjacent(X.succ[p],Y.succ[q])){if(!(M>>q&1))r|=2;if(!(M>>p&1))r|=1;}
     if(!(M>>q&1)&&adjacent(X.succ[p],Y.pred[q]))r|=1;
    }
    for(int q=0;q<6;q++)if(q!=tid&&Y.succ[q]>=0)for(int p=0;p<6;p++)if(p!=tid&&X.pos[p]>=0&&!(M>>p&1)&&adjacent(Y.succ[q],X.pred[p]))r|=2;
    for(unsigned z=X.f[tid]&~tb;z;z&=z-1){int y=__builtin_ctz(z);if(Y.f[y]&~M)r|=1;if(Y.r[y]&~M)r|=2;}
    for(unsigned z=Y.f[tid]&~tb;z;z&=z-1){int y=__builtin_ctz(z);if(X.f[y]&~M)r|=2;if(X.r[y]&~M)r|=1;}
    rel[i][j][a][b]=r;
   }
   int chosen[6]{};auto dfs=[&](auto&&self,int i,array<unsigned,6> before)->bool{
    if(i==m)return true;
    for(int a=0;a<2;a++)if(dom[i]>>a&1){auto z=before;bool ok=true;
     for(int j=0;j<i;j++){unsigned r=rel[j][i][chosen[j]][a];if(r==3){ok=false;break;}if(r&1)z[j]|=1u<<i;if(r&2)z[i]|=1u<<j;}
     if(!ok)continue;for(int k=0;k<=i;k++)for(int j=0;j<=i;j++)if(z[j]>>k&1)z[j]|=z[k];for(int j=0;j<=i;j++)if(z[j]>>j&1)ok=false;
     if(ok){chosen[i]=a;if(self(self,i+1,z))return true;}
    }return false;
   };if(dfs(dfs,0,{}))return true;
  }return false;
 }
 bool orientation(const State&st){
  if(d>=5)return true;
  int tid=selid[target];unsigned tb=1u<<tid,fixed=knownRow(st.known,start,d)|tb;if(pc(fixed)>cap)return false;
  const unsigned*sn=st.sn;V wnb=st.adj[start];vector<Info>qv;int head=-1,tail=-1;
  for(V b=st.active;b;){int v=vb(b);V c=st.comp[v];b&=~c;if(vc(c)<=1)continue;int first=-1,last=-1;for(V z=c;z;z&=z-1){int u=vb(z);if(vc(st.path[u])==1){if(first<0)first=u;else last=u;}}
   assert(first>=0&&last>=0);Info I;I.c=c;for(int prev=-1,u=first;u>=0;){I.q.push_back(u);V x=st.path[u]&~(prev<0?0:vv(prev));prev=u;u=x?vb(x):-1;}assert(I.q.size()==(size_t)vc(c)&&I.q.back()==last);I.af=I.ar=true;
   if(c&vv(start)){I.af=first==start;I.ar=last==start;head=qv.size();}if(c&vv(target)){I.af=I.af&&last==target;I.ar=I.ar&&first==target;tail=qv.size();}assert(I.af||I.ar);
   for(size_t j=0;j+1<I.q.size();j++){int x=I.q[j],y=I.q[j+1];if(sel[y])for(unsigned m=sn[x];m;m&=m-1)I.f[__builtin_ctz(m)]|=1u<<selid[y];if(sel[x])for(unsigned m=sn[y];m;m&=m-1)I.r[__builtin_ctz(m)]|=1u<<selid[x];}
   for(int j=0;j<6;j++)I.both[j]=I.f[j]&I.r[j];qv.push_back(move(I));
  }
  int cnt=qv.size();vector<A>pre(cnt+1),suf(cnt+1);for(int i=0;i<cnt;i++)for(int j=0;j<6;j++)pre[i+1][j]=pre[i][j]|qv[i].both[j];for(int i=cnt-1;i>=0;i--)for(int j=0;j<6;j++)suf[i][j]=suf[i+1][j]|qv[i].both[j];
  auto knownDir=[&](int i,bool rev,int j)->unsigned{if(i<0)return 0;const Info&I=qv[i];assert(I.af!=I.ar);return (I.af!=rev)?I.f[j]:I.r[j];};uint64_t masks=1ULL<<fixed;
  for(int i=0;i<cnt;i++){Info&I=qv[i];A second{};for(int j=0;j<6;j++)second[j]=pre[i][j]|suf[i+1][j]|(head!=i?knownDir(head,false,j):0)|(tail!=i?knownDir(tail,true,j):0);
   unsigned startOther=pre[i][tid]|suf[i+1][tid]|(head!=i?knownDir(head,true,tid):0)|(tail!=i?knownDir(tail,false,tid):0);
   auto orient=[&](const vector<int>&q,bool ok,const A&F,const A&Rr)->Choice{Choice ch;ch.ok=ok;ch.f=F;ch.r=Rr;ch.pred.fill(-1);ch.succ.fill(-1);ch.pos.fill(-1);if(!ok)return ch;unsigned m=F[tid];if(pc(fixed|m)>cap){ch.ok=false;return ch;}
    int k=q.size();unsigned fs[40]={};A rs[40]{};for(int z=k-2;z>=0;--z){int x=q[z],y=q[z+1];fs[z]=fs[z+1];rs[z]=rs[z+1];if(sel[y]&&(sn[x]&tb))fs[z]|=1u<<selid[y];if(d>0&&sel[x])for(unsigned h=sn[y];h;h&=h-1)rs[z][__builtin_ctz(h)]|=1u<<selid[x];}
    unsigned rp=0;A fp{};for(int z=0;z<k-1;z++){int x=q[z],y=q[z+1];if(x!=start&&!sel[x]&&(wnb&vv(y))){unsigned h=knownRow(st.known,x,d)|tb|rp|fs[z+1]|startOther;if(sel[y]&&(sn[start]&tb))h|=1u<<selid[y];if(pc(h)>cap){ch.ok=false;return ch;}}
     if(d>0&&sel[y]&&y!=target&&(sn[x]&tb)){int j=selid[y];m|=fp[j]|rs[z+1][j]|second[j];if(pc(fixed|m)>cap){ch.ok=false;return ch;}}
     if(sel[x]&&(sn[y]&tb))rp|=1u<<selid[x];if(d>0&&sel[y])for(unsigned h=sn[x];h;h&=h-1)fp[__builtin_ctz(h)]|=1u<<selid[y];}
    for(int z=0;z<k;z++)if(sel[q[z]]){int j=selid[q[z]];ch.pos[j]=z;if(z>0)ch.pred[j]=q[z-1];if(z+1<k)ch.succ[j]=q[z+1];}
    if(flags&1){for(int p=0;p<6;p++)if(p!=tid&&ch.succ[p]>=0){V adj=st.adj[ch.succ[p]];for(int q2=0;q2<6;q2++)if(q2!=tid&&ch.pos[q2]>=0){if(ch.pos[p]<ch.pos[q2]&&ch.succ[q2]>=0&&(adj&vv(ch.succ[q2])))m|=1u<<q2;if(ch.pos[q2]<=ch.pos[p]&&ch.pred[q2]>=0&&(adj&vv(ch.pred[q2])))m|=1u<<q2;}}}
    ch.m=m;if(pc(fixed|m)>cap)ch.ok=false;return ch;
   };
   I.opt[0]=orient(I.q,I.af,I.f,I.r);reverse(I.q.begin(),I.q.end());I.opt[1]=orient(I.q,I.ar,I.r,I.f);reverse(I.q.begin(),I.q.end());
   uint64_t next=0;while(masks){int m=__builtin_ctzll(masks);masks&=masks-1;for(int a=0;a<2;a++)if(I.opt[a].ok){unsigned z=m|I.opt[a].m;if(pc(z)<=cap)next|=1ULL<<z;}}masks=next;if(!masks)return false;
  }
  if((flags&1)&&d<=2&&!orderCompatible(st,qv,fixed,head,tail)){++orderprune;return false;}return true;
 }
 // Necessary separation constraints on the residual component graph.
 bool cutOmissions(const State&st,const V*adj,V reps,V&om){int root=vb(st.comp[start]),end=vb(st.comp[target]);int num[40]{},low[40]{},timer=0;V must=0;auto visit=[&](auto&&self,int u,int parent)->V{num[u]=low[u]=++timer;V sub=vv(u);for(V b=adj[u];b;b&=b-1){int v=vb(b);if(v==parent)continue;if(num[v])low[u]=min(low[u],num[v]);else{V z=self(self,v,u);sub|=z;low[u]=min(low[u],low[v]);if(low[v]>=num[u]&&!(z&vv(end)))must|=z;}}return sub;};V reach=visit(visit,root,-1);if(!(reach&vv(end)))return false;must|=reps&~reach;if(vc(must)>st.omitBudget)return false;om=0;for(V b=must;b;b&=b-1){int u=vb(b);if(st.comp[u]!=vv(u)||!canOmit(st,u))return false;om|=vv(u);}return true;}
 bool pairCuts(const State&st,const V*adj,V reps){
  int root=vb(st.comp[start]),end=vb(st.comp[target]);V terminals=vv(root)|vv(end);V nontriv=0;for(V b=reps;b;b&=b-1){int u=vb(b);if(st.comp[u]!=vv(u))nontriv|=vv(u);}
  for(V a=reps;a;a&=a-1)for(V b=a&(a-1);b;b&=b-1){V cut=vv(vb(a))|vv(vb(b)),left=reps&~cut;int total=0,big=0,mandatory=0,keep=0;
   while(left){V c=0,front=left&-left;left&=~front;while(front){int u=vb(front);front&=front-1;c|=vv(u);V x=adj[u]&left;left&=~x;front|=x;}
    if(c&terminals)continue;int k=vc(c);total+=k;big=max(big,k);if(c&nontriv){++mandatory;keep=k;if(mandatory>1)return false;}}
   if(total-(mandatory?keep:big)>st.omitBudget)return false;
  }return true;
 }
 bool rotationClosure(const State&st){int delta=n-vc(st.active);if(delta>=5)return true;int quota=delta+1;string first;for(int prev=-1,u=start;u>=0;){first.push_back(char(u));V x=st.path[u]&~(prev<0?0:vv(prev));prev=u;u=x?vb(x):-1;}assert((int)first.size()==vc(st.active)&&(unsigned char)first.back()==target);unsigned hits[40]{};for(int w:out)hits[w]=knownRow(st.known,w,delta);auto witness=[&](int a,int b){if(!sel[a]&&sel[b]){hits[a]|=1u<<selid[b];if(pc(hits[a])>quota)return false;}if(!sel[b]&&sel[a]){hits[b]|=1u<<selid[a];if(pc(hits[b])>quota)return false;}return true;};constexpr size_t LIMIT=256;vector<string>q;unordered_set<string>seen;q.push_back(first);seen.insert(first);for(size_t h=0;h<q.size();h++){string p=q[h];++closurestates;int k=p.size(),a=(unsigned char)p.front(),b=(unsigned char)p.back();if(!witness(a,b))return false;auto add=[&](string z){if(q.size()<LIMIT&&seen.insert(z).second)q.push_back(move(z));};for(int i=0;i<k-2;i++)if(st.adj[b]&vv((unsigned char)p[i])){string z=p;reverse(z.begin()+i+1,z.end());add(move(z));}for(int i=2;i<k;i++)if(st.adj[a]&vv((unsigned char)p[i])){string z=p;reverse(z.begin(),z.begin()+i);add(move(z));}}return true;}
 const vector<B>&seedList(int w,int t,int dd){array<int,3>key{w,t,dd};auto it=seedCache.find(key);if(it!=seedCache.end())return it->second;vector<B>f;for(auto&[x,r]:seed)if(r[w][t]<=dd)f.push_back(x);return seedCache.emplace(key,move(f)).first->second;}
 void learnRow(B C,int w){B Q=C;for(B b=C;b;b&=b-1){B X=Q&~eb(bit(b));vector<E>es;for(B z=X;z;z&=z-1)es.push_back(edges[bit(z)]);if(!valid(row(w,es)))Q=X;}learn(Q);}
 void output(B c){cout<<"SUPPORT";for(B b=c;b;b&=b-1){auto [u,v]=edges[bit(b)];cout<<" "<<u<<","<<v;}cout<<"\n";}
 bool search(B C);
 bool dfs(State st,B root){++nodes;if(nodes%1000000==0)cerr<<"nodes="<<nodes<<" search="<<searchnodes<<" full="<<fulls<<" rot="<<rotprune<<" order="<<orderprune<<" pack="<<packprune<<" cut="<<cutprune<<" pair="<<pairprune<<" closure="<<closureprune<<" learned="<<learned.size()<<endl;for(B c:learned){B miss=c&~st.C;if(!miss)return false;if(pop(miss)==1)st.avail&=~miss;}
  if(!orientation(st)){++rotprune;return false;}if(!st.left){++fulls;assert(st.comp[start]==st.active&&st.C!=root);if((flags&4)&&!rotationClosure(st)){++closureprune;learn(st.C);return false;}int w=start,t=target,dd=d,cc=cap;bool yes=search(st.C);start=w;target=t;d=dd;cap=cc;if(!yes)learn(st.C);return yes;}
  V free=0,reps=0,adj[40]{};for(V b=st.active;b;b&=b-1){int u=vb(b);if(st.rem[u])free|=vv(u);reps|=vv(vb(st.comp[u]));}int best=-1,score=INT_MAX;V choices=0;for(V b=free;b;b&=b-1){int u=vb(b),r=st.rem[u];V x=neigh(u,st,free);int k=vc(x);bool can=canOmit(st,u);if(k<r&&!can){++dead;return false;}int z=(r==1?k:k*(k-1)/2)+can;if(z<score){score=z;best=u;choices=x;}int c=vb(st.comp[u]);for(V t=x;t;t&=t-1)adj[c]|=vv(vb(st.comp[vb(t)]));}assert(best>=0&&score>0);
  if(score>1){V om=0;if(!cutOmissions(st,adj,reps,om)){++cutprune;return false;}if(om){cutforced+=vc(om);for(V b=om;b;b&=b-1)omit(st,vb(b));return dfs(st,root);}if((flags&2)&&vc(reps)<=14&&!pairCuts(st,adj,reps)){++pairprune;return false;}}
  int r=st.rem[best];if(score==1)++forced;int cand[40],k=0;for(V b=choices&baseAdj[best];b;b&=b-1)cand[k++]=vb(b);for(V b=choices&~baseAdj[best];b;b&=b-1)cand[k++]=vb(b);for(int i=0;i<k;i++){State a=st;if(!join(a,best,cand[i]))continue;if(r==1){if(dfs(a,root))return true;}else for(int j=i+1;j<k;j++){State b=a;if(join(b,best,cand[j])&&dfs(b,root))return true;}}if(canOmit(st,best)){omit(st,best);if(dfs(st,root))return true;}return false;
 }
 bool visit(B C,int w,int t,int dd,const Pack&current){++cats;for(B X:seedList(w,selid[t],dd)){B Y=C|X;assert(Y!=C);if(!compatible(Y))continue;++seedtries;if(search(Y))return true;learn(Y);}if(!compatible(C))return false;start=w;target=t;d=dd;cap=d+1;State st;st.avail=all;st.known=current;st.active=vv(n)-1;st.left=n-1;st.omitBudget=d;copy(baseAdj,baseAdj+40,st.adj);copy(baseSn,baseSn+40,st.sn);for(V b=st.active;b;b&=b-1){int u=vb(b);st.rem[u]=(u==w||u==t)?1:2;st.comp[u]=vv(u);}for(B b=C;b;b&=b-1)if(!addOpt(st,bit(b)))return false;return dfs(st,C);}
};
bool Solver::search(B C){++searchnodes;if(!compatible(C))return false;vector<R>rs;if(!C)rs=base;else{vector<E>es;for(B b=C;b;b&=b-1)es.push_back(edges[bit(b)]);if(!allrows(es,rs)){for(int w:out)if(!valid(rs[w])){learnRow(C,w);break;}return false;}}bool distinct=true;for(int w:out){R r=rs[w];sort(r.begin(),r.end());for(int j=1;j<6;j++)if(r[j]==r[j-1])distinct=false;}if(distinct){cout<<"FOUND ";output(C);for(int w:out){cout<<"ROW "<<w;for(int z:rs[w])cout<<" "<<z;cout<<"\n";}return true;}
 struct Req{int d,w,mask,k;};map<array<int,3>,int>uniq;for(int w:out)for(int U:rs[w])for(int dd=0;dd<U;dd++){int mask=0;for(int j=0;j<6;j++)if(dd<rs[w][j]&&rs[w][j]<=U)mask|=1<<j;int k=pc(mask)-(U-dd);if(k>0)uniq[{dd,w,mask}]=max(uniq[{dd,w,mask}],k);}vector<Req>req;for(auto [key,k]:uniq)req.push_back({key[0],key[1],key[2],k});assert(!req.empty());sort(req.begin(),req.end(),[](Req a,Req b){return array<int,4>{a.d,pc(a.mask)-a.k,a.w,a.mask}<array<int,4>{b.d,pc(b.mask)-b.k,b.w,b.mask};});int best=0;vector<int>bt;long long bestcost=LLONG_MAX;for(int i=0;i<(int)req.size()&&i<4&&req[i].d==req[0].d;i++){auto r=req[i];vector<pair<size_t,int>>cost;for(int t=0;t<6;t++)if(r.mask>>t&1)cost.emplace_back(seedList(r.w,t,r.d).size(),t);sort(cost.begin(),cost.end());int m=cost.size()-r.k+1;assert(m>0);long long sum=0;for(int j=0;j<m;j++)sum+=1+cost[j].first;if(sum<bestcost){bestcost=sum;best=i;bt.clear();for(int j=0;j<m;j++)bt.push_back(cost[j].second);}}Pack current=pack(rs);auto r=req[best];if(searchnodes%100==1)cerr<<"HOST search="<<searchnodes<<" support="<<pop(C)<<" req="<<r.w<<","<<r.d<<","<<r.mask<<","<<r.k<<" learned="<<learned.size()<<endl;for(int t:bt){if(visit(C,r.w,s[t],r.d,current))return true;if(!compatible(C))return false;}learn(C);return false;}
int main(int argc,char**argv){if(argc!=7&&argc!=8){cerr<<"usage: solver g0 g1 g2 g3 g4 g5 [flags]\n";return 2;}vector<int>g;for(int i=1;i<=6;i++)g.push_back(atoi(argv[i]));if(*min_element(g.begin(),g.end())<2||accumulate(g.begin(),g.end(),0)>32)return 2;Solver S(g,argc==8?atoi(argv[7]):7);bool ok=S.setup();bool yes=ok&&S.search(0);cout<<(yes?"FOUND":"EXCLUDED")<<" search="<<S.searchnodes<<" cats="<<S.cats<<" cover="<<S.nodes<<" full="<<S.fulls<<" learned="<<S.learned.size()<<" rot="<<S.rotprune<<" order="<<S.orderprune<<" pack="<<S.packprune<<" cut="<<S.cutprune<<" pair="<<S.pairprune<<" closure="<<S.closureprune<<" closurestates="<<S.closurestates<<" seeds="<<S.seedtries<<endl;}
