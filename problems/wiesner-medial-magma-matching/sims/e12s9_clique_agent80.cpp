#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using H=array<uint8_t,7>;
using Mat=array<H,7>;
using Bits=vector<U>;
const int m=7,n=19,a=12,R=9,KEYS=729,MASKS=128;
vector<H> V;
vector<array<uint8_t,MASKS>> submass;
int N,W;
vector<Bits> good,le,hall;
vector<int> ids,baseCost,sol;
vector<Bits> adj;
struct Rect { int mask,k,budget; };
vector<Rect> rects;
long long nodes=0,totalNodes=0,limit=2000000;
bool limited=false;
int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){int s=0;for(int z=0;z<m;z++)s+=min(x[z],y[z]);return s;}
void comp(int j,int r,H&h){
  if(j==m-1){h[j]=r;V.push_back(h);return;}
  int mx=min(r,j==0?6:r);
  for(int x=0;x<=mx;x++){h[j]=x;comp(j+1,r-x,h);}
}
int first(const Bits&P,bool reverse=false){
  if(!reverse){for(int w=0;w<(int)P.size();w++)if(P[w])return w*64+__builtin_ctzll(P[w]);}
  else {for(int w=(int)P.size()-1;w>=0;w--)if(P[w])return w*64+63-__builtin_clzll(P[w]);}
  return -1;
}
int pop(const Bits&P){int k=0;for(U u:P)k+=__builtin_popcountll(u);return k;}
void del(Bits&P,int v){P[v/64]&=~(1ULL<<(v%64));}
void setbit(Bits&P,int v){P[v/64]|=1ULL<<(v%64);}
void andeq(Bits&P,const Bits&Q){for(int w=0;w<W;w++)P[w]&=Q[w];}
int keyrow(const H&g,int b){int k=0,q=1;for(int z=0;z<m;z++)if(z!=b){k+=q*g[z];q*=3;}return k;}
int rectcost(int id,const Rect&r){return max(0,r.k-(int)submass[id][r.mask]);}
void prep(){
  H h{};comp(0,n,h);N=V.size();W=(N+63)/64;
  cerr<<"histograms="<<N<<" words="<<W<<"\n";
  submass.resize(N);
  for(int i=0;i<N;i++){
    submass[i][0]=0;
    for(int u=1;u<MASKS;u++)submass[i][u]=submass[i][u&(u-1)]+V[i][__builtin_ctz((unsigned)u)];
  }
  le.resize(m*20);
  for(int z=0;z<m;z++)for(int u=0;u<=n;u++){
    Bits &b=le[z*20+u];b.assign(W,0);
    for(int i=0;i<N;i++)if(V[i][z]<=u)setbit(b,i);
  }
  hall.resize(MASKS*8);
  for(int U0=1;U0<MASKS;U0++)for(int k=1;k<=m;k++){
    Bits &b=hall[U0*8+k];b.assign(W,0);
    for(int i=0;i<N;i++)if(submass[i][U0]>=k)setbit(b,i);
  }
  good.resize(m*KEYS);
  long long made=0;
  for(int b=0;b<m;b++)for(int key=0;key<KEYS;key++){
    int t=key,e=0;H G{};
    for(int z=0;z<m;z++)if(z!=b){G[z]=t%3;t/=3;e+=G[z];}
    if(e>4)continue;
    G[b]=a-e;G[0]+=m;
    Bits &bits=good[b*KEYS+key];bits.assign(W,0);
    for(int i=0;i<N;i++){int o=ov(V[i],G);if(1<=o&&o<=R)setbit(bits,i);}
    made++;
  }
  cerr<<"mixed-row masks="<<made<<"\n";
}
int mixedOverlap(const H&x,const H&y){return ov(x,y);}
int color(const Bits&P,vector<int>&verts,vector<int>&colors,bool reverse=false){
  Bits PP=P,Q(W);int c=0;
  while(first(PP,reverse)>=0){
    ++c;Q=PP;
    while(true){
      int v=first(Q,reverse);if(v<0)break;
      verts.push_back(v);colors.push_back(c);
      del(PP,v);del(Q,v);
      for(int w=0;w<Wc();w++)Q[w]&=~adj[v][w];
    }
  }
  return c;
}
int Wc(){return adj.empty()?0:(int)adj[0].size();}
bool clique(Bits P,int k,int slack,vector<int>&bud){
  if(++nodes>limit){limited=true;return false;}
  if(k==0)return true;
  if(pop(P)<k)return false;
  int bins[10]={},count=0;
  for(int w=0;w<(int)P.size();w++)for(U s=P[w];s;s&=s-1){
    int v=w*64+__builtin_ctzll(s),d=baseCost[v];
    for(int x:sol)d+=R-ov(V[ids[v]],V[ids[x]]);
    bool ok=d<=slack;
    for(int r=0;ok&&r<(int)bud.size();r++)if(rectcost(ids[v],rects[r])>bud[r])ok=false;
    if(ok){if(d<10)bins[d]++;count++;}else del(P,v);
  }
  if(count<k)return false;
  int left=k,lb=0;
  for(int d=0;d<=slack&&left>0;d++){int t=min(left,bins[d]);lb+=t*d;left-=t;}
  if(left>0||lb>slack)return false;
  vector<int> verts,colors;int c=color(P,verts,colors);
  if(c<k)return false;
  for(int r=0;r<(int)rects.size();r++){
    vector<int> mins(c,rects[r].k);
    for(int j=0;j<(int)verts.size();j++)mins[colors[j]-1]=min(mins[colors[j]-1],rectcost(ids[verts[j]],rects[r]));
    sort(mins.begin(),mins.end());
    int s=0;for(int j=0;j<k;j++)s+=mins[j];
    if(s>bud[r])return false;
  }
  for(int i=(int)verts.size()-1;i>=0;i--){
    if(colors[i]<k)return false;
    int v=verts[i],d=baseCost[v];
    for(int x:sol)d+=R-ov(V[ids[v]],V[ids[x]]);
    if(d<=slack){
      bool ok=true;
      for(int r=0;ok&&r<(int)bud.size();r++)if(rectcost(ids[v],rects[r])>bud[r])ok=false;
      if(ok){
        for(int r=0;r<(int)bud.size();r++)bud[r]-=rectcost(ids[v],rects[r]);
        sol.push_back(v);
        Bits Q=P;andeq(Q,adj[v]);
        if(clique(move(Q),k-1,slack-d,bud))return true;
        sol.pop_back();
        for(int r=0;r<(int)bud.size();r++)bud[r]+=rectcost(ids[v],rects[r]);
        if(limited)return false;
      }
    }
    del(P,v);
  }
  return false;
}
int main(int argc,char**argv){
  if(argc>1)limit=atoll(argv[1]);
  prep();
  int pat,done=0,excluded=0,root=0,yes=0,lim=0,bad=0;
  while(cin>>pat){
    H H0{},K0{},ph{},pk{},dh{},dk{},shared{};
    for(int z=0;z<m;z++)cin>>H0[z];
    for(int z=0;z<m;z++)cin>>K0[z];
    for(int z=0;z<m;z++)cin>>ph[z];
    for(int z=0;z<m;z++)cin>>pk[z];
    for(int z=0;z<m;z++)cin>>dh[z];
    for(int z=0;z<m;z++)cin>>dk[z];
    for(int z=0;z<m;z++)cin>>shared[z];
    int cs;cin>>cs;
    Mat g{};for(int b=0;b<m;b++)for(int z=0;z<m;z++)cin>>g[b][z];
    done++;
    int M=0,support[7]={};
    bool valid=true;
    for(int b=0;b<m;b++){
      int e=0;
      for(int z=0;z<m;z++){M+=C2(g[b][z]);if(z!=b)e+=g[b][z];if(g[b][z])support[b]|=1<<z;}
      if(e>4||g[b][b]<8)valid=false;
    }
    for(int b=0;b<m;b++)for(int c=0;c<b;c++)if(mixedOverlap(g[b],g[c])>2)valid=false;
    int q=ov(H0,K0);
    if(M!=338||q<1||q>9)valid=false;
    H B[7];for(int b=0;b<m;b++){B[b]=g[b];B[b][0]+=m;if(ov(H0,B[b])<1||ov(H0,B[b])>R||ov(K0,B[b])<1||ov(K0,B[b])>R)valid=false;}
    if(!valid){bad++;continue;}
    Bits P(W,~0ULL);if(N%64)P.back()=(1ULL<<(N%64))-1;
    for(int b=0;b<m;b++)andeq(P,good[b*KEYS+keyrow(g[b],b)]);
    for(int z=0;z<m;z++){int cap=a;for(int b=0;b<m;b++)cap+=g[b][z]>0;andeq(P,le[z*20+cap]);}
    for(int U0=1;U0<MASKS;U0++){
      int k=0;for(int b=0;b<m;b++)if((support[b]&U0)==support[b])k++;
      if(k)andeq(P,hall[U0*8+k]);
    }
    ids.clear();baseCost.clear();
    int pairBudget=q;
    for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1){
      int id=w*64+__builtin_ctzll(s);
      int oh=ov(V[id],H0),ok=ov(V[id],K0);
      if(oh<1||oh>R||ok<1||ok>R)continue;
      int bc=2*R-oh-ok;
      if(bc>pairBudget)continue;
      ids.push_back(id);baseCost.push_back(bc);
    }
    if(ids.size()<10){excluded++;root++;continue;}
    rects.clear();bool rectBad=false;
    for(int U0=1;U0<MASKS-1;U0++){
      int loads[7]={};
      for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(U0>>z&1)loads[b]+=g[b][z];
      sort(loads,loads+m,greater<int>());
      int sk=0,hu=submass[0][0]; // hu overwritten below for clarity
      for(int k=1;k<=m;k++){
        sk+=loads[k-1];
        int budget=a*k-sk;
        int fixed=max(0,k-(int)submass[0][0]);
        int hsum=0,ksum=0;for(int z=0;z<m;z++)if(U0>>z&1){hsum+=H0[z];ksum+=K0[z];}
        fixed=max(0,k-hsum)+max(0,k-ksum);
        int rem=budget-fixed;
        if(rem<0){rectBad=true;break;}
        if(rem<2*a)rects.push_back({U0,k,rem});
      }
      if(rectBad)break;
    }
    if(rectBad){excluded++;root++;continue;}
    int nc=ids.size(),wc=(nc+63)/64;
    adj.assign(nc,Bits(wc,0));vector<int>deg(nc,0);
    for(int i=0;i<nc;i++)for(int j=0;j<i;j++){
      int o=ov(V[ids[i]],V[ids[j]]);
      if(1<=o&&o<=R){setbit(adj[i],j);setbit(adj[j],i);deg[i]++;deg[j]++;}
    }
    vector<int> ord(nc);iota(ord.begin(),ord.end(),0);
    stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});
    vector<int> ids2(nc),base2(nc);vector<Bits> adj2(nc,Bits(wc,0));
    for(int i=0;i<nc;i++){ids2[i]=ids[ord[i]];base2[i]=baseCost[ord[i]];}
    for(int i=0;i<nc;i++)for(int j=0;j<nc;j++)if((adj[ord[i]][ord[j]/64]>>(ord[j]%64))&1)setbit(adj2[i],j);
    ids.swap(ids2);baseCost.swap(base2);adj.swap(adj2);
    Bits rootP(wc,~0ULL);if(nc%64)rootP.back()=(1ULL<<(nc%64))-1;
    vector<int> vv,cc;int c1=color(rootP,vv,cc,false);
    vv.clear();cc.clear();int c2=color(rootP,vv,cc,true);
    if(min(c1,c2)<10){excluded++;root++;continue;}
    vector<int> bud;for(auto&r:rects)bud.push_back(r.budget);
    nodes=0;limited=false;sol.clear();
    bool found=clique(rootP,10,pairBudget,bud);
    totalNodes+=nodes;
    if(found){
      yes++;cout<<"YES "<<pat<<" domain="<<nc<<" nodes="<<nodes<<"\n";
      cout<<"H ";for(auto x:H0)cout<<int(x)<<" ";cout<<"\nK ";for(auto x:K0)cout<<int(x)<<" ";cout<<"\n";
      for(int v:sol){cout<<"R ";for(auto x:V[ids[v]])cout<<int(x)<<" ";cout<<"\n";}
      cout<<"G\n";for(int b=0;b<m;b++){for(auto x:g[b])cout<<int(x)<<" ";cout<<"\n";}
      cout.flush();
    }else if(limited){
      lim++;cout<<"LIMIT "<<pat<<" domain="<<nc<<" nodes="<<nodes<<"\n";cout.flush();
    }else excluded++;
    if(done%100==0)cerr<<"profiles="<<done<<" excluded="<<excluded<<" root="<<root<<" yes="<<yes<<" limit="<<lim<<" nodes="<<totalNodes<<"\n";
  }
  cerr<<"FINAL profiles="<<done<<" excluded="<<excluded<<" root="<<root<<" yes="<<yes<<" limit="<<lim<<" bad="<<bad<<" nodes="<<totalNodes<<"\n";
}
