// Exact small-h interval enumeration for gamma_6; no solver dependency.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using I=int64_t;
const I coeff[6][4]={{5,8,7,6},{5,7,7,9},{4,10,6,4},{7,5,9,3},{6,6,8,8},{6,6,8,6}};
const I target[29]={6,30,124,368,926,2214,4181,8043,13818,23614,34825,54011,84026,109870,156474,217790,304910,376260,510220,667130,794873,1008048,1302947,1629264,1916949,2361150,2859694,3467661,3989744};
I floor_div(I a,I b){return a>=0?a/b:-((-a+b-1)/b);}
I ceil_div(I a,I b){return -floor_div(-a,b);}
std::vector<I> w;std::vector<I> delta;I lo,hi,r;
void rec(int i,int p,int n,I s){
 if(i==0){I l=std::max(lo,ceil_div(s-n,r)),u=std::min(hi,floor_div(s+p,r));if(l<=u){++delta[l-lo];--delta[u-lo+1];}return;}
 if(s+p*w[i]<r*lo || s-n*w[i]>r*hi)return;
 for(int e=-n;e<=p;++e)rec(i-1,p-std::max(e,0),n-std::max(-e,0),s+e*w[i]);
}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):1,b=argc>2?atoi(argv[2]):29;
 assert(1<=a&&a<=b&&b<=29);
 for(I h=a;h<=b;++h){auto c=coeff[h%6];I g5=h==4?153:(2*h*h*h*h+c[0]*h*h*h+c[1]*h*h+c[2]*h+c[3])/6;w={1,h+1,h*h+h+1,((h+3)/2)*h*h+(3*h+2)/2,g5};lo=g5+1;hi=target[h-1];delta.assign(hi-lo+2,0);
 for(r=1;r<=h;++r)rec(4,h,h-r,0);
 I v=0;for(I x=lo;x<=hi;++x){v+=delta[x-lo];assert(v>=0);assert((x<hi)==(v>0));}assert(v+delta.back()==0);
 std::cout<<h<<" "<<hi<<" PASS\n"<<std::flush;
 }}
