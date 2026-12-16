// Exact accelerated verifier for the residual order-17 r=9,h=2 cases.
// Shares the unlabelled graph census and graph representation with the basic verifier.
#define main basic_incidence_main
#include "order17-rational-incidence-agent12.cpp"
#undef main
#include "order17-coefficient-box-agent12.hpp"
namespace residual {
using Z2=array<int,K+18>;
using ZF=array<int,K+4>;
Z2 tab2[18][18]{},low2[18][18][18]{};
ZF tabF[18][18]{},lowF[18][18][18]{};
CoeffBox CB;
void init(int Q){
 n=17;r=9;q=Q;h=2;m=8;full=(1<<r)-1;found=false;survivors=0;fill(begin(nodes),end(nodes),0);
 for(int i=0;i<=18;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 int pw[18]={1};for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*h;
 for(int s=0;s<=m;s++)for(int a=0;a<=r-s;a++){
  int re=0,im=0;for(int j=0;j<=a;j++){int k=s+j;int z=C[a][j]*pw[r/2-k/2];if(k/2&1)z=-z;(k&1?im:re)+=z;}
  for(int k=0;k<K;k++)tab2[s][a][k]=dirs[k].first*re+dirs[k].second*im;
  tab2[s][a][K]=a+s==r;tab2[s][a][K+1]=-tab2[s][a][K];tab2[s][a][K+2]=(r-1-s>=0&&r-1-s<=a)?C[a][r-1-s]:0;tab2[s][a][K+3]=-tab2[s][a][K+2];
  for(int k=3;k<=9;k++){int z=K+4+2*(k-3);tab2[s][a][z]=(k-s>=0&&k-s<=a)?C[a][k-s]:0;tab2[s][a][z+1]=-tab2[s][a][z];}
  copy_n(tab2[s][a].begin(),K+4,tabF[s][a].begin());
 }
 for(int s=1;s<=q;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=0;k<K+18;k++){int v=INT_MAX;for(int a=l;a<=u;a++)v=min(v,tab2[s][a][k]);low2[s][l][u][k]=v;if(k<K+4)lowF[s][l][u][k]=v;}
}
map<V,vector<V>> degree_support2(const vector<Outside>&gs,I& total,I& degree_surv,I& combinations){
 set<V> W;for(auto&g:gs)W.insert(g.w);
 map<V,vector<V>> D;vector<int>d(m),sz(1<<m),sm(1<<m),mn(1<<m);for(int S=1;S<(1<<m);S++)sz[S]=pc(S);int ecap=C[n][2]-(n-1);
 function<void(int,int)> rec=[&](int i,int lo){if(i<m){for(int a=lo;a<r;a++){d[i]=a;rec(i+1,a);}return;}total++;
 int sum=accumulate(d.begin(),d.end(),0);if(C[r][2]+sum+q*(q-1)/2>ecap)return;
 Z2 base=tab2[0][r];for(int j:d)for(int k=0;k<K+18;k++)base[k]+=tab2[1][j][k];
 vector<I> P[18][K+18];mn[0]=r;for(int S=1;S<(1<<m);S++){int j=__builtin_ctz((unsigned)S),T=S&(S-1),s=sz[S];sm[S]=sm[T]+d[j];mn[S]=min(mn[T],d[j]);if(s==1||s>q||s>r)continue;int l=max(0,sm[S]-(s-1)*r),u=min(mn[S],r-s);if(l>u)continue;for(int k=0;k<K+18;k++)P[s][k].push_back(low2[s][l][u][k]);}
 for(int s=2;s<=q;s++)for(int k=0;k<K+18;k++){auto&p=P[s][k];sort(p.begin(),p.end());p.insert(p.begin(),0);for(int j=1;j<(int)p.size();j++)p[j]+=p[j-1];}
 bool found_degree=false;for(auto&w:W){int e=q>=2?w[2]:0;if(C[r][2]+sum+e>ecap)continue;bool good=true;for(int s=2;s<=q;s++)if(w[s]>=(int)P[s][0].size()){good=false;break;}if(!good)continue;Z2 a=base;for(int s=2;s<=q;s++)for(int k=0;k<K+18;k++)a[k]+=P[s][k][w[s]];for(int k=0;k<K;k++)if(a[k]>0){good=false;break;}if(!good)continue;
 int top_lo=max<I>(1,a[K]),top_hi=-a[K+1],sec_lo=a[K+2],sec_hi=-a[K+3];if(((top_lo+h-1)/h)*h>top_hi||((sec_lo+h-1)/h)*h>sec_hi)continue;
 array<int,7>lo,hi;for(int j=0;j<7;j++){lo[j]=a[K+4+2*j];hi[j]=-a[K+5+2*j];}if(!CB.query(C[r][2]+sum+e,lo,hi))continue;
 found_degree=true;combinations++;D[w].push_back(d);}
 if(found_degree)degree_surv++;
 };rec(0,0);return D;
}
struct RTest {
 U G;vector<int>d,A,order,cl;vector<int> masks;int sz[256]{},remain[9][256]{},mn[9][256]{},parts[9][12]{},pcount[9]{};uint16_t meet[9][256]{};ZF totals[9]{};uint8_t l0[9][256]{},u0[9][256]{};int prevTwin[9]{};vector<int> affected[9];I leaves=0;int tlo,thi,slo,shi;
 RTest(U G_,vector<int> d_,int a,int b,int c,int e):G(G_),d(d_),A(adj(G,m)),masks(m),tlo(a),thi(b),slo(c),shi(e){
  for(int S=1;S<(1<<m);S++){sz[S]=pc(S);if(sz[S]<2)continue;bool is=true;for(int a=S;a;a&=a-1){int j=__builtin_ctz((unsigned)a);if((A[j]&(S^(1<<j)))!=(S^(1<<j))){is=false;break;}}if(is){assert(sz[S]<=q);cl.push_back(S);}}
  order.resize(m);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return min(d[a],r-d[a])<min(d[b],r-d[b]);});
  // More constrained vertices first; ties prefer many incident cliques.
  stable_sort(order.begin(),order.end(),[&](int a,int b){return make_pair(min(d[a],r-d[a]),-pc(A[a]))<make_pair(min(d[b],r-d[b]),-pc(A[b]));});
  for(int dep=0;dep<m;dep++){prevTwin[dep]=-1;int v=order[dep];for(int j=0;j<dep;j++){int u=order[j];if(d[u]==d[v]&&((A[u]^A[v])&~((1<<u)|(1<<v)))==0)prevTwin[dep]=u;}}
  for(int dep=0;dep<=m;dep++){int ass=0;for(int j=0;j<dep;j++)ass|=1<<order[j];for(int S:cl){int U=S&~ass;mn[dep][S]=r-sz[S];int sum=0;for(int x=U;x;x&=x-1){int j=__builtin_ctz((unsigned)x);sum+=d[j];mn[dep][S]=min(mn[dep][S],d[j]);}remain[dep][S]=sum-pc(U)*r;}
   if(dep<m)for(int S:cl)if(S>>order[dep]&1)affected[dep].push_back(S);
  }
  ZF base=tabF[0][r];for(int j:d)for(int k=0;k<K+4;k++)base[k]+=tabF[1][j][k];totals[0]=base;for(int S:cl){meet[0][S]=full;int l=max(0,r+remain[0][S]),u=mn[0][S];assert(l<=u);l0[0][S]=l;u0[0][S]=u;for(int k=0;k<K+4;k++)totals[0][k]+=lowF[sz[S]][l][u][k];}parts[0][0]=full;pcount[0]=1;
 }
 bool feasible(const ZF&a){for(int k=0;k<K;k++)if(a[k]>0)return false;int l=max<I>(tlo,a[K]),u=min<I>(thi,-a[K+1]);if(((l+h-1)/h)*h>u)return false;l=max<I>(slo,a[K+2]);u=min<I>(shi,-a[K+3]);if(((l+h-1)/h)*h>u)return false;return true;}
 void accept(){
  I re=tabF[0][r][0],im=tabF[0][r][2];for(int j:d){re+=tabF[1][j][0];im+=tabF[1][j][2];}for(int S:cl){int a=full;for(int x=S;x;x&=x-1)a&=masks[__builtin_ctz((unsigned)x)];assert(sz[S]+pc(a)<=r);re+=tabF[sz[S]][pc(a)][0];im+=tabF[sz[S]][pc(a)][2];}assert(!re&&!im);
  // Check connectedness in the original graph, not its complement.
  vector<int> g(n);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!(A[i]>>j&1))g[r+i]|=1<<(r+j),g[r+j]|=1<<(r+i);for(int i=0;i<m;i++)for(int j=0;j<r;j++)if(!(masks[i]>>j&1))g[r+i]|=1<<j,g[j]|=1<<(r+i);int vis=1;for(int it=0;it<n;it++)for(int i=0;i<n;i++)if(vis>>i&1)vis|=g[i];if(pc(vis)<n)return;
  found=true;survivors++;cout<<"WITNESS "<<n<<' '<<r<<' '<<q<<' '<<h<<' '<<G<<' ';for(int x:masks)cout<<x<<' ';cout<<endl;
 }
 void advance(int dep,int mask){nodes[dep+1]++;int v=order[dep];if(prevTwin[dep]>=0&&mask<masks[prevTwin[dep]])return;masks[v]=mask;ZF a=totals[dep];memcpy(meet[dep+1],meet[dep],sizeof(meet[dep]));memcpy(l0[dep+1],l0[dep],sizeof(l0[dep]));memcpy(u0[dep+1],u0[dep],sizeof(u0[dep]));
  for(int S:affected[dep]){int z=meet[dep][S]&mask;meet[dep+1][S]=z;int p=pc(z),l=max(0,p+remain[dep+1][S]),u=min(p,mn[dep+1][S]);if(l>u)return;int oldl=l0[dep][S],oldu=u0[dep][S];if(l!=oldl||u!=oldu){for(int k=0;k<K+4;k++)a[k]+=lowF[sz[S]][l][u][k]-lowF[sz[S]][oldl][oldu][k];l0[dep+1][S]=l;u0[dep+1][S]=u;}}
  if(!feasible(a))return;int z=full,zeros=0;for(int j=0;j<=dep;j++)z&=masks[order[j]];for(int j=dep+1;j<m;j++)zeros+=r-d[order[j]];if(pc(z)>zeros)return;totals[dep+1]=a;
  if(dep+1==m){accept();return;}int k=0;for(int j=0;j<pcount[dep];j++){int p=parts[dep][j],a=p&mask,b=p&~mask;if(a)parts[dep+1][k++]=a;if(b)parts[dep+1][k++]=b;}pcount[dep+1]=k;rec(dep+1);
 }
 void go(int dep,int j,int need,int mask,const int*suffix,int forbidden){if(found)return;int cnt=pcount[dep];if(j==cnt){if(need==0)advance(dep,mask);return;}int p=parts[dep][j],avail=pc(p);int hi=min(need,avail),lo=max(0,need-suffix[j+1]);if(p&forbidden){assert((p&forbidden)==p);hi=0;}if(hi<lo)return;int take=0;for(int t=0;t<=hi;t++){if(t>=lo)go(dep,j+1,need-t,mask|take,suffix,forbidden);int z=p&-p;take|=z;p^=z;}}
 void rec(int dep){int v=order[dep],cnt=pcount[dep];int suffix[13]{};for(int j=cnt-1;j>=0;j--)suffix[j]=suffix[j+1]+pc(parts[dep][j]);int forbidden=0;if(dep==m-1){forbidden=full;for(int j=0;j<dep;j++)forbidden&=masks[order[j]];}go(dep,0,d[v],0,suffix,forbidden);}
 void run(){if(feasible(totals[0]))rec(0);}
};
void decorate(bool check_now){
 auto gs=outside_graphs(graphs(m));I total=0,degree_surv=0,combinations=0;
 auto D=degree_support2(gs,total,degree_surv,combinations);
 cerr<<"DEGREES q="<<q<<" profiles="<<total<<" surviving="<<degree_surv<<" combinations="<<combinations<<endl;
 vector<int>sz(1<<m);for(int S=1;S<(1<<m);S++)sz[S]=pc(S);
 I pairs=0,seen=0,surv=0;int gcount=0,gsurv=0;
 for(auto&g:gs){if(!D.count(g.w))continue;gcount++;symmetries(g);auto G=g.G;auto&A=g.A;auto&cl=g.cl;auto&w=g.w;auto&aut=g.aut;
 vector<int>ord(m),prev(m,-1),d(m),pos(m),inc(m);iota(ord.begin(),ord.end(),0);for(int S:cl)for(int j=0;j<m;j++)if(S>>j&1)inc[j]++;stable_sort(ord.begin(),ord.end(),[&](int a,int b){return inc[a]>inc[b];});for(int k=0;k<m;k++){int v=ord[k];pos[v]=k;for(int j=0;j<k;j++){int u=ord[j];if(((A[u]^A[v])&~((1<<u)|(1<<v)))==0)prev[v]=u;}}
 int ebase=C[r][2]+w[2];bool any=false;
 for(auto&mult:D[w]){pairs++;Z2 base=tab2[0][r];int e=ebase+accumulate(mult.begin(),mult.end(),0);for(int j:mult)for(int k=0;k<K+18;k++)base[k]+=tab2[1][j][k];int counts[18]{};for(int x:mult)counts[x]++;int ass=0;
 function<void(int)>rec=[&](int dep){seen++;int prefix[9]{},high[9]{};high[0]=r;int rest[8],nr=0;for(int a=0;a<r;a++)for(int j=0;j<counts[a];j++)rest[nr++]=a;for(int j=1;j<=nr;j++){prefix[j]=prefix[j-1]+rest[j-1];high[j]=rest[nr-j];}
  const Z2* vals[256];int nv=0;
  if(dep){for(int S:cl){int sum=0,u=r-sz[S],k=0;for(int b=S;b;b&=b-1){int j=__builtin_ctz((unsigned)b);if(ass>>j&1){sum+=d[j];u=min(u,d[j]);}else k++;}int l=max(0,sum+prefix[k]-(sz[S]-1)*r);u=min(u,high[k]);if(l>u)return;vals[nv++]=&low2[sz[S]][l][u];}
   for(int k=0;k<4;k++){I x=base[k];for(int j=0;j<nv;j++)x+=(*vals[j])[k];if(x>0)return;}
   Z2 a=base;for(int k=K;k<K+18;k++)for(int j=0;j<nv;j++)a[k]+=(*vals[j])[k];int top_lo=max<I>(1,a[K]),top_hi=-a[K+1],sec_lo=a[K+2],sec_hi=-a[K+3];if(((top_lo+h-1)/h)*h>top_hi||((sec_lo+h-1)/h)*h>sec_hi)return;
   array<int,7>lo,hi;for(int j=0;j<7;j++){lo[j]=a[K+4+2*j];hi[j]=-a[K+5+2*j];}if(!CB.query(e,lo,hi))return;
   for(int k=4;k<K;k++){I x=base[k];for(int j=0;j<nv;j++)x+=(*vals[j])[k];if(x>0)return;}
   if(dep==m){for(auto&p:aut){for(int v:ord){if(d[v]<d[p[v]])break;if(d[v]>d[p[v]])return;}}any=true;surv++;if(check_now){RTest T(G,d,top_lo,top_hi,sec_lo,sec_hi);T.run();if(found)exit(2);}else {cout<<G<<' ';for(int x:d)cout<<x<<' ';cout<<top_lo<<' '<<top_hi<<' '<<sec_lo<<' '<<sec_hi<<'\n';}return;}
  }
  int v=ord[dep],lo=prev[v]<0?0:d[prev[v]];ass|=1<<v;for(int x=lo;x<r;x++)if(counts[x]){counts[x]--;d[v]=x;rec(dep+1);counts[x]++;}ass^=1<<v;
 };rec(0);
 }if(any)gsurv++;if(gcount%50==0)cerr<<"progress graphs "<<gcount<<" pairs "<<pairs<<" nodes "<<seen<<" survivors "<<surv<<endl;
 }
 cerr<<"DECORATED q="<<q<<" graphs="<<gcount<<" survivor_graphs="<<gsurv<<" graph/multisets="<<pairs<<" degree_nodes="<<seen<<" survivors="<<surv<<endl;
 if(check_now){cerr<<"FINAL q="<<q<<" witnesses="<<survivors<<" nodes";for(int j=1;j<=m;j++)cerr<<' '<<nodes[j];cerr<<endl;}
}
void check_file(const char*path,int start,int end){
 ifstream in(path);assert(in);int i=0,done=0;U G;while(in>>G){vector<int>d(m);for(int&x:d)in>>x;int a,b,c,e;in>>a>>b>>c>>e;assert(in);if(i>=end)break;if(i++<start)continue;RTest T(G,d,a,b,c,e);T.run();done++;if(done%10000==0||found){cerr<<"row "<<i-1<<" done "<<done<<" nodes ";for(int j=1;j<=m;j++)cerr<<nodes[j]<<' ';cerr<<" witnesses "<<survivors<<endl;}if(found)break;}
 if(end!=INT_MAX&&!found)assert(done==end-start);
 cerr<<"FINAL q="<<q<<" start="<<start<<" end="<<end<<" done="<<done<<" witnesses="<<survivors<<" nodes";for(int j=1;j<=m;j++)cerr<<' '<<nodes[j];cerr<<endl;
 if(found)exit(2);
}
} // namespace residual
int main(int argc,char**argv){
 assert(argc>=4);int q=atoi(argv[1]);assert(q>=4&&q<=6);residual::init(q);string mode=argv[2];
 if(mode=="--decorate"||mode=="--all"){assert(argc==4);residual::CB.read(argv[3]);residual::decorate(mode=="--all");}
 else {assert(mode=="--check"&&(argc==4||argc==6));residual::check_file(argv[3],argc==6?atoi(argv[4]):0,argc==6?atoi(argv[5]):INT_MAX);}
}
