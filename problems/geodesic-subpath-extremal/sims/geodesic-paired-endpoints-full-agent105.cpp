// Agent 105, exact paired-endpoint diameter certificate for P15.
// Assumes canonical upper bounds at smaller orders; proves that every
// global maximizer with the supplied diameter is canonical or impossible.
// Build with assertions enabled; no floating-point or probabilistic tests.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;constexpr int M=41,DMAX=40;
I K(int n){if(n<=10){I a[]={0,1,3,6,12,20,33,49,74,105,151};return a[n];}I p=1;int k;if(n%3==0){k=(n-6)/3;for(int j=0;j<k;j++)p*=3;return(121*p+66*k-9)/4;}if(n%3==1){k=(n-10)/3;for(int j=0;j<k;j++)p*=3;return(529*p+66*k+31)/4;}k=(n-8)/3;for(int j=0;j<k;j++)p*=3;return(253*p+66*k+11)/4;}
I B(int w){return w*w/4;} I C(int w){return w*(w-1)/2;}
I dp[DMAX+1][DMAX+1][DMAX+1][M];
I best(int a,int b,int c,int m){if(a+b+c>m||m<0)return 0;if(a+b+c==0)return m==0?1:0;if(a==0&&b==0)return 1;I&r=dp[a][b][c][m];if(r>=0)return r;r=0;for(int x=1;x<=m-a-b-c+1;x++){if(a)r=max(r,B(x)*best(a-1,b,c,m-x));else if(b)r=max(r,I(x)*best(a,b-1,c,m-x));}return r;}
struct P{int S,Q,W;bool operator<(const P&o)const{return array<int,3>{S,Q,W}<array<int,3>{o.S,o.Q,o.W};}bool operator==(const P&o)const{return S==o.S&&Q==o.Q&&W==o.W;}};
vector<P>pts[M][M], allpts[M][M];bool made[M][M];
void points_rec(int a,int lefta,int leftb,int lowd,int lowm,P p,vector<P>&res){
 if(leftb==0){res.push_back(p);return;}for(int d=lowd;d<=lefta;d++)for(int m=(d==lowd?lowm:1);m<=leftb;m++){int z=d*m;points_rec(a,lefta-d,leftb-m,d,m,{p.S+z,p.Q+z*(a-d),p.W+p.S*z},res);}
}
const vector<P>& points(int a,int b){auto &res=pts[a][b];if(made[a][b])return res;made[a][b]=true;points_rec(a,a,b,1,1,{0,0,0},res);sort(res.begin(),res.end());res.erase(unique(res.begin(),res.end()),res.end());allpts[a][b]=res;vector<P>front;for(int i=(int)res.size()-1;i>=0;i--){auto p=res[i];bool dom=false;for(auto q:front)if(q.Q>=p.Q&&q.W>=p.W){dom=true;break;}if(!dom)front.push_back(p);}res=move(front);return res;}
struct Term{int i,j;};struct Prof{array<int,DMAX+1>w,sum,miss,lo;I cap,except,prod;int p;};int n,D;I gap,gap2;vector<Term>terms;array<int,DMAX+1>w;vector<Prof>ps[M];I nodes=0,leaves=0,ret=0;
I pathcap(const Term&t){I ans=1;for(int i=1;i<=t.j;i++)ans*=i<=t.i?B(w[i]):w[i];if(t.i==t.j&&t.i>0){I bestv=INT64_MAX;for(int j=1;j<=t.i;j++){I u=C(w[j]);for(int i=1;i<=t.i;i++)if(i!=j)u*=B(w[i]);bestv=min(bestv,u);}return bestv;}return ans;}
I boundval(const Term&t,int d,int left,I v){int a=max(0,t.i-d),b=max(0,t.j-max(t.i,d)),c=D-d-a-b;return v*best(a,b,c,left);}
I basecap(int d,int rem,const vector<I>&v,bool omit=false){
 I F=0,Q=0,H=0;for(int z=0;z<(int)terms.size();z++){
  const auto&t=terms[z];I val=boundval(t,d,rem,v[z]);if(t.i==0){F+=val;if(t.j<D)Q+=val;}else H+=val;
 }
 if(omit){assert(d==D&&rem==0);I x=1;for(int k=3;k<D;k++)x*=w[k];F-=x;}
 I cap=0;for(auto p:points(w[1],w[2]))cap=max(cap,p.S*F+p.Q*Q+p.W*H);
 return 1+w[1]+C(w[1])+cap;
}
// Upper hull of (edge count, relaxed J).  The affine merging argument is valid
// with arbitrary coefficients on S, so every actual profile lies below this hull.
int first_missing(const vector<I>&v){
 int a=w[1],b=w[2];I F=0,Q=0,H=0;for(int z=0;z<(int)terms.size();z++){
  auto k=terms[z];I c=v[z];if(k.i==0){F+=c;if(k.j<D)Q+=c;}else H+=c;
 }
 vector<I>ys(a*b+1,-1);for(auto p:allpts[a][b])ys[p.S]=max(ys[p.S],1+a+C(a)+p.S*F+p.Q*Q+p.W*H);
 vector<pair<int,I>>h;
 for(int x=b;x<=a*b;x++)if(ys[x]>=0){while(h.size()>=2){auto [u,y]=h[h.size()-2];auto [v,z]=h.back();if((z-y)*(x-v)>(ys[x]-z)*(v-u))break;h.pop_back();}h.emplace_back(x,ys[x]);}
 assert(!h.empty());if(h[0].second>=gap)return a*b-h[0].first;
 for(int k=1;k<(int)h.size();k++)if(h[k].second>=gap){auto [x,y]=h[k-1];auto [u,z]=h[k];I delta=(gap-y)*(u-x),den=z-y;assert(den>0);int minS=x+(delta+den-1)/den;return a*b-minS;}
 assert(false);return 0;
}
I cutcap(const vector<I>&v,int t,int m,bool omit=false){
 int x=w[t],y=w[t+1],mstar=min(y,m);I F=0,Q=0,H=0,extra=0;
 for(int z=0;z<(int)terms.size();z++){
  auto k=terms[z];I c=v[z];
  if(omit&&k.i==0&&k.j==D){assert(c%w[D]==0);c=c/w[D]*(w[D]-1);}
  if(k.i==0){
   if(t>=3&&k.j>t){assert(c%(x*y)==0);c=c/(x*y)*(x*y-m);}
   F+=c;if(k.j<D)Q+=c;
   if(t==2&&k.j>t){assert(c%y==0);extra+=c/y*m;}
  }else{
   if(k.j>t){
    if(k.i>t){I d=B(y);if(d){assert(c%d==0);c=c/d*B(mstar);}else assert(c==0);}
    else if(k.i==t){assert(c%y==0);c=c/y*mstar;}
    else if(t>=3){assert(c%(x*y)==0);c=c/(x*y)*(x*y-m);}
   }
   H+=c;
  }
 }
 I cap=0;for(auto p:points(w[1],w[2]))cap=max(cap,1+w[1]+C(w[1])+p.S*F+p.Q*Q+p.W*H-extra);
 return cap;
}
void handle(const vector<I>&v){
 I cap=basecap(D,0,v),except=basecap(D,0,v,true);if(cap<gap)return;leaves++;
 Prof a{};a.w=w;a.cap=cap;a.except=except;a.prod=1;a.p=1;for(int i=1;i<D;i++)a.prod*=w[i];for(int i=0;i<=D;i++){if(i&&i%2==0)a.p+=w[i];a.sum[i]=w[i]+(i>=2?a.sum[i-2]:0);}
 a.miss[0]=0;a.miss[1]=first_missing(v);
 for(int t=2;t<D;t++){
  int x=w[t],y=w[t+1];if(x==1){a.miss[t]=0;continue;}
  int mmax=x*y-y;while(mmax&&cutcap(v,t,mmax)<gap)--mmax;
  a.miss[t]=mmax;
 }
 a.lo[D]=1;for(int t=D-1;t>=0;t--)a.lo[t]=max(1,w[t]-a.miss[t]/a.lo[t+1]);ps[a.p].push_back(a);ret++;
}
void gen(int d,int rem,const vector<I>&v){nodes++;if(d==D){if(rem==0)handle(v);return;}for(int x=1;x<=rem-(D-d-1);x++){w[d+1]=x;vector<I>u(v.size());int t=d+1;for(int z=0;z<(int)terms.size();z++){auto k=terms[z];I f=t<=k.i?B(x):(t<=k.j?x:1);u[z]=v[z]*f;}if(basecap(t,rem-x,u)>=gap)gen(d+1,rem-x,u);}}
vector<I> termvalues(const Prof&a){vector<I>v;for(auto k:terms){I c=1;for(int t=3;t<=k.j;t++)c*=t<=k.i?B(a.w[t]):a.w[t];v.push_back(c);}return v;}
I prodspan(const array<int,DMAX+1>&w,int a,int b){I r=1;for(int i=a;i<=b;i++)r*=w[i];return r;}
I layerScore(const array<int,DMAX+1>&w){I r=n;for(int i=0;i<=D;i++){for(int j=i+1;j<=D;j++)r+=prodspan(w,i,j);r+=C(w[i])*((i?w[i-1]:0)+(i<D?w[i+1]:0));}return r;}
// All shortest paths across a shared complete cut factor through its boundary.
I blockcap(const Prof&a,const Prof&b,const array<int,DMAX+1>&m){
 vector<pair<int,int>>blocks;int l=0;
 for(int i=0;i<D;i++)if(m[i]==0){blocks.emplace_back(l,i);l=i+1;}
 blocks.emplace_back(l,D);I cap=0;
 if(blocks.size()==1)return INT64_MAX/4;
 for(int k=0;k<(int)blocks.size();k++){
  auto [l,r]=blocks[k];int Icnt=0,O=(l?a.w[l-1]:0)+(r<D?a.w[r+1]:0);
  for(int t=l;t<=r;t++)Icnt+=a.w[t];
  if(l==r)cap+=Icnt+C(Icnt)*O;
  else if(Icnt+O<n)cap+=K(Icnt+O)-Icnt*O-C(O)-O;
  else return INT64_MAX/4;
  for(int j=k+1;j<(int)blocks.size();j++){
   auto [u,v]=blocks[j];I best=INT64_MAX;
   for(int z=k;z<j;z++){
    int cut=blocks[z].second;I A=0,Bv=0;
    for(int e=D-r;e<=D-l;e++)A+=prodspan(b.w,D-cut,e);
    for(int e=u;e<=v;e++)Bv+=prodspan(a.w,cut+1,e);
    best=min(best,A*Bv);
   }
   cap+=best;
  }
 }
 return cap;
}
// Every missing edge is safe under the certified same-layer/two-apart property.
// Compare a lower bound for new monotone paths plus same-layer length-2 paths
// against an upper bound for the destroyed length-3 paths between its endpoints.
bool saturation(const Prof&a,const array<int,DMAX+1>&m){
 const auto&w=a.w;for(int i=1;i<D;i++)if(w[i]>1&&m[i-1]>=w[i-1]&&m[i]>=w[i+1])return false;
 for(int i=0;i+2<=D;i++)if(m[i]+m[i+1]>=w[i+1])return false;
 array<I,DMAX+1>L{},R{};L[0]=1;R[D]=1;
 for(int i=1;i<=D;i++)L[i]=1+max(1,w[i-1]-m[i-1])*L[i-1];
 for(int i=D-1;i>=0;i--)R[i]=1+max(1,w[i+1]-m[i])*R[i+1];
 for(int t=1;t<D;t++)if(m[t]){
  I E=w[t-1]*(w[t]-1)+(w[t+1]-1)*(w[t]-1)+(w[t+1]-1)*(t+2<=D?w[t+2]:0);
  I gain=L[t]*R[t+1]+max(1,w[t]-m[t])+max(1,w[t+1]-m[t]);
  if(gain<=E)return false;
 }
 return true;
}
// If every hole at a shared transition is safe and improves the objective,
// an extremizer must have that transition complete. Apply repeatedly.
void force_safe(const Prof&a,const Prof&b,array<int,DMAX+1>&m){
 bool changed=true;while(changed){changed=false;
  auto ma=a.miss,mb=b.miss;for(int t=0;t<D;t++)if(m[t]>=0){ma[t]=m[t];mb[D-t-1]=m[t];}
  array<I,DMAX+1>L{},R{};L[0]=1;R[0]=1;
  for(int i=1;i<=D;i++){L[i]=1+max(1,a.w[i-1]-ma[i-1])*L[i-1];R[i]=1+max(1,b.w[i-1]-mb[i-1])*R[i-1];}
  for(int t=1;t<D;t++)if(m[t]>0){
   int x=a.w[t],y=a.w[t+1];int after=t+1<D?ma[t+1]:0;
   if(ma[t-1]+m[t]>=x||m[t]+after>=y)continue;
   I E=a.w[t-1]*(x-1)+(y-1)*(x-1)+(y-1)*(t+2<=D?a.w[t+2]:0);
   I gain=L[t]*R[D-t-1]+max(1,x-m[t])+max(1,y-m[t]);
   if(gain>E){m[t]=0;changed=true;}
  }
 }
}
using U=uint64_t;
vector<int> canonwidth(int n){vector<int>r{1,2};int k;if(n%3==0)k=(n-6)/3;else if(n%3==1){r.push_back(2);k=(n-10)/3;}else k=(n-8)/3;for(int i=0;i<k;i++)r.push_back(3);r.push_back(2);if(n%3)r.push_back(2);r.push_back(1);return r;}
I exactscore(const array<U,M>&adj,bool&canonical){
 I g=n;auto widths=canonwidth(n);canonical=false;
 for(int x=0;x<n;x++){
  array<int,M>d{},q{},num{};array<I,M>c{};d.fill(-1);d[x]=0;c[x]=1;q[0]=x;int l=0,r=1;num[0]=1;
  while(l<r){int u=q[l++];U bs=adj[u];while(bs){int v=__builtin_ctzll(bs);bs&=bs-1;if(d[v]<0){d[v]=d[u]+1;num[d[v]]++;q[r++]=v;}if(d[v]==d[u]+1)c[v]+=c[u];}}
  assert(r==n);for(int y=x+1;y<n;y++)g+=c[y];
  bool can=true;for(int i=0;i<n;i++)if(num[i]!=(i<(int)widths.size()?widths[i]:0)){can=false;break;}
  if(can)for(int v=0;v<n;v++){int k=d[v];if(__builtin_popcountll(adj[v])!=(k?num[k-1]:0)+num[k+1]){can=false;break;}}
  canonical=canonical||can;
 }
 return g;
}
constexpr I ENUMMAX=2000000;
using Mat=vector<unsigned>;
void matrec(int a,int b,int holes,unsigned low,Mat&cur,vector<Mat>&out,bool rowneeded){
 if(out.size()>ENUMMAX)return;
 if(b==0){if(rowneeded){unsigned used=0;for(auto u:cur)used|=u;if(used!=((1u<<a)-1))return;}out.push_back(cur);return;}
 for(unsigned u=low;u<(1u<<a);u++){int h=a-__builtin_popcount(u);if(h<=holes){cur.push_back(u);matrec(a,b-1,holes-h,u,cur,out,rowneeded);cur.pop_back();if(out.size()>ENUMMAX)return;}}
}
struct EC{I leaves=0,ties=0,bad=0,maxscore=0;};
void graphrec(int t,const vector<vector<Mat>>&mats,const array<int,DMAX+1>&offs,const Prof&a,array<U,M>&adj,EC&ec){
 if(t==D){bool can;I g=exactscore(adj,can);ec.leaves++;ec.maxscore=max(ec.maxscore,g);if(g>=K(n)){if(g==K(n)&&can)ec.ties++;else{ec.bad++;cerr<<"BAD "<<g<<" adj ";for(int i=0;i<n;i++)cerr<<adj[i]<<",";cerr<<"\n";}}return;}
 for(auto&v:mats[t]){for(int j=0;j<a.w[t+1];j++)for(int i=0;i<a.w[t];i++)if(v[j]&(1u<<i)){int x=offs[t]+i,y=offs[t+1]+j;adj[x]|=U(1)<<y;adj[y]|=U(1)<<x;}
  graphrec(t+1,mats,offs,a,adj,ec);
  for(int j=0;j<a.w[t+1];j++)for(int i=0;i<a.w[t];i++)if(v[j]&(1u<<i)){int x=offs[t]+i,y=offs[t+1]+j;adj[x]^=U(1)<<y;adj[y]^=U(1)<<x;}
 }
}
bool exactres(const Prof&a,const array<int,DMAX+1>&m,const array<int,DMAX+1>&lo,EC&ec){
 vector<vector<Mat>>mats(D);I count=1;array<int,DMAX+1>offs{};
 for(int t=0;t<D;t++){
  int x=a.w[t],y=a.w[t+1],h=m[t]>=0?m[t]:a.miss[t];if(x>12)return false;Mat cur;
  matrec(x,y,h,1,cur,mats[t],lo[t]==x);
  if(mats[t].empty())return true;
  if(count>ENUMMAX/I(mats[t].size()))return false;
  count*=mats[t].size();offs[t+1]=offs[t]+x;
 }
 array<U,M>adj{};graphrec(0,mats,offs,a,adj,ec);assert(ec.leaves==count);return ec.bad==0;
}
int main(int argc,char**argv){assert(argc==3);n=atoi(argv[1]);D=atoi(argv[2]);assert(n>=35&&n<=39&&D<=DMAX&&D>=4);gap=K(n)-K(n-1);gap2=K(n)-K(n-2);for(auto &a:dp)for(auto &b:a)for(auto &c:b)fill(begin(c),end(c),I(-1));for(int j=2;j<=D;j++)terms.push_back({0,j});for(int j=2;j<=D;j++)for(int i=2;i<=j&&i+j<=D;i++)terms.push_back({i,j});w[0]=1;for(int a=1;a<=n-D;a++)for(int b=1;a+b<=n-D+1;b++){w[1]=a;w[2]=b;vector<I>v(terms.size(),1);if(basecap(2,n-1-a-b,v)>=gap)gen(2,n-1-a-b,v);}cerr<<"n "<<n<<" D "<<D<<" nodes "<<nodes<<" profiles "<<leaves<<"\n";for(int p=1;p<n;p++)if(!ps[p].empty())cerr<<p<<":"<<ps[p].size()<<" ";cerr<<"\n";
 I pairs=0,balls=0,pairs2=0,corr=0,full=0;I deg1=0,deg2=0,deg3=0;I maxcap=0;I joint=0,blk=0,sat=0,tie=0,open=0,enumcnt=0,enumleaves=0,enumties=0,forced=0;
 for(int p=1;p<n;p++){
  int q=D%2?n-p:p;if(D%2&&p>q)continue;auto&A=ps[p];auto&B=ps[q];if(A.empty()||B.empty())continue;
  int count=B.size(),words=(count+63)/64;using U=uint64_t;
  // Width >= lower bound, lower bound <= width, parity-prefix sum <= limit.
  vector<U> mask[3][DMAX+1][M];
  for(int z=0;z<3;z++)for(int j=0;j<=D;j++)for(int v=0;v<=n;v++)mask[z][j][v].assign(words,0);
  for(int k=0;k<count;k++)for(int j=0;j<=D;j++){
   const auto&b=B[k];U bit=U(1)<<(k%64);int h=k/64;
   mask[0][j][b.w[j]][h]|=bit;mask[1][j][b.lo[j]][h]|=bit;mask[2][j][b.sum[j]][h]|=bit;
  }
  for(int j=0;j<=D;j++)for(int v=n-1;v>=0;v--)for(int k=0;k<words;k++)mask[0][j][v][k]|=mask[0][j][v+1][k];
  for(int z=1;z<3;z++)for(int j=0;j<=D;j++)for(int v=1;v<=n;v++)for(int k=0;k<words;k++)mask[z][j][v][k]|=mask[z][j][v-1][k];
  I local=0,local2=0,local3=0;
  for(const auto&a:A){
   vector<const U*>constraints;
   for(int i=0;i<=D;i++){
    int j=D-i,colsize=i%2?n-p:p;
    if(a.lo[i]>1)constraints.push_back(mask[0][j][a.lo[i]].data());
    if(a.w[i]<n)constraints.push_back(mask[1][j][a.w[i]].data());
    if(i>=2)constraints.push_back(mask[2][j][colsize-a.sum[i-2]].data());
    if(j>=2)constraints.push_back(mask[2][j-2][colsize-a.sum[i]].data());
   }
   pairs+=count;
   for(int h=0;h<words;h++){
    U bits=~U(0);for(auto c:constraints){bits&=c[h];if(!bits)break;}
    while(bits){int t=__builtin_ctzll(bits);bits&=bits-1;int k=h*64+t;if(k>=count)continue;const auto&b=B[k];
     bool ok=true;array<int,DMAX+1>lo{},hi{};I prod=1;
     for(int i=0;i<=D;i++){
      int colsize=i%2?n-p:p;int j=D-i;lo[i]=max({a.lo[i],b.lo[j],a.sum[i]+b.sum[j]-colsize});hi[i]=min(a.w[i],b.w[j]);
      if(lo[i]>hi[i]){ok=false;break;}prod*=hi[i];
     }
     assert(ok);balls++;local++;
     I cap=a.except+b.except+prod;if(cap<gap2||a.except+prod<gap||b.except+prod<gap)continue;pairs2++;local2++;
     bool ch=true;while(ch&&ok){ch=false;for(int i=D-1;i>=0;i--){int l=a.w[i]-a.miss[i]/lo[i+1];if(l>lo[i]){lo[i]=l;ch=true;if(l>hi[i]){ok=false;break;}}}if(!ok)break;for(int i=1;i<=D;i++){int j=D-i;int l=b.w[j]-b.miss[j]/lo[i-1];if(l>lo[i]){lo[i]=l;ch=true;if(l>hi[i]){ok=false;break;}}}}
     if(!ok)continue;
     corr++;local3++;bool all=true;for(int i=0;i<=D;i++)if(lo[i]!=a.w[i]||lo[i]!=b.w[D-i]){all=false;break;}full+=all;
     if(a.w[1]==1)deg1++;else if(a.w[1]==2)deg2++;else deg3++;maxcap=max(maxcap,cap);
     array<int,DMAX+1>m{};m.fill(-1);auto va=termvalues(a),vb=termvalues(b);
     for(int t=0;t<D;t++)if(lo[t]==a.w[t]&&lo[t]==b.w[D-t]&&lo[t+1]==a.w[t+1]&&lo[t+1]==b.w[D-t-1]){
      int j=D-t-1,x=a.w[t],y=a.w[t+1];int old=min(a.miss[t],b.miss[j]);int z=old;
      while(z>0){I sig=prod/(x*y)*(x*y-z);I A=a.except,Bv=b.except;
       if(t>=2&&t<D-1){w=a.w;A=min(A,cutcap(va,t,z,true));}
       if(j>=2&&j<D-1){w=b.w;Bv=min(Bv,cutcap(vb,j,z,true));}
       if(A+Bv+sig>=gap2&&A+sig>=gap&&Bv+sig>=gap)break;
       --z;
      }
      m[t]=z;if(z<old)joint++;
     }
     auto m0=m;force_safe(a,b,m);for(int t=0;t<D;t++)if(m0[t]>0&&m[t]==0)forced++;
     if(blockcap(a,b,m)<K(n)){blk++;continue;}
     if(all&&saturation(a,m)){
      I score=layerScore(a.w);assert(score<=K(n));sat++;
      if(score==K(n)){auto cw=canonwidth(n);vector<int>actual(a.w.begin(),a.w.begin()+D+1);bool can=actual==cw;reverse(cw.begin(),cw.end());assert(can||actual==cw);tie++;cerr<<"TIE ";for(int t=0;t<=D;t++)cerr<<a.w[t]<<",";cerr<<"\n";}
      continue;
     }
     EC ec;if(exactres(a,m,lo,ec)){enumcnt++;enumleaves+=ec.leaves;enumties+=ec.ties;continue;}
     open++;if(open<=40){cerr<<"OPEN "<<all<<" a ";for(int t=0;t<=D;t++)cerr<<a.w[t]<<",";cerr<<" b ";for(int t=0;t<=D;t++)cerr<<b.w[t]<<",";cerr<<" m ";for(int t=0;t<D;t++)cerr<<m[t]<<",";cerr<<" lo ";for(int t=0;t<=D;t++)cerr<<lo[t]<<",";cerr<<"\n";}

    }
   }
  }
  cerr<<"p "<<p<<" balls "<<local<<" pairdel "<<local2<<" corr "<<local3<<"\n";
 }
 cout<<n<<" "<<D<<" pairs="<<pairs<<" balls="<<balls<<" pairdel="<<pairs2<<" corr="<<corr<<" full="<<full<<" deg1="<<deg1<<" deg2="<<deg2<<" deg3plus="<<deg3<<" maxcap="<<maxcap<<" gap2="<<gap2<<" joint="<<joint<<" block="<<blk<<" sat="<<sat<<" ties="<<tie<<" open="<<open<<" forced="<<forced<<" enum="<<enumcnt<<" enumleaves="<<enumleaves<<" enumties="<<enumties<<"\n";
 return open==0?0:1;
}
