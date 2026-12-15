// Optional exact bounded enumerators. Status 0 = excluded, 1 = witness,
// 2 = unresolved at resource cap. Never discard status 2.
#define main original_witness_main
#include "witness.cpp"
#undef main
#include <array>
int prefixA[P],prefixX[P],staticUA[P],staticVX[P],staticUHi[P],staticVHi[P],reqUA,sw[P],pairMass;
uint64_t adj[P];
bool prefixBounds(int y,int L,int cap,int* out){
 int base=max(0,2*y-p),s=min(y,p-y),q=max(L,base);
 for(int j=0;j<=nd;++j){
  int poll=j*base+(j<=s?j*s-ch(j+1):ch(s));
  out[j]=min({poll,ch(y)-(nd-j)*q-(p/2-nd)*base,j*cap})-j*L;
  if(out[j]<0)return false;
 }
 return true;
}
bool graphBounds(bool noF){
 int L=m-N+2,LX=m-2;
 if(!prefixBounds(m,L,noF?m-1:N-1,prefixA)||
    !prefixBounds(x,LX,noF?x-1:2*N-5,prefixX))return false;
 reqUA=M(N*(m-1),x)-T*L;pairMass=0;
 int idx[P];fill(idx,idx+P,-1);
 bool in[P]={};for(int b:B)in[b]=true;
 for(int i=0;i<nd;++i){idx[ds[i]]=i;sw[i]=ch(w[ds[i]]);pairMass+=sw[i];}
 for(int i=0;i<nd;++i){
  int s[N],n=0;for(int b:B)if(in[(b+ds[i])%p])s[n++]=b;
  assert(n==w[ds[i]]);
  adj[i]=0;for(int j=0;j<n;++j)for(int h=0;h<j;++h){
   int d=abs(s[j]-s[h]);int t=idx[min(d,p-d)];assert(t>=0);adj[i]|=1ULL<<t;
  }
  int k=__builtin_popcountll(adj[i]);
  staticUA[i]=max({f(w[ds[i]]),max(0,2*m-p)-L,k?H-prefixX[k]/k:0});
  staticVX[i]=max({f(w[ds[i]]),max(0,2*x-p)-LX,k?H-prefixA[k]/k:0});
  staticUHi[i]=prefixA[1];staticVHi[i]=prefixX[1];
 }
 bool change=true;
 while(change){
  change=false;int sa=0,sb=0;
  for(int i=0;i<nd;++i){sa+=staticUA[i];sb+=staticVX[i];}
  if(sa>prefixA[nd]||sb>prefixX[nd])return false;
  for(int i=0;i<nd;++i){
   staticUHi[i]=min(staticUHi[i],prefixA[nd]-sa+staticUA[i]);
   staticVHi[i]=min(staticVHi[i],prefixX[nd]-sb+staticVX[i]);
  }
  for(int i=0;i<nd;++i){
   for(uint64_t q=adj[i];q;q&=q-1){
    int j=__builtin_ctzll(q),a=H-staticVHi[j],v=H-staticUHi[j];
    if(staticUA[i]<a){staticUA[i]=a;change=true;}
    if(staticVX[i]<v){staticVX[i]=v;change=true;}
   }
   if(staticUA[i]>staticUHi[i]||staticVX[i]>staticVHi[i])return false;
  }
 }
 return true;
}
constexpr uint64_t CAPG=200000;
int gg[P],gspan,gG,gK,gY,ge,gside;
int dpG[N+14][P],selected[N+14],counts[P];
uint64_t gapCases,gapNodes,gapCap;bool gapAbort,gapFound;
int gB[N];
uint64_t chooseExactCap(int n,int k,uint64_t cap){
 if(k<0||k>n)return 0;k=min(k,n-k);uint64_t a=1;
 for(int i=1;i<=k;++i){a=a*(n-k+i)/i;if(a>cap)return cap+1;}
 return a;
}
void makeCosts(int e){
 int inv=1;while(inv*e%p!=1)++inv;
 int z[N];for(int i=0;i<N;++i)z[i]=B[i]*inv%p;
 sort(z,z+N);copy(z,z+N,gB);
 int gap=z[0]+p-z[N-1];for(int i=1;i<N;++i)gap=max(gap,z[i]-z[i-1]);
 gspan=p-gap;int Z[P]={},trip[P]={};
 for(int i=0;i<N;++i)for(int h=1;h<N;++h){int d=z[(i+h)%N]-z[i];if(d<0)d+=p;++Z[d];trip[d-1]+=h-1;}
 gg[0]=0;int pre=0;
 for(int g=1;g<gspan;++g){pre+=Z[g];gg[g]=2*pre-trip[g];assert(gg[g]>=0);}
}
bool fixedPack(U S){
 int need=gside?m:c;int avail=(1<<N)-1,single=0;vector<int> masks;
 for(int a=0;a<p;++a){
  int q=0;
  for(int j=0;j<N;++j){int t=gside?(a+gB[j])%p:(a-gB[j]+p)%p;if(S&bit(t))q|=1<<j;}
  if(!q){--need;continue;}
  if(!(q&(q-1)))single|=q;else masks.push_back(q);
 }
 if(need<=0)return true;
 need-=__builtin_popcount((unsigned)single);if(need<=0)return true;
 avail&=~single;if(__builtin_popcount((unsigned)avail)<2*need)return false;
 sort(masks.begin(),masks.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x<y:a<b;});
 vector<int> keep;
 for(int q:masks)if((q&avail)==q){
  bool dom=false;for(int z:keep)if((z&q)==z){dom=true;break;}
  if(!dom)keep.push_back(q);
 }
 return packRec(keep,0,avail,need);
}
bool testFixed(U S){
 int inv=1;while(inv*ge%p!=1)++inv;
 int E=0;
 for(int i=0;i<nd;++i){
  int d=ds[i],z=pc(S&rot(S,d*inv%p));
  int sl=z-(gside?c-15:m-15);
  if(sl<(gside?staticVX[i]:staticUA[i])||sl>(gside?staticVHi[i]:staticUHi[i]))return false;
  E+=w[d]*sl;
 }
 if(E<(gside?M(N*(N-3),p-m):reqUA))return false;
 return fixedPack(S);
}
void arrange(int at,int pos,U S){
 if(gapFound||gapAbort)return;
 if(at==gY){
  ++gapCases;if(gapCases>gapCap){gapAbort=true;return;}
  if(testFixed(S)){gapFound=true;cout<<"WITNESS GAP "<<p<<" "<<m<<" side="<<gside<<" dir="<<ge<<" S=";for(int a=0;a<p;++a)if(S&bit(a))cout<<a<<',';cout<<"\n";}
  return;
 }
 for(int g=0;g<gspan;++g)if(counts[g]){
  --counts[g];int next=pos+g+1;
  if(at==gY-1){assert(next==p);arrange(at+1,next,S);}
  else {assert(next<p);arrange(at+1,next,S|bit(next));}
  ++counts[g];if(gapFound||gapAbort)return;
 }
}
void profile(int at,int rem,int cost,int top,int lim,bool countOnly){
 if(gapFound||gapAbort)return;
 ++gapNodes;if(gapNodes>300000){gapAbort=true;return;}
 if(!rem){
  int k=at;if(k<1)return;
  fill(counts,counts+P,0);for(int i=0;i<k;++i)++counts[selected[i]];
  counts[0]=gY-k;int largest=selected[0];--counts[largest];
  uint64_t ways=1;int left=gY-1;
  for(int g=0;g<gspan;++g)if(counts[g]){
   uint64_t v=chooseExactCap(left,counts[g],gapCap);
   if(v>gapCap||ways>gapCap/v){gapAbort=true;return;}
   ways*=v;left-=counts[g];
  }
  if(countOnly){if(gapCases+ways>gapCap)gapAbort=true;else gapCases+=ways;}
  else arrange(1,largest+1,bit(0)|bit(largest+1));
  return;
 }
 if(at>=lim||rem>top*(lim-at))return;
 int best=1000000;for(int k=1;k<=lim-at;++k)best=min(best,dpG[k][rem]);
 if(best>cost)return;
 for(int g=min(top,rem);g>=1;--g)if(gg[g]<=cost){
  selected[at]=g;profile(at+1,rem-g,cost-gg[g],g,lim,countOnly);
  if(gapFound||gapAbort)return;
 }
}
uint64_t gapProfile(int e,int side,int K,uint64_t cap,bool countOnly){
 ge=e;gside=side;gY=side?c:m;gG=p-gY;gK=min(gY,K);makeCosts(e);
 if(gK<=0)return 0;
 for(int k=0;k<=gK;++k)fill(dpG[k],dpG[k]+gG+1,1000000);
 dpG[0][0]=0;
 for(int k=1;k<=gK;++k)for(int s=1;s<=gG;++s)
  for(int g=1;g<gspan&&g<=s;++g)dpG[k][s]=min(dpG[k][s],dpG[k-1][s-g]+gg[g]);
 gapCases=gapNodes=0;gapCap=cap;gapAbort=gapFound=false;
 profile(0,gG,510,gspan-1,gK,countOnly);
 return gapAbort?cap+1:gapCases;
}
bool initBounded(){
 x=m+H;c=p-x;full=bit(p)-1;fill(w,w+P,0);
 for(int i=0;i<N;++i)for(int j=0;j<i;++j){int d=abs(B[i]-B[j]);++w[min(d,p-d)];}
 nd=0;bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
 for(int d=1;d<=p/2;++d)if(w[d])ds[nd++]=d;
 sort(ds,ds+nd,[](int a,int b){return w[a]>w[b];});
 return graphBounds(noF);
}
int gapSolve(){
 if(!initBounded())return 0;
 int bestE=0,bestSide=0,bestK=0;uint64_t best=CAPG+1;
 for(int i=0;i<nd;++i)for(int side=0;side<2;++side){
  int K=N-2-(side?staticVX[i]:staticUA[i]);
  uint64_t z=gapProfile(ds[i],side,K,min(CAPG,best-1),true);
  if(z<best){best=z;bestE=ds[i];bestSide=side;bestK=K;}
  if(best==0)return 0;
 }
 if(!bestE||best>CAPG)return 2;
 uint64_t z=gapProfile(bestE,bestSide,bestK,CAPG,false);
 if(gapFound)return 1;
 if(gapAbort)return 2;
 assert(z==best);
 return 0;
}
int adp[P][P][N],alist[P],acount,afirst;
uint64_t anodes,acap,aleaves;bool aabort,afound;
constexpr int INF=1000000;
int acost(int rem,int last,int k){
 if(k<0)return INF;
 int &v=adp[rem][last][k];if(v!=-1)return v;
 if(!rem){int gap=p+alist[afirst]-alist[last]-1;return v=(gap<gspan&&k>=(gap>0))?gg[gap]:INF;}
 v=INF;
 for(int j=last+1;j<=acount-rem;++j){
  int gap=alist[j]-alist[last]-1;if(gap>=gspan||k<(gap>0))continue;
  v=min(v,gg[gap]+acost(rem-1,j,k-(gap>0)));
 }
 return v;
}
bool corrPartial(U S,int rem,U possible){
 int inv=1;while(inv*ge%p!=1)++inv;
 int E=0;
 for(int i=0;i<nd;++i){
  int d=ds[i],dd=d*inv%p,z=pc(S&rot(S,dd));
  int L=(gside?c-15:m-15)+(gside?staticVX[i]:staticUA[i]);
  int R=(gside?c-15:m-15)+(gside?staticVHi[i]:staticUHi[i]);
  int hi=min({z+2*rem,pc(possible&rot(possible,dd)),R});
  if(z>R||hi<L)return false;
  E+=w[d]*(hi-(gside?c-15:m-15));
 }
 return E>=(gside?M(N*(N-3),p-m):reqUA);
}
void adfs(int rem,int last,int k,int budget,U S,U poss){
 if(aabort||afound)return;
 if(++anodes>acap){aabort=true;return;}
 if(acost(rem,last,k)>budget)return;
 if(!rem){++aleaves;if(testFixed(S)){afound=true;cout<<"WITNESS ANCHOR "<<p<<" "<<m<<" side="<<gside<<" dir="<<ge<<" S=";for(int a=0;a<p;++a)if(S&bit(a))cout<<a<<',';cout<<"\n";}return;}
 if(!corrPartial(S,rem,poss|S))return;
 for(int j=last+1;j<=acount-rem;++j){
  U q=bit(alist[j]);poss^=q;
  int gap=alist[j]-alist[last]-1;
  if(gap>=gspan||k<(gap>0)||gg[gap]>budget)continue;
  adfs(rem-1,j,k-(gap>0),budget-gg[gap],S|q,poss);
  if(aabort||afound)return;
 }
}
int anchorDirection(int e,int side,int K,uint64_t cap){
 ge=e;gside=side;gY=side?c:m;makeCosts(e);gK=min(gY,K);
 if(gK<=0)return 0;
 anodes=aleaves=0;acap=cap;aabort=afound=false;
 U forbidden=0;
 for(int b:gB)forbidden|=bit(side?b:(p-b)%p);
 for(int single=0;single<=((side?m:c)==N);++single){
  U allowed=(full^forbidden)|(single?bit(0):0);acount=0;
  for(U q=allowed;q;q&=q-1)alist[acount++]=ctz(q);
  if(acount<gY)continue;
  for(afirst=0;afirst<=acount-gY;++afirst){
   if(single&&alist[afirst]!=0)break;
   fill(&adp[0][0][0],&adp[0][0][0]+P*P*N,-1);
   U S=bit(alist[afirst]),poss=allowed&~(S-1)&~S;
   adfs(gY-1,afirst,gK,510,S,poss);
   if(aabort||afound)break;
  }
  if(aabort||afound)break;
 }
 return afound?1:aabort?2:0;
}
int anchorSolve(){
 if(!initBounded())return 0;
 vector<array<int,3>> order;
 for(int i=0;i<nd;++i)for(int side=0;side<2;++side){
  int K=N-2-(side?staticVX[i]:staticUA[i]);
  order.push_back({K,side,ds[i]});
 }
 sort(order.begin(),order.end());
 for(int i=0;i<min(4,(int)order.size());++i){
  auto q=order[i];int z=anchorDirection(q[2],q[1],q[0],100000);
  if(z!=2)return z;
 }
 return 2;
}
int main(int argc,char**argv){
 bool anchor=argc>1&&string(argv[1])=="anchor";string s;
 while(cin>>s){
  assert(s=="SURV");int W,r;cin>>p>>W>>r>>live;assert(p>=53&&p<=73);
  for(int &b:B)cin>>b;assert(B[0]==0);
  int keep=0;
  for(m=N;m<=2*N-4;++m)if(live>>(m-N)&1){
   gapCases=gapNodes=aleaves=anodes=0;
   int result=anchor?anchorSolve():gapSolve();
   cout<<(anchor?"ANCHORCASE ":"GAPCASE ")<<p<<" "<<m<<" B=";for(int b:B)cout<<b<<',';
   cout<<" result="<<result<<" cases="<<(anchor?aleaves:gapCases)<<" nodes="<<(anchor?anodes:gapNodes)<<"\n"<<flush;
   if(result==1)return 1;
   if(result==2)keep|=1<<(m-N);
  }
  if(keep){cerr<<"SURV "<<p<<" "<<W<<" "<<r<<" "<<keep;for(int b:B)cerr<<" "<<b;cerr<<"\n";}
 }
}
