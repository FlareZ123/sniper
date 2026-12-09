#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using H=array<int,6>;using G=array<H,6>;using Bits=vector<U>;
const int a=10,m=6,n=16,z=1,R=7;int N,W;vector<H> V;vector<Bits> adj;vector<array<int,64>> submass;G g,orig;H d,e,vh;int q,p,M,cap;int pen[6][10][17],lb[6][10][18];vector<int> sol;int special=-1,specialColor=-1;long long nodes,limit=200000;bool limited;
int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){int s=0;for(int c=0;c<m;c++)s+=min(x[c],y[c]);return s;}
void comp(int j,int r,H&h){if(j==5){h[j]=r;V.push_back(h);return;}int top=j==0?5:j==1?8:16;for(h[j]=0;h[j]<=min(top,r);h[j]++)comp(j+1,r-h[j],h);}
int first(Bits const&P){for(int w=0;w<W;w++)if(P[w])return w*64+__builtin_ctzll(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(U u:P)k+=__builtin_popcountll(u);return k;}
void del(Bits&P,int v){P[v/64]&=~(1ULL<<(v%64));}void setbit(Bits&P,int v){P[v/64]|=1ULL<<(v%64);}
void andeq(Bits&P,Bits const&Q){for(int w=0;w<W;w++)P[w]&=Q[w];}
void prep(){H h{};comp(0,n,h);N=V.size();W=(N+63)/64;cerr<<"N="<<N<<" W="<<W<<endl;
 vector<int> deg(N);for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){deg[i]++;deg[j]++;}}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=V;for(int i=0;i<N;i++)V[i]=old[ord[i]];
 submass.resize(N);for(int i=0;i<N;i++){for(int u=1;u<64;u++)submass[i][u]=submass[i][u&(u-1)]+V[i][__builtin_ctz(u)];}adj.assign(N,Bits(W));for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){setbit(adj[i],j);setbit(adj[j],i);}}cerr<<"graph built"<<endl;}
struct Rect{int mask,k,budget;};vector<Rect> rects;
int color(const Bits&P,vector<int>*verts=nullptr,vector<int>*colors=nullptr,int stop=1000,bool reverse=false){
 Bits PP=P,Q(W);int c=0;vector<int> active;active.reserve(W);
 while(first(PP)>=0){++c;if(!verts&&c>=stop)return c;Q=PP;active.clear();for(int w=0;w<W;w++)if(Q[w])active.push_back(w);
  while(!active.empty()){
   int w=reverse?active.back():active.front();int v=w*64+(reverse?63-__builtin_clzll(Q[w]):__builtin_ctzll(Q[w]));
   if(verts){verts->push_back(v);colors->push_back(c);}del(PP,v);del(Q,v);
   int len=0;for(int u:active){Q[u]&=~adj[v][u];if(Q[u])active[len++]=u;}active.resize(len);
  }
 }
 return c;
}
int deficit(int v,const Rect&r){return max(0,r.k-submass[v][r.mask]);}
int dc(int x,int y){return (x==special||y==special?8:7)-ov(V[x],V[y]);}
void makePen(){for(int c=0;c<m;c++)for(int r=0;r<a;r++){
 vector<int>w={2*(r-1)};for(int b=0;b<m;b++)if(g[b][c])w.push_back(2*(r-g[b][c]));for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-5);sort(w.begin(),w.end());
 int v=0;for(int x:w)v-=min(x,0);for(int h=0;h<=n;h++){pen[c][r][h]=h>(int)w.size()||(!h&&r<g[c][c])?10000:v;if(h<(int)w.size())v+=w[h];}
}}
// Minimum total local penalty over selected counts (sorted) assigned to distinct ranks.
// Unselected ranks can choose any count from the available row domain: this relaxes monotonicity.
int rankbound(Bits const&P,int stop){int ans=0;unsigned masks[6]={};for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1){int v=w*64+__builtin_ctzll(s);for(int c=0;c<m;c++)masks[c]|=1u<<V[v][c];}
 for(int c=0;c<m;c++){
  vector<int> fixed;for(int x:sol)fixed.push_back(V[x][c]);sort(fixed.begin(),fixed.end(),greater<int>());int l=fixed.size();
  int DP[11][11];for(auto&row:DP)fill(row,row+11,100000);DP[0][0]=0;
  for(int r=0;r<a;r++){
   int mn=10000;for(unsigned s=masks[c];s;s&=s-1)mn=min(mn,pen[c][r][__builtin_ctz(s)]);
   for(int j=0;j<=min(r,l);j++){
    if(r-j<a-l)DP[r+1][j]=min(DP[r+1][j],DP[r][j]+mn);
    if(j<l)DP[r+1][j+1]=min(DP[r+1][j+1],DP[r][j]+pen[c][r][fixed[j]]);
   }
  }ans+=DP[a][l];if(ans>stop)return ans;
 }return ans;}
