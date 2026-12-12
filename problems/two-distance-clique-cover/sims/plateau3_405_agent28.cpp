#include <bits/stdc++.h>
using namespace std;
int main(){
 vector<array<int,3>> f,p;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++){array<int,3> v{a,b,c};f.push_back(v);int z=a?a:b?b:c;if(z==1)p.push_back(v);}assert(p.size()==13);
 uint32_t m0[13]{},m1[13]{};for(int i=0;i<13;i++)for(int j=0;j<27;j++){int s=0;for(int d=0;d<3;d++)s+=p[i][d]*f[j][d];if(s%3==0)m0[i]|=1u<<j;if(s%3==1)m1[i]|=1u<<j;}
 for(int k: {6,9,12}){array<uint32_t,8192> rep{};uint64_t total=0;uint32_t x=(1u<<k)-1;while(x<1u<<27){int mask=0;bool ok=1;for(int i=0;i<13;i++){int a=__builtin_popcount(x&m0[i]),b=__builtin_popcount(x&m1[i]),c=k-a-b;int v=a*a+b*b+c*c-a*b-a*c-b*c;if(v==9)mask|=1<<i;else if(v!=0){ok=0;break;}}if(ok){++total;if(!rep[mask])rep[mask]=x;}
 uint32_t u=x&-x,v=x+u;x=v+(((v^x)/u)>>2);}
 int count=0;for(int m=0;m<8192;m++)if(rep[m]){cout<<k<<" "<<m<<" "<<rep[m]<<"\n";count++;}cerr<<"k="<<k<<" total="<<total<<" supports="<<count<<"\n";}
}
