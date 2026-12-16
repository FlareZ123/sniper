#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using I=int64_t;
bool prime(int x){if(x<2)return false;for(int d=2;d<=x/d;d++)if(x%d==0)return false;return true;}
I powmod(I a,I e,I p){I r=1;while(e){if(e&1)r=r*a%p;a=a*a%p;e/=2;}return r;}
struct Field{int q,m,p;std::vector<int> inv,cosines;std::vector<std::vector<int>> a;
 Field(int q_,int start):q(q_),m((q-1)/2){p=start+(1-start%q+q)%q;while(!prime(p))p+=q;int z=0;for(int g=2;g<p&&!z;g++){I h=powmod(g,(p-1)/q,p);if(h!=1)z=h;}assert(z&&powmod(z,q,p)==1);std::vector<int> r(q,1);for(int i=1;i<q;i++)r[i]=I(r[i-1])*z%p;cosines.resize(q);for(int i=0;i<q;i++)cosines[i]=(r[i]+r[(q-i)%q])%p;inv.resize(p);inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-I(p/i)*inv[p%i]%p;a.resize(m+1,std::vector<int>(m+1));for(int j=0;j<=m;j++)for(int k=0;k<=m;k++)a[j][k]=j?cosines[j*k%q]:1;}
 bool possible(U mask,const std::vector<int>& f)const{for(int r=0;r<=m;r++)if(!f[r])return true;int base=I(q-1)*inv[f[0]]%p;for(U bits=mask;bits;bits&=bits-1){int j=__builtin_ctzll(bits);I y=base;for(int r=1;r<=m;r++)y-=I(cosines[r*j%q])*inv[f[r]];if(y%p)return false;}return true;}
 bool possible(U mask)const{std::vector<int>f(m+1);for(U bits=mask;bits;bits&=bits-1){int j=__builtin_ctzll(bits);for(int r=0;r<=m;r++)f[r]=(f[r]+a[j][r])%p;}return possible(mask,f);}
};
int main(int argc,char**argv){assert(argc>=2);for(int q=3;q<=atoi(argv[1]);q+=2)if(prime(q)){int m=(q-1)/2;assert(m<62);Field A(q,100003),B(q,200003),C(q,300007);U lim=U(1)<<(m+1),prev=0,passed=0;std::vector<int>f(m+1);for(U i=1;i<lim;i++){U mask=i^(i>>1),change=mask^prev;int j=__builtin_ctzll(change);bool add=mask&change;for(int r=0;r<=m;r++){int v=f[r]+(add?A.a[j][r]:-A.a[j][r]);if(v<0)v+=A.p;if(v>=A.p)v-=A.p;f[r]=v;}prev=mask;if(mask==lim-1)continue;if(!A.possible(mask,f)||!B.possible(mask)||!C.possible(mask))continue;passed++;std::cout<<"CANDIDATE "<<q<<" "<<mask<<"\n";}U total=U(1)<<(m-1);std::cout<<"RESULT "<<q<<" chambers "<<(U(1)<<m)<<" flat_upper "<<passed<<" nonflat_pairs_lower "<<(total>passed?total-passed:0)<<" p "<<A.p<<","<<B.p<<","<<C.p<<std::endl;}}
