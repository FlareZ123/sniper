#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using I=long long;
I p(I b){I y=b*b*b;return y*y;}
int main(){const int N=100000000,L=50000000;const I M=41253168892LL,A=M-78;vector<int>c;for(int b=2;p(b)-1<=N;b++)c.push_back(p(b)-1);vector<uint8_t>d(N+1,255);d[0]=0;int maxlen=0,t=0,F=0,arg=0,count=0,G=0;
for(int s=1;s<=N;s++){int v=255;for(int x:c){if(x>s)break;if(d[s-x]!=255){assert(d[s-x]<254);v=min(v,1+d[s-x]);}}d[s]=v;if(v==255){F=s;G++;}else{if(v>maxlen){maxlen=v;count=1;arg=s;}else if(v==maxlen)count++;}if(s>=L)t=max(t,v);}
assert(F==711649&&G==355825&&maxlen==78&&count==1&&arg==715744&&t==20);cout<<"finite F "<<F<<" G "<<G<<" max "<<maxlen<<" count "<<count<<" arg "<<arg<<" tail max "<<t<<endl;
I w=N-L+1;while(L+w-1<A){I b=1;while(p(b+1)-p(b)<=w)++b;w+=p(b)-1;t++;cout<<"interval width "<<w<<" t "<<t<<" b "<<b<<endl;}assert(t==24&&L+w-1>=A);
const vector<vector<int>> witness={
{10,13,45,47,53},
{11,23,25,32,42,57},
{7,13,24,25,36,49,54},
{21,21,36,37,38,44,48,49},
{9,11,24,28,30,39,42,56,7},
{6,11,21,28,36,36,42,56,7,3},
{3,14,21,21,39,42,44,54,14,6,14},
{1,20,27,33,36,46,48,50,6,9,12,6},
{10,20,28,37,40,41,46,52,4,8,17,10,17},
{8,12,14,17,20,46,46,53,4,17,7,2,16,8},
{1,7,13,23,25,31,35,58,9,5,10,18,11,7,17},
{5,13,15,31,35,47,49,49,9,17,12,7,16,2,13,2},
{1,3,4,15,21,27,37,58,17,7,20,7,17,11,14,14,13},
{1,8,18,21,21,35,45,56,2,13,7,4,1,1,13,19,3,14}};
assert(witness.size()==14);for(int j=5;j<=18;j++){auto &v=witness[j-5];I sum=0;assert(v.size()==j);for(int b:v){assert(b>=1);sum+=p(b);}assert(sum==M);}
for(int j=19;j<=78;j++){I s=M-j;int terms=0;while(s>N){int b=2;while(p(b+1)-1<=s)b++;s-=p(b)-1;terms++;}assert(d[s]!=255&&terms+d[s]<=j);}
cout<<"PASS: all positive lengths 5..78 at "<<M<<"; finite gap and unique extremal verified\n";
}
