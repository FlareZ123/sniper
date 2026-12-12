#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;using U=uint32_t;
struct Key{int p,s;vector<int>D;bool operator<(const Key&o)const{return tie(p,s,D)<tie(o.p,o.s,o.D);}};
map<Key,set<pair<int,int>>> cases;
int p,s,R,K,J,m,c;vector<int>D,nei,out,sel,shifts,base,aonly,bonly,both,A;vector<pair<int,int>> tests;
bool inD[1024],mark[1024],C[1024];U bad[32];long long nodes,leaves,corrok,xcases,acases;long long tnodes,tleaves,tcorrok,txcases,tacases;
int mod(int a){a%=p;return a<0?a+p:a;}int cls(int d){d=abs(d);return min(d,p-d);}
// Correlation upper bounds on a partial inside-D subset. Each outside vertex
// can contribute at most two pairs of any given signed difference class.
struct Corr{int d,maxall;vector<pair<int,int>> pairs;};vector<Corr> corr;
bool corrbound(U mask,int j){int need=s-8-2*j;if(need<=0)return true;for(auto &z:corr){int k=z.maxall;if(k<need)return false;k=0;for(auto [i,h]:z.pairs)if((mask>>i&1)&&(h<0||(mask>>h&1)))k++;if(k<need)return false;}return true;}
void testA(){acases++;int low=0,left=shifts.size();vector<int>B;for(int b:shifts){int k=0;for(int a:A)if(C[mod(a+b)]&&++k>1)break;left--;if(k<=1){low++;B.push_back(b);}if(low+left<10)return;}if(low>=10){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<m<<" A";for(int a:A)cerr<<' '<<a;cerr<<" B";for(int b:B)cerr<<' '<<b;cerr<<" C";for(int z=0;z<p;z++)if(C[z])cerr<<' '<<z;cerr<<endl;abort();}}
void extend(int start,int need){if(!need){testA();return;}for(int i=start;i+need<=(int)base.size();i++){A.push_back(base[i]);extend(i+1,need-1);A.pop_back();}}
void testC(){for(auto [mm,cc]:tests){m=mm;c=cc;xcases++;for(int x=0;x<p;x++)C[x]=mark[x]==(c==s);
  for(int d:D){if(d>p/10)break;base.clear();aonly.clear();bonly.clear();both.clear();for(int x=0;x<p;x++){bool a=C[x],b=C[mod(x+d)];if(!a&&!b)base.push_back(x);else if(a&&!b)aonly.push_back(x);else if(!a&&b)bonly.push_back(x);else both.push_back(x);}
   if((int)base.size()<m-2)continue;A.clear();if((int)base.size()>=m)extend(0,m);
   if((int)base.size()>=m-1){for(auto *v:{&aonly,&bonly,&both})for(int x:*v){A={x};extend(0,m-1);}}
   for(int a:aonly)for(int b:bonly){A={a,b};extend(0,m-2);}
  }
 }}
void testleaf(){leaves++;int counts[512]={};for(int i=0;i<s;i++)for(int j=0;j<i;j++)counts[cls(sel[i]-sel[j])]++;for(int d:D)if(counts[d]<s-8)return;
 corrok++;fill(mark,mark+p,false);for(int x:sel)mark[x]=1;testC();}
