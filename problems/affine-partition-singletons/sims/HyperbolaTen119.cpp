#include <bits/stdc++.h>
using namespace std;
using Mask=uint32_t;using Row=array<Mask,17>;
int inv(int a){for(int b=1;b<17;b++)if(a*b%17==1)return b;abort();}
int mod(int a){a%=17;return a<0?a+17:a;}
vector<Row> masks(int x,int n){vector<Row> R;for(Mask m=0;m<(1u<<17);m++)if(__builtin_popcount(m)==n){Row r{};for(int z=0;z<17;z++)if(m>>z&1)for(int y=0;y<17;y++)r[y]|=1u<<mod((z-y)*inv(x));R.push_back(r);}return R;}
Row base;
void check(int x1,int x2,int m1,int m2,int Z,int M){auto A=masks(x1,m1),B=m2?masks(x2,m2):vector<Row>{Row{}};int best=0;uint64_t total=0;for(auto&a:A)for(auto&b:B){total++;int n=0;for(int y=0;y<17;y++)n+=__builtin_popcount(base[y]|a[y]|b[y])>=Z;best=max(best,n);}cout<<x1<<' '<<x2<<' '<<m1<<' '<<m2<<' '<<Z<<' '<<M<<" total "<<total<<" best "<<best<<'\n';assert(best<M);}
int main(){for(int y=0;y<17;y++)for(int s=1;s<17;s++)base[y]|=1u<<mod((inv(s)-y)*inv(s));check(1,1,5,0,14,8);check(1,1,3,0,12,8);for(int x=2;x<17;x++){check(1,x,3,3,14,8);check(1,x,3,2,14,7);}}
