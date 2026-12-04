#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
#include <tuple>
#include <string>
using namespace std;
using I=__int128_t; using L=long long;
constexpr L Q=24LL*(1<<18), ZMAX=23LL*(1<<18), W=1LL<<42, T=1LL<<18, U=4*T*T;
struct F { L n,d; F(L a=0,L b=1):n(a),d(b){assert(a>=0&&b>0); L g=gcd(a,b);n/=g;d/=g;} };
bool operator<(F a,F b){return I(a.n)*b.d<I(b.n)*a.d;}
bool operator==(F a,F b){return a.n==b.n&&a.d==b.d;}
F mid(F a,F b){L g=gcd(a.d,b.d); I p=I(a.n)*(b.d/g)+I(b.n)*(a.d/g),q=I(2)*(a.d/g)*b.d;if(p>=(I(1)<<60)||q>=(I(1)<<60))throw 1;return F(L(p),L(q));}
I ceildiv(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
struct M {L lo,hi,E;};
M moments(int D,L z,const vector<F>& R,int r,int p,F q){
 I wl=W,wh=W,dl=W,dh=W,ml=0,mh=0,kh=0;
 for(int j=1;j<=D;j++){
  F v=r==0?F(1):j==1?F(r):j==2?F(p,r):min(q,R[j]);
  assert(wh<(I(1)<<64)&&v.n<(1LL<<60));
  wl=wl*z/Q;wh=ceildiv(wh*z,Q);
  wl=wl*v.n/v.d;wh=ceildiv(wh*v.n,v.d);
  dl+=wl;dh+=wh;ml+=wl*j;mh+=wh*j;kh+=wh*j*(j+1);
 }
 L lo=L(I(T)*ml/dh),hi=L(ceildiv(I(T)*mh,dl)),K=L(ceildiv(I(T)*kh,dl));
 assert(lo>=0&&hi>=lo&&hi<50*T&&K<2500*T);
 return {lo,hi,T*K-lo*lo};
}
L mix(const vector<M>& ms){L l=ms[0].lo,h=ms[0].hi,e=ms[0].E;for(auto m:ms){l=min(l,m.lo);h=max(h,m.hi);e=max(e,m.E);}return 4*e+(h-l)*(h-l);}
// All cycle lengths from 3 to 51-d, relaxed edge attachment.
map<pair<L,L>,vector<L>> ccache;
L cyclebound(int d,L a,L b){auto key=make_pair(a,b);auto it=ccache.find(key);if(it==ccache.end()){
 vector<L> v(49,-(1LL<<60));vector<F> none;
 for(int k=1;k<=47;k++){ // k=L-2, L<=49 if root d>=2; actual d>=4
  auto x=moments(k,a,none,0,0,F(0)),y=moments(k,b,none,0,0,F(0));
  v[k]=max(v[k-1],mix({x,y})-U*k);
 }
 it=ccache.emplace(key,move(v)).first;
 }return it->second[49-d];}
// Chain cap B=product_{i}(1+...+z^{a_i})/(1-z)^k. Universal sum bound.
vector<F> cap(int r,int D,int k,int A){vector<F> R(D+1);for(int j=1;j<=D;j++){
 F x(j+r-1,j);if(k>=2&&2*j>A)x=min(x,F(2*j-A+2*(k-1),2*j-A));
 if(k==1&&2*j>A)x=min(x,j>A?F(1):F(2*j-A+1,2*j-A));R[j]=x;
 }return R;}
vector<F> exactcap(int r,int D,vector<int> a){vector<L>B(D+1);B[0]=1;while((int)a.size()<r)a.push_back(D);for(int c:a){vector<L>N(D+1);for(int j=0;j<=D;j++)for(int s=0;s<=min(c,j);s++)N[j]+=B[j-s];B=move(N);}vector<F>R(D+1);for(int j=1;j<=D;j++){assert(B[j-1]>0);R[j]=F(B[j],B[j-1]);}return R;}
struct Run { int r,d,p; bool edge; vector<F> R; L nodes=0,leaves=0,rankpasses=0; int depth=0; bool failed=false;
 bool test(L a,L b,F l,F h,int dep){++nodes;depth=max(depth,dep);L C=edge?cyclebound(d,a,b):0;
  if(edge&&C<=0){++leaves;++rankpasses;return true;}
  M A=moments(d-1,a,R,r,p,l),B=moments(d-1,b,R,r,p,l),D=moments(d-1,a,R,r,p,h),E=moments(d-1,b,R,r,p,h);
  L S=mix({A,B,D,E});if(I(S+C-U*d)*(Q-a)*(Q-a)<I(U)*Q*Q){++leaves;return true;}
  if(dep>=32){return false;}
  L zspread=max(B.hi-A.lo,E.hi-D.lo),qspread=max(D.hi-A.lo,E.hi-B.lo);
  // force shrinking z if cycle bound is still coarse; q segments cannot cross breakpoints.
  if(b-a>1&&(zspread>=qspread||dep%3==0||l==h)){L m=(a+b)/2;return test(a,m,l,h,dep+1)&&test(m,b,l,h,dep+1);}
  if(l==h)return false;F m;try{m=mid(l,h);}catch(int){return false;}return test(a,b,l,m,dep+1)&&test(a,b,m,h,dep+1);
 }
 bool check(){F hi=min(F(p,r),R[3]);vector<F> qs={F(0),hi};for(int j=3;j<d;j++)if(F(0)<R[j]&&R[j]<hi)qs.push_back(R[j]);sort(qs.begin(),qs.end());qs.erase(unique(qs.begin(),qs.end()),qs.end());
  for(int j=1;j<(int)qs.size();j++)if(!test(0,ZMAX,qs[j-1],qs[j],0))return false;return true;
 }
};

struct Counts{L combos=0,nodes=0,leaves=0,passes=0;int depth=0;void add(const Run& x){++combos;nodes+=x.nodes;leaves+=x.leaves;passes+=x.rankpasses;depth=max(depth,x.depth);}void add(const Counts& x){combos+=x.combos;nodes+=x.nodes;leaves+=x.leaves;passes+=x.passes;depth=max(depth,x.depth);}void print()const{cout<<combos<<' '<<nodes<<' '<<leaves<<' '<<passes<<' '<<depth;}};
void parts(int A,int n,int mn,vector<int>&p,vector<vector<int>>&out){if(n==0){if(A==0)out.push_back(p);return;}for(int x=mn;x*n<=A;x++){p.push_back(x);parts(A-x,n-1,x,p,out);p.pop_back();}}
vector<F> maxcap(int r,int D,const vector<vector<int>>& group){vector<F> R(D+1);for(auto a:group){auto v=exactcap(r,D,a);for(int j=1;j<=D;j++)R[j]=max(R[j],v[j]);}return R;}

int taumax(const vector<int>& a,int r){int s=a.size();int t=count(a.begin(),a.end(),1),N=0;for(int mask=1;mask<(1<<s);mask++){int k=__builtin_popcount((unsigned)mask),sum=0;for(int i=0;i<s;i++)if(mask>>i&1)sum+=a[i]+2;if(k==1?sum==4:sum%2==0&&sum-2*(k-1)<=6)N++;}return min(r==5?7:10,t+1+N);}
bool checkratios(int r,bool edge,const vector<F>& R,Counts& counts,int dlo,int pl,int ph){int dmax=edge?48:49;for(int j=2;j<dmax;j++)assert(!(R[j-1]<R[j]));for(int d=dlo;d<=dmax;d++){for(int p=pl;p<=ph;p++){if(R[2]<F(p,r))continue;Run run{r,d,p,edge,R};if(!run.check())return false;counts.add(run);}}return true;}
bool checkgroup(int r,bool edge,const vector<vector<int>>& group,Counts& counts,int dlo,int pl,int ph){return checkratios(r,edge,maxcap(r,edge?47:48,group),counts,dlo,pl,ph);}
int main(int argc,char**argv){
 assert(argc>=2);string mode=argv[1];
 if(mode=="sum5three"||mode=="sum6four") {bool edge=mode=="sum5three";int r=edge?5:6,A=edge?8:5;Counts c;bool ok=checkratios(r,edge,cap(r,edge?47:48,2,A),c,4,edge?8:11,edge?15:18);cout<<mode<<' '<<ok<<' ';c.print();cout<<endl;return !ok;}
 if(mode=="enlarge5four"||mode=="enlarge6five"){bool edge=mode=="enlarge5four";int r=edge?5:6,A=edge?29:27;vector<int>p;vector<vector<int>>all;parts(A,r-1,1,p,all);map<int,vector<vector<int>>> groups;for(auto a:all)groups[a.back()].push_back(a);Counts total;for(auto& [key,g]:groups){Counts c;if(!checkgroup(r,edge,g,c,4,edge?8:11,edge?15:21)){cerr<<"GROUP FAIL "<<key<<endl;return 1;}total.add(c);}cout<<mode<<' '<<all.size()<<' ';total.print();cout<<endl;return 0;}
 assert(argc==3);int r=stoi(argv[1]),s=r-1,A=stoi(argv[2]);assert(r==5||r==6);bool edge=r==5;vector<int>p;vector<vector<int>> all;parts(A,s,1,p,all);map<tuple<int,int,int>,vector<vector<int>>> groups;for(auto a:all){int t=count(a.begin(),a.end(),1);groups[{a.back(),t,taumax(a,r)}].push_back(a);}L covered=0,failed=0;Counts total;for(auto&[key,g]:groups){auto[m,t,tm]=key;Counts c;int h2=r*(r+1)/2;if(checkgroup(r,edge,g,c,max(4,A),h2-tm,h2-t)){covered+=g.size();total.add(c);}else{for(auto a:g){Counts q;if(checkgroup(r,edge,{a},q,max(4,A),h2-taumax(a,r),h2-count(a.begin(),a.end(),1))){covered++;total.add(q);}else{failed++;cout<<"PROFILE FAIL ";for(int k:a)cout<<k<<',';cout<<endl;}}}}cout<<"DONE "<<r<<' '<<s<<' '<<A<<' '<<all.size()<<' '<<covered<<' '<<failed<<' ';total.print();cout<<endl;return failed!=0;}
