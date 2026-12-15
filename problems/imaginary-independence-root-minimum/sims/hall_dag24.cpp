// A24 independent singleton-DAG census: add a sink; canonicalize by directed color refinement.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <set>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;using V=array<I,4>;using D=array<int,8>;
const int BAD=-1000000000;int sz[4096];V T[16][16];
V plusv(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V mulx(V a){return{-a[3],a[0],a[1]-3*a[3],a[2]};}
I dot(V a,V b){I z=0;for(int i=0;i<4;i++)z+=a[i]*b[i];return z;}
void init(){for(int i=1;i<4096;i++)sz[i]=sz[i>>1]+(i&1);T[0][0]={1,0,0,0};for(int i=1;i<16;i++)T[i][0]=mulx(T[i-1][0]);for(int i=0;i<16;i++)for(int j=1;j<16;j++)T[i][j]=plusv(T[i][j-1],mulx(T[i][j-1]));}
V direction(V b,double a){double u=b[0]-b[2]*a*a,v=b[1]*a-b[3]*a*a*a,m=max(abs(u),abs(v));if(m==0)return{1,0,0,0};return{I(round(1000*u/m)),I(round(1000*v*a/m)),I(round(-1000*u*a*a/m)),I(round(-1000*v*a*a*a/m))};}
// Canonical DAG representative. Color refinement is isomorphism invariant; finish by
// enumerating all permutations within color classes (identical twins may be swapped).
U canonical(D A,int n){D in{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(A[i]>>j&1)in[j]|=1<<i;
 D c{},ix{};for(int i=0;i<n;i++)ix[i]=i;int nc=1;
 for(;;){array<array<int,17>,8> s{};for(int i=0;i<n;i++){s[i][0]=c[i];for(int j=0;j<n;j++){if(A[i]>>j&1)s[i][1+c[j]]++;if(in[i]>>j&1)s[i][9+c[j]]++;}}
  sort(ix.begin(),ix.begin()+n,[&](int a,int b){return s[a]<s[b];});D c2{};int k=0;for(int j=0;j<n;j++){if(j&&s[ix[j]]!=s[ix[j-1]])k++;c2[ix[j]]=k;}c=c2;if(k+1==nc)break;nc=k+1;}
 U best=~U(0);int p[8];auto rec=[&](auto&& self,int k,int used)->void{if(k==n){U z=0;for(int i=0;i<n;i++){int row=0;for(int j=0;j<n;j++)if(A[p[i]]>>p[j]&1)row|=1<<j;z|=U(row)<<(n*i);}best=min(best,z);return;}
  int color=c[ix[k]];for(int j=0;j<n;j++)if(!(used>>j&1)&&c[j]==color){bool twin=false;for(int i=0;i<j;i++)if(!(used>>i&1)&&c[i]==color&&A[i]==A[j]&&in[i]==in[j]){twin=true;break;}if(!twin){p[k]=j;self(self,k+1,used|(1<<j));}}};rec(rec,0,0);return best;}
D decode(U a,int n){D d{};for(int i=0;i<n;i++)d[i]=(a>>(i*n))&((1<<n)-1);return d;}
vector<U> dags(int n){vector<U> keys{0};for(int k=1;k<=n;k++){unordered_set<U> next;for(U key:keys){D a=decode(key,k-1);for(int S=0;S<(1<<(k-1));S++){D b=a;for(int i=0;i<k-1;i++)if(S>>i&1)b[i]|=1<<(k-1);next.insert(canonical(b,k));}}keys.assign(next.begin(),next.end());sort(keys.begin(),keys.end());cerr<<"DAGS "<<k<<" "<<keys.size()<<"\n";}return keys;}
// q=8, h=3: if an upset of four matched indices has a perfect cut matching,
// the unmarked exterior has at most 4+3=7 vertices in a clique; exclude.
bool width4(D d){for(int S=0;S<256;S++)if(sz[S]==4){bool ok=true;for(int i=0;i<8;i++)if((S>>i&1)&&(d[i]&~S)){ok=false;break;}if(!ok)continue;int dp[256]={1};for(int i=0;i<8;i++)if(!(S>>i&1)){for(int A=S;A;A=(A-1)&S){int x=A&d[i];for(;x;x&=x-1)if(dp[A^(x&-x)]==1){dp[A]=2;break;}}for(int A=S;;A=(A-1)&S){dp[A]=(dp[A]==2);if(!A)break;}}if(dp[S])return true;}return false;}
struct Profile{vector<array<int,5>> c;array<int,5> cnt{};vector<int> cl;};
using Ty=array<int,25>;
struct Conditional{vector<Ty> ty;vector<vector<int>> mult;};
Conditional conditioned(const Profile& P,int p,int h){
 map<Ty,int> seen;set<vector<int>> ms;vector<Ty> ty;int k[16]{};
 auto rec=[&](auto&&self,int i,int lo)->void{if(i==p){vector<int> m;for(int z=0;z<h;z++){Ty v{};v[0]=k[1<<z];for(int J:P.cl)if(sz[J]>1&&(J>>z&1))v[1+6*(sz[J]-2)+k[J]]++;auto it=seen.find(v);if(it==seen.end()){int j=ty.size();ty.push_back(v);it=seen.emplace(v,j).first;}m.push_back(it->second);}sort(m.begin(),m.end());ms.insert(m);return;}for(int a=lo;a<(1<<h)-1;a++){for(int J:P.cl)if((a&J)==J)k[J]++;self(self,i+1,a);for(int J:P.cl)if((a&J)==J)k[J]--;}};
 rec(rec,0,0);return {ty,vector<vector<int>>(ms.begin(),ms.end())};
}
vector<Profile> profiles(int h){vector<Profile> P;for(int E=0;E<(1<<(h*(h-1)/2));E++){int adj[4]{},e=0;for(int i=0;i<h;i++)for(int j=i+1;j<h;j++,e++)if(E>>e&1){adj[i]|=1<<j;adj[j]|=1<<i;}Profile p;p.c.resize(h);for(int S=1;S<(1<<h);S++){bool ok=true;for(int i=0;i<h;i++)if((S>>i&1)&&((S^(1<<i))&~adj[i]))ok=false;if(ok){p.cl.push_back(S);p.cnt[sz[S]]++;for(int i=0;i<h;i++)if(S>>i&1)p.c[i][sz[S]]++;}}if(!p.cnt[3])continue;sort(p.c.begin(),p.c.end());bool dup=false;for(auto&a:P)if(a.c==p.c)dup=true;if(!dup)P.push_back(p);}sort(P.begin(),P.end(),[](auto&a,auto&b){return a.cnt<b.cnt;});return P;}
vector<vector<int>> partitions(D d,int q,int r){
 int cols[8]{},cost[8][8]{};for(int j=0;j<q;j++)for(int i=0;i<q;i++)if(d[i]>>j&1)cols[j]|=1<<i;
 for(int i=0;i<q;i++)for(int j=0;j<q;j++)cost[i][j]=(1<<(q-sz[cols[i]]))+(1<<(q-sz[cols[j]]))-2*(1<<(q-sz[cols[i]|cols[j]]));
 vector<int> G;for(int i=0;i<q;i++)G.push_back(1<<i);vector<vector<int>> ret(q+1);
 for(;;){ret[G.size()]=G;ret[G.size()].push_back(((1<<r)-1)^((1<<q)-1));if(G.size()==1)break;int a=-1,b=-1,best=INT32_MAX,den=1;
  for(int i=0;i<(int)G.size();i++)for(int j=i+1;j<(int)G.size();j++){int s=0,n=sz[G[i]]*sz[G[j]];for(int u=0;u<q;u++)if(G[i]>>u&1)for(int v=0;v<q;v++)if(G[j]>>v&1)s+=cost[u][v];if(a<0||I(s)*den<I(best)*n){a=i;b=j;best=s;den=n;}}assert(a>=0);G[a]|=G[b];G.erase(G.begin()+b);}
 return ret;}
struct Base{int q,n,h,p;D d;int dn[256]{};V target{};
 Base(D D0,int q0):q(q0),n(1<<q),h(11-q),p(12-q),d(D0){for(int i=0;i<q;i++)d[i]|=1<<i;for(int S=1;S<n;S++){int b=S&-S;dn[S]=dn[S^b]|d[__builtin_ctz(b)];}for(int S=0;S<n;S++){auto v=T[sz[S]][12-sz[dn[S]]];for(int i=0;i<4;i++)target[i]-=v[i];}}
 vector<int> groups(int selected) const{int G[256]{};for(int j=0;j<q;j++){int key=0;for(int i=0;i<q;i++)if((selected>>i&1)&&(d[i]>>j&1))key|=1<<i;G[key]|=1<<j;}vector<int> g;for(int s=0;s<n;s++)if(G[s])g.push_back(G[s]);g.push_back(((1<<12)-1)^(n-1));return g;}
 // Coarsened downset table: exact if groups are singleton matched columns plus unused group.
 // Bounds only use interval max, with invalid subset caps propagated by zeta.
 int bound(int mask,const vector<Profile>&P,V L,const vector<int>&G,I& mingap,bool root=true,const vector<Conditional>* C=nullptr) const {
  I goal=dot(target,L);int l=G.size();vector<int> stride(l),radix(l);int Uc=1;for(int j=0;j<l;j++){stride[j]=Uc;radix[j]=sz[G[j]]+1;Uc*=radix[j];}int N=Uc*n;
  int box[5][16][13][13]{};for(int t=1;t<=h;t++)for(int s=0;s<=q;s++)for(int a=0;a<=12;a++){int mx=BAD;for(int b=a;b<=12;b++){if(s+t+b<=12){I v=dot(L,T[s+t][b]);assert(v>BAD&&v<1000000000);mx=max(mx,int(v));}box[t][s][a][b]=mx;}}
  // All intermediate zeta sums fit int32, and all valid entries exceed BAD.
  for(int t=1;t<=h;t++){I all=0,valid=0;for(int S=0;S<n;S++){I m=0;for(int k=0;k+sz[S]+t<=12;k++)m=max(m,abs(dot(L,T[sz[S]+t][k])));all+=m;if(!(S>> (q-t)))valid+=m;}assert(all<INT32_MAX&&valid<-I(BAD));}
  vector<int> W[5];int M[5];for(int t=1;t<=h;t++){W[t].assign(N,BAD);M[t]=BAD;}
  int ds[13][256];for(int j=0;j<l;j++)for(int S=0;S<n;S++)ds[j][S]=sz[G[j]&dn[S]];
  for(int u=0;u<Uc;u++){int lo[256]{},hi[256]{},tot=0;for(int j=0;j<l;j++){int c=u/stride[j]%radix[j];tot+=c;for(int S=0;S<n;S++){lo[S]+=max(0,c-ds[j][S]);hi[S]+=min(c,radix[j]-1-ds[j][S]);}}
   if(tot>11)continue;
   int g[5][256];unsigned char bad[5][256];for(int t=1;t<=h;t++){if(tot+t>12)continue;for(int S=0;S<n;S++){int k=min(hi[S],12-t-sz[S]);bool b=lo[S]>k;bad[t][S]=b;g[t][S]=b?0:box[t][sz[S]][lo[S]][k];}
    for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++){g[t][s+b]+=g[t][s];bad[t][s+b]|=bad[t][s];}
    for(int A=0;A<n;A++)if(!bad[t][A]&&sz[A]+t<=q){int v=g[t][A];W[t][u*n+A]=v;M[t]=max(M[t],v);}}
  }
  for(int i=0;i<(int)P.size();i++)if(mask>>i&1){I b=0;for(int t=1;t<=h;t++)b+=I(P[i].cnt[t])*M[t];if(goal>b){mask^=1<<i;mingap=min(mingap,12*(goal-b));}}
  if(!mask||!root)return mask;
  for(int t=2;t<=h;t++){auto&H=W[t];for(int u=0;u<Uc;u++)for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++)H[u*n+j+b]=max(H[u*n+j+b],H[u*n+j]);
   for(int j=0;j<l-(C?1:0);j++)for(int u=0;u<Uc;u++)if(u/stride[j]%radix[j])for(int A=0;A<n;A++)H[u*n+A]=max(H[u*n+A],H[(u-stride[j])*n+A]);}
  if(C){int stride0=stride.back()*n,zero_p=sz[G.back()];assert((G.back()&dn[n-1])==0);assert(zero_p<=p);for(int i=0;i<(int)P.size();i++)if(mask>>i&1){const auto&c=(*C)[i];vector<I> best(c.ty.size(),INT64_MIN);for(int j=0;j<(int)c.ty.size();j++){auto v=c.ty[j];for(int x=0;x<stride0;x++){int w=W[1][v[0]*stride0+x];if(w==BAD)continue;I val=12*I(w);bool ok=true;for(int t=2;t<=h;t++)for(int k=0;k<=zero_p;k++)if(v[1+6*(t-2)+k]){int z=W[t][k*stride0+x];if(z==BAD){ok=false;break;}val+=I(12/t)*v[1+6*(t-2)+k]*z;}if(ok)best[j]=max(best[j],val);}}
   I upper=INT64_MIN;for(auto&m:c.mult){I v=0;bool ok=true;for(int j:m){if(best[j]==INT64_MIN){ok=false;break;}v+=best[j];}if(ok)upper=max(upper,v);}if(upper==INT64_MIN||12*goal>upper){mask^=1<<i;mingap=min(mingap,upper==INT64_MIN?I(1):12*goal-upper);}}return mask;}
  for(int i=0;i<(int)P.size();i++)if(mask>>i&1){I b=0;for(int j=0;j<h;){int k=j+1;while(k<h&&P[i].c[j]==P[i].c[k])k++;auto c=P[i].c[j];I m=INT64_MIN;for(int x=0;x<N;x++)if(W[1][x]!=BAD){I z=12*I(W[1][x]);for(int t=2;t<=h;t++)if(c[t]){assert(W[t][x]!=BAD);z+=I(12/t)*c[t]*W[t][x];}m=max(m,z);}b+=(k-j)*m;j=k;}if(12*goal>b){mask^=1<<i;mingap=min(mingap,12*goal-b);}}
  return mask;
 }
 int test(const vector<Profile>&P,I&g,int&stage,const vector<Conditional>&C)const{int mask=(1<<P.size())-1;V L=direction(target,(sqrt(5.)-1)/2),L2=direction(target,(sqrt(5.)+1)/2);auto G=partitions(d,q,12);for(int j=3;j<=q&&mask;j++){mask=bound(mask,P,L,G[j],g);stage=j;}
  if(mask){mask=bound(mask,P,L,groups(n-1),g,true,&C);stage=q+1;}if(mask){mask=bound(mask,P,L2,groups(n-1),g);stage=q+2;}for(int a:{-2,-1,1,2})if(mask){V X{};for(int k=0;k<4;k++)X[k]=2*L[k]+a*L2[k];mask=bound(mask,P,X,groups(n-1),g);stage=q+3;}return mask;}
};

