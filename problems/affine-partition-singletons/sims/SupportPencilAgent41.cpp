// Adapted from A30 lacunary_pencil_agent30.cpp (blob 3bfe85a88144048157a89be030747107e3ab6df3).
// Ordinary-support pencils of total degree 27 or 28 with exponents <=5.
// Enumerate projective root-support orbits and ALL exponent assignments.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <cassert>
#include <map>
using namespace std;
constexpr int q=17;
int D=27;
using Poly=array<uint8_t,17>;
struct Entry { Poly p; uint32_t h; uint32_t exps; };
using Entries=array<vector<Entry>,30>;
int inv(int x){for(int y=1;y<q;y++)if(x*y%q==1)return y;assert(false);return 0;}
int mod(int x){x%=q;return x<0?x+q:x;}
vector<array<uint8_t,18>> group(){
 vector<array<uint8_t,18>> gs;
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++){
  if(mod(a*d-b*c)==0)continue;
  int first=a?a:(b?b:(c?c:d)); if(first!=1)continue;
  array<uint8_t,18> perm;
  for(int x=0;x<18;x++){
   int num=x==17?a:mod(a*x+b),den=x==17?c:mod(c*x+d);
   perm[x]=den?num*inv(den)%q:17;
  }
  gs.push_back(perm);
 }
 assert(gs.size()==4896);return gs;
}
Poly mult(const Poly& p,int root){Poly r=p;for(int i=1;i<=16;i++)r[i]=mod(p[i]-root*p[i-1]);return r;}
void entries(const vector<int>& roots,int i,int sum,Poly p,uint32_t h,uint32_t es,Entries& out,int minsum,int maxsum){
 if(i==(int)roots.size()) {if(sum>=minsum&&sum<=maxsum)out[sum].push_back({p,h,es});return;}
 int remaining=roots.size()-1-i;
 for(int w=1;w<=5;w++){
  p=mult(p,roots[i]);int s=sum+w;
  if(s+remaining>maxsum||s+5*remaining<minsum)continue;
  entries(roots,i+1,s,p,h+(1u<<(4*(w-1))),es|(uint32_t(w)<<(3*i)),out,minsum,maxsum);
 }
}
inline bool gap(const Poly& a,const Poly& b){
 for(int k=D-16;k<=16;k++){
  int s=0;for(int i=0;i<=k;i++)s+=int(a[i])*b[k-i];
  if(s%q)return false;
 }return true;
}
int main(int argc,char**argv){
 D=argc>1?atoi(argv[1]):27; assert(D==27||D==28);
 auto gs=group();vector<uint8_t> seen(1u<<18),found(1u<<24);
 map<uint32_t,pair<int,pair<uint32_t,uint32_t>>> witnesses;
 array<uint64_t,19> reps{},pairs{},checked{},newprof{};
 for(uint32_t mask=1;mask<(1u<<18);mask++){
  int r=__builtin_popcount(mask);if(r<(D+4)/5||r>17||seen[mask])continue;
  assert(mask<(1u<<17));
  for(const auto& g:gs){uint32_t m=0;for(int i=0;i<18;i++)if(mask>>i&1)m|=1u<<g[i];seen[m]=1;}
  reps[r]++;
  vector<int> roots;for(int i=0;i<17;i++)if(mask>>i&1)roots.push_back(i);
  int mid=r/2;
  vector<int> left(roots.begin(),roots.begin()+mid),right(roots.begin()+mid,roots.end());
  Entries le,re;Poly one{};one[0]=1;
  entries(left,0,0,one,0,0,le,max(mid,D-5*(r-mid)),min(5*mid,D-(r-mid)));
  entries(right,0,0,one,0,0,re,max(r-mid,D-5*mid),min(5*(r-mid),D-mid));
  for(int n=0;n<=D;n++){
   pairs[r]+=uint64_t(le[n].size())*re[D-n].size();
   for(const auto& a:le[n])for(const auto& b:re[D-n]){
    uint32_t h=a.h+b.h;
    if(found[h])continue;
    checked[r]++;
    if(gap(a.p,b.p)){found[h]=1;witnesses[h]={int(mask),{a.exps,b.exps}};newprof[r]++;}
   }
  }
 }
 for(int r=(D+4)/5;r<=17;r++)cout<<"r="<<r<<" reps="<<reps[r]<<" assignments="<<pairs[r]<<" checked="<<checked[r]<<" profiles="<<newprof[r]<<'\n';
 for(auto [h,w]:witnesses){cout<<"P ";for(int i=0;i<6;i++)cout<<((h>>(4*i))&15)<<' ';cout<<w.first<<' '<<w.second.first<<' '<<w.second.second<<'\n';}
}
