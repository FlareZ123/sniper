#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <set>
#include <tuple>
using namespace std;
using I=__int128_t; using L=int64_t;
constexpr L D=1024, E=745, M=125;
constexpr int N=5, A=10, B=10, C=5;
constexpr L g[8]={0,25,50,75,100,116,129,142};
constexpr I DEN=I(250)*D*D*D*D*D,TARGET=I(4497)*DEN;
using W=array<L,N>;
struct Box {W lo,hi; int depth=0;};
struct Dual{L r; int mode,act;};
array<int,A> pairm;array<int,B> trim;array<int,C> quadm;
array<array<int,3>,B> tp;array<array<int,6>,C> qp;array<array<int,4>,C> qt;
long long nodes=0,leaves=0,empties=0;int maxdepth=0;I maxbound=0;
void init(){int a=0,b=0,c=0;for(int m=0;m<(1<<N);m++){int k=__builtin_popcount(unsigned(m));if(k==2)pairm[a++]=m;if(k==3)trim[b++]=m;if(k==4)quadm[c++]=m;}assert(a==A&&b==B&&c==C);
 for(int q=0;q<B;q++){int j=0;for(int i=0;i<A;i++)if((pairm[i]&trim[q])==pairm[i])tp[q][j++]=i;assert(j==3);}
 for(int q=0;q<C;q++){int j=0;for(int i=0;i<A;i++)if((pairm[i]&quadm[q])==pairm[i])qp[q][j++]=i;assert(j==6);j=0;for(int i=0;i<B;i++)if((trim[i]&quadm[q])==trim[i])qt[q][j++]=i;assert(j==4);}}
