// Exact maximal-prefix chain bound for all mark graphs.
uint64_t chained=0;I minchain=LLONG_MAX;
unsigned chain_test(const Lat&lat,const V&target,const V&L,unsigned todo){
  const int fact[5]={1,1,2,6,24};int choose[5]={};for(int t=1;t<=h;t++)choose[t]=fact[h]/(fact[t]*fact[h-t]);
  bool need[5]={};for(int p=0;p<(int)marks.size();p++)if(todo>>p&1)for(int j=1;j<=h;j++){
    int n=marks[p].total[j-1]*fact[j]*fact[h-j]-(j<h?marks[p].total[j]*fact[j+1]*fact[h-j-1]:0);assert(n>=0);need[j]|=n>0;}
  vector<I>w[5];size_t n=lat.pt.size();for(int t=1;t<=h;t++){w[t].resize(n,BAD);V D{};for(int j=0;j<4;j++)D[j]=dot(L,X[t+j]);for(size_t i=0;i<n;i++){auto&s=lat.pt[i];if(s.a+t<=q&&max({s.a,s.b,s.k})+t<=12)w[t][i]=choose[t]*dot(D,add(s.v,sub(add(Y[s.a],Y[s.b]),one)));}}
  I upper[5]={};for(int j=1;j<=h;j++)if(need[j]){vector<I>f=w[j];for(int t=j-1;t>=1;t--){down(f,lat.dim);for(size_t i=0;i<n;i++)f[i]=w[t][i]!=BAD&&f[i]!=BAD?w[t][i]+f[i]:BAD;}upper[j]=*max_element(f.begin(),f.end());assert(upper[j]!=BAD);}
  for(int p=0;p<(int)marks.size();p++)if(todo>>p&1){I u=0;for(int j=1;j<=h;j++){int count=marks[p].total[j-1]*fact[j]*fact[h-j]-(j<h?marks[p].total[j]*fact[j+1]*fact[h-j-1]:0);u+=count*upper[j];}I gap=fact[h]*dot(L,target)-u;if(gap>0){todo^=1u<<p;minchain=min(minchain,gap);}}return todo;
}
