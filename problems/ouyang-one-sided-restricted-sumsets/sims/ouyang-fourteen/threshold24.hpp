// Exact shape-independent necessary filters. Requires histdual.cpp globals.
constexpr int H=N-4,Q=N-3, INF=100000000;
long long pass5,pass6,pass7,pass8;
int Wpre[32],Spre[32],curve[32],ca[32],loU[32],loV[32],hiU[32],hiV[32];
int lowA[32],lowX[32],upperA[32],upperX[32],satA[32],satX[32];
int reqA,reqX,reqS;
// Necessary support and row-mass constraints for a symmetric cover P,Q.
bool coverOK(int k,int l){
 if(k<l)swap(k,l);
 for(int i=max(0,k+l-r);i<=l;i++){
  if(k>i&&w[i+1]>ca[k])continue;
  if(l>i&&w[k+1]>ca[l])continue;
  int end=k+l-i;
  if(end<r&&w[end+1]>min(ca[i],N/2))continue;
  if(Spre[i]+Spre[end]<Spre[r])continue;
  if(Spre[k]+Spre[l]<Spre[r])continue;
  return true;
 }
 return false;
}
bool buildcurve(){
 Wpre[0]=Spre[0]=0;
 for(int i=1;i<=r;i++){Wpre[i]=Wpre[i-1]+w[i];Spre[i]=Spre[i-1]+b2(w[i]);}
 for(int i=0;i<=r;i++){
  ca[i]=1;while(ca[i]<N-1&&ca[i]<=i&&b2(ca[i]+1)<=Wpre[i]-i)ca[i]++;
 }
 // The exact cover set is upward closed, so enlarge the relaxed test.
 if(ca[r]<w[1])return false;
 int l=r;
 for(int k=0;k<=r;k++){
  for(int j=0;j<l;j++)if(coverOK(k,j)){l=j;break;}
  curve[k]=l;
 }
 for(int k=0;k<=r;k++)assert(curve[curve[k]]<=k);
 return true;
}
// Largest possible threshold counts using all prefix caps and mandatory lower coordinates.
bool bounds(int *low,int *high,const int *pref,int K){
 int L[32]={},P[32]={},F[32]={},S[32]={};
 for(int i=1;i<=r;i++){
  for(int t=1;t<=Q;t++)if(low[t]>=i)L[i]=t;
  P[i]=P[i-1]+L[i];
  F[i]=min(pref[i],K)-P[i];if(F[i]<0)return false;
 }
 S[r]=F[r];for(int i=r-1;i>=1;i--)S[i]=min(F[i],S[i+1]);
 for(int t=1;t<=Q;t++){
  int k0=low[t],k=k0;
  for(int j=k0+1;j<=r;j++){
   int extra=t*(j-k0)-P[j]+P[k0];
   if(extra>S[j])break;k=j;
  }
  high[t]=k;
 }
 return true;
}
void envelope(const int *low,const int *high,const int *pref,int K,int *U){
 int L[32]={},V[32]={},suf[32]={};
 for(int i=1;i<=r;i++)for(int t=1;t<=Q;t++){
  L[i]+=low[t]>=i;V[i]+=high[t]>=i;
 }
 for(int i=r;i>=1;i--)suf[i]=suf[i+1]+L[i];
 int B=0;U[0]=0;
 for(int i=1;i<=r;i++){B+=V[i];U[i]=min({pref[i],K-suf[i+1],B});}
 for(int i=r-1;i>=1;i--)U[i]=min(U[i],U[i+1]-L[i+1]);
}
int weighted(const int *U,bool pairmass){int v=0;for(int i=1;i<=r;i++)v+=(U[i]-U[i-1])*(pairmass?b2(w[i]):w[i]);return v;}
// Drop monotonicity between paired levels: still both budgets must be feasible.
bool budgetPath(){
 int A=KA-loU[Q],X=KX-loV[Q];if(A<0||X<0)return false;
 vector<int> dp(A+1,INF),ndp(A+1,INF);dp[0]=0;int left=0,right=0;
 for(int t=1;t<=H;t++){
  int q=H+1-t;fill(ndp.begin(),ndp.end(),INF);
  for(int k=loU[t];k<=hiU[t]&&k<=A-left;k++){
   int l=max(loV[q],curve[k]);if(l>hiV[q])continue;
   for(int a=left;a<=right&&a+k<=A;a++)if(dp[a]+l<=X)ndp[a+k]=min(ndp[a+k],dp[a]+l);
  }
  left+=loU[t];right=min(A,right+hiU[t]);dp.swap(ndp);
  bool any=false;for(int a=left;a<=right;a++)if(dp[a]<=X){any=true;break;}if(!any)return false;
 }
 return true;
}
// Lagrangian upper bound with exact integer penalties.
int lag(int alpha,int beta,int gamma,int a,int b){
 int A[32],B[32],optA=0,optB=0;
 for(int k=0;k<=r;k++){
  A[k]=alpha*Wpre[k]+gamma*Spre[k]-a*k;
  B[k]=beta*Wpre[k]+gamma*Spre[k]-b*k;
  if(A[k]>A[optA])optA=k;if(B[k]>B[optB])optB=k;
 }
 int value=a*KA+b*KX;
 value+=A[clamp(optA,loU[Q],hiU[Q])]+B[clamp(optB,loV[Q],hiV[Q])];
 for(int t=1;t<=H;t++){
  int q=H+1-t,best=-INF;
  for(int k=loU[t];k<=hiU[t];k++){
   int l=max(loV[q],curve[k]);if(l>hiV[q])continue;
   best=max(best,A[k]+B[clamp(optB,l,hiV[q])]);
  }
  if(best==-INF)return -INF;value+=best;
 }
 return value;
}
bool lagTest(int alpha,int beta,int gamma){
 int goal=alpha*reqA+beta*reqX+gamma*reqS;
 int a=alpha*w[r/2]+gamma*b2(w[r/2]),b=beta*w[r/2]+gamma*b2(w[r/2]);
 int val=lag(alpha,beta,gamma,a,b);if(val<goal)return false;
 // Search useful nonnegative penalties, not claiming dual optimality.
 int lim=2*(max(alpha,beta)*w[1]+gamma*b2(w[1]))+H+1;
 for(int iter=0;iter<2;iter++){
  int l=0,h=lim;while(l<h){int k=(l+h)/2;if(lag(alpha,beta,gamma,k,b)<=lag(alpha,beta,gamma,k+1,b))h=k;else l=k+1;}a=l;
  if(lag(alpha,beta,gamma,a,b)<goal)return false;
  l=0;h=lim;while(l<h){int k=(l+h)/2;if(lag(alpha,beta,gamma,a,k)<=lag(alpha,beta,gamma,a,k+1))h=k;else l=k+1;}b=l;
  if(lag(alpha,beta,gamma,a,b)<goal)return false;
 }
 return true;
}
bool threshold24(const int *aa,const int *xx){
 if(!buildcurve())return false;
 reqA=loA-LA*T;reqX=loX-LX*T;reqS=H*Spre[r];
 for(int t=1;t<=Q;t++){
  loU[t]=loV[t]=0;
  for(int i=1;i<=r;i++){
   loU[t]+=max(aa[i],max(0,2*m-p)-LA)>=t;
   loV[t]+=max(xx[i],max(0,2*x-p)-LX)>=t;
  }
 }
 bool change=true;
 while(change){
  change=false;
  if(!bounds(loU,hiU,up,KA)||!bounds(loV,hiV,vp,KX))return false;
  for(int t=1;t<=H;t++){
   int q=H+1-t;
   int u=max(loU[t],curve[hiV[q]]),v=max(loV[q],curve[hiU[t]]);
   if(u>hiU[t]||v>hiV[q])return false;
   if(u>loU[t])loU[t]=u,change=true;if(v>loV[q])loV[q]=v,change=true;
  }
  for(int t=Q-1;t>=1;t--){if(loU[t]<loU[t+1])loU[t]=loU[t+1],change=true;if(loV[t]<loV[t+1])loV[t]=loV[t+1],change=true;}
 }
 ++pass5;
 envelope(loU,hiU,up,KA,upperA);envelope(loV,hiV,vp,KX,upperX);
 if(weighted(upperA,false)<reqA||weighted(upperX,false)<reqX||weighted(upperA,true)+weighted(upperX,true)<reqS)return false;
 ++pass6;
 if(!budgetPath())return false;
 ++pass7;
 if(!lagTest(1,0,0)||!lagTest(0,1,0)||!lagTest(1,1,0)||!lagTest(1,1,1))return false;
 ++pass8;return true;
}
