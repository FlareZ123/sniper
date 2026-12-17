// Exact necessary marked-support enumeration, p=13, m<=12, D<=4.
// Assumes the previous theorem t_w,k_w<=4, core codegree<=4.
// A fixed word has four non-home letters and k=2,3,4 home letters.
// All support candidates are on its eleven exterior word indices.
#include <algorithm>
#include <array>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
constexpr int W=11,MAX=2048,NP=W*(W-1)/2;
using BS=bitset<MAX>;
struct C{int a,h;Mask tm;vector<int> pairs;};
struct Solver{
 vector<int> R;vector<array<int,4>> th;vector<C> H,M;
 vector<BS> HH,MM,HM,MH; array<BS,NP> byHp,byMp; array<BS,W> byHw,byMh,byMn;
 int pairid[W][W],pc[NP],wc[W],hc[W],nc[W],tcount[W];
 Mask fits[W][5][5],full; int K,Q; vector<int> hs,ms; uint64_t nodes=0;long long limit;
 bool timeout=false;chrono::steady_clock::time_point start;
 Solver(vector<int> r,int k,long long lim):R(r),K(k),Q(9-k),limit(lim){
  int np=0;for(int a=0;a<W;a++)for(int b=a+1;b<W;b++)pairid[a][b]=pairid[b][a]=np++;
  fill(pc,pc+NP,0);fill(wc,wc+W,0);fill(hc,hc+W,0);fill(nc,nc+W,0);fill(tcount,tcount+W,0);
  for(int r:R){for(int a=0;a<W;a++)if(r>>a&1){tcount[a]++;wc[a]++;for(int b=a+1;b<W;b++)if(r>>b&1)pc[pairid[a][b]]++;}}
  for(int a=0;a<W;a++)if(R[0]>>a&1)for(int b=0;b<W;b++)if(R[1]>>b&1)for(int c=0;c<W;c++)if(R[2]>>c&1)for(int d=0;d<W;d++)if(R[3]>>d&1)th.push_back({a,b,c,d});
  full=(Mask(1)<<th.size())-1;
  for(int x=0;x<W;x++)for(int h=0;h<=4;h++)for(int n=0;n<=4;n++){
   fits[x][h][n]=0;for(size_t z=0;z<th.size();z++){
    int a=count(th[z].begin(),th[z].end(),x);if(h+a<=4&&n+tcount[x]-a<=4)fits[x][h][n]|=Mask(1)<<z;
   }
  }
  auto pairlist=[&](int a){vector<int> ret;for(int x=0;x<W;x++)if(a>>x&1)for(int y=x+1;y<W;y++)if(a>>y&1)ret.push_back(pairid[x][y]);return ret;};
  for(int a=1;a<(1<<W);a++){
   int n=__builtin_popcount((unsigned)a);if(n>4)continue;bool hgood=n<=3,mgood=n>=2;
   for(int r:R){int c=__builtin_popcount((unsigned)(a&r));if(c>1)hgood=false;if(c<1||c>2)mgood=false;}
   if(hgood)H.push_back({a,-1,full,pairlist(a)});
   if(mgood)for(int h=0;h<W;h++)if(a>>h&1){Mask mask=0;for(size_t z=0;z<th.size();z++){
    bool ok=true;for(int j=0;j<4;j++){int c=a&R[j];if(__builtin_popcount((unsigned)c)==1&&!(c&(1<<h))&&!(c&(1<<th[z][j])))ok=false;}
    if(ok)mask|=Mask(1)<<z;
   }if(mask)M.push_back({a,h,mask,pairlist(a)});}
  }
  int nh=H.size(),nm=M.size();if(nh>MAX||nm>MAX){cerr<<"candidate overflow\n";exit(2);}HH.resize(nh);HM.resize(nh);MM.resize(nm);MH.resize(nm);
  for(int i=0;i<nh;i++){
   for(int j=i+1;j<nh;j++)if(H[i].a!=H[j].a&&__builtin_popcount((unsigned)(H[i].a&H[j].a))<=1)HH[i].set(j),HH[j].set(i);
   for(int j=0;j<nm;j++){int c=H[i].a&M[j].a,n=__builtin_popcount((unsigned)c);if(n==2||(n==1&&(c&(1<<M[j].h))))HM[i].set(j),MH[j].set(i);}
   for(int p:H[i].pairs)byHp[p].set(i);for(int x=0;x<W;x++)if(H[i].a>>x&1)byHw[x].set(i);
  }
  for(int i=0;i<nm;i++){
   for(int j=i+1;j<nm;j++){int c=M[i].a&M[j].a,n=__builtin_popcount((unsigned)c);if(M[i].a!=M[j].a&&(n==2||(n==1&&(c&((1<<M[i].h)|(1<<M[j].h))))))MM[i].set(j),MM[j].set(i);}
   for(int p:M[i].pairs)byMp[p].set(i);byMh[M[i].h].set(i);for(int x=0;x<W;x++)if((M[i].a>>x&1)&&x!=M[i].h)byMn[x].set(i);
  }
 }
 bool color_can(BS P,const vector<BS>& E,int need){
  if(need<=1)return need==0||P.any();
  for(int n=0;n<need;n++){
   if(P.none())return false;
   BS Q=P;while(Q.any()) {size_t v=Q._Find_first();P.reset(v);Q.reset(v);Q&=~E[v];}
  }
  return true;
 }
 bool visit(BS hp,BS mp,Mask tm,int kh,int qm){
  nodes++;if(limit>0&&nodes>(uint64_t)limit){timeout=true;return false;}
  if(kh==0&&qm==0){
   cout<<"WITNESS T:";for(int r:R)cout<<" "<<r;cout<<" marks:";for(size_t i=0;i<th.size();i++)if(tm>>i&1){for(int h:th[i])cout<<" "<<h;break;}
   cout<<" H:";for(int i:hs)cout<<" "<<H[i].a;cout<<" M:";for(int i:ms)cout<<" "<<M[i].a<<":"<<M[i].h;cout<<"\n";return true;
  }
  if(hp.count()<(size_t)kh||mp.count()<(size_t)qm)return false;
  if((kh>=2&&!color_can(hp,HH,kh))||(qm>=2&&!color_can(mp,MM,qm)))return false;
  bool takeH=kh>0&&(qm==0||hp.count()*qm<=mp.count()*kh);
  BS &P=takeH?hp:mp;int need=takeH?kh:qm;
  while(P.count()>=(size_t)need){
   size_t i=P._Find_first();P.reset(i);C &c=takeH?H[i]:M[i];
   Mask nt=tm&c.tm;if(!nt)continue;
   BS h2=hp,m2=mp;if(takeH){h2&=HH[i];m2&=HM[i];}else{m2&=MM[i];h2&=MH[i];}
   bool ok=true;for(int p:c.pairs)if(pc[p]>=4)ok=false;
   for(int x=0;x<W;x++)if(c.a>>x&1){if(takeH&&wc[x]>=4)ok=false;if(x==c.h?hc[x]>=4:nc[x]>=4)ok=false;}
   if(!ok)continue;
   for(int p:c.pairs){pc[p]++;if(pc[p]==4){h2&=~byHp[p];m2&=~byMp[p];}}
   for(int x=0;x<W;x++)if(c.a>>x&1){
    if(takeH){wc[x]++;if(wc[x]==4)h2&=~byHw[x];}
    if(x==c.h){hc[x]++;if(hc[x]==4)m2&=~byMh[x];}
    else{nc[x]++;if(nc[x]==4){h2&=~byHw[x];m2&=~byMn[x];}}
    nt&=fits[x][hc[x]][nc[x]];
   }
   bool found=false;if(nt){auto &v=takeH?hs:ms;v.push_back(i);found=visit(h2,m2,nt,kh-takeH,qm-!takeH);v.pop_back();}
   for(int p:c.pairs)pc[p]--;for(int x=0;x<W;x++)if(c.a>>x&1){if(takeH)wc[x]--;if(x==c.h)hc[x]--;else nc[x]--;}
   if(found||timeout)return found;
  }
  return false;
 }
 bool run(){BS hp,mp;for(size_t i=0;i<H.size();i++)hp.set(i);for(size_t i=0;i<M.size();i++)mp.set(i);for(int p=0;p<NP;p++)if(pc[p]==4){hp&=~byHp[p];mp&=~byMp[p];}for(int x=0;x<W;x++)if(wc[x]==4)hp&=~byHw[x];start=chrono::steady_clock::now();return visit(hp,mp,full,K,Q);}
 bool run_fixed(array<int,4> homes,const vector<pair<int,int>>& Z){
  Mask tm=0;for(size_t i=0;i<th.size();i++)if(th[i]==homes)tm=Mask(1)<<i;if(!tm)return false;
  BS hp,mp;for(size_t i=0;i<H.size();i++)hp.set(i);for(size_t i=0;i<M.size();i++)if(M[i].a&1)mp.set(i);
  for(int p=0;p<NP;p++)if(pc[p]==4){hp&=~byHp[p];mp&=~byMp[p];}for(int x=0;x<W;x++)if(wc[x]==4)hp&=~byHw[x];
  for(auto [a,h]:Z){int i=-1;for(int j=0;j<(int)M.size();j++)if(M[j].a==a&&M[j].h==h)i=j;if(i<0||!(M[i].tm&tm))return false;
   for(int j:ms)if(!MM[i].test(j))return false;ms.push_back(i);hp&=MH[i];mp&=MM[i];
   for(int p:M[i].pairs){if(++pc[p]>4)return false;if(pc[p]==4){hp&=~byHp[p];mp&=~byMp[p];}}
   for(int x=0;x<W;x++)if(a>>x&1){if(x==h){if(++hc[x]>4)return false;if(hc[x]==4)mp&=~byMh[x];}else{if(++nc[x]>4)return false;if(nc[x]==4){hp&=~byHw[x];mp&=~byMn[x];}}tm&=fits[x][hc[x]][nc[x]];}
   if(!tm)return false;
  }
  start=chrono::steady_clock::now();return visit(hp,mp,tm,K,Q-Z.size());
 }
};
vector<pair<string,vector<int>>> patterns(){vector<pair<string,vector<int>>> ret;
 for(int a=0;a<=2;a++)for(int b=a;b<=2;b++)for(int c=b;c<=2;c++)for(int d=c;d<=2;d++){
  if((a==0)+(b==0)+(c==0)+(d==0)>1)continue;
  vector<int> R;int x=1;for(int s:{a,b,c,d}){int m=1;for(int i=0;i<s;i++)m|=1<<x++;R.push_back(m);}ret.push_back({"star"+to_string(a)+to_string(b)+to_string(c)+to_string(d),R});
 }
 vector<int> R(4);int x=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){R[i]|=1<<x;R[j]|=1<<x++;}ret.push_back({"tetrahedron",R});
 for(int n=0;n<=3;n++){vector<int> r={1|2,1|4,1|8,2|4|8};for(int i=0;i<n;i++)r[i]|=1<<(4+i);ret.push_back({"triangle"+to_string(n),r});}
 return ret;
}
// No node cutoff in the default certificate replay. Every non-star type and
// every analytically reduced star case must be exhausted without a witness.
int main(){
 auto P=patterns(); if(P.size()!=14)return 2;
 uint64_t allnodes=0;int tested=0;
 for(int z=9;z<=13;z++)for(int k=2;k<=4;k++){
  auto [name,R]=P[z];Solver s(R,k,0);bool ok=s.run();
  cout<<name<<" k="<<k<<" H="<<s.H.size()<<" M="<<s.M.size()<<" nodes="<<s.nodes<<" "<<(ok?"SAT":s.timeout?"UNKNOWN":"UNSAT")<<endl;
  if(ok||s.timeout)return 1;allnodes+=s.nodes;tested++;
 }
 int starcases=0;
 // A zero-size petal is impossible: at least one missing letter must be absent
 // from both common words, and must meet every petal. See the proof.
 for(int z=4;z<=8;z++)for(int k=2;k<=4;k++){
  auto [name,R]=P[z];
  array<int,4> homes,secondary;secondary.fill(-1);int all=0;for(int i=0;i<4;i++){int b=R[i]&~1;homes[i]=__builtin_ctz((unsigned)b);all|=1<<homes[i];b&=b-1;if(b)secondary[i]=__builtin_ctz((unsigned)b);}
  vector<pair<array<int,4>,vector<pair<int,int>>>> cases;int q=9-k;
  // a=0: all U homes outside common words. Z is all-home singleton or distinct flips.
  if(q-4<=1)for(int i=0;i<4;i++)cases.push_back({homes,{{all,homes[i]}}});
  for(int m=1;m<16;m++){int n=__builtin_popcount((unsigned)m);if(n<q-4||n>q)continue;bool ok=true;vector<pair<int,int>> Z;for(int i=0;i<4;i++)if(m>>i&1){if(secondary[i]<0){ok=false;break;}Z.push_back({(all&~(1<<homes[i]))|(1<<secondary[i]),secondary[i]});}if(ok)cases.push_back({homes,Z});}
  // a=1: exactly one Z, q=5, its home in the unique U petal with U home x.
  if(k==4)for(int i=0;i<4;i++){auto h=homes;h[i]=0;cases.push_back({h,{{all,homes[i]}}});}
  uint64_t nodes=0;for(auto &[h,Z]:cases){Solver s(R,k,0);bool ok=s.run_fixed(h,Z);nodes+=s.nodes;if(ok||s.timeout){cerr<<"unexpected SAT/UNKNOWN "<<name<<" "<<k<<endl;return 1;}}
  cout<<name<<" k="<<k<<" cases="<<cases.size()<<" nodes="<<nodes<<" UNSAT"<<endl;
  starcases+=cases.size();allnodes+=nodes;
 }
 if(tested!=15||starcases!=88){cerr<<"case count mismatch\n";return 2;}
 cout<<"PASS "<<tested<<" nonstar cases and "<<starcases<<" reduced star cases, "<<allnodes<<" exact search nodes"<<endl;
}
