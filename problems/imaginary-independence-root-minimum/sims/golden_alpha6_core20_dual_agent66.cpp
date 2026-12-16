#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <set>
#include <tuple>
#include <numeric>
using namespace std;
using I=__int128_t; using L=int64_t;
#ifndef GRID
#define GRID 2048
#endif
#ifndef SCALE
#define SCALE 1000
#endif
constexpr L D=GRID,M=200,K=SCALE,MU=3*K; L LAM=250,E=0,H=0,CAP=0,QUAD=0;
array<L,21> g{},mine{}; vector<pair<L,L>> gslope; vector<int> gd,md;
constexpr int N=5, A=10, B=10, C=5;
constexpr I DEN=I(K)*D*D*D*D*D; I TARGET=0;
using W=array<L,N>;
struct Dual{L r; int mode,act;};
struct Box {W lo,hi; int depth=0;Dual hint{0,0,0};bool hashint=false;};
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
  base=K*I(D)*D*e3-LAM*I(D)*e4-MU*prod(w,(1<<N)-1)+H*I(D)*D*D*X;
 }
 // Scaled residuals: R3 in units 1/(K D^3), R4 in 1/(K D^4).
 I val(Dual& a,bool propose=false)const{
  array<L,A>Z{};I bet=0,RT=0,RQ=0;array<I,B>R{};
  if(propose){a.mode=0;a.act=0;}
  for(int p=0;p<A;p++){L cost=a.r*s[p];if(propose&&P[p]<=cost)a.mode|=1<<p;Z[p]=(a.mode>>p&1)?P[p]:cost;
   L b=0;for(int d:gd)b=max(b,g[d]*P[p]-K*cost*d);bet+=b;}
  for(int q=0;q<B;q++){
   L z=0;for(int p:tp[q])z+=Z[p];I r=K*I(D)*(z-a.r*st[q])-LAM*T[q];R[q]=r;if(propose&&r>=0)a.act|=1<<q;
   I mx=0;for(int d:md)mx=max(mx,d*r-MU*mine[d]*T[q]);RT+=mx;
  }
  for(int q=0;q<C;q++){
   L z=0;for(int p:qp[q])z+=Z[p];I t=0,r3=0;for(int k:qt[q]){t+=T[k];if(a.act>>k&1)r3+=R[k];}
   I r=K*I(D)*D*(z-a.r*sq[q])-LAM*I(D)*t-MU*Q[q]-D*r3;RQ+=max(I(0),r);
  }
  return base+K*I(a.r)*D*D*X+I(D)*D*D*bet+I(D)*D*RT+QUAD*I(D)*RQ;
 }
};
bool tighten(Box&b){
 for(int it=0;it<3;it++){
  for(int j=N-2;j>=0;j--)b.lo[j]=max(b.lo[j],b.lo[j+1]);
  for(int j=1;j<N;j++)b.hi[j]=min(b.hi[j],b.hi[j-1]);
  for(int j=0;j<N;j++)if(b.lo[j]>b.hi[j])return false;
  L eL=psum(b.lo),eH=psum(b.hi),sL=wsum(b.lo),sH=wsum(b.hi);
  if(eL>E*D*D||eH+CAP*D*sH<E*D*D)return false;
  bool changed=false;
  for(int j=0;j<N;j++){
   L s=sL-b.lo[j],e=eL-b.lo[j]*s;
   if(s>0){L H=(E*D*D-e+s-1)/s;if(H<b.hi[j]){b.hi[j]=H;changed=true;}}
   if(b.lo[j]>b.hi[j])return false;
  }
  eH=psum(b.hi);sH=wsum(b.hi);if(eH+CAP*D*sH<E*D*D)return false;
  W hi=b.hi;
  for(int j=0;j<N;j++){
   L s=sH-hi[j],e=eH-hi[j]*s,num=E*D*D-e-CAP*D*s,den=s+CAP*D;
   if(num>0){L low=num/den;if(low>b.lo[j]){b.lo[j]=low;changed=true;}}
   if(b.lo[j]>b.hi[j])return false;
  }
  if(!changed)break;
 }
 return true;
}
vector<Dual> propose(const W&w){Evaluator f(w);vector<L>rs={0};
 for(int p=0;p<A;p++){L s=f.s[p];if(!s)continue;L n=f.P[p];for(auto [num,den]:gslope){L v=n*num/(den*s);rs.push_back(v);rs.push_back(v+1);}}
 for(L r=D/2;r<=24*D;r+=D/2)rs.push_back(r);
 sort(rs.begin(),rs.end());rs.erase(unique(rs.begin(),rs.end()),rs.end());vector<pair<I,Dual>>v;v.reserve(rs.size());
 for(L r:rs){Dual a{r,0,0};I fval=f.val(a,true);v.push_back({fval,a});}
 sort(v.begin(),v.end(),[](auto&a,auto&b){return tie(a.first,a.second.r,a.second.mode,a.second.act)<tie(b.first,b.second.r,b.second.mode,b.second.act);});vector<Dual>ans;for(size_t i=0;i<min(size_t(6),v.size());i++)ans.push_back(v[i].second);return ans;
}
I corner(const Box&b,Dual a){I mx=-(I(1)<<120);for(int bits=0;bits<(1<<N);bits++){W w;for(int j=0;j<N;j++)w[j]=(bits>>j&1)?b.hi[j]:b.lo[j];mx=max(mx,Evaluator(w).val(a));if(mx>=TARGET)return mx;}return mx;}
string dec(I x){if(!x)return "0";assert(x>0);string s;while(x){s.push_back(char('0'+x%10));x/=10;}reverse(s.begin(),s.end());return s;}
bool certify(){W lo{},hi;hi.fill(M*D);vector<Box>todo{{lo,hi,0}};nodes=leaves=empties=0;maxdepth=0;maxbound=0;
 if(I(H)*E*6*M*M*M+I(E)*E*3*K*M*M+I(E)*E*E*K>=TARGET*6*K*M*M*M/DEN)return false;
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();nodes++;maxdepth=max(maxdepth,b.depth);
  if(!tighten(b)){empties++;continue;}
  W w;for(int j=0;j<N;j++)w[j]=(b.lo[j]+b.hi[j])/2;
  bool ok=false;Dual best{};
  if(b.hashint){I ub=corner(b,b.hint);if(ub<TARGET){ok=true;maxbound=max(maxbound,ub);}else{Evaluator f(w);Dual a=b.hint;f.val(a,true);if(a.mode!=b.hint.mode||a.act!=b.hint.act){ub=corner(b,a);if(ub<TARGET){ok=true;maxbound=max(maxbound,ub);}}}}
  if(!ok){auto cand=propose(w);best=cand[0];for(auto a:cand){I ub=corner(b,a);if(ub<TARGET){ok=true;maxbound=max(maxbound,ub);break;}}}
  if(ok)leaves++;else{int j=0;for(int k=1;k<N;k++)if(b.hi[k]-b.lo[k]>b.hi[j]-b.lo[j])j=k;
   if(b.hi[j]-b.lo[j]<=1||nodes>=(D==1024?100000:200000))return false;
   Box l=b,r=b;l.hint=r.hint=best;l.hashint=r.hashint=true;l.depth=r.depth=b.depth+1;L mid=(b.lo[j]+b.hi[j])/2;l.hi[j]=mid;r.lo[j]=mid;todo.push_back(r);todo.push_back(l);
  }
 }
 assert(nodes==2*(leaves+empties)-1);return true;
}
struct Record{array<L,5>v; L target;array<L,10>key;L mindeg;array<L,46>profile;};
int main(int argc,char**argv){if(argc>1)LAM=stoll(argv[1]);assert(LAM>=0);init();vector<Record>rs;Record a;
 while(cin>>a.v[0]){for(int j=1;j<5;j++)cin>>a.v[j];cin>>a.mindeg;for(int j=0;j<45;j++)cin>>a.profile[j];for(auto&x:a.key)cin>>x;a.profile[45]=a.v[4]+3-a.v[0];a.target=K*(3*a.v[3]-a.v[1])-LAM*(3*a.v[4]+1-a.v[2]);rs.push_back(a);}
 sort(rs.begin(),rs.end(),[](auto&a,auto&b){return tie(a.profile,a.target)<tie(b.profile,b.target);});
 int i=0,passed=0,failed=0,groups=0;long long totalnodes=0;while(i<int(rs.size())){int j=i+1;while(j<int(rs.size())&&rs[j].profile==rs[i].profile)j++;
  auto p=rs[i].profile;H=p[0];CAP=p[1];QUAD=p[2];for(int k=0;k<21;k++){g[k]=p[3+k];mine[k]=p[24+k];}E=p[45];assert(H>0&&CAP>0&&QUAD>0&&E>0);
  gslope.clear();gd.clear();md.clear();vector<int> upper{0};
  for(int k=0;k<21;k++){assert(g[k]>=0&&g[k]<=K*k);if(k>0&&g[k]>0){while(upper.size()>=2){int b=upper.back(),a=upper[upper.size()-2];if((g[b]-g[a])*(k-b)>(g[k]-g[b])*(b-a))break;upper.pop_back();}upper.push_back(k);}if(mine[k]<1000){while(md.size()>=2){int b=md.back(),a=md[md.size()-2];if((mine[b]-mine[a])*(k-b)<(mine[k]-mine[b])*(b-a))break;md.pop_back();}md.push_back(k);}}
  for(size_t a=1;a<upper.size();a++){int k=upper[a],l=upper[a-1];if(g[k]<=g[l])break;gd.push_back(k);L n=g[k]-g[l],d=K*(k-l),c=std::gcd(n,d);gslope.emplace_back(n/c,d/c);}gslope.emplace_back(1,1);sort(gslope.begin(),gslope.end());gslope.erase(unique(gslope.begin(),gslope.end()),gslope.end());
  int k=i;while(k<j){TARGET=rs[k].target*I(D)*D*D*D*D;bool ok=certify();totalnodes+=nodes;groups++;
   if(ok){for(int l=k;l<j;l++){cout<<"PASS ";for(L x:rs[l].v)cout<<x<<' ';cout<<rs[l].mindeg<<' ';for(L x:rs[l].key)cout<<x<<' ';cout<<nodes<<' '<<leaves<<' '<<empties<<' '<<dec(maxbound)<<"\n";}passed+=j-k;break;}
   int l=k+1;while(l<j&&rs[l].target==rs[k].target)l++;for(int q=k;q<l;q++){cout<<"OPEN ";for(L x:rs[q].v)cout<<x<<' ';cout<<rs[q].mindeg<<' ';for(L x:rs[q].key)cout<<x<<' ';cout<<nodes<<"\n";}failed+=l-k;k=l;
  }
  i=j;if(groups%10==0)cerr<<"groups "<<groups<<" pass "<<passed<<" open "<<failed<<" totalnodes "<<totalnodes<<"\n";
 }
 cerr<<"DONE groups "<<groups<<" pass "<<passed<<" open "<<failed<<" totalnodes "<<totalnodes<<"\n";
}
