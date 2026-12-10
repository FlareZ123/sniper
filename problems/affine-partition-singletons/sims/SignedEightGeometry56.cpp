// b=8, r=11, one special unit line: exact geometric matching test.
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int P=17;
int inv[P];int md(int x){x%=P;return x<0?x+P:x;}
struct Line{int a,s;}; // x=a+s*y if a>=0; y=s if a=-1
using Arrangement=array<Line,7>;
int heavyMask(const Arrangement&A,int t){int mask=0;for(int q=0;q<P;q++){
 array<int,P> count{},which{};bool ok=true;
 for(int i=0;i<7;i++){auto [a,s]=A[i];int y;if(a<0)y=s;else{if(q==s){ok=false;break;}y=md((a-t)*inv[md(q-s)]);}if(!y||++count[y]>2){ok=false;break;}which[y]=i;}
 if(!ok)continue;int singles=0,pairs=0,last=-1;for(int y=1;y<P;y++){if(count[y]==1){++singles;last=which[y];}if(count[y]==2)++pairs;}
 if(singles==1&&pairs==3)mask|=1<<last;
 }return mask;
}
struct Count{uint64_t total=0,one=0,two=0,three=0;};
void test(const Arrangement&A,Count&C){++C.total;int h=heavyMask(A,2);if(!h)return;++C.one;h&=heavyMask(A,9);if(!h)return;++C.two;h&=heavyMask(A,16);if(!h)return;++C.three;cout<<"SURVIVOR heavyMask="<<h;for(auto [a,s]:A)cout<<" ("<<a<<","<<s<<")";cout<<"\n";}
int main(){for(int a=1;a<P;a++)for(int b=1;b<P;b++)if(a*b%P==1)inv[a]=b;
 Count C[2];
 // h=3, groups (2,3), two horizontal parallels. Swap the killed points if needed.
 for(int b0=0;b0<P;b0++)for(int b1=b0+1;b1<P;b1++)for(int b2=b1+1;b2<P;b2++)
 for(int y0=1;y0<P;y0++)for(int y1=y0+1;y1<P;y1++)test({Line{0,0},{0,1},{1,b0},{1,b1},{1,b2},{-1,y0},{-1,y1}},C[0]);
 // h=4, groups (3,3), one horizontal parallel. Normalize two A slopes to 0,1.
 for(int a2=2;a2<P;a2++)for(int b0=0;b0<P;b0++)for(int b1=b0+1;b1<P;b1++)for(int b2=b1+1;b2<P;b2++)
 for(int y0=1;y0<P;y0++)test({Line{0,0},{0,1},{0,a2},{1,b0},{1,b1},{1,b2},{-1,y0}},C[1]);
 for(int k=0;k<2;k++)cout<<"class "<<k<<" total="<<C[k].total<<" one="<<C[k].one<<" two="<<C[k].two<<" three="<<C[k].three<<"\n";
}