void recout(int start,int count,int cost){nodes++;if(count==0){testleaf();return;}for(int i=start;i+(count-1)<(int)out.size();i++){int x=out[i],v=cost;for(int y:sel)if(!inD[mod(x-y)])v++;if(v>K)continue;sel.push_back(x);recout(i+1,count-1,v);sel.pop_back();}}
void recnei(U avail,U chosen,int need,int j,int cost){nodes++;if(!need){if(!corrbound(chosen,j))return;sel={0};while(chosen){int i=__builtin_ctz(chosen);chosen&=chosen-1;sel.push_back(nei[i]);}recout(0,j,cost);return;}
 if(__builtin_popcount(avail)<need)return;
 // Cost lower bound from cheapest possible edges to chosen, ignoring future internal edges.
 if(chosen){int hist[32]={};U a=avail;while(a){int i=__builtin_ctz(a);a&=a-1;hist[__builtin_popcount(bad[i]&chosen)]++;}int lo=0,k=need;for(int i=0;k;i++){int z=min(k,hist[i]);lo+=i*z;k-=z;}if(cost+j+lo>K)return;}
 if(need<=3&&!corrbound(avail|chosen,j))return;
 while(avail){int i=__builtin_ctz(avail);avail&=avail-1;if(__builtin_popcount(avail)<need-1)break;int v=cost+__builtin_popcount(bad[i]&chosen);if(v+j>K)continue;recnei(avail,chosen|(1u<<i),need-1,j,v);}
}
int main(int argc,char**argv){int lo=atoi(argv[2]),hi=atoi(argv[3]),dlo=atoi(argv[4]),dhi=atoi(argv[5]);ifstream f(argv[1]);int d,r,span;array<int,10>B,rep;long long incases=0;while(f>>p>>d>>r>>span>>m>>c>>s){for(int &b:B)f>>b;for(int &b:rep)f>>b;if(p<lo||p>hi||d<dlo||d>dhi)continue;incases++;set<int>raw;for(int a:B)for(int b:B)if(a!=b)raw.insert(cls(a-b));assert(2*(int)raw.size()+1==d);vector<int> best;int scale=0;for(int k=1;k<=p/2;k++){vector<int>a;for(int v:raw)a.push_back(cls(mod(v*k)));sort(a.begin(),a.end());if(scale==0||a<best){best=a;scale=k;}}cases[{p,s,best}].insert({m,c});}
 cerr<<"input cases="<<incases<<" D groups="<<cases.size()<<endl;
 int oldp=-1,ncases=0,bcase=0;for(auto &[key,cs]:cases){p=key.p;s=key.s;D=key.D;R=D.size();K=s*(s-1)/2-R*(s-8);J=2*K/s; if(p!=oldp){if(oldp>=0)cerr<<"p="<<oldp<<" groups="<<ncases<<" m/c cases="<<bcase<<" nodes="<<tnodes<<" leaves="<<tleaves<<" corr="<<tcorrok<<" X="<<txcases<<" A="<<tacases<<endl;tnodes=tleaves=tcorrok=txcases=tacases=ncases=bcase=0;oldp=p;}ncases++;bcase+=cs.size();if(K<0)continue;nodes=leaves=corrok=xcases=acases=0;tests.assign(cs.begin(),cs.end());fill(inD,inD+p,false);inD[0]=1;for(int d:D)inD[d]=inD[p-d]=true;nei.clear();out.clear();shifts={0};for(int x=1;x<p;x++){(inD[x]?nei:out).push_back(x);if(inD[x])shifts.push_back(x);}
  assert(nei.size()<=30);sort(nei.begin(),nei.end(),[&](int a,int b){int ca=0,cb=0;for(int x=1;x<p;x++)if(inD[x]){ca+=!inD[mod(a-x)];cb+=!inD[mod(b-x)];}return tie(ca,a)>tie(cb,b);});
  fill(bad,bad+32,0);for(int i=0;i<(int)nei.size();i++)for(int k=0;k<(int)nei.size();k++)if(!inD[mod(nei[i]-nei[k])])bad[i]|=1u<<k;
  corr.clear();for(int d:D){Corr z{d,0,{}};for(int i=0;i<(int)nei.size();i++){if(cls(nei[i])==d)z.pairs.push_back({i,-1});for(int j=0;j<i;j++)if(cls(nei[i]-nei[j])==d)z.pairs.push_back({i,j});}z.maxall=z.pairs.size();corr.push_back(z);}sort(corr.begin(),corr.end(),[](auto&a,auto&b){return a.maxall<b.maxall;});
  for(int j=0;j<=J&&j<=s-1&&j<=(int)out.size();j++)if(s-1-j<=(int)nei.size()&&corrbound((1u<<nei.size())-1,j))recnei((1u<<nei.size())-1,0,s-1-j,j,0);
  tnodes+=nodes;tleaves+=leaves;tcorrok+=corrok;txcases+=xcases;tacases+=acases;
 }
 if(oldp>=0)cerr<<"p="<<oldp<<" groups="<<ncases<<" m/c cases="<<bcase<<" nodes="<<tnodes<<" leaves="<<tleaves<<" corr="<<tcorrok<<" X="<<txcases<<" A="<<tacases<<endl;
}
