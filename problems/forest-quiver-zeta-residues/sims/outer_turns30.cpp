// Arbitrary orientations on small-mass exterior terminal paths.
// Exact interval generating-function recurrence and product certificate.
#include "ring30.hpp"
using U64=uint64_t;
bool zero(const V&v){return std::all_of(v.begin(),v.end(),[](const Z&z){return z==0;});}
V plus(Ring&r,const V&a,const V&b){V c(r.D);for(int i=0;i<r.D;i++)c[i]=normmod(a[i]+b[i],r.r.N);return c;}
void addto(Ring&r,V&a,const V&b){for(int i=0;i<r.D;i++){a[i]+=b[i];if(a[i]>=r.r.N)a[i]-=r.r.N;}}
struct Path{
 Ring&r;int n;std::vector<int>dir,ex,pref;std::vector<std::vector<V>> T,Zer;
 // n internal vertices, terminal leaf is at index n. dir[i]=1 iff i -> i+1.
 // External boundary points into vertex 0; final edge to leaf is forward.
 Path(Ring&r,const std::vector<int>&mass,const std::vector<int>&d):r(r),n(mass.size()),dir(d),ex(n+1),pref(n+2),T(n+1,std::vector<V>(n+1)),Zer(n+1,std::vector<V>(n+1)){
  assert((int)dir.size()==n&&dir.back()==1);for(int i=0;i<n;i++){int out=(i>0&&dir[i-1]==0)+(dir[i]==1);ex[i]=-mass[i]-M*(1-out);pref[i+1]=pref[i]+ex[i];}
  // Compute all internal interval series, then the right-end-zero series
  // for intervals ending at the terminal leaf. These latter do not depend on w.
  for(int len=1;len<=n;len++)for(int l=0;l+len<=n;l++){int j=l+len-1;Zer[l][j]=endzero(l,j);T[l][j]=positive(l,j);}
  for(int l=0;l<=n;l++)Zer[l][n]=endzero(l,n);
 }
 V endzero(int l,int j){
  // Partition by previous zero. Initial positive prefix has no left boundary.
  if(l==j)return r.one;
  V z(r.D);if(dir[j-1])z=T[l][j-1];
  for(int i=l;i<j;i++){
   if(i+1==j)addto(r,z,Zer[l][i]);
   else if(dir[i]==0&&dir[j-1]==1)addto(r,z,r.product(Zer[l][i],T[i+1][j-1]));
  }return z;
 }
 V nonpositive(int l,int j){
  // Series over assignments with at least one zero, partition by last zero.
  V z=Zer[l][j];for(int i=l;i<j;i++)if(dir[i]==0)addto(r,z,r.product(Zer[l][i],T[i+1][j]));return z;
 }
 V positive(int l,int j){
  int e=pref[j+1]-pref[l];assert(mod(e,r.r.K)!=0);V g=r.product(nonpositive(l,j),r.inverse(e));return r.product(g,r.X[mod(e,r.r.K)]);
 }
 V leaf(int w){
  ex[n]=-M-w;pref[n+1]=pref[n]+ex[n];for(int l=n;l>=0;l--)T[l][n]=positive(l,n);
  // T(0,n)=z_full G(0,n); z_full is a unit. For nonvanishing it is enough to use T.
  return T[0][n];
 }
};
// Direct small-poset reference recurrence by enumerating every nonempty proper
// order ideal. Used only in optional self-test, not in the main certificate.
V direct(Ring&r,const std::vector<int>&mass,const std::vector<int>&dir,int w){
 int n=mass.size()+1;assert(n<=12);std::vector<int>ex(n);for(int i=0;i<n-1;i++){int out=(i>0&&dir[i-1]==0)+(dir[i]==1);ex[i]=-mass[i]-M*(1-out);}ex[n-1]=-M-w;
 std::vector<V>g(1<<n,r.one);for(int mask=1;mask<(1<<n);mask++){
  int e=0;for(int i=0;i<n;i++)if(mask>>i&1)e+=ex[i];V v=r.one;
  for(int sub=(mask-1)&mask;sub;sub=(sub-1)&mask){bool ideal=true;for(int i=0;i<n-1;i++)if((mask>>i&3)==3){int a=dir[i]?i:i+1,b=dir[i]?i+1:i;if((sub>>b&1)&&!(sub>>a&1)){ideal=false;break;}}if(!ideal)continue;int ee=0;for(int i=0;i<n;i++)if(sub>>i&1)ee+=ex[i];addto(r,v,r.product(r.X[mod(ee,r.r.K)],g[sub]));}
  // Disconnected submasks can have zero total exponent; factor into intervals
  // instead of dividing by their total binomial in that case (or in all cases).
  bool contiguous=true;int lo=0,hi=n-1;while(!(mask>>lo&1))lo++;while(!(mask>>hi&1))hi--;for(int i=lo;i<=hi;i++)if(!(mask>>i&1))contiguous=false;
  if(contiguous)g[mask]=r.product(v,r.inverse(e));else{V p=r.one;for(int i=lo;i<=hi;){if(!(mask>>i&1)){i++;continue;}int j=i;while(j<=hi&&(mask>>j&1))j++;p=r.product(p,g[((1<<j)-1)^((1<<i)-1)]);i=j;}g[mask]=p;}
 }
 int e=0;for(int z:ex)e+=z;return r.product(g.back(),r.X[mod(e,r.r.K)]);
}
void scan(int W,int cap,bool check){
 Ring r(W);int L=std::min(cap,W);std::vector<V>all(L+1,r.one);std::vector<std::vector<V>>per(L+1,std::vector<V>(122,r.one));std::vector<U64>count(L+1);U64 checks=0;
 for(int a=1;a<=L;a++){
  // Choose each of the a-1 gaps between unit masses: no cut, forward cut,
  // or reverse cut. This enumerates all positive weighted oriented paths once.
  std::vector<int>mass{1},dir;U64 shapes=0;
  auto go=[&](auto&&self,int left)->void{
   if(!left){dir.push_back(1);Path p(r,mass,dir);shapes++;for(int w=1;w<=121;w++)if(w!=120){V v=p.leaf(w);if(check&&w==17&&a<=5){assert(v==direct(r,mass,dir,w));checks++;}per[a][w]=r.product(per[a][w],v);count[a]++;}dir.pop_back();return;}
   mass.back()++;self(self,left-1);mass.back()--;
   for(int d:{0,1}){dir.push_back(d);mass.push_back(1);self(self,left-1);mass.pop_back();dir.pop_back();}
  };go(go,a-1);U64 expect=1;for(int i=1;i<a;i++)expect*=3;assert(shapes==expect&&count[a]==120*expect);
  for(int w=1;w<=121;w++)if(w!=120)all[a]=r.product(all[a],per[a][w]);
 }
 U64 total=0,passed=0,refined=0,weighted=0,failed=0;std::vector<int>parts;
 auto test=[&](){total++;V p=r.one;for(int a:parts)p=r.product(p,all[a]);if(!zero(p)){passed++;return;}
  refined++;std::vector<int>ws;bool bad=false;auto go=[&](auto&&self,int i,int maxs,int lights,int sum,const V&P)->void{
   if(bad)return;if(i==(int)parts.size()){if(lights==3?sum!=121:sum>121-(3-lights))return;weighted++;if(zero(P)){bad=true;std::cout<<"H "<<W<<' '<<parts.size();for(int a:parts)std::cout<<' '<<a;for(int w:ws)std::cout<<' '<<w;std::cout<<'\n';}return;}
   int lo=i&&parts[i]==parts[i-1]?ws.back():1;for(int w=lo;w<=121;w++)if(w!=120){int nm=maxs+(w==121),nl=lights+(w!=121),ns=sum+(w!=121?w:0);if(nm>2||nl>3||ns>121-(3-nl))continue;ws.push_back(w);V q=r.product(P,per[parts[i]][w]);self(self,i+1,nm,nl,ns,q);ws.pop_back();}
  };go(go,0,0,0,0,r.one);if(bad)failed++;else passed++;
 };
 auto partitions=[&](auto&&self,int rem,int lo)->void{if(!rem){test();return;}if(parts.size()==5)return;for(int a=lo;a<=std::min(L,rem);a++){if(rem-a>int(4-parts.size())*L)continue;parts.push_back(a);self(self,rem-a,a);parts.pop_back();}};partitions(partitions,W,1);
 U64 profiles=0;for(int a=1;a<=L;a++)profiles+=count[a];assert(passed+failed==total);std::cout<<"D "<<W<<' '<<cap<<' '<<r.D<<' '<<profiles<<' '<<total<<' '<<passed<<' '<<refined<<' '<<weighted<<' '<<failed<<' '<<checks<<'\n'<<std::flush;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):30,cap=argc>3?atoi(argv[3]):6;bool check=argc>4;assert(cap>=1&&cap<=12&&hi<=5*cap);for(int W=lo;W<=hi;W++)scan(W,cap,check);}
