// Exact finite verifier. No LP solver, external graph library, or floating point.
#include <bits/stdc++.h>
using namespace std;using I=int64_t;using U=uint32_t;
const pair<int,int> dirs[]={{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1},{2,1},{2,-1},{-2,1},{-2,-1},{1,2},{1,-2},{-1,2},{-1,-2},{3,1},{3,-1},{-3,1},{-3,-1},{1,3},{1,-3},{-1,3},{-1,-3}};
constexpr int K=sizeof(dirs)/sizeof(dirs[0]);using Z=array<I,K+4>;
int C[19][19];int n,r,q,h,m;Z tab[18][18]{},low[18][18][18]{};I nodes[9]{},survivors=0;bool found=false;int full;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
vector<int> adj(U G,int m){vector<int>A(m);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(G>>edge(i,j)&1)A[i]|=1<<j,A[j]|=1<<i;return A;}
int pc(int x){return __builtin_popcount((unsigned)x);}
U permute(const vector<int>& A,const vector<int>&p){int m=p.size();U H=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(A[p[i]]>>p[j]&1)H|=1u<<edge(i,j);return H;}
U canon(U G,int m){auto A=adj(G,m);vector<pair<int,int>> sig(m);for(int i=0;i<m;i++)sig[i]={__builtin_popcount((unsigned)A[i]),i};sort(sig.begin(),sig.end());vector<int>p(m);for(int i=0;i<m;i++)p[i]=sig[i].second;vector<pair<int,int>> blocks;for(int i=0;i<m;){int j=i+1;while(j<m&&sig[j].first==sig[i].first)j++;blocks.push_back({i,j});i=j;}U best=UINT_MAX;function<void(int)>rec=[&](int k){if(k==(int)blocks.size()){best=min(best,permute(A,p));return;}auto[l,r]=blocks[k];do{rec(k+1);}while(next_permutation(p.begin()+l,p.begin()+r));};rec(0);return best;}
vector<U> graphs(int m){set<U> S{0};for(int k=2;k<=m;k++){set<U>T;for(U G:S)for(int mask=0;mask<(1<<(k-1));mask++)T.insert(canon(G|(U(mask)<<edge(0,k-1)),k));S=move(T);const int expected[]={0,1,2,4,11,34,156,1044,12346};assert(S.size()==size_t(expected[k]));cerr<<"unlabeled "<<k<<" "<<S.size()<<endl;}return vector<U>(S.begin(),S.end());}
struct Test {
 U G;vector<int>d,A,order,cl;vector<int> masks;int sz[256]{},remain[9][256]{},mn[9][256]{},parts[9][18]{},pcount[9]{};int meet[9][256]{};Z totals[9]{};int l0[9][256]{},u0[9][256]{};vector<int> affected[9];I leaves=0;int tlo,thi,slo,shi;
 Test(U G_,vector<int> d_,int a,int b,int c,int e):G(G_),d(d_),A(adj(G,m)),masks(m),tlo(a),thi(b),slo(c),shi(e){
  for(int S=1;S<(1<<m);S++){sz[S]=pc(S);if(sz[S]<2)continue;bool is=true;for(int a=S;a;a&=a-1){int j=__builtin_ctz((unsigned)a);if((A[j]&(S^(1<<j)))!=(S^(1<<j))){is=false;break;}}if(is){assert(sz[S]<=q);cl.push_back(S);}}
  order.resize(m);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return min(d[a],r-d[a])<min(d[b],r-d[b]);});
  // More constrained vertices first; ties prefer many incident cliques.
  stable_sort(order.begin(),order.end(),[&](int a,int b){return make_pair(min(d[a],r-d[a]),-pc(A[a]))<make_pair(min(d[b],r-d[b]),-pc(A[b]));});
  for(int dep=0;dep<=m;dep++){int ass=0;for(int j=0;j<dep;j++)ass|=1<<order[j];for(int S:cl){int U=S&~ass;mn[dep][S]=r-sz[S];int sum=0;for(int x=U;x;x&=x-1){int j=__builtin_ctz((unsigned)x);sum+=d[j];mn[dep][S]=min(mn[dep][S],d[j]);}remain[dep][S]=sum-pc(U)*r;}
   if(dep<m)for(int S:cl)if(S>>order[dep]&1)affected[dep].push_back(S);
  }
  Z base=tab[0][r];for(int j:d)for(int k=0;k<K+4;k++)base[k]+=tab[1][j][k];totals[0]=base;for(int S:cl){meet[0][S]=full;int l=max(0,r+remain[0][S]),u=mn[0][S];assert(l<=u);l0[0][S]=l;u0[0][S]=u;for(int k=0;k<K+4;k++)totals[0][k]+=low[sz[S]][l][u][k];}parts[0][0]=full;pcount[0]=1;
 }
 bool feasible(const Z&a){for(int k=0;k<K;k++)if(a[k]>0)return false;int l=max<I>(tlo,a[K]),u=min<I>(thi,-a[K+1]);if(((l+h-1)/h)*h>u)return false;l=max<I>(slo,a[K+2]);u=min<I>(shi,-a[K+3]);if(((l+h-1)/h)*h>u)return false;return true;}
 void accept(){
  I re=tab[0][r][0],im=tab[0][r][2];for(int j:d){re+=tab[1][j][0];im+=tab[1][j][2];}for(int S:cl){int a=full;for(int x=S;x;x&=x-1)a&=masks[__builtin_ctz((unsigned)x)];assert(sz[S]+pc(a)<=r);re+=tab[sz[S]][pc(a)][0];im+=tab[sz[S]][pc(a)][2];}assert(!re&&!im);
  // Check connectedness in the original graph, not its complement.
  vector<int> g(n);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(!(A[i]>>j&1))g[r+i]|=1<<(r+j),g[r+j]|=1<<(r+i);for(int i=0;i<m;i++)for(int j=0;j<r;j++)if(!(masks[i]>>j&1))g[r+i]|=1<<j,g[j]|=1<<(r+i);int vis=1;for(int it=0;it<n;it++)for(int i=0;i<n;i++)if(vis>>i&1)vis|=g[i];if(pc(vis)<n)return;
  found=true;survivors++;cout<<"WITNESS "<<n<<' '<<r<<' '<<q<<' '<<h<<' '<<G<<' ';for(int x:masks)cout<<x<<' ';cout<<endl;
 }
 void advance(int dep,int mask){nodes[dep+1]++;int v=order[dep];masks[v]=mask;Z a=totals[dep];memcpy(meet[dep+1],meet[dep],sizeof(meet[dep]));memcpy(l0[dep+1],l0[dep],sizeof(l0[dep]));memcpy(u0[dep+1],u0[dep],sizeof(u0[dep]));
  for(int S:affected[dep]){int z=meet[dep][S]&mask;meet[dep+1][S]=z;int p=pc(z),l=max(0,p+remain[dep+1][S]),u=min(p,mn[dep+1][S]);if(l>u)return;int oldl=l0[dep][S],oldu=u0[dep][S];if(l!=oldl||u!=oldu){for(int k=0;k<K+4;k++)a[k]+=low[sz[S]][l][u][k]-low[sz[S]][oldl][oldu][k];l0[dep+1][S]=l;u0[dep+1][S]=u;}}
  if(!feasible(a))return;totals[dep+1]=a;
  if(dep+1==m){accept();return;}int k=0;for(int j=0;j<pcount[dep];j++){int p=parts[dep][j],a=p&mask,b=p&~mask;if(a)parts[dep+1][k++]=a;if(b)parts[dep+1][k++]=b;}pcount[dep+1]=k;rec(dep+1);
 }
 void rec(int dep){int v=order[dep],cnt=pcount[dep];int suffix[19]{};for(int j=cnt-1;j>=0;j--)suffix[j]=suffix[j+1]+pc(parts[dep][j]);int forbidden=0;if(dep==m-1){forbidden=full;for(int j=0;j<dep;j++)forbidden&=masks[order[j]];}
  function<void(int,int,int)> go=[&](int j,int need,int mask){if(found)return;if(j==cnt){if(need==0)advance(dep,mask);return;}int p=parts[dep][j],avail=pc(p);int hi=min(need,avail),lo=max(0,need-suffix[j+1]);if(p&forbidden){assert((p&forbidden)==p);hi=0;}if(hi<lo)return;int take=0;for(int t=0;t<=hi;t++){if(t>=lo)go(j+1,need-t,mask|take);int z=p&-p;take|=z;p^=z;}};go(0,d[v],0);
 }
 void run(){if(feasible(totals[0]))rec(0);}
};

