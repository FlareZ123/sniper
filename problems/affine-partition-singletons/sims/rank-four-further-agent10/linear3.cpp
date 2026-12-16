#include <algorithm>
#include <array>
#include <cstdio>
#include <vector>
using Arr=std::array<int,5>;
unsigned translate(unsigned a,int t){return ((a<<t)|(a>>(17-t)))&((1u<<17)-1);}
unsigned scale(unsigned a,int s){unsigned r=0;for(int i=0;i<17;i++)if(a>>i&1)r|=1u<<(i*s%17);return r;}
Arr arr(unsigned a){Arr r{};int j=0;for(int i=0;i<17;i++)if(a>>i&1)r[j++]=i;return r;}
int main(){std::vector<Arr> ts,as;for(unsigned a=0;a<1u<<17;a++)if(__builtin_popcount(a)==5){bool t=true;for(int j=1;j<17;j++)if(translate(a,j)<a){t=false;break;}if(!t)continue;ts.push_back(arr(a));bool b=true;for(int s=2;s<17&&b;s++){unsigned r=scale(a,s);for(int j=0;j<17;j++)if(translate(r,j)<a){b=false;break;}}if(b)as.push_back(arr(a));}
 int best=0;for(auto A:as)for(auto B:ts){int c[17]={};for(int a:A)for(int b:B)c[(a+b)%17]++;std::sort(c,c+17);int s=0;for(int i=12;i<17;i++)s+=c[i];best=std::max(best,s);}printf("affine=%zu translation=%zu grids=%zu maximum=%d\n",as.size(),ts.size(),as.size()*ts.size(),best);}