bool clique(Bits P,int k,int slack,vector<int>&bud){if(++nodes>limit){limited=true;return false;}if(pop(P)<k)return false;if(k==0)return rankbound(P,2*slack)<=2*slack;
 int count=0,bins[100]={};
 for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1){int v=w*64+__builtin_ctzll(s);int dd=0;for(int x:sol)dd+=dc(x,v);bool ok=dd<=slack;for(int r=0;ok&&r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){bins[dd]++;count++;}else del(P,v);}
 if(count<k)return false;int l=k,L=0;for(int dd=0;l>0&&dd<=slack;dd++){int t=min(l,bins[dd]);L+=t*dd;l-=t;}if(L>slack)return false;
 vector<int> verts,colors;int cc=color(P,&verts,&colors);if(cc<k)return false;
 if(rankbound(P,2*(slack-L))>2*(slack-L))return false;
 // each clique chooses at most one from each independent class; charge rectangle minima.
 for(int r=0;r<(int)rects.size();r++){
  vector<int> mins(cc,rects[r].k);for(int j=0;j<(int)verts.size();j++)mins[colors[j]-1]=min(mins[colors[j]-1],deficit(verts[j],rects[r]));
  int cnt[7]={};for(int j=0;j<cc;j++)cnt[mins[j]]++;int l=k,L=0;for(int u=0;l>0&&u<=rects[r].k;u++){int t=min(l,cnt[u]);L+=t*u;l-=t;}if(L>bud[r])return false;
 }
 for(int i=(int)verts.size()-1;i>=0;i--){if(colors[i]<k)return false;int v=verts[i],dd=0;for(int x:sol)dd+=dc(x,v);if(dd<=slack){bool ok=true;for(int r=0;r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){for(int r=0;r<(int)bud.size();r++)bud[r]-=deficit(v,rects[r]);sol.push_back(v);Bits Q=P;andeq(Q,adj[v]);if(clique(move(Q),k-1,slack-dd,bud))return true;sol.pop_back();for(int r=0;r<(int)bud.size();r++)bud[r]+=deficit(v,rects[r]);if(limited)return false;}}del(P,v);}return false;
}
// Check reduced row, lifted original row and v; individual Hall necessary conditions.
bool allowed(int i,int dc0,const H&caps,const H&origcaps,const int *hall){auto J=V[i],H0=J;H0[dc0]++;if(ov(H0,vh)>8||ov(H0,vh)<1)return false;
 for(int c=0;c<m;c++)if(J[c]>caps[c]||H0[c]>origcaps[c])return false;
 for(int b=0;b<m;b++){H B=g[b],B0=orig[b];B[0]+=6;B0[0]+=6;int r=ov(J,B),o=ov(H0,B0);if(r<1||r>(d[b]==dc0?7:8)||o<1||o>8)return false;}
 for(int u=1;u<63;u++)if(submass[i][u]<hall[u])return false;
 return true;}
