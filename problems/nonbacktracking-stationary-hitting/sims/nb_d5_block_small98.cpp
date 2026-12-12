// D=5 saturated block-credit interval certifier, adapted from A36's D=7 verifier
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <climits>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=__int128_t;const long long S=1000000000,den=9210630,rn=1716381,ln=1884041;
const int N=10,D=5;
int pc(unsigned a){return __builtin_popcount(a);}
long long ce(I a,I b){assert(a>=0&&b>0);return (long long)((a+b-1)/b);}
long long fl(I a,I b){assert(b>0);return a>=0?a/b:-ce(-a,b);}
long long glo(int t){if(t<=D-1)return fl(I(ln)*t*S,den);return fl(I(S)*((I(den-rn+ln)*(t+1))-den),I(den)*(t+1));}
long long ghi(int t){if(t<=D-1)return ce(I(ln)*t*S,den);return ce(I(S)*((I(den-rn+ln)*(t+1))-den),I(den)*(t+1));}
struct Box {array<int,N>L{},U{};}; // U=0 infinity
long long boxcost(int p,int L){return fl(I(S)*rn,den)+S/L+glo(L-p);}
long long rootdebit(int p,int L,int U){if(L==p&&U==p)return ce(I(S)*(2*ln-rn),den);return ghi(p);}
bool con(const array<unsigned,N>&g,int q,int skip=-1){unsigned all=(1u<<q)-1;if(skip>=0)all&=~(1u<<skip);unsigned s=all&-all,queue=s;while(queue){int i=__builtin_ctz(queue);queue&=queue-1;unsigned a=g[i]&all&~s;s|=a;queue|=a;}return s==all;}
bool bicon(const array<unsigned,N>&g,int q){if(!con(g,q))return false;for(int a=0;a<q;a++)if(!con(g,q,a))return false;return true;}
struct Stats {long long all=0,low=0,cheap=0,nonbi=0,graph=0,boxes=0,split=0,solves=0,equal=0,fail=0;int depth=0,maxd=0;};
Stats st;ofstream failures;
struct Graph {
 int q;array<unsigned,N>g;array<int,N>p;long long alt[N][N]{};
 Graph(int Q,array<unsigned,N> G):q(Q),g(G){for(int i=0;i<q;i++)p[i]=pc(g[i]);}
 void make_alt(){int n=q-1;long long A[N][2*N]{};for(int i=0;i<n;i++)for(int j=0;j<n;j++){A[i][j]=(i==j?p[i+1]:-int((g[i+1]>>(j+1))&1));A[i][j+n]=(i==j);}
  long long prev=1;for(int k=0;k<n;k++){long long pivot=A[k][k];assert(pivot>0);for(int i=0;i<n;i++)if(i!=k){long long aik=A[i][k];for(int j=0;j<2*n;j++)if(j!=k){I num=I(pivot)*A[i][j]-I(aik)*A[k][j];assert(num%prev==0);I v=num/prev;assert(v>=-((I)1<<62)&&v<((I)1<<62));A[i][j]=(long long)v;}A[i][k]=0;}prev=pivot;}
  long long det=prev;assert(det>0&&det<=1000000000);for(int i=0;i<n;i++){assert(A[i][i]==det);for(int j=0;j<n;j++)assert(A[i][j+n]>=0&&A[i][j+n]<=9*det);}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){I x=I(p[i+1])*A[i][j+n];for(int k=0;k<n;k++)if((g[i+1]>>(k+1))&1)x-=A[k][j+n];assert(x==(i==j?det:0));}
  auto G=[&](int i,int j){return (i==0||j==0)?0LL:A[i-1][j-1+n];};for(int i=0;i<q;i++)for(int j=i+1;j<q;j++)if((g[i]>>j)&1){long long r=G(i,i)+G(j,j)-2*G(i,j);assert(r>0&&r<det);alt[i][j]=alt[j][i]=ce(I(S)*r,det-r);assert(alt[i][j]<=9*S);}
 }
 void costs(const Box&b,long long cost[N]){long long s=0;for(int i=0;i<q;i++){cost[i]=boxcost(p[i],b.L[i]);s+=cost[i];}for(int i=0;i<q;i++)cost[i]=s-cost[i]-rootdebit(p[i],b.L[i],b.U[i]);}
 bool eqcap(const Box&b,int a){if(q!=D+1)return false;for(int i=0;i<q;i++)if(p[i]!=D||b.L[i]!=b.U[i]||b.L[i]!=(i==a?D+1:D))return false;return true;}
 static long long maxdot(const long long*x,const long long*y,int p){array<int,N>ix{};for(int i=0;i<p;i++)ix[i]=i;sort(ix.begin(),ix.begin()+p,[&](int i,int j){return y[i]>y[j];});long long left=S;I sum=0;for(int k=0;k<p;k++){int i=ix[k];long long m=min(left,x[i]);sum+=I(m)*y[i];left-=m;}assert(left==0);return ce(sum,S);}
 static long long dotub(const long long*x,const long long*y,int p){return min(maxdot(x,y,p),maxdot(y,x,p));}
 void caps(const Box&b,long long al[N],long long ah[N],long long cap[2][N][N]){for(int i=0;i<q;i++){al[i]=b.U[i]?S/b.U[i]:0;ah[i]=ce(S,b.L[i]);assert(ah[i]<=ce(S,D));}
  long long rmax=0;for(int i=0;i<q;i++)for(int j=i+1;j<q;j++)if((g[i]>>j)&1)rmax=max(rmax,S-al[i]-al[j]);
  for(int t=0;t<q;t++){long long rp=rmax;for(int i=0;i<q;i++)if((g[t]>>i)&1)rp=max(rp,S-al[i]);for(int i=0;i<q;i++)if((g[t]>>i)&1){long long a0=ce(I(alt[t][i])*rmax,S),a1=ce(I(alt[t][i])*rp,S);cap[0][t][i]=ce(I(S)*a0,a0+S-ah[t]-ah[i]);cap[1][t][i]=ce(I(S)*a1,a1+S-ah[i]);}}
 }
 // Certified upper solution of row-interval harmonic equations; floating policy iteration only proposes potential.
 void harmonic(int t,int plus,const long long*al,const long long*ah,const long long*cap,long long out[N][N]){
  const int n=q-1;int vs[N]{},ix[N]{};for(int a=0,j=0;a<q;a++)if(a!=t){vs[j]=a;ix[a]=j++;}ix[t]=-1;
  long long lo[N][N]{},hi[N][N]{};double ml[N][N]{},mh[N][N]{};
  for(int i=0;i<n;i++)for(int j=0;j<q;j++)if((g[vs[i]]>>j)&1){long long l,h;if(plus&&j==t)l=h=S;else{l=fl(I(S)*(S-al[vs[i]]),S-al[vs[i]]-al[j]);h=ce(I(S)*(S-ah[vs[i]]),S-ah[vs[i]]-ah[j]);}lo[i][j]=l;hi[i][j]=h;ml[i][j]=(double)l/S;mh[i][j]=(double)h/S;}
  for(int u=0;u<q;u++)if((g[t]>>u)&1){double h[N]{};int policy[N][N]{};for(int i=0;i<n;i++)for(int j=0;j<q;j++)policy[i][j]=-1;
   for(int iter=0;iter<12;iter++){double B[N][N+1]{};bool change=false;
    for(int i=0;i<n;i++)for(int j=0;j<q;j++)if(lo[i][j]){int k=(j==t?double(vs[i]==u):h[ix[j]])>h[i];if(iter==0)k=0;if(k!=policy[i][j]){policy[i][j]=k;change=true;}double w=k?mh[i][j]:ml[i][j];B[i][i]+=w;if(j==t){if(vs[i]==u)B[i][n]+=w;}else B[i][ix[j]]-=w;}
    if(!change)break;st.solves++;
    for(int k=0;k<n;k++){double p=B[k][k];assert(p>0);for(int j=k+1;j<=n;j++)B[k][j]/=p;for(int i=k+1;i<n;i++){double f=B[i][k];for(int j=k+1;j<=n;j++)B[i][j]-=f*B[k][j];}}
    for(int i=n-1;i>=0;i--){double v=B[i][n];for(int j=i+1;j<n;j++)v-=B[i][j]*h[j];h[i]=v;}
   }
   long long V[N]{};for(int i=0;i<n;i++){assert(isfinite(h[i])&&abs(h[i])<=2);V[i]=llround(h[i]*S);}
   I error=0;for(int i=0;i<n;i++){I r=0;for(int j=0;j<q;j++)if(lo[i][j]){long long d=(j==t?(vs[i]==u?S:0):V[ix[j]])-V[i];r+=I(d)*(d>0?hi[i][j]:lo[i][j]);}if(r>0)error+=r;}
   // Original residual <=D/(D-1) times positive normalized residual; inverse entry <=q-1.
   long long err=ce(I(D)*(q-1)*error,(D-1)*S);for(int i=0;i<n;i++)out[vs[i]][u]=min(cap[u],max(0LL,min(S,V[i]+err)));
  }
 }
 bool verify(Box b,unsigned roots,int depth){st.boxes++;st.depth=max(st.depth,depth);long long cost[N]{};costs(b,cost);for(int i=0;i<q;i++)if((roots>>i)&1&&I(q-1)*S<cost[i])roots&=~(1u<<i);if(!roots)return true;
  long long al[N]{},ah[N]{},cap[2][N][N]{};caps(b,al,ah,cap);long long sum=0,per[N]{};
  for(int t=0;t<q;t++){long long a[N]{},z[N]{};int n=0;for(int i=0;i<q;i++)if((g[t]>>i)&1){a[n]=cap[0][t][i];z[n++]=cap[1][t][i];}per[t]=dotub(a,z,n);sum+=per[t];}
  for(int i=0;i<q;i++)if((roots>>i)&1&&sum-per[i]<cost[i])roots&=~(1u<<i);if(!roots)return true;
  long long J[N]{};for(int t=0;t<q;t++){if(!(roots&~(1u<<t)))continue;long long out[2][N][N]{};for(int plus=0;plus<2;plus++)harmonic(t,plus,al,ah,cap[plus][t],out[plus]);for(int a=0;a<q;a++)if(a!=t&&((roots>>a)&1)){long long x[N]{},y[N]{};int n=0;for(int u=0;u<q;u++)if((g[t]>>u)&1){x[n]=out[0][a][u];y[n++]=out[1][a][u];}J[a]+=dotub(x,y,n);}}
  for(int a=0;a<q;a++)if((roots>>a)&1){if(J[a]<cost[a])roots&=~(1u<<a);else if(eqcap(b,a)){st.equal++;roots&=~(1u<<a);}}
  if(!roots)return true;
  int v=-1,split=0;long long maxwidth=-1;for(int i=0;i<q;i++)if(!b.U[i]||b.L[i]<b.U[i]){long long width=ah[i]-al[i];if(width>maxwidth){maxwidth=width;v=i;}}
  if(v<0||depth>=160||b.L[v]>=100000){st.fail++;failures<<q<<' '<<roots<<' ';for(int i=0;i<q;i++)failures<<g[i]<<' ';for(int i=0;i<q;i++)failures<<b.L[i]<<' '<<b.U[i]<<' ';for(int i=0;i<q;i++)failures<<J[i]-cost[i]<<' ';failures<<'\n';return false;}
  if(b.L[v]==p[v]&&(roots>>v&1))split=b.L[v];else if(!b.U[v])split=max(b.L[v],2*b.L[v]-1);else split=max(b.L[v],min(b.U[v]-1,int(2LL*b.L[v]*b.U[v]/(b.L[v]+b.U[v]))));
  Box left=b,right=b;left.U[v]=split;right.L[v]=split+1;st.split++;st.maxd=max(st.maxd,right.L[v]);bool ok1=verify(left,roots,depth+1),ok2=verify(right,roots,depth+1);return ok1&&ok2;
 }
 void run(){st.all++;if(*min_element(p.begin(),p.begin()+q)<2){st.low++;return;}Box b;for(int i=0;i<q;i++)b.L[i]=max(D,p[i]);long long cost[N]{};costs(b,cost);unsigned roots=(1u<<q)-1;for(int i=0;i<q;i++)if(I(q-1)*S<cost[i])roots&=~(1u<<i);if(!roots){st.cheap++;return;}if(!bicon(g,q)){st.nonbi++;return;}make_alt();st.graph++;verify(b,roots,0);}
};
void report(int q){cerr<<"q="<<q<<" all="<<st.all<<" low="<<st.low<<" cheap="<<st.cheap<<" nonbi="<<st.nonbi<<" graph="<<st.graph<<" boxes="<<st.boxes<<" split="<<st.split<<" solves="<<st.solves<<" equality="<<st.equal<<" fail="<<st.fail<<" depth="<<st.depth<<" maxd="<<st.maxd<<"\n";}
int main(int argc,char**argv){string root=argc>1?argv[1]:"./";int q=argc>2?atoi(argv[2]):8;int begin=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):INT_MAX;assert(3<=q&&q<=N);failures.open(root+"blockfail"+to_string(q)+"-"+to_string(begin)+".txt");assert(failures);if(argc>5&&string(argv[5])=="direct"){assert(q==10);ifstream in(root+"g10bicon.bin",ios::binary);assert(in);in.seekg(0,ios::end);long long bytes=in.tellg();assert(bytes%8==0&&begin>=0&&end<=bytes/8);in.seekg(8LL*begin);for(int i=begin;i<end;i++){uint64_t c;in.read(reinterpret_cast<char*>(&c),8);assert(in);array<unsigned,N>g{};int k=q*(q-1)/2;for(int u=0;u<q;u++)for(int v=u+1;v<q;v++)if((c>>--k)&1){g[u]|=1u<<v;g[v]|=1u<<u;}Graph(q,g).run();if((i-begin+1)%100000==0)report(q);}assert(st.all==end-begin);}else if(q<8){ifstream in(root+"g"+to_string(q)+".txt");assert(in);array<unsigned,N>g{};while(in>>g[0]){for(int i=1;i<q;i++)in>>g[i];Graph(q,g).run();}}else{ifstream in(root+"g"+to_string(q-1)+".txt");assert(in);array<unsigned,N>h{},g{};int base=0;while(in>>h[0]){for(int i=1;i<q-1;i++)in>>h[i];int idx=base++;if(idx<begin)continue;if(idx>=end)break;int mn=q-1;for(int i=0;i<q-1;i++)mn=min(mn,pc(h[i]));for(unsigned mask=0;mask<(1u<<(q-1));mask++){int p=pc(mask);if(p>mn+1)continue;bool ok=true;for(int i=0;i<q-1;i++)if(pc(h[i])+((mask>>i)&1)<p){ok=false;break;}if(!ok)continue;for(int i=0;i<q-1;i++)g[i]=((1u<<q)-1)^(1u<<i)^(h[i]|(((mask>>i)&1)<<(q-1)));g[q-1]=((1u<<(q-1))-1)^mask;Graph(q,g).run();}if(base%10000==0)report(q);}}report(q);assert(st.fail==0);}
