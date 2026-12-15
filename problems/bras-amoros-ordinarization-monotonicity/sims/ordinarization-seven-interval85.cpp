#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <unordered_set>
using U=__uint128_t;
using W=uint64_t;
U choose[128][8];
U bit(int x){return U(1)<<x;}
U lowmask(int x){return (bit(x+1)-1)&~U(1);}
int pc(U x){return __builtin_popcountll((W)x)+__builtin_popcountll((W)(x>>64));}
int pop(W x){return __builtin_popcountll(x);}
W mask(int x){return ((W(1)<<(x+1))-1)&~W(1);}
U C(int n,int k){return n>=k&&k>=0?choose[n][k]:0;}
std::string dec(U x){if(!x)return "0";std::string s;while(x){s+=char('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
struct R{U lo=0,hi=0;uint64_t sets=0;void add(U l,U h){lo+=l;hi+=h;++sets;}};
R gen,non;
// Independent semigroup-tree audit: parent fills the largest gap, child
// removes an irreducible nongap above the current largest gap.
constexpr int AUDIT=25;
std::array<std::unordered_map<W,uint64_t>,AUDIT+1> exact_by_A;
std::unordered_set<W> seen;
void semigroup_tree(W gaps,int F,int genus){
 if(genus>=7){W A=mask(genus)&~gaps;if(pop(A)==7)++exact_by_A[genus][A];}
 if(genus==AUDIT)return;
 int mult=1;while(gaps&(W(1)<<mult))++mult;
 for(int x=F+1;x<=std::min(F+mult,2*genus+1);++x){
  bool minimal=true;
  for(int y=1;2*y<=x;++y)if(!(gaps&(W(1)<<y))&&!(gaps&(W(1)<<(x-y)))){minimal=false;break;}
  if(minimal)semigroup_tree(gaps|(W(1)<<x),x,genus+1);
 }
}
void audit(U A,U lo,U hi,int g){
 if(g>AUDIT)return;
 W key=W(A);assert(seen.insert(key).second);
 auto &m=exact_by_A[g];auto it=m.find(key);U v=it==m.end()?0:it->second;
 assert(lo<=v&&v<=hi);if(it!=m.end())m.erase(it);
}
int a[7],g;
void generic_leaf(U A,U F){
 int m=a[0],h=g-m,M=m-pc(F&lowmask(m));
 W E[7]={},allowed=mask(h-1)&~W(F>>m);
 int d[7];for(int i=0;i<7;++i){d[i]=a[i]-m;allowed&=~(W(F)<<d[i]);}
 int n[7]={};W prev=0;
 for(int j=1;j<=6;++j){W upto=mask(d[j]);E[j]=allowed&upto&~prev;prev=upto;n[j]=pop(E[j]);}
 U lo=C(M,7),hi=lo;
 for(int j=1;j<=6;++j){U x=U(n[j])*C(M-j,6-j);lo+=x;hi+=x;}
 for(int j=1;j<=5;++j)for(int l=j;l<=5;++l){
  U pairs=j==l?C(n[j],2):U(n[j])*n[l];
  lo+=pairs*C(M-j-l,5-j-l);
  hi+=pairs*C(M-l-(j==l),5-l-(j==l));
 }
 int h1=d[1],h2=d[2];
 W n12=pop(E[1]&(E[2]>>h1));
 U ell3=C(n[1],3)+U(n12)*(n[1]?n[1]-1:0);
 if(2*h1<64)ell3+=pop(E[1]&(E[2]>>h1)&(E[2]>>(2*h1)));
 ell3+=pop(E[3]&(E[1]<<h1)&(E[1]<<h2));
 if(h2==2*h1)ell3+=pop(E[1]&(E[2]>>h1)&(E[3]>>h2));
 if(M>=3){lo+=ell3*C(M-3,1);if(M>=4){U other=C(n[1],2)*n[2]-U(n12)*(n[1]?n[1]-1:0);lo+=other;hi+=C(n[1]+n[2]+n[3]+n[4],3)+ell3*(M-4);}else hi+=ell3*C(M-3,1);}
 assert(lo<=hi);
 audit(A,lo,hi,g);gen.add(lo,hi);
}
void gen_rec(int first,int k,U A,U F){
 if(k==7){generic_leaf(A,F);return;}
 for(int x=first;x<=g-(7-k)+1;++x){a[k]=x;gen_rec(x+1,k+1,A|bit(x),F|(A>>(g-x))|bit(2*x-g));}
}
void non_leaf(){
 int b[7];std::copy(a,a+7,b);std::sort(b,b+7);U A=0,F=0;
 for(int x:b)A|=bit(x);
 for(int i=0;i<7;++i){
  for(int j=i;j<7;++j){int z=b[i]+b[j];if(z<=g){if(!(A&bit(z)))return;}else F|=bit(z-g);}
 }
 int m=b[0],M=m-pc(F&lowmask(m));U lo=C(M,7),hi=C(M+6,7);audit(A,lo,hi,g);non.add(lo,hi);
}
void chains(int a0,int next,int rem){if(!rem){non_leaf();return;}for(int z=next;z<=g;++z){if(z%a0==0)continue;int mx=std::min(rem,(z-a0-1)/a0+1);for(int len=1;len<=mx;++len){for(int j=0;j<len;++j)a[7-rem+j]=z-j*a0;chains(a0,z+1,rem-len);}}}
struct Row{uint64_t lo,hi,generic,nongeneric;};
constexpr Row expected[44]={
 {631575450690,831553918033,2035800,657079},
 {867512757674,1090813512970,2629575,678409},
 {1153987649390,1478104523646,2629575,823584},
 {1566401203782,1922914040007,3365856,826667},
 {2058646853875,2573613492828,3365856,997289},
 {2763275360909,3331563175232,4272048,1025420},
 {3592529525392,4394730534039,4272048,1202463},
 {4773786269201,5652650006723,5379616,1234466},
 {6143172667188,7383910391453,5379616,1472589},
 {8083257954855,9434210293605,6724520,1473780},
 {10305715876870,12182528450333,6724520,1755441},
 {13443329281616,15482824838961,8347680,1796968},
 {16986667197936,19796236543491,8347680,2078064},
 {21968839751673,25019021687573,10295472,2124204},
 {27538017839982,31701406232942,10295472,2505937},
 {35340556259975,39809034191471,12620256,2502321},
 {43957061269865,50034368603321,12620256,2938750},
 {55990655447528,62542621705323,15380937,2997150},
 {69144662145474,77906726143844,15380937,3436611},
 {87480479840585,96877001972752,18643560,3501272},
 {107303236579688,119869774504128,18643560,4076909},
 {134833823875902,148242524888682,22481940,4065528},
 {164354870243842,182107591869869,22481940,4730040},
 {205302000147847,224239805925724,26978328,4810573},
 {248726580161760,273603896679146,26978328,5458678},
 {308809330131633,335314992115286,32224114,5546053},
 {372066428204677,406689766954078,32224114,6404423},
 {459448156682126,496058560265839,38320568,6379769},
 {550585828558145,598262455186471,38320568,7342070},
 {676223397980247,726812763638650,45379620,7450043},
 {806255985738422,871272341557430,45379620,8397826},
 {985450983195330,1054188366246310,53524680,8515083},
 {1169361282729505,1257797815013745,53524680,9736201},
 {1422108430367968,1515211765080015,62891499,9691038},
 {1679918835610786,1798779602050761,62891499,11071863},
 {2034182137759894,2159334616508675,73629072,11213022},
 {2392369708566476,2551105364807729,73629072,12539580},
 {2883828088376118,3050951646882331,85900584,12693132},
 {3377991600243112,3589161194194433,85900584,14416801},
 {4055504420890321,4276421771386054,99884400,14342033},
 {4731688478379496,5010035404636182,99884400,16245650},
 {5657586879422090,5949687720019994,115775100,16429128},
 {6576165185631763,6940639344016614,115775100,18277057},
 {7834344452246281,8215838684638380,133784560,18474618},
};
void enumerate_genus(int gg){
 g=gg;gen={};non={};seen.clear();gen_rec(g/2+1,0,0,0);
 for(int a0=g/8+1;a0<=g/2;++a0){int t=g/a0;for(int j=0;j<t;++j)a[j]=(j+1)*a0;chains(a0,g-a0+1,7-t);}
 assert(gen.sets==C((g+1)/2,7));
 if(g<=AUDIT)assert(exact_by_A[g].empty());
}
int main(int argc,char**argv){
 for(int n=0;n<128;++n){choose[n][0]=1;for(int k=1;k<=7&&k<=n;++k)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}
 semigroup_tree(0,0,0);
 const uint64_t small[]={0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,2,2,7,7,25,47,142,340,1266,3483};
 for(int gg=1;gg<=AUDIT;++gg){U total=0;for(auto x:exact_by_A[gg])total+=x.second;assert(total==small[gg-1]);if(gg>=7)enumerate_genus(gg);}
 std::cout<<"PASS independent semigroup-tree per-low-set interval audit through genus 25\n";
 int lo=argc>1?atoi(argv[1]):60,hi=argc>2?atoi(argv[2]):103;
 assert(60<=lo&&lo<=hi&&hi<=103);
 // The entire pinned table's comparisons are checked even on a shard.
 for(int i=1;i<44;++i)assert(expected[i].lo>expected[i-1].hi);
 for(int gg=lo;gg<=hi;++gg){
  enumerate_genus(gg);U L=gen.lo+non.lo,H=gen.hi+non.hi;auto e=expected[gg-60];
  assert(L==e.lo&&H==e.hi&&gen.sets==e.generic&&non.sets==e.nongeneric);
  std::cout<<gg<<" "<<dec(L)<<" "<<dec(H)<<" "<<gen.sets<<" "<<non.sets<<std::endl;
 }
 std::cout<<"PASS exact interval rows "<<lo<<".."<<hi<<"; all 43 pinned adjacent separations positive\n";
}
