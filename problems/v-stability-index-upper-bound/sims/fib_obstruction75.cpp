#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
using namespace std;using I=long long;using V=array<I,4>;
I mod(I a,I d){return (a%d+d)%d;}
I sum(V a){return accumulate(a.begin(),a.end(),0LL);}
int main(int argc,char**argv){I a=argc>1?atoll(argv[1]):3,b=argc>2?atoll(argv[2]):2,j=a-b,c=2*j,m=c*a*b+1,d=2*m,A=2*a-1,B=2*b-1;
assert(b*b-a*j==1&&b<a&&a<2*b);V u{0,1,d-2*a,A},v{d-2*b,B,0,1};V r{2*B+1,m-B-2,2*A+1,m-A-2},q{d-B-3,B,d-A-3,A};I k=sum(q)+1;V x;for(int z=0;z<4;z++)x[z]=d*q[z]+r[z];
array<bool,4> hit{},withu{},withv{};array<array<bool,4>,4> pure{};array<I,4> nw{};array<array<I,2>,4> first{};I n=0;
for(I s=0;s<d;s++)for(I t=0;t<d;t++)if(s<m||t<m){n++;V f,C;I over=-1;for(int z=0;z<4;z++){f[z]=s*u[z]+t*v[z];C[z]=(f[z]-r[z]+d-1)/d;if(C[z]>q[z]){if(C[z]>q[z]+1||over!=-1)over=-2;else over=z;}}I G=s+t-sum(C);if(over==-1)assert(G<=0);if(G||over==-2)continue;for(int z=0;z<4;z++)if((over==-1||over==z)&&mod(f[z]-r[z],d)==1){if(!hit[z])first[z]={s,t};hit[z]=true;withu[z]|=s>0;withv[z]|=t>0;nw[z]++;for(int w=0;w<4;w++)pure[w][z]|=max(0LL,C[w]-(z==w))<q[w];}}
assert(all_of(hit.begin(),hit.end(),[](bool b){return b;}));for(auto p:pure)assert(!all_of(p.begin(),p.end(),[](bool b){return b;}));assert(k==4*m-5);cout<<"a="<<a<<" b="<<b<<" m="<<m<<" R="<<3*m-2<<" k="<<k<<" E="<<sum(x)-d*k+1<<" counts="<<n<<" no-pure PASS\n";for(int z=0;z<4;z++)cout<<"label "<<z<<" first "<<first[z][0]<<","<<first[z][1]<<" #="<<nw[z]<<" mixed="<<withu[z]<<withv[z]<<"\n";
}
