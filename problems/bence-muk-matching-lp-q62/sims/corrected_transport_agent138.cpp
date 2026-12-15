// Agent138 repair of A12's one-node transport, pinned source 0bef7e5399e15bdb97ba232fde7a58c6fe98fc56.
// All option IDs (including the absent sentinel) fit in an injective 57-bit key.
// A saturated integral flow is a constructive certificate of LP_9 <= U.
// It uses only F(E), G1(E), and L(E), not the two-singleton matching option.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
using i64=long long;
static i64 C[35][15];
static int R,N,V,Ustar,Icount,Ocount;

static int rankmask(U a) {
  int z=0,j=1;
  while(a) { int p=__builtin_ctz(a); z+=(int)C[p][j++]; a&=a-1; }
  return z;
}
static U nextmask(U x) {
  U u=x&-x,v=x+u;
  return v+(((v^x)/u)>>2);
}
// Threshold-allowed iff 3|E intersect [t]| > t for some t.
static bool allowed(U a) {
  int j=1;
  while(a) { int p=__builtin_ctz(a); a&=a-1; if(3*j>p+1) return true; ++j; }
  return false;
}
// Exact canonical double-star fibre multiplicity.
static int mult(U a) {
  if(!a||(a&3)||((a&(a<<1))!=0)||(a>>(N-1))) return 0;
  int m=1,prev=2; bool first=true;
  while(a) {
    int p=__builtin_ctz(a);
    m*=first?p-2:p-prev-1;
    first=false; prev=p; a&=a-1;
  }
  m*=N-1-prev;
  return m;
}
// Second, fourth, ..., 2r-th complement elements: F(E), containing 2 not 1.
static U fpartner(U m) {
  U c=((1u<<N)-1)^m,f=0;
  for(int j=0;j<R;j++) { c&=c-1; U b=c&-c; f|=b; c&=c-1; }
  return f;
}
// A30 suffix-minimum earliest partner in the opposite orientation.
static U gpartner(U m) {
  int p=N-2*R,h=R; U g=0;
  for(int t=N-1;t>=0;t--) {
    p+=((m>>t)&1u)?1:-1;
    if(p<0) return 0;
    if(p<h) { g|=1u<<t; h=p; }
  }
  if(h!=0||__builtin_popcount(g)!=R) return 0;
  return g;
}
static bool pairvalid(U a,U b) {
  int x=0,y=0; bool ab=true,ba=true;
  for(int t=0;t<N;t++) {
    x+=(a>>t)&1; y+=(b>>t)&1;
    ab&=2*x+y<=t+1; ba&=x+2*y<=t+1;
  }
  return ab||ba;
}
// If G contains both 1,2, replace 2 by the earliest absent tail vertex.
static U g1partner(U m) {
  U g=gpartner(m);
  if(!g) return 0;
  int k=__builtin_popcount(g&3u);
  if(k==1) return g;
  if(k!=2) return 0;
  int t=2;
  while(t<N&&(g>>t&1u)) ++t;
  if(t==N) return 0;
  return (g&~2u)|(1u<<t);
}
// Latest image predecessor, via the backwards greedy recurrence.
static U latest_image(U m) {
  int e[10],q[10],k=0;
  for(int t=0;t<N;t++) if(m>>t&1u) e[k++]=t+1;
  assert(k==R);
  q[R-1]=min(e[R-1],N-1);
  for(int i=R-2;i>=0;i--) q[i]=min(e[i],q[i+1]-2);
  if(q[0]<4) return 0;
  U z=0;
  for(int i=0;i<R;i++) { if(q[i]<=0||q[i]>N) return 0; z|=1u<<(q[i]-1); }
  return z;
}
// A is earlier than B iff every prefix of A has at least as many elements.
static bool earlier(U a,U b) {
  int x=0,y=0;
  for(int t=0;t<N;t++) { x+=(a>>t)&1u; y+=(b>>t)&1u; if(x<y) return false; }
  return true;
}
// Exhaustively audit the retained-option dominance on all small ranks.
static void audit_options() {
  if(R>6) return;
  U all=(1u<<N)-1;
  vector<U> stars,images;
  for(U s=(1u<<R)-1;s<=all;s=nextmask(s)) {
    if((s&3u)==1u||(s&3u)==2u) stars.push_back(s);
    else if((s&3u)==0&&allowed(s)&&mult(s)>0) images.push_back(s);
  }
  long long P=0,edge=0;
  for(U e=(1u<<R)-1;e<=all;e=nextmask(e)) {
    if((e&3u)||!allowed(e)||mult(e)>0) continue;
    ++P; U f=fpartner(e),g=g1partner(e),l=latest_image(e);
    for(U s:stars) if(pairvalid(e,s)) {
      ++edge;
      assert((f&&earlier(f,s))||(g&&earlier(g,s)));
    }
    for(U im:images) if(earlier(im,e)) assert(l&&earlier(im,l));
  }
  cerr<<"option audit r="<<R<<" P="<<P<<" singleton-neighbor edges="<<edge<<" PASS\n";
}

