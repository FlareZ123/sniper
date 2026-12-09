// Tiny disjoint-pair matching systems with adjacent deficits.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
vector<int> masks, rem, colors; int best; uint64_t cases;
int sdr(int i,uint32_t used){if(i==4)return 1;int s=0;for(int j=0;j<(int)colors.size();++j)if(!(used>>j&1)&&(colors[j]>>i&1)){s+=sdr(i+1,used|(uint32_t(1)<<j));if(s>=best)return s;}return s;}
void rec(int p){
 if(p==(int)masks.size()){if(count(rem.begin(),rem.end(),0)!=4)return;cases++;best=min(best,sdr(0,0));return;}
 int m=masks[p],maxc=100;for(int i=0;i<4;i++)if(m>>i&1)maxc=min(maxc,rem[i]);
 for(int x=0;x<=maxc;x++){rec(p+1);if(x==maxc)break;colors.push_back(m);for(int i=0;i<4;i++)if(m>>i&1)rem[i]--;}
 for(int x=0;x<maxc;x++){colors.pop_back();for(int i=0;i<4;i++)if(m>>i&1)rem[i]++;}
}
void check(int d,int s){
 int d1=d+(s==2),d2=d+(s>=1);best=INT32_MAX;cases=0;
 for(int a=2;a<=(2+d1)/2;a++)for(int b=2;b<=(2+d2)/2;b++){
  if(d1==d2&&a>b)continue;rem={a,2+d1-a,b,2+d2-b};rec(0);
 }
 assert(best>=d*(d-1+s));
 cout<<d<<' '<<s<<": "<<cases<<" canonical systems, min SDR="<<best<<" PASS\n";
}
int main(){for(int m=1;m<16;m++)if((m&3)!=3&&((m>>2)&3)!=3)masks.push_back(m);check(2,1);check(2,2);check(3,2);check(5,1);check(5,2);check(6,2);}