L weightSum(const W&w,int m){L s=0;for(int j=0;j<N;j++)if(m>>j&1)s+=w[j];return s;}
I prod(const W&w,int m){I p=1;for(int j=0;j<N;j++)if(m>>j&1)p*=w[j];return p;}
L psum(const W&w){L s=0;for(int j=0;j<N;j++)for(int k=j+1;k<N;k++)s+=w[j]*w[k];return s;}
L wsum(const W&w){return weightSum(w,(1<<N)-1);}
struct Evaluator{
 array<L,A>P{},s{};array<I,B>T{};array<L,B>st{};array<I,C>Q{};array<L,C>sq{};I base=0;L X=0;
 explicit Evaluator(const W&w){L Y=0;for(int p=0;p<A;p++){P[p]=L(prod(w,pairm[p]));s[p]=weightSum(w,pairm[p]);Y+=P[p];}X=E*D*D-Y;
  I e3=0,e4=0;for(int q=0;q<B;q++){T[q]=prod(w,trim[q]);st[q]=weightSum(w,trim[q]);e3+=T[q];}for(int q=0;q<C;q++){Q[q]=prod(w,quadm[q]);sq[q]=weightSum(w,quadm[q]);e4+=Q[q];}
  base=250*I(D)*D*e3-30*I(D)*e4-750*prod(w,(1<<N)-1)+717*I(D)*D*D*X;
 }
 // Scaled residuals: R3 in units 1/(25 D^3), R4 in 1/(25 D^4).
 I val(Dual& a,bool propose=false)const{
  array<L,A>Z{};I bet=0,RT=0,RQ=0;array<I,B>R{};
  if(propose){a.mode=0;a.act=0;}
  for(int p=0;p<A;p++){L cost=a.r*s[p];if(propose&&P[p]<=cost)a.mode|=1<<p;Z[p]=(a.mode>>p&1)?P[p]:cost;
   L b=0;for(int d=1;d<=7;d++)b=max(b,g[d]*P[p]-25*cost*d);bet+=b;}
  for(int q=0;q<B;q++){
   L z=0;for(int p:tp[q])z+=Z[p];I r=25*I(D)*(z-a.r*st[q])-3*T[q];R[q]=r;if(propose&&r>=0)a.act|=1<<q;
   RT+=max({I(0),4*r,5*r-225*T[q],6*r-525*T[q],7*r-825*T[q]});
  }
  for(int q=0;q<C;q++){
   L z=0;for(int p:qp[q])z+=Z[p];I t=0,r3=0;for(int k:qt[q]){t+=T[k];if(a.act>>k&1)r3+=R[k];}
   I r=25*I(D)*D*(z-a.r*sq[q])-3*I(D)*t-75*Q[q]-D*r3;RQ+=max(I(0),r);
  }
  return base+250*I(a.r)*D*D*X+10*I(D)*D*D*bet+10*I(D)*D*RT+40*I(D)*RQ;
 }
};
bool tighten(Box&b){
 for(int it=0;it<3;it++){
  for(int j=N-2;j>=0;j--)b.lo[j]=max(b.lo[j],b.lo[j+1]);
  for(int j=1;j<N;j++)b.hi[j]=min(b.hi[j],b.hi[j-1]);
  for(int j=0;j<N;j++)if(b.lo[j]>b.hi[j])return false;
  L eL=psum(b.lo),eH=psum(b.hi),sL=wsum(b.lo),sH=wsum(b.hi);
  if(eL>E*D*D||eH+13*D*sH<E*D*D)return false;
  bool changed=false;
  for(int j=0;j<N;j++){
   L s=sL-b.lo[j],e=eL-b.lo[j]*s;
   if(s>0){L H=(E*D*D-e+s-1)/s;if(H<b.hi[j]){b.hi[j]=H;changed=true;}}
   if(b.lo[j]>b.hi[j])return false;
  }
  eH=psum(b.hi);sH=wsum(b.hi);if(eH+13*D*sH<E*D*D)return false;
  W hi=b.hi;
  for(int j=0;j<N;j++){
   L s=sH-hi[j],e=eH-hi[j]*s,num=E*D*D-e-13*D*s,den=s+13*D;
   if(num>0){L low=num/den;if(low>b.lo[j]){b.lo[j]=low;changed=true;}}
   if(b.lo[j]>b.hi[j])return false;
  }
  if(!changed)break;
 }
 return true;
}
vector<Dual> propose(const W&w){Evaluator f(w);vector<L>rs={0};
 for(int p=0;p<A;p++){L s=f.s[p];if(!s)continue;L n=f.P[p];for(int k:{25,16,13}){L v=n*k/(25*s);rs.push_back(v);rs.push_back(v+1);}}
 for(L r=D/4;r<=24*D;r+=D/4)rs.push_back(r);
 sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());vector<pair<I,Dual>>v;v.reserve(rs.size());
 for(L r:rs){Dual a{r,0,0};I fval=f.val(a,true);v.push_back({fval,a});}
 sort(v.begin(),v.end(),[](auto&a,auto&b){return tie(a.first,a.second.r,a.second.mode,a.second.act)<tie(b.first,b.second.r,b.second.mode,b.second.act);});vector<Dual>ans;for(size_t i=0;i<min(size_t(6),v.size());i++)ans.push_back(v[i].second);return ans;
}
I corner(const Box&b,Dual a){I mx=-(I(1)<<120);for(int bits=0;bits<(1<<N);bits++){W w;for(int j=0;j<N;j++)w[j]=(bits>>j&1)?b.hi[j]:b.lo[j];mx=max(mx,Evaluator(w).val(a));if(mx>=TARGET)return mx;}return mx;}
void profiles(){
 L actual_g[8]={0,-100000,-100000,-100000,-100000,-100000,-100000,-100000};constexpr int mine[8]={0,0,0,0,0,3,7,11};int ae[8]={0,1000,1000,1000,1000,1000,1000,1000};bool sharp_h=false;
 set<array<int,7>>profs;
 for(int code=0;code<5120;code++){int x=code;array<int,6>a;for(int j=0;j<5;j++){a[j]=x%4;x/=4;}a[5]=x;
  for(int defect=0;defect<2;defect++){
   if(defect&&(!a[0]||!a[5]))continue;
   if(!defect&&a[0]==3&&a[5]==4)continue;
   array<int,7>z{1,0,0,0,0,0,0};for(int s:a)for(int j=6;j>=1;j--)z[j]+=s*z[j-1];
   if(defect){array<int,5>q{1,0,0,0,0};for(int j=1;j<=4;j++)for(int k=4;k>=1;k--)q[k]+=a[j]*q[k-1];for(int j=2;j<=6;j++)z[j]-=q[j-2];}
   int r=6;while(r&&z[r]==0)r--;if(r<=4){profs.insert(z);assert(z[1]<=13);assert(250*z[2]-30*z[3]-750*z[4]<=717*z[1]);if(z[1])sharp_h|=(250*z[2]-30*z[3]-750*z[4]==717*z[1]);}
   if(r<=3){assert(z[1]<=10);L val=25*z[1]-3*z[2]-75*z[3];if(z[1]<=7)actual_g[z[1]]=max(actual_g[z[1]],val);else assert(val<=0);}
   if(r<=2){assert(z[1]<=7);ae[z[1]]=min(ae[z[1]],z[2]);}
   if(r<=1)assert(z[1]<=4);
  }
 }
 assert(sharp_h&&profs.size()==115);
 for(int d=0;d<=7;d++){assert(actual_g[d]==g[d]&&g[d]<=25*d);assert(ae[d]==mine[d]);}
 assert(I(717)*E*3*M*M*M+I(E)*E*375*M*M+I(E)*E*E*125<I(4497)*750*M*M*M);
 cout<<"PASS 115 core profiles; exact tail"<<endl;
}
string dec(I x){if(!x)return "0";assert(x>0);string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;}
int main(){init();profiles();W lo{},hi;hi.fill(M*D);vector<Box>todo{{lo,hi,0}};
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();nodes++;maxdepth=max(maxdepth,b.depth);
  if(!tighten(b)){empties++;continue;}
  W w;for(int j=0;j<N;j++)w[j]=(b.lo[j]+b.hi[j])/2;
  auto cand=propose(w);bool ok=false;for(auto a:cand){I ub=corner(b,a);if(ub<TARGET){ok=true;maxbound=max(maxbound,ub);break;}}
  if(ok)leaves++;else{int j=0;for(int k=1;k<N;k++)if(b.hi[k]-b.lo[k]>b.hi[j]-b.lo[j])j=k;
   if(b.hi[j]-b.lo[j]<=1){cerr<<"UNRESOLVED ";for(int k=0;k<N;k++)cerr<<b.lo[k]<<":"<<b.hi[k]<<" ";cerr<<" nodes "<<nodes<<"\n";return 1;}
   Box l=b,r=b;l.depth=r.depth=b.depth+1;L mid=(b.lo[j]+b.hi[j])/2;l.hi[j]=mid;r.lo[j]=mid;todo.push_back(r);todo.push_back(l);
  }
  if(nodes%100000==0)cerr<<"progress "<<nodes<<" leaves "<<leaves<<" pending "<<todo.size()<<"\n";
 }
 cout<<"PASS nodes "<<nodes<<" leaves "<<leaves<<" empties "<<empties<<" maxdepth "<<maxdepth<<" maxbound "<<dec(maxbound)<<"/"<<dec(DEN)<<"\n";
}
