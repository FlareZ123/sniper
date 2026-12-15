// A16: lower-area all-near cover with a target-deficit slab, exact outer polygon,
// and heterogeneous Bregman/weighted-cycle positive-definiteness certificates.
#define main a16_old_main
#include "AreaWideMore16.cpp"
#undef main
#include "SwitchPolygon16.hpp"
#include <memory>
namespace lower16 {
constexpr double KA=95./256, KB2=109./256; // target area [1/30,9/100]
constexpr int G=M;
array<int,8> near{};
struct Bin{
 I k,q;array<I,G+1> T,V,Vp,H;
 array<double,G+1> breg;
};
array<unique_ptr<Bin>,G> bins;
// h=-(k/2)t*T(t). h'' decreases: d log(h'')/d log t
// = -1+2kT-2k^2(1-T^2)/(1+2kT)<0, 0<k<1/2.
Bin& getbin(int j){
 ck(j>0&&j<G-1,"mean bin range");if(bins[j])return *bins[j];
 auto p=make_unique<Bin>();I kl=kroot(double(j)/G),ku=kroot(double(j+1)/G);p->k=I(kl.l,ku.h);p->q=I(.25)-sq(p->k);
 p->T[0]=1;p->V[0]=0;p->Vp[0]=0;p->H[0]=0;
 for(int x=1;x<=G;x++){
  I t(double(x)/G);TV w=x==G?TV{I(0),I(1),I(.5)}:tvlog(p->k,t,logs[x]);
  p->T[x]=w.T;p->V[x]=w.V;p->Vp[x]=w.Vp;
  p->H[x]=sq(p->k)*nn(I(1)-sq(w.T))*(I(1)+I(2)*p->k*w.T)/(I(2)*t);
 }
 // h-Bregman coefficient B_h(t,m)/(t-m)^2 decreases in each t,m.
 // At t=0 its exact limit is k^2(1-T(m)^2)/(2m).
 p->breg[0]=(sq(p->k)*nn(I(1)-sq(p->T[j]))/(I(2)*I(double(j)/G))).h;
 for(int x=1;x<=G;x++){
  I s(0);
  for(int z=0;z<16;z++){
   int v=x<j?z+1:z;int point=(j*(16-v)+x*v)/16;
   ck(point>0,"positive quadrature point");s=s+I(p->H[point].h)*I(double(31-2*z)/512);
  }
  p->breg[x]=s.h;
 }
 bins[j]=move(p);return *bins[j];
}
// Check positive definiteness on sum x_i=0, using the substitution x7=-sum x0..x6.
bool pd(const array<double,8>& w,const array<double,8>& h){
 auto val=[&](int i,int j)->I{if(i==j)return I(w[(i+7)%8])+I(w[i])-I(h[i]);if(j==(i+1)%8)return -I(w[i]);if(i==(j+1)%8)return -I(w[j]);return I(0);};
 I a[7][7];for(int i=0;i<7;i++)for(int j=0;j<7;j++)a[i][j]=val(i,j)-val(i,7)-val(7,j)+val(7,7);
 // Cheap numerical rejection, never used to certify a leaf.
 double b[7][7];for(int i=0;i<7;i++)for(int j=0;j<7;j++)b[i][j]=(a[i][j].l+a[i][j].h)/2;
 for(int i=0;i<7;i++){if(!(b[i][i]>1e-10))return false;for(int j=i+1;j<7;j++)for(int k=j;k<7;k++){b[j][k]-=b[i][j]*b[i][k]/b[i][i];b[k][j]=b[j][k];}}
 // Certified interval LDL Schur complements.
 for(int i=0;i<7;i++){
  if(a[i][i].l<=0)return false;
  for(int j=i+1;j<7;j++)for(int k=j;k<7;k++){a[j][k]=a[j][k]-a[i][j]*a[i][k]/a[i][i];a[k][j]=a[j][k];}
 }
 return true;
}
bool genbox(const Box& box,int ml,int mu){
 int jl=ml/8,ju=(mu+7)/8;if(ju==jl)++ju;
 if(jl<320||ju>=G||ju-jl>12)return false;
 for(int j=jl;j<ju;j++){
  // Intersect with this bin's mean constraint; empty bin can be skipped.
  array<int,8> l,u;bool empty=false;
  for(int i=0;i<8;i++){l[i]=max(box.l[i],8*j-(mu-box.u[i]));u[i]=min(box.u[i],8*(j+1)-(ml-box.l[i]));if(l[i]>u[i])empty=true;}
  if(empty)continue;
  Bin& p=getbin(j);array<double,8> w{},h{};
  for(int i=0;i<8;i++){
   h[i]=(p.q/I(4)+sq(p.q)*I(double(u[i]+2*(j+1))/G)/I(6)+I(p.breg[l[i]])).h;
   int v=(i+1)%8;double L=double(u[i]+u[v])/G;
   if(i%2==0){if(L>0)w[i]=max(0.,((I(2)*p.q+sq(p.q)*I(L)+I(1)/I(L))/I(8)).l);}
   else if(L>0&&(l[i]<G||l[v]<G)){
    I den=I(2)*(p.T[l[i]]+p.T[l[v]]);if(den.h<=0)continue;
    int U=max(u[i],u[v]),V=min(u[i],u[v]);double sec=p.Vp[U].l;
    if(U>V)sec=max(sec,((p.V[U]-p.V[V])/I(double(U-V)/G)).l);
    w[i]=max(0.,(p.k*sq(I(max(0.,sec)))/I(den.h)).l);
   }
  }
  if(!pd(w,h))return false;
 }
 return true;
}
vector<Param> p2;vector<pair<int,int>> bands;
long long nnodes=0,npr=0,nloc=0,ngen=0,ngeo=0,nempty=0;int maxd=0;double worst2=-INFINITY;
void settarget(Param& p,DP lo,DP hi){double k=p.k.l;if(k<KA)p.target=(lo.P-p.la*lo.D).l;else if(k>KB2)p.target=(hi.P-p.la*hi.D).l;else p.target=(I(8)*fval(p.k,troot(k))).l;}
bool solve(Box b,int depth,int prev){
 ++nnodes;maxd=max(maxd,depth);ck(nnodes<60000000,"lower-area node limit");
 if(nnodes%1000000==0){fprintf(stderr,"all-near progress nodes=%lld pr=%lld loc=%lld gen=%lld geo=%lld\n",nnodes,npr,nloc,ngen,ngeo);fflush(stderr);}
 for(int i=1;i<8;i++){b.u[i]=min(b.u[i],b.u[0]);b.l[0]=max(b.l[0],b.l[i]);if(b.u[i]<b.l[i]){++nempty;return true;}}
 if(b.l[0]>b.u[0]){++nempty;return true;}
 int L=*min_element(b.l.begin(),b.l.end()),U=*max_element(b.u.begin(),b.u.end());
 for(auto [l,u]:bands)if(L>=l&&U<=u){++nloc;return true;}
 int ml=0,mu=0;for(int i=0;i<8;i++){ml+=b.l[i];mu+=b.u[i];}
 if(mu<=16){++nloc;return true;}
 if(switchpoly16::prune(b.l,b.u,near,G,1,30)){++ngeo;return true;}
 if(U-L<=180&&genbox(b,ml,mu)){++ngen;return true;}
 auto key=[](double m){return m<1./64?max(0,min(63,int(m*4096))):64+max(0,min(KN-1,int(m*KN)));};
 int ids[6]={prev,key((ml+mu)/(16.*G)),key(ml/(8.*G)),key(mu/(8.*G)),int(p2.size())-2,int(p2.size())-1};
 double best=INFINITY;int besti=prev;
 for(int i=0;i<6;i++){
  bool dup=false;for(int j=0;j<i;j++)if(ids[i]==ids[j])dup=true;if(dup)continue;
  double z=bound(b,p2[ids[i]]);if(z<best){best=z;besti=ids[i];}
  if(z<0){++npr;worst2=max(worst2,z);return true;}
 }
 int j=-1,width=0;for(int i=0;i<8;i++)if(b.u[i]-b.l[i]>width){width=b.u[i]-b.l[i];j=i;}
 if(j<0||width<=1){fprintf(stderr,"unproved lower depth=%d upper=%.17g nodes=%lld\n",depth,best,nnodes);for(int i=0;i<8;i++)fprintf(stderr,"[%d,%d] ",b.l[i],b.u[i]);fprintf(stderr,"\n");return false;}
 int m=(b.l[j]+b.u[j])/2;Box a=b,c=b;a.u[j]=m;c.l[j]=m;return solve(a,depth+1,besti)&&solve(c,depth+1,besti);
}
int run(){
 ck(fegetround()==FE_TONEAREST,"round-to-nearest required");DP lo=area(KA),hi=area(KB2);
 printf("deficit lower=[%.17g,%.17g] upper=[%.17g,%.17g]\n",lo.D.l,lo.D.h,hi.D.l,hi.D.h);
 ck(lo.D.h<(I(91)/I(100)).l&&hi.D.l>(I(29)/I(30)).h,"slab endpoints");
 vector<pair<int,int>> cand={{1,4},{2,8},{4,16},{8,32},{16,48},{32,80},{48,112},{64,128},{96,160}};
 for(int l=112;l<400;l+=16)cand.push_back({l,l+40});for(int l=400;l<560;l+=10)cand.push_back({l,l+28});
 for(int l=560;l<664;l+=6)cand.push_back({l,l+20});for(int l=664;l<740;l+=4)cand.push_back({l,l+12});
 for(int l=740;l<820;l+=2)cand.push_back({l,l+6});for(int l=820;l<850;l+=1)cand.push_back({l,l+4});
 for(auto [l,u]:cand){double mar;if(band(l,u,mar))bands.push_back({l,u});}
 printf("certified local bands=%zu\n",bands.size());fflush(stdout);
 for(int j=1;j<=G;j++)logs[j]=logI(I(double(j)/G));
 p2.reserve(KN+66);for(int j=0;j<64;j++){p2.push_back(param((j+.5)/4096,hi));settarget(p2.back(),lo,hi);}for(int j=0;j<KN;j++){p2.push_back(param((j+.5)/KN,hi));settarget(p2.back(),lo,hi);}
 p2.push_back(param(troot(KA).l,hi));settarget(p2.back(),lo,hi);p2.push_back(param(troot(KB2).l,hi));settarget(p2.back(),lo,hi);
 puts("parameter targets complete");fflush(stdout);
 Box root;root.l.fill(0);root.u.fill(G);ck(solve(root,0,int(p2.size())-2),"incomplete lower-area cover");
 ck(nnodes==2*(npr+nloc+ngen+ngeo+nempty)-1,"tree count");
 printf("nodes=%lld strict=%lld local=%lld gen=%lld geo=%lld empty=%lld maxdepth=%d worst=%.17g\n",nnodes,npr,nloc,ngen,ngeo,nempty,maxd,worst2);
 puts("PASS all-near area in [1/30,9/100]");return 0;
}
}
int main(){try{return lower16::run();}catch(const exception&e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
