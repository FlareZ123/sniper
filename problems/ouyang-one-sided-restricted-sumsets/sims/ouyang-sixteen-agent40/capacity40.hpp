// Additional necessary tests for n=16, p>251. Requires threshold24 globals.
int ca0[32], need40[32], diag40[32], aa40[32], xx40[32];
bool nest40[32][32];
long long pass9,pass10,pass11;
int vmax40(int v){return v-1-((v>=10||(v==w[1]&&v>=8))?1:0);}
int vmin40(int v){return max(0,2*v-N);}
int deg40(int v){return v-1+(v>=10||(v==w[1]&&v>=8));}
int poll40(int t,int a){int k=min(a,max(0,t-1));return k*t-k*(k+1)/2;}
int edge40(int v,int h,int t){
 return min({v-1,h-1,(h+max(0,t-1))/2,(v+max(0,vmax40(h)-1))/2});
}
bool prepare40(){
 assert(N==16&&p>251);
 bool used[32]={};for(int i=1;i<=r;i++)used[w[i]]=true;
 fill(ca,ca+r+1,0);fill(ca0,ca0+r+1,0);
 fill(need40,need40+32,r+1);
 diag40[0]=0;
 for(int i=1;i<=r;i++)diag40[i]=diag40[i-1]+vmin40(w[i]);
 for(int v=1;v<=w[1];v++)if(used[v]){
  int s=b2(v),t=vmax40(v),sum=0,sum0=0;
  if(t<vmin40(v))return false;
  for(int a=0;a<=r;a++){
   if(a){sum+=edge40(v,w[a],t);sum0+=edge40(v,w[a],0);}
   if(a<deg40(v))continue;
   if(s<=sum && 2*s<=Wpre[a]+poll40(t,a)){
    ca[a]=max(ca[a],v);need40[v]=min(need40[v],a);
   }
   if(vmin40(v)==0&&s<=sum0&&2*s<=Wpre[a])ca0[a]=max(ca0[a],v);
  }
  if(need40[v]>r)return false;
 }
 for(int k=0;k<=r;k++)for(int l=0;l<=r;l++){
  nest40[k][l]=k>=l &&
    (k==l||w[l+1]<=ca[k]) &&
    (k==r||w[k+1]<=ca0[l]) &&
    Spre[r]-Spre[k]<=Spre[l]-diag40[l];
 }
 ++pass9;
 return true;
}
constexpr int QT40=2*(N-3);
int LT40[32],UT40[32],PT40[32];
bool boundsT40(){
 int L[32]={},P[32]={},S[32]={};
 int K=KA+KX;
 for(int i=1;i<=r;i++){
  for(int t=1;t<=QT40;t++)L[i]+=LT40[t]>=i;
  P[i]=P[i-1]+L[i];S[i]=min(K,PT40[i])-P[i];if(S[i]<0)return false;
 }
 for(int i=r-1;i>=1;i--)S[i]=min(S[i],S[i+1]);
 for(int t=1;t<=QT40;t++){
  int k0=LT40[t],k=k0;
  for(int j=k0+1;j<=r;j++){
   if(t*(j-k0)-P[j]+P[k0]>S[j])break;
   k=j;
  }
  UT40[t]=k;
 }
 return true;
}
bool objT40(int a,int b){
 int K=KA+KX,goal=a*(reqA+reqX)+b*reqS;
 int val[32];for(int i=0;i<=r;i++)val[i]=a*Wpre[i]+b*Spre[i];
 vector<vector<int>> opts;
 for(int t=1;t<=H;t++){
  int q=2*H+1-t;vector<int> opt(2*r+1,-INF);
  for(int k=LT40[t];k<=UT40[t];k++)for(int l=LT40[q];l<=min(k,UT40[q]);l++)
   if(nest40[k][l])opt[k+l]=max(opt[k+l],val[k]+val[l]);
  opts.push_back(move(opt));
 }
 for(int t=2*H+1;t<=QT40;t++){
  vector<int> opt(r+1,-INF);for(int k=LT40[t];k<=UT40[t];k++)opt[k]=val[k];
  opts.push_back(move(opt));
 }
 // Fast rigorous integer dual bound; exact relaxed DP if it survives.
 auto lag=[&](int mu){
  int value=mu*K;
  for(auto &op:opts){int best=-INF;
   for(int j=0;j<(int)op.size();j++)if(op[j]>-INF)best=max(best,op[j]-mu*j);
   if(best==-INF)return -INF;
   value+=best;
  }return value;
 };
 int l=0,h=2*(a*w[1]+b*b2(w[1]))+1;
 while(l<h){int k=(l+h)/2;if(lag(k)<=lag(k+1))h=k;else l=k+1;}
 if(lag(l)<goal)return false;
 vector<int> dp(K+1,-INF),ndp(K+1);dp[0]=0;
 for(auto &op:opts){
  fill(ndp.begin(),ndp.end(),-INF);
  for(int j=0;j<(int)op.size()&&j<=K;j++)if(op[j]>-INF)
   for(int k=0;k+j<=K;k++)if(dp[k]>-INF)ndp[k+j]=max(ndp[k+j],dp[k]+op[j]);
  dp.swap(ndp);
 }
 return *max_element(dp.begin(),dp.end())>=goal;
}
bool thresholdT40(){
 int K=KA+KX;for(int j=1;j<=r;j++)PT40[j]=up[j]+vp[j];
 for(int t=1;t<=QT40;t++){
  int a=0,b=0;
  for(int j=1;j<=r;j++){a+=aa40[j]+xx40[j]>=t;b+=t<=H&&2*w[j]>N;}
  LT40[t]=max(a,b);
 }
 bool change=true;
 while(change){
  change=false;
  if(!boundsT40())return false;
  for(int t=1;t<=H;t++){
   int q=2*H+1-t,mk=r+1,ml=r+1;
   for(int k=LT40[t];k<=UT40[t];k++)for(int l=LT40[q];l<=min(k,UT40[q]);l++)if(nest40[k][l]){
    mk=min(mk,k);ml=min(ml,l);
   }
   if(mk>r)return false;
   if(mk>LT40[t])LT40[t]=mk,change=true;
   if(ml>LT40[q])LT40[q]=ml,change=true;
  }
  for(int t=QT40-1;t>=1;t--)if(LT40[t]<LT40[t+1])LT40[t]=LT40[t+1],change=true;
 }
 int sum=0;
 for(int t=1;t<=H;t++){
  int q=2*H+1-t,best=2*r+1;
  for(int k=LT40[t];k<=UT40[t];k++)for(int l=LT40[q];l<=min(k,UT40[q]);l++)
   if(nest40[k][l])best=min(best,k+l);
  if(best>2*r)return false;
  sum+=best;
 }
 for(int t=2*H+1;t<=QT40;t++)sum+=LT40[t];
 if(sum>K)return false;
 ++pass10;
 if(!objT40(1,0)||!objT40(0,1)||!objT40(1,1)||!objT40(2,1)||!objT40(1,2))return false;
 ++pass11;return true;
}