struct Outside {
 U G; vector<int> A,cl,w; vector<vector<int>> aut; vector<pair<int,int>> twins;
};
vector<Outside> outside_graphs(const vector<U>& Gs){
 vector<Outside> out;
 for(U G:Gs){auto A=adj(G,m);vector<int> cl,w(q+1);w[1]=m;bool good=true;
  for(int S=1;S<(1<<m);S++){int s=pc(S);if(s==1)continue;bool is=true;for(int a=S;a;a&=a-1){int j=__builtin_ctz((unsigned)a);if((A[j]&(S^(1<<j)))!=(S^(1<<j))){is=false;break;}}if(!is)continue;if(s>q){good=false;break;}cl.push_back(S);w[s]++;}
  if(!good||w[q]==0)continue;out.push_back({G,move(A),move(cl),move(w),{}, {}});
 }
 return out;
}
void symmetries(Outside&g){auto&A=g.A;vector<int>p(m);iota(p.begin(),p.end(),0);
 do{bool ok=true;for(int i=0;i<m;i++)if(pc(A[i])!=pc(A[p[i]])){ok=false;break;}if(ok&&permute(A,p)==g.G)g.aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int u=0;u<m;u++)for(int v=u+1;v<m;v++)if(((A[u]^A[v])&~((1<<u)|(1<<v)))==0)g.twins.push_back({u,v});
}
// All indices in degree-support sums are actual integers. Every candidate
// exterior graph has one of the enumerated clique-count vectors w.
using V=vector<int>;
map<V,vector<V>> degree_support(const vector<Outside>&gs,I& total,I& degree_surv,I& combinations){
 set<V> W;for(auto&g:gs)W.insert(g.w);
 map<V,vector<V>> D;vector<int>d(m),sz(1<<m),sm(1<<m),mn(1<<m);for(int S=1;S<(1<<m);S++)sz[S]=pc(S);int ecap=C[n][2]-(n-1);
 function<void(int,int)> rec=[&](int i,int lo){if(i<m){for(int a=lo;a<r;a++){d[i]=a;rec(i+1,a);}return;}total++;
 int sum=accumulate(d.begin(),d.end(),0);if(C[r][2]+sum+q*(q-1)/2>ecap)return;
 Z base=tab[0][r];for(int j:d)for(int k=0;k<K+4;k++)base[k]+=tab[1][j][k];
 vector<I> P[18][K+4];mn[0]=r;for(int S=1;S<(1<<m);S++){int j=__builtin_ctz((unsigned)S),T=S&(S-1),s=sz[S];sm[S]=sm[T]+d[j];mn[S]=min(mn[T],d[j]);if(s==1||s>q||s>r)continue;int l=max(0,sm[S]-(s-1)*r),u=min(mn[S],r-s);if(l>u)continue;for(int k=0;k<K+4;k++)P[s][k].push_back(low[s][l][u][k]);}
 for(int s=2;s<=q;s++)for(int k=0;k<K+4;k++){auto&p=P[s][k];sort(p.begin(),p.end());p.insert(p.begin(),0);for(int j=1;j<(int)p.size();j++)p[j]+=p[j-1];}
 bool found_degree=false;for(auto&w:W){int e=q>=2?w[2]:0;if(C[r][2]+sum+e>ecap)continue;bool good=true;for(int s=2;s<=q;s++)if(w[s]>=(int)P[s][0].size()){good=false;break;}if(!good)continue;Z a=base;for(int s=2;s<=q;s++)for(int k=0;k<K+4;k++)a[k]+=P[s][k][w[s]];for(int k=0;k<K;k++)if(a[k]>0){good=false;break;}if(!good)continue;
 int top_lo=max<I>(1,a[K]),top_hi=-a[K+1],sec_lo=a[K+2],sec_hi=-a[K+3];if(((top_lo+h-1)/h)*h>top_hi||((sec_lo+h-1)/h)*h>sec_hi)continue;
 found_degree=true;combinations++;D[w].push_back(d);}
 if(found_degree)degree_surv++;
 };rec(0,0);return D;
}
void run_case(int N,int R,int Q,int H,const vector<U>& Gs){
 n=N;r=R;q=Q;h=H;m=n-r;full=(1<<r)-1;found=false;survivors=0;fill(begin(nodes),end(nodes),0);
 for(int i=0;i<=18;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}I pw[18]={1};for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*h;
 for(int s=0;s<=m;s++)for(int a=0;a<=r-s;a++){I re=0,im=0;for(int j=0;j<=a;j++){int k=s+j;I z=I(C[a][j])*pw[r/2-k/2];if(k/2&1)z=-z;(k&1?im:re)+=z;}for(int k=0;k<K;k++)tab[s][a][k]=dirs[k].first*re+dirs[k].second*im;tab[s][a][K]=a+s==r;tab[s][a][K+1]=-tab[s][a][K];tab[s][a][K+2]=(r-1-s>=0&&r-1-s<=a)?C[a][r-1-s]:0;tab[s][a][K+3]=-tab[s][a][K+2];}
 for(int s=1;s<=q;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=0;k<K+4;k++){I v=LLONG_MAX;for(int a=l;a<=u;a++)v=min(v,tab[s][a][k]);low[s][l][u][k]=v;}

 auto gs=outside_graphs(Gs);I total=0,degree_surv=0,combinations=0;
 auto D=degree_support(gs,total,degree_surv,combinations);
 cerr<<"DEGREES r="<<r<<" q="<<q<<" h="<<h<<" graphs="<<gs.size()<<" degree_profiles="<<total<<" surviving="<<degree_surv<<" combinations="<<combinations<<endl;
 I pairs=0,seen=0,decorated=0;int tested=0,gsurv=0;
 for(auto&g:gs){if(!D.count(g.w))continue;tested++;symmetries(g);bool any=false;
  for(auto d:D[g.w]){pairs++;Z base=tab[0][r];for(int j:d)for(int k=0;k<K+4;k++)base[k]+=tab[1][j][k];
   do{seen++;bool ok=true;for(auto[u,v]:g.twins)if(d[u]>d[v]){ok=false;break;}if(!ok)continue;
    const Z* vals[256];int nv=0;for(int S:g.cl){int sum=0,u=r-pc(S);for(int b=S;b;b&=b-1){int j=__builtin_ctz((unsigned)b);sum+=d[j];u=min(u,d[j]);}int l=max(0,sum-(pc(S)-1)*r);if(l>u){ok=false;break;}vals[nv++]=&low[pc(S)][l][u];}if(!ok)continue;
    for(int k=0;k<K;k++){I x=base[k];for(int j=0;j<nv;j++)x+=(*vals[j])[k];if(x>0){ok=false;break;}}if(!ok)continue;
    Z a=base;for(int k=K;k<K+4;k++)for(int j=0;j<nv;j++)a[k]+=(*vals[j])[k];
    int top_lo=max<I>(1,a[K]),top_hi=-a[K+1],sec_lo=a[K+2],sec_hi=-a[K+3];if(((top_lo+h-1)/h)*h>top_hi||((sec_lo+h-1)/h)*h>sec_hi)continue;
    for(auto&p:g.aut){for(int i=0;i<m;i++){if(d[i]<d[p[i]])break;if(d[i]>d[p[i]]){ok=false;break;}}if(!ok)break;}if(!ok)continue;
    any=true;decorated++;Test T(g.G,d,top_lo,top_hi,sec_lo,sec_hi);T.run();if(found)break;
   }while(next_permutation(d.begin(),d.end()));if(found)break;
  }if(any)gsurv++;if(found)break;
 }
 cerr<<"FINAL r="<<r<<" q="<<q<<" h="<<h<<" graphs="<<tested<<" graph/multisets="<<pairs<<" permutations="<<seen<<" surviving_graphs="<<gsurv<<" decorated="<<decorated<<" witnesses="<<survivors<<" nodes";for(int i=1;i<=m;i++)cerr<<' '<<nodes[i];cerr<<endl;
 if(found)exit(2);
}
int main(int argc,char**argv){
 if(argc==5){int N=atoi(argv[1]),R=atoi(argv[2]),Q=atoi(argv[3]),H=atoi(argv[4]);assert(N<=18&&R>=1&&R<18&&N-R>=1&&N-R<=8&&Q>=1&&Q<=N-R&&Q<=R&&H>=2&&H<=40);run_case(N,R,Q,H,graphs(N-R));return 0;}
 assert(argc==1);for(int R=11;R>=9;R--){auto Gs=graphs(17-R);for(int H=2;H<=3;H++){if(R==9&&H==3)continue;for(int Q=3;Q<=17-R;Q++){if(R==9&&Q>6)continue;run_case(17,R,Q,H,Gs);}}}cerr<<"PASS all residual order-17 quadratic factors"<<endl;
}
