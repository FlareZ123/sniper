// Advanced integral relaxations; included by four_nine_phase148.cpp.
bool arcs(State& s){
  array<vector<int>,D> small;
  for(int d=FIRST;d<D;++d)if(s.must[d]){for(int i:byD[d])if(s.live[i]){small[d].push_back(i);if(small[d].size()>9)break;}if(small[d].empty())return false;}
  vector<uint8_t> hit(rows.size());vector<int> touched;
  for(int d=FIRST;d<D;++d)if(s.must[d]&&small[d].size()<=9){
    touched.clear();for(int i:small[d]){auto&r=rows[i];for(int k=0;k<r.k;++k)for(int j:byP[r.x[k]])if(s.live[j]&&rows[j].d!=d){if(hit[j]==0)touched.push_back(j);hit[j]|=1;}}
    for(int j:touched){bool ok=false;for(int i:small[d])if(s.live[i]&&!conflict(i,j)){ok=true;break;}if(!ok)s.live[j]=0;hit[j]=0;}
    if(none_of(small[d].begin(),small[d].end(),[&](int i){return s.live[i];}))return false;
  }
  return true;
}
struct Quad {array<int,4> v;};
vector<Quad> lastQuads;
bool recordQuads=false;
using QTop=array<array<vector<int>,10>,D>;
struct QPrice {QTop top; vector<I> c; array<I,D> omit{}; I R;};
// Enumerate all disjoint low quadruples, or skip if the product exceeds capQ.
// Four fixed 9-hit rows block at most 36 phases of any other modulus.
bool quadCuts(const Case& z,State& s,int capQ){
  array<vector<int>,4> low;
  long long prod=1;for(int k=0;k<4;++k){for(int i:byD[z.low[k]])if(s.live[i])low[k].push_back(i);if(low[k].empty())return false;prod*=low[k].size();if(prod>capQ)return true;}
  vector<Quad> qs;for(int a:low[0])for(int b:low[1])if(!conflict(a,b))for(int c:low[2])if(!conflict(a,c)&&!conflict(b,c))for(int d:low[3])if(!conflict(a,d)&&!conflict(b,d)&&!conflict(c,d))qs.push_back({{a,b,c,d}});
  if(qs.empty())return false;
  size_t initial=qs.size();
  for(auto& p:prices){QPrice q; q.c.resize(rows.size());q.R=-2520*p.P;for(int i:s.ids)if(s.live[i])q.c[i]=-2520*p.val[i];
    if(!groups(z,s,q.c,q.omit,q.R))return false;
    if(!share(s,q.c,q.R)||!pointpass(s,q.c,q.R,true)||!groups(z,s,q.c,q.omit,q.R))return false;
    auto& cost=q.c;
    for(int i:s.ids)if(s.live[i]&&rows[i].d>=MID){auto&r=rows[i];auto& v=q.top[r.d][r.k];auto it=lower_bound(v.begin(),v.end(),i,[&](int j,int k){return pair<I,int>{cost[j],j}<pair<I,int>{cost[k],k};});if(it!=v.end()||v.size()<37){v.insert(it,i);if(v.size()>37)v.pop_back();}}
    auto compatible=[&](int d,int k,const array<uint8_t,N+1>& used)->I{for(int i:q.top[d][k]){auto&r=rows[i];bool ok=true;for(int l=0;l<r.k;++l)if(used[r.x[l]]){ok=false;break;}if(ok)return cost[i];}return INF;};
    vector<Quad> keep;keep.reserve(qs.size());
    for(auto& comb:qs){I B=0;array<uint8_t,N+1> used{};for(int i:comb.v){B+=cost[i];auto&r=rows[i];for(int k=0;k<r.k;++k)used[r.x[k]]=1;}if(B>q.R)continue;
      int t=z.T,h=z.H;vector<I> difM,difH;bool bad=false;
      for(int d=MID;d<HIGH;++d)if(d!=z.m){int lo=0,hi=0;I a=INF,b=INF;for(int k=k0[d];k<=k1[d];++k){I v=compatible(d,k,used);if(v!=INF){if(!lo){lo=k;a=v;}else{hi=k;b=v;}}}if(!lo){bad=true;break;}B+=a;t-=lo;if(hi)difM.push_back(b-a);}
      if(bad||t<0||t>(int)difM.size())continue;
      for(int d=HIGH;d<D;++d){I a=compatible(d,4,used);if(s.h[d]==2){if(a==INF){bad=true;break;}B+=a;--h;}else{B+=q.omit[d];if(s.h[d]==1&&a!=INF)difH.push_back(a-q.omit[d]);}}
      if(bad||h<0||h>(int)difH.size())continue;
      if(t>0&&t<(int)difM.size())nth_element(difM.begin(),difM.begin()+t,difM.end());if(h>0&&h<(int)difH.size())nth_element(difH.begin(),difH.begin()+h,difH.end());for(int j=0;j<t;++j)B+=difM[j];for(int j=0;j<h;++j)B+=difH[j];
      if(B<=q.R)keep.push_back(comb);
    }
    qs.swap(keep);if(qs.empty()){cerr<<"QUAD DEAD "<<z.m<<" "<<initial<<"\n";return false;}
  }
  if(recordQuads)lastQuads=qs;
  vector<uint8_t> supported(rows.size());for(auto&c:qs)for(int i:c.v)supported[i]=1;for(int d:z.low)for(int i:byD[d])if(s.live[i]&&!supported[i])s.live[i]=0;
  cerr<<"QUAD "<<z.m<<" "<<initial<<" -> "<<qs.size()<<"\n";
  return true;
}
// Perfect matching relaxation of all literal row ordinal slots.
// Disjoint typed dummy pools implement the exact short-middle/high quotas.
bool hall(const Case& z,State& s,bool reverse){
  array<int,D> base{},lo{},hi{};lo.fill(10);base.fill(-1);
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];lo[r.d]=min(lo[r.d],r.k);hi[r.d]=max(hi[r.d],r.k);}
  int n=0,hmax=0,msum=0;for(int d=FIRST;d<D;++d)if(hi[d]){base[d]=n;n+=hi[d];if(d>=HIGH)++hmax;else if(d>=MID)msum+=hi[d];}
  int dh=4*(hmax-z.H),dm=msum-z.T;if(dh<0||dm<0||n!=N+dh+dm)return false;
  vector<vector<int>> adj(n);vector<int> dummy(n,0);
  for(int d=FIRST;d<D;++d)if(base[d]>=0){for(int j=0;j<hi[d];++j){int u=base[d]+j;
    if(d>=HIGH&&s.h[d]==1){dummy[u]=2;for(int v=N+dm;v<n;++v)adj[u].push_back(v);}
    else if(d>=MID&&d<HIGH&&j>=lo[d]){dummy[u]=1;for(int v=N;v<N+dm;++v)adj[u].push_back(v);}
  }}
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];for(int j=0;j<r.k;++j)adj[base[r.d]+j].push_back(r.x[reverse?r.k-1-j:j]-1);}
  vector<int> L(n,-1),R(n,-1),dist(n),queue(n);int matched=0;
  auto bfs=[&](){int a=0,b=0;fill(dist.begin(),dist.end(),-1);for(int u=0;u<n;++u)if(L[u]<0){dist[u]=0;queue[b++]=u;}bool found=false;while(a<b){int u=queue[a++];for(int v:adj[u]){int w=R[v];if(w<0)found=true;else if(dist[w]<0){dist[w]=dist[u]+1;queue[b++]=w;}}}return found;};
  auto dfs=[&](auto&& self,int u)->bool{for(int v:adj[u]){int w=R[v];if(w<0||(dist[w]==dist[u]+1&&self(self,w))){L[u]=v;R[v]=u;return true;}}dist[u]=-1;return false;};
  while(bfs())for(int u=0;u<n;++u)if(L[u]<0&&dfs(dfs,u))++matched;if(matched!=n)return false;
  vector<int> disc(n,-1),low(n),comp(n,-1),stack;vector<uint8_t> in(n);int timer=0,cc=0;
  auto tarjan=[&](auto&& self,int u)->void{disc[u]=low[u]=timer++;stack.push_back(u);in[u]=1;for(int v:adj[u]){int w=R[v];assert(w>=0);if(disc[w]<0){self(self,w);low[u]=min(low[u],low[w]);}else if(in[w])low[u]=min(low[u],disc[w]);}if(low[u]==disc[u]){for(;;){int w=stack.back();stack.pop_back();in[w]=0;comp[w]=cc;if(w==u)break;}++cc;}};
  for(int u=0;u<n;++u)if(disc[u]<0)tarjan(tarjan,u);
  auto allowed=[&](int u,int v){return comp[u]==comp[R[v]];};
  vector<uint8_t> adummy(n);for(int u=0;u<n;++u)if(dummy[u])for(int v:adj[u])if(v>=N&&allowed(u,v)){adummy[u]=1;break;}
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];int b=base[r.d];bool ok=true;for(int j=0;j<r.k;++j)if(!allowed(b+j,r.x[reverse?r.k-1-j:j]-1)){ok=false;break;}for(int j=r.k;j<hi[r.d]&&ok;++j)if(!adummy[b+j])ok=false;if(!ok)s.live[i]=0;}
  for(int d=HIGH;d<D;++d)if(s.h[d]==1&&hi[d]){bool omit=true;for(int j=0;j<4;++j)if(!adummy[base[d]+j])omit=false;if(!omit)s.forceHigh(d);}
  return true;
}