struct Edge { int to,next,cap; };
struct Flow {
  int n,s,t;
  vector<int> head,lev,it,q;
  vector<Edge> e;
  Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),lev(n),it(n),q(n) { e.reserve(reserve); }
  int add(int u,int v,int c) {
    int j=e.size();
    e.push_back({v,head[u],c}); head[u]=j;
    e.push_back({u,head[v],0}); head[v]=j+1;
    return j;
  }
  bool bfs() {
    fill(lev.begin(),lev.end(),-1);
    int l=0,r=0; q[r++]=s; lev[s]=0;
    while(l<r) {
      int u=q[l++];
      if(lev[t]>=0&&lev[u]>=lev[t]) continue;
      for(int k=head[u];k>=0;k=e[k].next) {
        int v=e[k].to;
        if(e[k].cap&&lev[v]<0) { lev[v]=lev[u]+1; q[r++]=v; }
      }
    }
    return lev[t]>=0;
  }
  int dfs(int u,int lim) {
    if(u==t) return lim;
    int tot=0;
    for(int &k=it[u];k>=0&&tot<lim;k=e[k].next) {
      auto &a=e[k];
      if(a.cap&&lev[a.to]==lev[u]+1) {
        int z=dfs(a.to,min(lim-tot,a.cap));
        if(z) { a.cap-=z; e[k^1].cap+=z; tot+=z; if(tot==lim) break; }
      }
    }
    if(tot==0) lev[u]=-1;
    return tot;
  }
  int run() {
    int total=0,phase=0; auto st=chrono::steady_clock::now();
    while(bfs()) {
      it=head; int z=0;
      while((z=dfs(s,INT_MAX/4))>0) total+=z;
      cerr<<"phase "<<++phase<<" flow="<<total<<" seconds="
           <<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";
    }
    return total;
  }
  // Check every residual pair, every vertex balance, and the final min-cut.
  void verify(int value,const vector<int>& sourceArcs,const vector<int>& sourceCaps) {
    assert(lev[t]<0);
    vector<int> bal(n,0); i64 cut=0;
    for(int k=0;k<(int)e.size();k+=2) {
      int u=e[k^1].to,v=e[k].to,f=e[k^1].cap,c=e[k].cap+f;
      assert(e[k].cap>=0&&f>=0&&f<=c);
      bal[u]-=f; bal[v]+=f;
      if(lev[u]>=0&&lev[v]<0) { assert(e[k].cap==0); cut+=c; }
    }
    for(int u=0;u<n;u++) assert(bal[u]==(u==s?-value:u==t?value:0));
    assert(cut==value);
    i64 demand=0,sourceFlow=0; bool allSaturated=true;
    for(size_t i=0;i<sourceArcs.size();i++) {
      int k=sourceArcs[i];
      assert(e[k].cap>=0&&e[k^1].cap>=0&&e[k].cap+e[k^1].cap==sourceCaps[i]);
      demand+=sourceCaps[i]; sourceFlow+=e[k^1].cap; allSaturated&=(e[k].cap==0);
    }
    assert(demand>=value&&sourceFlow==value);
    if(value==demand) assert(allSaturated);
    cout<<"VERIFIED integral flow=cut "<<cut<<"; sourceFlow="<<sourceFlow
        <<" demand="<<demand<<"; allSaturated="<<allSaturated
        <<"; balance and every edge capacity PASS\n";
  }
};

