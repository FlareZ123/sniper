#include <array>
#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// coefficient scaled by lambda; deficit -4lambda is the bad threshold.
struct Type { int mask[2]; };
vector<Type> types;
int h,lam, rho;
int Kshift; long long tested,failed;
vector<int> arr;
int masks[2][8];
// Use signed spins -4,...,4; a spin multiset represented by nine 4-bit counts.
// Cache acceptance mask for the offset K for each multiset.
#include <unordered_map>
unordered_map<uint64_t,int> goodcache;

int boundmask(uint64_t code){
 auto it=goodcache.find(code); if(it!=goodcache.end())return it->second;
 int ct[9],sum=0; for(int i=0;i<9;i++){ct[i]=(code>>(4*i))&15;sum+=ct[i]*(i-4);}
 // Center outside, choose p adverse pins; account for component containing center.
 int out=0, acc=0,p=0;
 for(int n=4;n>=0;n--){int c=ct[4+n]+(n?ct[4-n]:0);for(int i=0;i<c;i++){p++;acc+=rho*h-lam*n;out=min(out,acc+2*max(0,p-lam));}}
 if(out<=-4*lam){goodcache.emplace(code,0);return 0;}
 int side[2]={rho*h,rho*h};
 for(int i=0;i<9;i++){
  int s=i-4;
  for(int z=0;z<2;z++){
   int t=z?-s:s;
   side[z]+=ct[i]*min({0,rho*(h-2)+lam*t,rho*(h-2)+2*lam-lam*t});
  }
 }
 int mask=0;
 for(int v=-4;v<=4;v++)if(side[0]+lam*v>-4*lam&&side[1]-lam*v>-4*lam)mask|=1<<((sum+v+8*h+8)%8);
 goodcache.emplace(code,mask);return mask;
}
int spinmask(int residue){if(residue==4)return (1<<0)|(1<<8);int s=residue<=3?residue:residue-8;return 1<<(s+4);}
// To seek good offsets, start with minimum absolute spins, then enumerate all options.
int order[9]={4,3,5,2,6,1,7,0,8};
int go(const vector<int>& a,int i,uint64_t code,int need){
 if(!need)return 0;
 if(i==(int)a.size())return boundmask(code)&need;
 int ans=0;
 for(int s:order)if(a[i]>>s&1){ans|=go(a,i+1,code+(1ull<<(4*s)),need&~ans);if(ans==need)break;}
 return ans;
}
int eval(int orient,int need){
 vector<int>a;
 for(int id:arr){int mask=types[id].mask[orient],m=0;for(int s=0;s<8;s++)if(mask>>s&1)m|=spinmask(s);a.push_back(m);}
 sort(a.begin(),a.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x<y:a<b;});
 return go(a,0,0,need);
}
int rotate(int m){return ((m<<Kshift)|(m>>(8-Kshift)))&255;}
void check(){
 tested++;
 int a=eval(0,255);if(a==255){if(h==8&&lam==3)assert(count(arr.begin(),arr.end(),12)<3||count(arr.begin(),arr.end(),19)<3);return;}
 int b=rotate(eval(1,rotate(255^a)));
 if(h==8&&lam==3){bool expected=count(arr.begin(),arr.end(),12)>=3&&count(arr.begin(),arr.end(),19)>=3;assert(((a|b)!=255)==expected);if(expected)assert((a|b)==0);}
 if((a|b)!=255){
  failed++; if(failed<=5){cerr<<"fail h="<<h<<" lambda="<<lam<<" offsets="<<(255^(a|b))<<" types=";for(int i:arr)cerr<<i<<",";cerr<<"\n";}
 }
}
void gen(int i){if((int)arr.size()==h){check();return;}for(int j=i;j<(int)types.size();j++){arr.push_back(j);gen(j);arr.pop_back();}}
int main(int argc,char** argv){
 vector<Type> all;
 for(int q=0;q<8;q++)for(int b=0;b<2;b++)for(int l=0;l<=q;l++){
  int x=(7+4*b-q)%8,a=0,bm=0;for(int j=0;j<=l;j++)a|=1<<((x+j)%8);for(int j=0;j<=q-l;j++)bm|=1<<((x+4+j)%8);all.push_back({{a,bm}});
 }
 for(auto t:all){bool dom=false;for(auto u:all)if((t.mask[0]!=u.mask[0]||t.mask[1]!=u.mask[1])&&(t.mask[0]&u.mask[0])==u.mask[0]&&(t.mask[1]&u.mask[1])==u.mask[1])dom=true;if(!dom)types.push_back(t);}
 cerr<<"minimal types="<<types.size()<<"\n";for(int i=0;i<(int)types.size();i++)cerr<<i<<"="<<types[i].mask[0]<<","<<types[i].mask[1]<<" ";cerr<<"\n";
 h=atoi(argv[1]);lam=atoi(argv[2]);rho=lam-2;Kshift=h%2?0:4;gen(0);
 if(h==8&&lam==3)assert(tested==2220075&&failed==210);if(h==5&&lam==4)assert(tested==42504&&failed==0);
 cout<<"h="<<h<<" lambda="<<lam<<" tested="<<tested<<" failed="<<failed<<" cached="<<goodcache.size()<<"\n";
}
