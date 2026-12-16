#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using H=array<uint8_t,6>;using Bits=vector<U>;
const int m=6,R=8;int n=18,a,N,W,cap;vector<H> V;vector<Bits> adj;Bits good[6][243],le[6][19],hall[64][7];vector<int> sol;vector<array<uint8_t,64>> submass;long long nodes=0,limit=1000000;bool limited=false;
int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){return min(x[0],y[0])+min(x[1],y[1])+min(x[2],y[2])+min(x[3],y[3])+min(x[4],y[4])+min(x[5],y[5]);}
void comp(int j,int r,H&h){if(j==5){h[j]=r;V.push_back(h);return;}for(h[j]=0;h[j]<=min(r,j==0?8:r);h[j]++)comp(j+1,r-h[j],h);}
int first(Bits const&P){for(int w=0;w<W;w++)if(P[w])return w*64+__builtin_ctzll(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(U u:P)k+=__builtin_popcountll(u);return k;}
void del(Bits&P,int v){P[v/64]&=~(1ULL<<(v%64));}void setbit(Bits&P,int v){P[v/64]|=1ULL<<(v%64);}
void andeq(Bits&P,Bits const&Q){for(int w=0;w<W;w++)P[w]&=Q[w];}
int key(H g,int b){int k=0,q=1;for(int z=0;z<m;z++)if(z!=b){k+=q*g[z];q*=3;}return k;}
int splitCost(int a){vector<int>w;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)w.push_back(i+j);sort(w.begin(),w.end());int q=a/m,b=a%m;int D=(m-b)*C2(q)+b*C2(q+1);q=C2(a)/m;b=C2(a)%m;return D+m*accumulate(w.begin(),w.begin()+q,0)+(b?b*w[q]:0);}
void prep(){H h{};comp(0,n,h);N=V.size();W=(N+63)/64;cerr<<"N="<<N<<" W="<<W<<endl;
 vector<int> deg(N);for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){deg[i]++;deg[j]++;}}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=V;for(int i=0;i<N;i++)V[i]=old[ord[i]];
 submass.resize(N);for(int i=0;i<N;i++){submass[i][0]=0;for(int u=1;u<64;u++)submass[i][u]=submass[i][u&(u-1)]+V[i][__builtin_ctz(u)];}adj.assign(N,Bits(W));for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){setbit(adj[i],j);setbit(adj[j],i);}}cerr<<"graph built"<<endl;
 for(int b=0;b<m;b++)for(int k=0;k<243;k++){H g{};int x=k,e=0;for(int z=0;z<m;z++)if(z!=b){g[z]=x%3;x/=3;e+=g[z];}good[b][k].assign(W,0);if(a-e<=2)continue;g[b]=a-e;g[0]+=m;for(int i=0;i<N;i++){int o=ov(g,V[i]);if(1<=o&&o<=R)setbit(good[b][k],i);}}
 for(int z=0;z<m;z++)for(int u=0;u<=n;u++){le[z][u].assign(W,0);for(int i=0;i<N;i++)if(V[i][z]<=u)setbit(le[z][u],i);}
 for(int S=1;S<64;S++)for(int k=1;k<=6;k++){hall[S][k].assign(W,0);for(int i=0;i<N;i++){int u=0;for(int z=0;z<m;z++)if(S>>z&1)u+=V[i][z];if(u>=k)setbit(hall[S][k],i);}}
}
struct Rect{int mask,k,budget;};vector<Rect> rects;
// Exact independent-class greedy coloring. Sparse word lists avoid repeatedly scanning zero words.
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
int deficit(int v,const Rect&r){return max(0,r.k-(int)submass[v][r.mask]);}
bool clique(Bits P,int k,int slack,vector<int>&bud){if(++nodes>limit){limited=true;return false;}if(k==0)return true;if(pop(P)<k)return false;
 int count=0,bins[100]={};
 for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1){int v=w*64+__builtin_ctzll(s);int d=0;for(int x:sol)d+=R-ov(V[x],V[v]);bool ok=d<=slack;for(int r=0;ok&&r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){bins[d]++;count++;}else del(P,v);}
 if(count<k)return false;int l=k,lb=0;for(int d=0;l>0&&d<=slack;d++){int t=min(l,bins[d]);lb+=t*d;l-=t;}if(lb>slack)return false;
 vector<int> verts,colors;int c=color(P,&verts,&colors);if(c<k)return false;
 // A clique takes at most one vertex from each color class. For each active
 // rectangle, sum the k cheapest class minima, a necessary budget condition.
 for(int r=0;r<(int)rects.size();r++){
  int mins[128];if(c>=128)break;fill(mins,mins+c,rects[r].k);
  for(int j=0;j<(int)verts.size();j++)mins[colors[j]-1]=min(mins[colors[j]-1],deficit(verts[j],rects[r]));
  int cnt[7]={};for(int j=0;j<c;j++)cnt[mins[j]]++;int l=k,lb=0;for(int u=0;l>0&&u<=rects[r].k;u++){int t=min(l,cnt[u]);lb+=t*u;l-=t;}if(lb>bud[r])return false;
 }
 for(int i=(int)verts.size()-1;i>=0;i--){if(colors[i]<k)return false;int v=verts[i],d=0;for(int x:sol)d+=R-ov(V[x],V[v]);if(d<=slack){bool ok=true;for(int r=0;r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){for(int r=0;r<(int)bud.size();r++)bud[r]-=deficit(v,rects[r]);sol.push_back(v);Bits Q=P;andeq(Q,adj[v]);if(clique(move(Q),k-1,slack-d,bud))return true;sol.pop_back();for(int r=0;r<(int)bud.size();r++)bud[r]+=deficit(v,rects[r]);if(limited)return false;}}del(P,v);}return false;
}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)limit=atoll(argv[2]);a=n-m;cap=R*C2(a)-splitCost(a);prep();H g[6];int t=0,ex=0,yes=0,lim=0,root=0;long long totalnodes=0;int x;
 while(cin>>x){g[0][0]=x;for(int j=1;j<36;j++){cin>>x;g[j/6][j%6]=x;}int M=0,mask[6]={};for(int b=0;b<6;b++)for(int z=0;z<6;z++){M+=C2(g[b][z]);if(g[b][z])mask[b]|=1<<z;}if(M>cap)continue;bool goodpair=true;for(int b=0;b<6;b++)for(int c=0;c<b;c++)if(ov(g[b],g[c])>2)goodpair=false;if(!goodpair)continue;
  Bits P=good[0][key(g[0],0)];for(int b=1;b<6;b++)andeq(P,good[b][key(g[b],b)]);
  for(int z=0;z<6;z++){int c=a;for(int b=0;b<6;b++)c+=g[b][z]>0;andeq(P,le[z][c]);}
  for(int u=1;u<63;u++){int k=0,v=0;for(int b=0;b<6;b++)if((mask[b]&u)==mask[b]){k++;v|=mask[b];}if(k&&v==u)andeq(P,hall[u][k]);}
  int before=pop(P);int col=color(P,nullptr,nullptr,a);if(col<a||color(P,nullptr,nullptr,a,true)<a){++t;++ex;++root;if(t%1000==0)cerr<<"total="<<t<<" ex="<<ex<<" root="<<root<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<endl;continue;}
  rects.clear();for(int S=1;S<63;S++){int q[6]={};for(int b=0;b<6;b++)for(int z=0;z<6;z++)if(S>>z&1)q[b]+=g[b][z];sort(q,q+6,greater<int>());int u=0;for(int k=1;k<=6;k++){u+=q[k-1];int bud=a*k-u;if(bud<2*a)rects.push_back({S,k,bud});}}
  sort(rects.begin(),rects.end(),[](const Rect&u,const Rect&v){return u.budget<v.budget;});vector<int>bud;for(auto r:rects)bud.push_back(r.budget);
  nodes=0;limited=false;sol.clear();bool f=clique(move(P),a,cap-M,bud);++t;totalnodes+=nodes;if(f){yes++;cerr<<"YES case="<<t<<" M="<<M<<" domain="<<before<<" nodes="<<nodes<<endl;for(int v:sol){for(int z=0;z<6;z++)cerr<<int(V[v][z])<<' ';cerr<<'\n';}for(int b=0;b<6;b++)for(int z=0;z<6;z++)cout<<int(g[b][z])<<(b==5&&z==5?'\n':' ');cout<<flush;}else if(limited){lim++;for(int b=0;b<6;b++)for(int z=0;z<6;z++)cout<<int(g[b][z])<<(b==5&&z==5?'\n':' ');cout<<flush;cerr<<"LIMIT case="<<t<<" M="<<M<<" domain="<<before<<" nodes="<<nodes<<endl;}else ex++;
  if(t%1000==0)cerr<<"total="<<t<<" ex="<<ex<<" root="<<root<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<endl;
 }cerr<<"FINAL total="<<t<<" ex="<<ex<<" root="<<root<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<endl;
}
