// Recursive two-sided shifted-shadow relaxation. Exact integer lower bounds.
constexpr int QMAX=100, LMAX=100, SINF=30000;
using SmallFace=array<int16_t,MAXN+1>;
struct ShadowTable {
 int qmax=0,lmax=0;vector<SmallFace> data;
 SmallFace& at(int q,int l){return data[q*(lmax+1)+l];}
 const SmallFace& at(int q,int l)const{return data[q*(lmax+1)+l];}
 int get(int q,int l,int z)const{if(q<0||q>qmax||l<0)return SINF;return at(q,min(l,lmax))[z];}
};
ShadowTable sh[MAXN+1][MAXN+1];
void init_shadows(){
 for(int a=0;a<=m;a++)for(int k=0;k<=a;k++){
  auto& tab=sh[a][k];tab.qmax=min(QMAX,bin(a,k));tab.lmax=min(LMAX,bin(a,k-1));
  tab.data.resize((tab.qmax+1)*(tab.lmax+1));for(auto& u:tab.data)u.fill(SINF);
  for(int l=0;l<=tab.lmax;l++)tab.at(0,l).fill(0);
  if(k==0||k==a||k==1){
   for(int q=1;q<=tab.qmax;q++)for(int l=0;l<=tab.lmax;l++){
    int req=k==0?0:(k==1?1:k);if(l<req)continue;
    auto& out=tab.at(q,l);out.fill(0);
    for(int z=k;z<=a;z++)out[z]=bin(a,z)-bin(a-q,z);
    if(k==0)for(int z=0;z<=a;z++)out[z]=bin(a,z);
    if(k==a&&k>0)out[k]=1;
   }
   continue;
  }
  auto& t0=sh[a-1][k];auto& t1=sh[a-1][k-1];
  for(int q=1;q<=tab.qmax;q++)for(int x=0;x<=min(q,t1.qmax);x++){
   int y=q-x;if(y>t0.qmax)continue;
   // Find smallest lower-shadow cap of H1 for which upper k-shadow can fit H0.
   int low=0,high=t1.lmax+1;
   while(low<high){int mid=(low+high)/2;if(t1.get(x,mid,k)<=y)high=mid;else low=mid+1;}
   if(low>t1.lmax)continue;
   for(int l=low;l<=tab.lmax;l++){
    int l0=l-low;if(t0.get(y,l0,k)==SINF)continue;
    auto& out=tab.at(q,l);out[k]=q;
    for(int z=k+1;z<=a;z++){
      int v=(z<a?t0.get(y,l0,z):0)+t0.get(y,l0,z-1);
      out[z]=min<int>(out[z],v);
    }
   }
  }
  // Ordinary KK remains valid, and monotonicity in l can be used by next layer.
  for(int q=1;q<=tab.qmax;q++)for(int l=0;l<=tab.lmax;l++)if(tab.at(q,l)[k]!=SINF){
   for(int z=k;z<=a;z++)tab.at(q,l)[z]=max<int>(tab.at(q,l)[z],kk(a-k,q,z-k));
  }
  for(int q=0;q<=tab.qmax;q++)for(int l=1;l<=tab.lmax;l++)for(int z=k;z<=a;z++)assert(tab.at(q,l)[z]<=tab.at(q,l-1)[z]);
 }
}