int main(int argc,char**argv){if(argc>1)limit=atoll(argv[1]);int skip=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):INT_MAX;prep();int t=0,ex=0,yes=0,lim=0,root=0;long long totalnodes=0;int x;
 while(cin>>q>>p){for(int&x:d)cin>>x;for(int&x:e)cin>>x;for(auto&r:g)for(int&x:r)cin>>x;++t;if(t<=skip)continue;if(t>end)break;
  orig=g;vh=e;vh[z]=17-q-p;M=0;int mask[6]={};H caps{},origcaps{};caps.fill(10);origcaps.fill(11);
  for(int b=0;b<m;b++){orig[b][d[b]]++;if(d[b]!=z)vh[d[b]]++;for(int c=0;c<m;c++){M+=C2(g[b][c]);if(g[b][c]){mask[b]|=1<<c;caps[c]++;}if(orig[b][c])origcaps[c]++;}}
  int hall[64]={};for(int u=1;u<63;u++)for(int b=0;b<6;b++)hall[u]+=(mask[b]&u)==mask[b];
  Bits P(W);for(int i=0;i<N;i++)if(allowed(i,z,caps,origcaps,hall))setbit(P,i);
  if(color(P,nullptr,nullptr,10-p)<10-p||color(P,nullptr,nullptr,10-p,true)<10-p){++ex;++root;continue;}
  rects.clear();for(int S=1;S<63;S++){int w[6]={};for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(S>>c&1)w[b]+=g[b][c];sort(w,w+6,greater<int>());int s=0;for(int k=1;k<=6;k++){s+=w[k-1];int bud=a*k-s;if(bud<2*a)rects.push_back({S,k,bud});}}
  sort(rects.begin(),rects.end(),[](const Rect&u,const Rect&v){return u.budget<v.budget;});vector<int>bud;for(auto r:rects)bud.push_back(r.budget);makePen();
  nodes=0;limited=false;sol.clear();special=-1;specialColor=-1;bool f=false;
  // p=0, or p=1 with the single A exception on v's diagonal.
  if(M<=164&&color(P,nullptr,nullptr,10)>=10&&color(P,nullptr,nullptr,10,true)>=10)f=clique(P,10,164-M,bud);
  // p=1 with the exception at a remaining A row. Nine ordinary rows plus one special.
  if(!f&&!limited&&p==1){int w=-1;for(int c=0;c<m;c++)if(e[c])w=c;assert(w>=0&&w!=z);specialColor=w;
    for(int i=0;i<N;i++)if(allowed(i,w,caps,origcaps,hall)){
      special=i;Bits Q=P;H Hi=V[i];Hi[w]++;
      for(int word=0;word<W;word++)for(U s=Q[word];s;s&=s-1){int j=word*64+__builtin_ctzll(s);H Hj=V[j];Hj[z]++;int oo=ov(V[i],V[j]),o=ov(Hi,Hj);if(oo<1||oo>8||o<1||o>8)del(Q,j);}
      if(color(Q,nullptr,nullptr,9)<9||color(Q,nullptr,nullptr,9,true)<9)continue;
      bool ok=true;for(int r=0;r<(int)rects.size();r++)if(deficit(i,rects[r])>bud[r]){ok=false;break;}if(!ok)continue;
      for(int r=0;r<(int)rects.size();r++)bud[r]-=deficit(i,rects[r]);sol.push_back(i);if(clique(move(Q),9,173-M,bud)){f=true;break;}sol.pop_back();for(int r=0;r<(int)rects.size();r++)bud[r]+=deficit(i,rects[r]);if(limited)break;
    }
  }
  totalnodes+=nodes;if(f||limited){if(f)yes++;else lim++;cerr<<(f?"YES":"LIMIT")<<" case="<<t<<" M="<<M<<" nodes="<<nodes<<" domain="<<pop(P)<<" special="<<special<<"\n";if(f)for(int i:sol){for(int c:V[i])cerr<<c<<" ";cerr<<"\n";}cout<<q<<" "<<p;for(int x:d)cout<<" "<<x;for(int x:e)cout<<" "<<x;for(auto&r:g)for(int x:r)cout<<" "<<x;cout<<"\n"<<flush;}else ++ex;
  if(t%100==0)cerr<<"t="<<t<<" ex="<<ex<<" root="<<root<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<endl;
 }cerr<<"FINAL t="<<t<<" ex="<<ex<<" root="<<root<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<endl;
}
