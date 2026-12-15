// Exact tagged rank-five residual certificate for signed rank-six total eight.
// A115; inherited rank-five residue theorem and mod-4 normal forms credited to A83.
// C++17, no external dependencies. Every comparison uses integer arithmetic.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
using H=array<int,14>;
void check(bool b,const char* msg){if(!b){cerr<<"FAIL: "<<msg<<'\n';exit(1);}}
U shift_xor(U a,int t){
 if(t&1)a=((a&0x55555555u)<<1)|((a&0xaaaaaaaau)>>1);
 if(t&2)a=((a&0x33333333u)<<2)|((a&0xccccccccu)>>2);
 if(t&4)a=((a&0x0f0f0f0fu)<<4)|((a&0xf0f0f0f0u)>>4);
 if(t&8)a=((a&0x00ff00ffu)<<8)|((a&0xff00ff00u)>>8);
 if(t&16)a=(a<<16)|(a>>16);
 return a;
}
U xor_sum(U a,U b){
 if(!a||!b)return 0;
 if(a==0xffffffffu||b==0xffffffffu)return 0xffffffffu;
 U r=0;while(a&&r!=0xffffffffu){int i=__builtin_ctz(a);a&=a-1;r|=shift_xor(b,i);}return r;
}
vector<U> sx(const vector<int>&c){
 vector<U>d(c.size()+1);d[0]=1;int n=0;
 for(int t:c){for(int k=n;k>=0;k--)d[k+1]|=shift_xor(d[k],t);++n;}return d;
}
set<H> histograms;
long long forms=0, feasible=0;
struct Job{
 array<vector<int>,8> C;array<vector<U>,8> dp;array<int,8> n,m,k;
 int start,target,par,Kmax,base;vector<int> order;
 void run(int pos,int K,U syn){
  if(pos==8){
   if(K>Kmax||((Kmax-K)&1)||(K&1)!=par||!(syn&(1u<<target)))return;
   int R=(Kmax-K)/2,j=start&3,lo0=n[j]-k[j],lo1=n[j+4]-k[j+4];
   if(R>lo0+lo1)return;
   // Of boundary copies, raise tag-zero first; the larger coefficient is 1+x^2.
   int r0=min(R,lo0),r1=R-r0;
   if(start==1&&r0<lo0)return; // forbidden tag-zero residual unit
   H h{};h[0]=h[2]=1;
   auto add=[&](int w,int e,int cnt){
    if(!cnt)return;
    check(cnt>0&&w>=1&&w+2<14,"valid positive lift");
    if(e==0){check(w>=2,"no tag-zero unit");h[w]+=cnt;h[w+2]+=cnt;}
    else h[w+1]+=2*cnt;
   };
   for(int i=0;i<8;i++){
    int e=i/4,r=(i==j?r0:(i==j+4?r1:0));
    add(m[i],e,n[i]-k[i]-r);add(m[i]+4,e,k[i]);add(m[i]+8,e,r);
   }
   int N=0,S=0;for(int i=0;i<14;i++){N+=h[i];S+=i*h[i];}
   check(h[0]==1&&N==64&&S==256,"transformed mass and first moment");
   ++feasible;histograms.insert(h);return;
  }
  int i=order[pos],maxk=min(n[i],Kmax-K);
  for(int z=0;z<=maxk;z++){k[i]=z;run(pos+1,K+z,xor_sum(syn,dp[i][z]));}
 }
 void process(int a){
  start=a;target=0;par=0;base=0;
  for(int i=0;i<8;i++){
   m[i]=a+((i%4-a%4+4)%4);base+=n[i]*m[i];
   if(m[i]>=4){par^=n[i]&1;for(int t:C[i])target^=t;}
  }
 }
};
void processForm(const vector<int>&mons,int b){
 Job j;int T=0,P=0;
 for(int t=1;t<32;t++){
  int q=b<0?0:((t>>b)&1);
  for(int m:mons)if((t&m)==m)q+=2;
  q&=7;
  int i=(q&3)+4*(t&1);j.C[i].push_back(t);if(q>=4){T^=t;P^=1;}
 }
 for(int i=0;i<8;i++){j.n[i]=j.C[i].size();j.dp[i]=sx(j.C[i]);j.order.push_back(i);}
 sort(j.order.begin(),j.order.end(),[&](int a,int b){return j.n[a]>j.n[b];});
 // The mean 96/31 and positive balanced weights force the actual minimum 1,2,3.
 for(int a=1;a<=3;a++){
  j.process(a);if((96-j.base)<0||(96-j.base)%4)continue;
  j.target^=T;j.par^=P;j.Kmax=(96-j.base)/4;j.run(0,0,1);
 }
 ++forms;
}
long long binom(int n,int k){if(k<0||k>n)return 0;long long v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
vector<long long> cert(vector<long long> c){
 while(c.size()>1&&c.back()==0)c.pop_back();
 while(c.size()>1&&c.front()==0)c.erase(c.begin());
 int d=(int)c.size()-1;vector<long long>out(d+1);
 for(int k=0;k<=d;k++)for(int j=0;j<=k;j++)out[k]+=c[j]*binom(d-j,k-j);
 return out;
}
bool nonnegative(const vector<long long>&c){return all_of(c.begin(),c.end(),[](long long v){return v>=0;});}
bool strict(const vector<long long>&c){return nonnegative(c)&&any_of(c.begin(),c.end(),[](long long v){return v>0;});}
vector<long long> diff(const H&h,const H&q){vector<long long>c(14);for(int i=0;i<14;i++)c[i]=h[i]-q[i];return cert(c);}
const H Q{1,0,7,18,15,12,9,2,0,0,0,0,0,0};
const H A{1,0,6,24,12,8,10,0,3,0,0,0,0,0};
const H F{1,0,5,32,10,0,10,0,5,0,1,0,0,0};
void print_hist(const H&h){for(int i=0;i<14;i++)cout<<(i?",":"")<<h[i];}
void negative(int d,int a,const vector<int>&c){
 // x^d(1+x^{-d}+pairFactor*F_res-Q), with the rank-five zero character omitted.
 vector<long long>p(32);p[d]++;p[0]++;
 int shift=d-(d+1)/2;
 for(int i=0;i<(int)c.size();i++){
  int j=a+i+shift;if(d%2){p[j]+=c[i];p[j+1]+=c[i];}else p[j]+=2*c[i];
 }
 for(int i=0;i<14;i++)p[d+i]-=Q[i];
 check(strict(cert(p)),"strict negative-weight residual certificate");
}
void negative_certificates(){
 negative(1,3,{4,14,8,0,4,1});negative(1,4,{26,0,0,0,5});
 negative(2,4,{10,16,0,0,5});
 negative(3,4,{5,10,10,5,0,0,0,1});negative(3,4,{3,16,8,0,3,0,0,0,1});
 negative(4,4,{1,8,12,8,1,0,0,0,1});negative(4,5,{11,12,4,3,0,0,0,0,1});
 negative(5,5,{3,12,12,3,0,0,0,0,1});negative(5,6,{23,0,7,0,0,0,0,0,1});
 vector<long long>p(32);p[0]++;p[6]++;p[10]+=48;p[11]+=14;
 for(int i=0;i<14;i++)p[6+i]-=Q[i];
 check(strict(cert(p)),"strict d=6 Jensen certificate (monotone for d>=6)");
 cout<<"negative residual certificates=9; large-negative Jensen certificate=1 PASS\n";
}
void inherited_pair_certificates(){
 // For a weight zero: 2 times either rank-five total-eight spectrum.
 H B{2,0,2,20,22,8,6,4,0,0,0,0,0,0};
 H C{2,0,0,24,28,0,0,8,2,0,0,0,0,0};
 check(strict(diff(B,Q))&&strict(diff(C,Q)),"zero pair bounds");
 // For weight one: (1+x) times either rank-five total-seven spectrum.
 H G{1,0,4,16,6,0,4,0,1,0,0,0,0,0};
 H J{1,0,5,12,7,4,3,0,0,0,0,0,0,0};
 for(H h:{G,J}){for(int i=13;i>0;i--)h[i]+=h[i-1];check(strict(diff(h,Q)),"unit pair bounds");}
 H E{1,0,15,0,15,0,1,0,0,0,0,0,0,0};
 for(int i=13;i>=2;i--)E[i]+=E[i-2];
 check(strict(diff(E,Q)),"zero-tag bound");
 cout<<"inherited zero/unit/zero-tag strict certificates=5 PASS\n";
}
int main(){
 // Fix tag l=t_0; normalize residual parity b=0,t_0,t_1.
 for(int b:{-1,0,1}){
  int maxh=b==1?1:2,dim=b==1?3:4;vector<int>cross;
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(i<(b==1?2:1))cross.push_back((1<<i)|(1<<j));
  for(int h=0;h<=maxh;h++)for(int l=0;l<32;l++)for(int mask=0;mask<(1<<(int)cross.size());mask++){
   vector<int>mons;for(int i=0;i<h;i++)mons.push_back(3<<(2*i+5-dim));
   for(int i=0;i<5;i++)if((l>>i)&1)mons.push_back(1<<i);
   for(int i=0;i<(int)cross.size();i++)if((mask>>i)&1)mons.push_back(cross[i]);
   processForm(mons,b);
  }
  cout<<"parity="<<b<<" cumulative forms="<<forms<<" feasible lifts="<<feasible<<" spectra="<<histograms.size()<<'\n';
 }
 check(forms==11264&&feasible==88846&&histograms.size()==583,"complete census totals");
 int qstrict=0,qeq=0,acount=0,fcount=0;
 for(auto&h:histograms){
  auto cq=diff(h,Q);if(nonnegative(cq)){if(h==Q)++qeq;else{check(strict(cq),"nonzero Q comparison");++qstrict;}continue;}
  auto ca=diff(h,A),cf=diff(h,F);
  if(nonnegative(ca)){++acount;cout<<"A-bound ";print_hist(h);cout<<'\n';}
  else{check(nonnegative(cf),"uncovered spectrum");++fcount;cout<<"F-bound ";print_hist(h);cout<<'\n';}
 }
 check(qstrict==578&&qeq==1&&acount+fcount==4,"dominance totals");
 cout<<"strict Q="<<qstrict<<" equal Q="<<qeq<<" A-bound="<<acount<<" F-bound="<<fcount<<'\n';
 negative_certificates();inherited_pair_certificates();
 cout<<"PASS all tagged and sign-sector exact certificates\n";
}