int main(int argc,char**argv) {
  R=argc>1?atoi(argv[1]):9;
  assert(R>=2&&R<=9);
  N=3*R+1; V=C[0][0]=1;
  for(int i=1;i<=N;i++) {
    C[i][0]=1;
    for(int j=1;j<=min(i,R);j++) C[i][j]=C[i-1][j-1]+C[i-1][j];
  }
  V=C[N][R]; U all=(1u<<N)-1;
  vector<int> ids(V,-1),imageIds(V,-1);
  vector<U> stars,images;
  stars.reserve(V); images.reserve(10000);
  for(U m=(1u<<R)-1;m<=all;m=nextmask(m)) {
    if((m&3u)==1u||(m&3u)==2u) { ids[rankmask(m)]=stars.size(); stars.push_back(m); }
    else if((m&3u)==0&&allowed(m)) {
      int w=mult(m);
      if(w>0) { imageIds[rankmask(m)]=images.size(); images.push_back(m); }
    }
  }
  Ustar=stars.size(); Icount=images.size();
  audit_options();
  long long gPresent=0,lPresent=0;
  vector<uint64_t> keys; keys.reserve(V);
  for(U m=(1u<<R)-1;m<=all;m=nextmask(m)) {
    if((m&3u)!=0||!allowed(m)||mult(m)>0) continue;
    U f=fpartner(m),g=g1partner(m),l=latest_image(m);
    assert(f&&((f&3u)==2u)&&pairvalid(m,f));
    int fi=ids[rankmask(f)],gi=-1,li=-1;
    if(g) {
      assert((g&3u)==1u||(g&3u)==2u);
      assert(pairvalid(m,g));
      gi=ids[rankmask(g)]; assert(gi>=0); ++gPresent;
    }
    if(l) {
      assert(allowed(l)&&mult(l)>0&&earlier(l,m));
      li=imageIds[rankmask(l)]; assert(li>=0); ++lPresent;
    }
    assert(fi>=0);
    // 22/22/13 bits; zero encodes an absent G1 or L. Strict bounds include +1.
    assert(fi>=0&&fi+1<(1<<22)&&gi+1<(1<<22)&&li+1<(1<<13));
    uint64_t key=(uint64_t(fi+1)<<35)|(uint64_t(gi+1)<<13)|uint64_t(li+1);
    assert(int((key>>35)&((1u<<22)-1))-1==fi);
    assert(int((key>>13)&((1u<<22)-1))-1==gi);
    assert(int(key&((1u<<13)-1))-1==li);
    keys.push_back(key);
  }
  Ocount=keys.size();
  sort(keys.begin(),keys.end());
  vector<tuple<int,int,int,int>> groups;
  for(size_t i=0,j;i<keys.size();i=j) {
    for(j=i+1;j<keys.size()&&keys[j]==keys[i];j++);
    int f=int((keys[i]>>35)&((1u<<22)-1))-1;
    int g=int((keys[i]>>13)&((1u<<22)-1))-1;
    int l=int(keys[i]&((1u<<13)-1))-1;
    assert(f>=0&&f<Ustar&&g<Ustar&&l<Icount);
    groups.emplace_back(f,g,l,j-i);
  }
  int G=groups.size();
  assert(Ustar<(1<<22)&&Icount<(1<<22));
  if(R==9) {
    assert(Ustar==3124550&&Icount==8008&&Ocount==2425852);
    assert(gPresent==1768052&&lPresent==983752);
  }
  int imageBase=Ustar,groupBase=Ustar+Icount,s=groupBase+G,t=s+1;
  size_t reserve=2ull*(7ull*Ustar+4ull*G+3ull*Icount);
  Flow F(t+1,s,t,reserve);
  int INF=Ocount+1;
  for(int i=0;i<Ustar;i++) {
    U m=stars[i]; F.add(i,t,1);
    for(int p=0;p<N-1;p++) if((m>>p&1u)&&!(m>>(p+1)&1u)) {
      U v=m^(1u<<p)^(1u<<(p+1));
      int j=ids[rankmask(v)];
      if(j>=0) { assert(j>i); F.add(i,j,INF); }
    }
  }
  i64 imageCapacity=0;
  for(int i=0;i<Icount;i++) {
    U m=images[i]; int cap=mult(m)-1; assert(cap>=1); imageCapacity+=cap;
    F.add(imageBase+i,t,cap);
    for(int p=1;p<N;p++) if((m>>p&1u)&&!(m>>(p-1)&1u)) {
      U v=m^(1u<<p)^(1u<<(p-1));
      int j=imageIds[rankmask(v)];
      if(j>=0) { assert(j<i); F.add(imageBase+i,imageBase+j,INF); }
    }
  }
  if(R==9) assert(imageCapacity==452452);
  i64 totalRightCapacity=Ustar+imageCapacity;
  if(R==9) assert(totalRightCapacity==3577002);
  vector<int> sourceArcs,sourceCaps;
  sourceArcs.reserve(G); sourceCaps.reserve(G);
  for(int i=0;i<G;i++) {
    auto [f,g,l,c]=groups[i]; int node=groupBase+i;
    sourceArcs.push_back(F.add(s,node,c)); sourceCaps.push_back(c);
    F.add(node,f,INF);
    if(g>=0&&g!=f) F.add(node,g,INF);
    if(l>=0) F.add(node,imageBase+l,INF);
  }
  cerr<<"rank="<<R<<" stars="<<Ustar<<" images="<<Icount
      <<" image_capacity="<<imageCapacity<<" total_right_capacity="<<totalRightCapacity<<" positive_sources="<<Ocount
      <<" groups="<<G<<" G1_present="<<gPresent<<" L_present="<<lPresent
      <<" vertices="<<t+1<<" edges="<<F.e.size()/2<<"\n";
  int flow=F.run();
  F.verify(flow,sourceArcs,sourceCaps);
  cout<<"ONE_NODE_FLOW "<<flow<<" / "<<Ocount<<" deficit="<<Ocount-flow<<"\n";
  // A failed one-option cut is not a counterexample to the full LP.
  if(flow<Ocount) {
    long long cutStar=0,cutImage=0,cutSources=0;
    for(int i=0;i<Ustar;i++) if(F.lev[i]>=0) ++cutStar;
    for(int i=0;i<Icount;i++) if(F.lev[imageBase+i]>=0) cutImage+=mult(images[i])-1;
    for(int i=0;i<G;i++) if(F.lev[groupBase+i]>=0) cutSources+=get<3>(groups[i]);
    assert(cutSources-cutStar-cutImage==Ocount-flow);
    cout<<"OBSTRUCTION source="<<cutSources<<" star="<<cutStar<<" image="<<cutImage<<" excess="<<cutSources-cutStar-cutImage<<"\n";
    ofstream out("one-node-cut-r"+to_string(R)+".txt");
    for(int i=0;i<Ustar;i++) if(F.lev[i]>=0) out<<"S "<<stars[i]<<"\n";
    for(int i=0;i<Icount;i++) if(F.lev[imageBase+i]>=0) out<<"I "<<images[i]<<"\n";
  }
  return 0;
}
