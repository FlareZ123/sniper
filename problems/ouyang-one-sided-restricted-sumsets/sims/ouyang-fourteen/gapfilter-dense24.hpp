// Exact modular gap filter. Requires N, p, b[], inv[], cls().
int costf(int w){if(!w)return 0;int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
constexpr int GB=N*(2*N-4);
int lowsA[N][P],lowsX[N][P];
// Lower convex hull of (g,F(g)), allowing fractional gap frequencies.
bool hullReject(const int*F,int gmax,int G,int k){
 if(G>gmax*k)return true;
 int h[257],nh=0;
 for(int g=0;g<=gmax;g++){
  while(nh>=2&&(long long)(F[h[nh-1]]-F[h[nh-2]])*(g-h[nh-1])>=(long long)(F[g]-F[h[nh-1]])*(h[nh-1]-h[nh-2]))--nh;
  h[nh++]=g;
 }
 for(int j=1;j<nh;j++)if(h[j]*k>=G){int a=h[j-1],z=h[j];return (long long)(z*k-G)*F[a]+(long long)(G-a*k)*F[z]>(long long)GB*(z-a);}
 return false;
}
bool gapDP(const int*F,int gmax,int G,int k){
 if(G==0)return false;if(k<=0||gmax*k<G)return true;
 gmax=min(gmax,G);if(hullReject(F,gmax,G,k))return true;
 int dp[P],ndp[P];fill(dp,dp+G+1,GB+1);dp[0]=0;
 for(int i=0;i<k;i++){
  copy(dp,dp+G+1,ndp);
  for(int s=0;s<=G;s++)if(dp[s]<=GB){for(int g=1;g<=gmax&&s+g<=G;g++)if(dp[s]+F[g]<ndp[s+g])ndp[s+g]=dp[s]+F[g];}
  copy(ndp,ndp+G+1,dp);
  if(dp[G]<=GB)return false;
 }
 return true;
}
// All directions of F_p up to sign. Return bitmask of m in 15..23
// NOT excluded by these necessary gap conditions.
int gapfilter(const int*cnt,int live){
 int directions[P];iota(directions,directions+p/2,1);
 sort(directions,directions+p/2,[&](int a,int b){return cnt[a]>cnt[b];});
 for(int di=0;di<p/2&&live;di++){
  int e=directions[di],z[N];for(int i=0;i<N;i++)z[i]=b[i]*inv[e]%p;sort(z,z+N);
  int big=p+z[0]-z[N-1];for(int i=1;i<N;i++)big=max(big,z[i]-z[i-1]);int span=p-big;
  int Z[P]={},F[P]={},trip[P]={};
  // Ordered endpoints at separation delta count intermediate B points.
  for(int i=0;i<N;i++)for(int j=1;j<N;j++){
   int delta=z[(i+j)%N]-z[i];if(delta<0)delta+=p;++Z[delta];trip[delta-1]+=j-1;
  }
  int pre=0;for(int g=1;g<span;g++){pre+=Z[g];F[g]=2*pre-trip[g];assert(F[g]>=0);}
  for(int m=N;m<=2*N-4;m++)if(live>>(m-N)&1){
   int c=p-m-N+4,x=m+N-4;
   int ka=cnt[e]?N-2-max(costf(cnt[e]),lowsA[m-N][e]):p,kx=cnt[e]?N-2-max(costf(cnt[e]),lowsX[m-N][e]):p;
   if(gapDP(F,span-1,p-m,min(m,ka))||gapDP(F,span-1,x,min(c,kx)))live&=~(1<<(m-N));
  }
 }
 return live;
}