// A matched sink-pair extension: one parent bounds every incoming-neighborhood choice.
// D0 has q0=q-1 matched pairs and 12-q unused columns; its core has 11 vertices.
struct SinkBase{
 int q,n,h,p,childq,allowed;D d;int dn[128]{};vector<V> target;
 SinkBase(D d0,int cq):q(cq-1),n(1<<q),h(11-cq),p(12-cq),childq(cq),d(d0),target(n){
  allowed=n-1;
  for(int i=0;i<q;i++)d[i]|=1<<i;
  for(int S=1;S<n;S++){int b=S&-S;dn[S]=dn[S^b]|d[__builtin_ctz(b)];}
  // For q=8, any 4-cut matching must select the added sink K column.
  // Its other three selected K columns form an upset T of the parent. A
  // parent row i can supply the fourth edge iff the other three outside
  // T rows have a matching onto T. Thus exactly the incoming sets avoiding
  // the union of such i obey the cap-three condition.
  if(childq==8){for(int T0=0;T0<n;T0++)if(sz[T0]==3){bool upset=true;for(int i=0;i<q;i++)if((T0>>i&1)&&(d[i]&~T0)){upset=false;break;}if(!upset)continue;int R=(n-1)^T0;for(int i=0;i<q;i++)if((R>>i&1)&&(allowed>>i&1)){int dp[128]={1};for(int j=0;j<q;j++)if(j!=i&&(R>>j&1)){for(int A=T0;A;A=(A-1)&T0){int x=A&d[j];for(;x;x&=x-1)if(dp[A^(x&-x)]==1){dp[A]=2;break;}}for(int A=T0;;A=(A-1)&T0){dp[A]=(dp[A]==2);if(!A)break;}}if(dp[T0])allowed^=1<<i;}}}
  vector<V>B(n);for(int S=0;S<n;S++)B[S]=T[sz[S]][11-sz[dn[S]]];
  for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++)B[s+b]=plusv(B[s+b],B[s]);
  V full=plusv(B.back(),mulx(B.back()));for(int S=0;S<n;S++){target[S]=plusv(full,mulx(B[S]));for(auto&v:target[S])v=-v;}
 }
 vector<int> groups(int selected)const{int G[128]{};for(int j=0;j<q;j++){int key=0;for(int i=0;i<q;i++)if((selected>>i&1)&&(d[i]>>j&1))key|=1<<i;G[key]|=1<<j;}vector<int> g;for(int s=0;s<n;s++)if(G[s])g.push_back(G[s]);g.push_back(((1<<11)-1)^(n-1));return g;}
 V choose(const vector<int>&live)const{V b{};for(int S=0;S<n;S++)if(live[S])b=plusv(b,target[S]);return direction(b,(sqrt(5.)-1)/2);}
 void bound(vector<int>&live,const vector<Profile>&P,V L,const vector<int>&G,I&gap)const{
  int l=G.size();vector<int> stride(l),radix(l);int Uc=1;for(int j=0;j<l;j++){stride[j]=Uc;radix[j]=sz[G[j]]+1;Uc*=radix[j];}int N=Uc*n;
  int box[6][16][13][13]{};for(int t=1;t<=h+1;t++)for(int s=0;s<=q;s++)for(int a=0;a<=12;a++){int mx=BAD;for(int b=a;b<=12;b++){if(s+t+b<=12){I v=dot(L,T[s+t][b]);assert(v>BAD&&v<1000000000);mx=max(mx,int(v));}box[t][s][a][b]=mx;}}
  for(int t=1;t<=h+1;t++){I all=0;for(int S=0;S<n;S++){I m=0;for(int k=0;k+sz[S]+t<=12;k++)m=max(m,abs(dot(L,T[sz[S]+t][k])));all+=m;}assert(3*all<INT32_MAX&&3*all<-I(BAD));}
  vector<int> W[5];int M[5];for(int t=1;t<=h;t++){W[t].assign(N,BAD);M[t]=BAD;}
  int ds[12][128];for(int j=0;j<l;j++)for(int S=0;S<n;S++)ds[j][S]=sz[G[j]&dn[S]];
  for(int u=0;u<Uc;u++){int lo[128]{},hi[128]{},tot=0;for(int j=0;j<l;j++){int c=u/stride[j]%radix[j];tot+=c;for(int S=0;S<n;S++){lo[S]+=max(0,c-ds[j][S]);hi[S]+=min(c,radix[j]-1-ds[j][S]);}}
   int v[6][128],H[6][128];for(int t=1;t<=h+1;t++){unsigned char bad[128];for(int S=0;S<n;S++){int k=min(hi[S],12-t-sz[S]);bool b=lo[S]>k;bad[S]=b;v[t][S]=b?0:box[t][sz[S]][lo[S]][k];}
    for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++){v[t][s+b]+=v[t][s];bad[s+b]|=bad[s];}
    for(int A=0;A<n;A++)if(bad[A])v[t][A]=BAD;
    if(t>1){copy(v[t],v[t]+n,H[t]);for(int b=1;b<n;b<<=1)if(b&allowed)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++)H[t][s+b]=max(H[t][s+b],H[t][s]);}}
   for(int t=1;t<=h;t++)for(int f=0;f<4;f++){bool a=f&2,k=f&1;for(int A=0;A<n;A++){if(sz[A]+int(a)+t>childq||v[t][A]==BAD||(a&&v[t+1][A]==BAD)||(k&&H[t+1][A]==BAD))continue;int z=v[t][A]+(a?v[t+1][A]:0)+(k?H[t+1][A]:0);W[t][u*n+A]=max(W[t][u*n+A],z);M[t]=max(M[t],z);}}
  }
  auto remove=[&](int i,I b){for(int S=0;S<n;S++)if(live[S]>>i&1){I g=12*dot(L,target[S])-b;if(g>0){live[S]^=1<<i;gap=min(gap,g);}}};
  int pm=0;for(int m:live)pm|=m;for(int i=0;i<(int)P.size();i++)if(pm>>i&1){I b=0;for(int t=1;t<=h;t++)b+=12*I(P[i].cnt[t])*M[t];remove(i,b);}pm=0;for(int m:live)pm|=m;if(!pm)return;
  for(int t=2;t<=h;t++){auto&H=W[t];for(int u=0;u<Uc;u++)for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++)H[u*n+j+b]=max(H[u*n+j+b],H[u*n+j]);
   for(int j=0;j<l;j++)for(int u=0;u<Uc;u++)if(u/stride[j]%radix[j])for(int A=0;A<n;A++)H[u*n+A]=max(H[u*n+A],H[(u-stride[j])*n+A]);}
  for(int i=0;i<(int)P.size();i++)if(pm>>i&1){I b=0;for(int j=0;j<h;){int k=j+1;while(k<h&&P[i].c[j]==P[i].c[k])k++;auto c=P[i].c[j];I m=INT64_MIN;for(int x=0;x<N;x++)if(W[1][x]!=BAD){I z=12*I(W[1][x]);for(int t=2;t<=h;t++)if(c[t]){assert(W[t][x]!=BAD);z+=I(12/t)*c[t]*W[t][x];}m=max(m,z);}b+=(k-j)*m;j=k;}remove(i,b);}
 }
 vector<int> test(const vector<Profile>&P,I&gap,int&stage)const{vector<int> live(n,(1<<P.size())-1);for(int S=0;S<n;S++)if(((n-1)^S)&~allowed)live[S]=0;auto G=partitions(d,q,11);for(int j=3;j<=q;j++){bound(live,P,choose(live),G[j],gap);stage=j;int count=count_if(live.begin(),live.end(),[](int m){return m!=0;});if(!count||count<=2)break;}
  return live;}
 D extend(int S)const{D dd=d;for(int i=0;i<q;i++)if(!(S>>i&1))dd[i]|=1<<q;dd[q]=1<<q;return dd;}
};
int main(int argc,char**argv){init();assert(argc>=3);int q=atoi(argv[1]);assert(q==7||q==8);string mode=argv[2];auto P=profiles(11-q);assert(P.size()==(q==7?4:1));vector<Conditional>C;for(auto&p:P)C.push_back(conditioned(p,12-q,11-q));if(mode=="gen"||mode=="genparent"){auto k=dags(q-(mode=="genparent"));ofstream f(argv[3],ios::binary);f.write((char*)k.data(),k.size()*sizeof(U));return 0;}if(mode=="test"){D d{};for(int i=0;i<q;i++)d[i]=atoi(argv[3+i]);Base B(d,q);int s;I g=INT64_MAX;int m=B.test(P,g,s,C);cout<<"TEST mask="<<m<<" min="<<g<<" stage="<<s<<"\n";return 0;}if(mode=="sinktest"){D d{};for(int i=0;i<q-1;i++)d[i]=atoi(argv[3+i]);SinkBase B(d,q);int s;I g=INT64_MAX;for(int S=0;S<B.n;S++)if(q==8)assert(width4(B.extend(S))==bool(((B.n-1)^S)&~B.allowed));auto m=B.test(P,g,s);cout<<"SINK TEST allowed="<<B.allowed<<" live="<<count_if(m.begin(),m.end(),[](int x){return x!=0;})<<" min="<<g<<" stage="<<s<<"\n";return 0;}if(mode=="sinkscan"){
 ifstream f(argv[3],ios::binary);assert(f);int lo=atoi(argv[4]),hi=atoi(argv[5]);f.seekg((long long)lo*sizeof(U));I gap=INT64_MAX;array<int,12> stages{};vector<int> open(P.size());I childcount=0,geometric=0;int closedparents=0;for(int i=lo;i<hi;i++){U k;f.read((char*)&k,sizeof(k));assert(f);D d=decode(k,q-1);SinkBase B(d,q);int stage;auto live=B.test(P,gap,stage);stages[stage]++;int count=count_if(live.begin(),live.end(),[](int m){return m!=0;});if(!count)closedparents++;for(int S=0;S<B.n;S++)if(live[S]){childcount++;auto e=B.extend(S);if(q==8&&width4(e)){geometric++;continue;}Base X(e,q);int z;int m=X.test(P,gap,z,C)&live[S];if(m){for(int j=0;j<(int)P.size();j++)if(m>>j&1)open[j]++;cout<<"OPEN "<<i<<" "<<S<<" "<<m;for(int j=0;j<q;j++)cout<<" "<<e[j];cout<<endl;}}}cout<<"SINK DONE "<<q<<" "<<lo<<" "<<hi<<" closedparents="<<closedparents<<" children="<<childcount<<" geometric="<<geometric<<" min="<<gap<<" open";for(int i:open)cout<<" "<<i;cout<<" stages";for(int i:stages)cout<<" "<<i;cout<<endl;return 0;}
 assert(mode=="scan");ifstream f(argv[3],ios::binary);assert(f);int lo=atoi(argv[4]),hi=atoi(argv[5]);f.seekg((long long)lo*sizeof(U));I gap=INT64_MAX;array<int,12> stages{};vector<int> open(P.size());int rejected=0;for(int i=lo;i<hi;i++){U k;f.read((char*)&k,sizeof(k));assert(f);D d=decode(k,q);if(q==8&&width4(d)){rejected++;continue;}Base B(d,q);int stage;int mask=B.test(P,gap,stage,C);stages[stage]++;if(mask){for(int j=0;j<(int)P.size();j++)if(mask>>j&1)open[j]++;cout<<"OPEN "<<i<<" "<<mask;for(int j=0;j<q;j++)cout<<" "<<d[j];cout<<endl;}}cout<<"DONE "<<q<<" "<<lo<<" "<<hi<<" geometric="<<rejected<<" min="<<gap<<" open";for(int i:open)cout<<" "<<i;cout<<" stages";for(int i:stages)cout<<" "<<i;cout<<endl;}
