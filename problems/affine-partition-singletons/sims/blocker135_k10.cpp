#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int q=17, cap=10, total=27;
using U=uint64_t;
using Poly=array<int16_t,17>;
using Perm=array<int,18>;
int mod(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(mod(x*y)==1)return y;abort();}
vector<Perm> group(){
 vector<Perm> gs;
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)
 if(mod(a*d-b*c)&&(a?a:b?b:c?c:d)==1){
   Perm p;
   for(int x=0;x<18;x++){
    int u=x==17?a:mod(a*x+b),v=x==17?c:mod(c*x+d);
    p[x]=v?mod(u*inv(v)):17;
   }
   gs.push_back(p);
 }
 assert(gs.size()==4896);return gs;
}
struct Ent{Poly hi;U hist,code;};
using Lists=array<vector<Ent>,total+1>;
Poly mul(const Poly&p,int a){Poly b=p;for(int i=1;i<=16;i++)b[i]=mod(p[i]-a*p[i-1]);return b;}
void ents(const vector<int>&R,int i,int sum,Poly hi,U hist,U code,Lists&L,int loS,int hiS){
 if(i==(int)R.size()){if(loS<=sum&&sum<=hiS)L[sum].push_back({hi,hist,code});return;}
 int n=R.size()-i-1;
 for(int w=1;w<=cap;w++){
   hi=mul(hi,R[i]);int s=sum+w;
   if(s+n>hiS||s+cap*n<loS)continue;
   ents(R,i+1,s,hi,hist+(U(1)<<(5*(w-1))),code|(U(w)<<(4*i)),L,loS,hiS);
 }
}
bool gap(const Poly&a,const Poly&b){
 for(int k=11;k<=16;k++){int s=0;for(int i=0;i<=k;i++)s+=a[i]*b[k-i];if(s%17)return false;}
 return true;
}
int main(){
 auto gs=group();vector<char> seen(1<<18);unordered_set<U> found;
 int orbits=0;array<U,12>pairs{},newhist{};
 for(int mask=1;mask<(1<<18);mask++){
   int r=__builtin_popcount((unsigned)mask);
   if(r<9||r>11||seen[mask])continue;
   assert(mask<(1<<17));
   for(auto&g:gs){int t=0;for(int i=0;i<18;i++)if(mask>>i&1)t|=1<<g[i];seen[t]=1;}
   int id=orbits++;
   vector<int>R;for(int i=0;i<17;i++)if(mask>>i&1)R.push_back(i);
   int mid=r/2;
   vector<int>A(R.begin(),R.begin()+mid),B(R.begin()+mid,R.end());
   Lists L,M;Poly one{};one[0]=1;
   ents(A,0,0,one,0,0,L,max(mid,total-cap*(r-mid)),min(cap*mid,total-r+mid));
   ents(B,0,0,one,0,0,M,max(r-mid,total-cap*mid),min(cap*(r-mid),total-mid));
   U cnt=0;int pre=found.size();
   for(int j=0;j<=total;j++){cnt+=U(L[j].size())*M[total-j].size();for(auto&a:L[j])for(auto&b:M[total-j]){
      U h=a.hist+b.hist;
      if(found.count(h))continue;
      if(gap(a.hi,b.hi)){
       found.insert(h);
       cout<<"P";for(int k=0;k<cap;k++)cout<<' '<<(h>>(5*k)&31);
       cout<<' '<<mask<<' '<<a.code<<' '<<b.code<<'\n';
      }
   }}
   pairs[r]+=cnt;newhist[r]+=found.size()-pre;
   cerr<<"orbit "<<id<<" support "<<r<<" pairs "<<cnt<<" new "<<found.size()-pre<<endl;
 }
 // Exhaustive coverage of every projective support.
 for(int mask=0;mask<(1<<18);mask++){int r=__builtin_popcount((unsigned)mask);if(9<=r&&r<=11)assert(seen[mask]);}
 cerr<<"orbits "<<orbits<<" histograms "<<found.size()<<endl;
 for(int r=9;r<=11;r++)cerr<<r<<" pairs "<<pairs[r]<<" hist "<<newhist[r]<<endl;
}
