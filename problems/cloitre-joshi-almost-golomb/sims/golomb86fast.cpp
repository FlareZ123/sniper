// Exact on-demand digit-window evaluator and branch-and-bound of global slope.
// Derived from A2's proven seven-block local inverse-run recurrence, with A86's
// asymmetric error estimates. No floating-point comparison is used.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <vector>
#include <string>
#include <chrono>
#include <random>
using namespace std;
using I=__int128_t; using N=int64_t;
struct Q { I p,q; };
bool lessq(Q x,Q y){return x.p*y.q<y.p*x.q;}
string is(I x){if(x==0)return "0";if(x<0)return "-"+is(-x);string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
string qs(Q x){return is(x.p)+"/"+is(x.q);}
struct Eval {
 int r,B,N0,M; vector<int> a; vector<int> pref, h, out, J, d, next;
 Eval(int rr):r(rr),B(3*r),N0(r+5),a(r*N0+B+3),pref(2*B+2),h(3*r),out(7*r),J(r+1),d(2*B+1),next(2*B+1){
  a[1]=1;a[2]=a[3]=2;int m=3,p=5;
  if(r>=3)a[4]=2;
  else{a[4]=3;a[5]=a[6]=4;p=7;m=5;}
  while(p<(int)a.size()){
   assert(m+1<p);int L=a[m+1]-a[max(0,m+1-r)];assert(L>0);
   for(int j=0;j<L&&p<(int)a.size();j++)a[p++]=m;
   m++;
  }
  M=r>=5?a[r]:r;
 }
 // State at the explicitly known finite prefix index n.
 void seed(int n){for(int j=-B;j<=B;j++)d[j+B]=n+j<0?0:a[n+j+1]-a[n+j];}
 // q-offset run length, all arguments guaranteed within the input window.
 int run(int s,int q){int hi=B+s+q+1,lo=hi-r;assert(0<=lo&&hi<(int)pref.size());int L=pref[hi]-pref[lo];assert(L>0);return L;}
 // Output d(r(n+s)+i), i=0..r-1. For s=0 also obtain J(i).
 void local(int s){
  int L0=run(s,0), last=r+L0-1;
  // h[j+r-1] = a(S_(n+s)+j)-(n+s), -r+1 <= j <= last.
  int k=r-2;
  for(int q=-1;k>=0;q--){assert(q>=1-r);int L=run(s,q);for(int z=0;z<L&&k>=0;z++)h[k--]=q;}
  k=r-1;
  for(int q=0;k<last+r;q++){assert(q<=2*r-1);int L=run(s,q);for(int z=0;z<L&&k<last+r;z++)h[k++]=q;}
  int W=0,Wlast=0;for(int z=0;z<r;z++){W+=h[z];Wlast+=h[last+z];}assert(W<=0&&Wlast>=r);
  int j=0,jprev=0; int start=r*(s+3);
  for(int i=0;i<=r;i++){
   while(j<last){int wn=W+h[j+r]-h[j];assert(wn>W);if(wn>i)break;W=wn;j++;}
   if(s==0)J[i]=j;
   if(i){assert(j-jprev==0||j-jprev==1);out[start+i-1]=j-jprev;}jprev=j;
  }
  // The mathematical proof gives W(last)>=r, so the scan covers all i.
 }
 N eval(N n){
  vector<int> digs;N x=n;while(x){digs.push_back(x%r);x/=r;}
  N index=0, val=0;bool large=false;
  for(auto it=digs.rbegin();it!=digs.rend();it++){
   int i=*it;
   if(!large){index=index*r+i;val=a[index];if(index>=N0){seed(index);large=true;}continue;}
   pref[0]=0;for(int j=0;j<=2*B;j++)pref[j+1]=pref[j]+d[j];
   N S=N(r)*val;for(int u=1;u<r;u++)S-=N(r-u)*d[B-u];
   for(int s=-3;s<=3;s++)local(s);
   val=S+J[i];index=index*r+i;
   for(int j=0;j<=2*B;j++)next[j]=out[i+j];d.swap(next);
  }
  assert(index==n);return val;
 }
};
struct Point {N n,v;};
struct Seg {Point l,u;Q upper;};
struct SegLess {bool operator()(const Seg&a,const Seg&b)const{return lessq(a.upper,b.upper);}};
struct Bound {Q lo,hi;N nodes,at;};
Bound certify(int r,int precision){
 Eval e(r);int M=e.M,D=r-1;N scale=N(r)*r*r; // fundamental [r^3,r^4]
 scale=max<N>(scale,100000);
 int sr=1;while(sr*sr<r)sr++;
 I denTol=I(precision)*r*sr;
 auto lower=[&](Point p)->Q{return {I(D)*p.v-I(r)*M,I(D)*p.n};};
 auto seg=[&](Point l,Point u)->Seg{return {l,u,{I(D)*u.v+I(M)*M,I(D)*l.n}};};
 Point l{scale,e.eval(scale)},u{scale*r,e.eval(scale*r)};
 Q best=lower(l);N at=l.n,nodes=2;if(lessq(best,lower(u))){best=lower(u);at=u.n;}
 priority_queue<Seg,vector<Seg>,SegLess> pq;pq.push(seg(l,u));
 while(true){
  auto s=pq.top();Q hi=s.upper;I diff=hi.p*best.q-best.p*hi.q;
  assert(diff>=0);
  if(diff<=hi.q*best.q/denTol)return {best,hi,nodes,at};
  pq.pop();
  if(s.u.n-s.l.n<=1){cerr<<"resolution insufficient r="<<r<<"\n";abort();}
  N mid=s.l.n+(s.u.n-s.l.n)/2;Point m{mid,e.eval(mid)};++nodes;
  assert(s.l.v<=m.v&&m.v<=s.u.v);
  auto lo=lower(m);if(lessq(best,lo)){best=lo;at=mid;}
  pq.push(seg(s.l,m));pq.push(seg(m,s.u));
 }
}
void selftest(){
 mt19937_64 rng(0x86b9c9b57ULL);
 for(int r=2;r<=2000;r++){
  if(r>100&&r!=250&&r!=500&&r!=1000&&r!=1500&&r!=2000)continue;
  Eval e(r);int lim=max(20000,2*r*(r+5)+100);vector<int>a(lim+1);a[1]=1;a[2]=a[3]=2;int m=3,p=5;
  if(r>=3)a[4]=2;else{a[4]=3;a[5]=a[6]=4;p=7;m=5;}
  while(p<=lim){assert(m+1<p);int L=a[m+1]-a[max(0,m+1-r)];assert(L>0);while(L--&&p<=lim)a[p++]=m;m++;}
  for(int j=0;j<1000;j++){int n=r*(r+5)+rng()%(lim-r*(r+5)+1);assert(e.eval(n)==a[n]);}
 }
 cout<<"PASS 104000 independent dense-prefix on-demand comparisons (orders 2..100, 250,500,1000,1500,2000)\n";
}
int main(int argc,char**argv){
 if(argc>1&&string(argv[1])=="--selftest"){selftest();return 0;}
 int l=argc>1?stoi(argv[1]):2,u=argc>2?stoi(argv[2]):150,precision=argc>3?stoi(argv[3]):10;
 assert(l>=2&&u<=2000&&l<=u&&precision>=1&&precision<=100);
 Q prev{0,1};int passes=0;
 for(int r=l;r<=u;r++){
  auto v=certify(r,precision);
  bool ok=r==l||lessq(v.hi,prev);
  if(!ok){cerr<<"OVERLAP "<<r<<" "<<qs(prev)<<" "<<qs(v.hi)<<"\n";return 2;}
  passes+=(r!=l);prev=v.lo;
  cout<<r<<","<<qs(v.lo)<<","<<qs(v.hi)<<","<<v.nodes<<","<<v.at<<endl;
 }
 cout<<"PASS "<<passes<<" strict consecutive comparisons, "<<l<<".."<<u<<endl;
}
