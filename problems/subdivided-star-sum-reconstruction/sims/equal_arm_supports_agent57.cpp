#include <iostream>
#include <vector>
#include <cstdint>
#include <cstdlib>
using namespace std;using U=uint64_t;
int main(int argc,char**argv){for(int m=atoi(argv[1]);m<=atoi(argv[2]);++m){if(2*m+2>=64)break;vector<vector<U>> W(m,vector<U>(m)),K=W;for(int i=1;i<=m;i++)for(int j=i+1;j<=m;j++){U w=0,k=0;for(int a=0;a<i;a++)for(int b=0;b<m+1-j;b++){w^=1ull<<(j-i+1+a+b);w^=1ull<<(j+1+a+b);w^=1ull<<(j+2+a+b);k^=1ull<<(j+a+b);}W[i-1][j-1]=W[j-1][i-1]=w;K[i-1][j-1]=K[j-1][i-1]=k;}
long long collisions=0,unsep=0;U p0=0,q0=0;vector<U> v(m),u(m);U p=0;for(U t=1;t<(1ull<<m);t++){int change=__builtin_ctzll(t);p^=1ull<<change;for(int j=0;j<m;j++){v[j]^=W[change][j];u[j]^=K[change][j];}U r=((1ull<<m)-1)^p;if(!r)continue;U piv[64]={},pv[64]={},pq[64]={};int nul=0;vector<U> ker;for(U rem=r;rem;rem&=rem-1){int j=__builtin_ctzll(rem);U x=v[j],y=u[j],qq=1ull<<j;while(x){int k=63-__builtin_clzll(x);if(!piv[k]){piv[k]=x;pv[k]=y;pq[k]=qq;break;}x^=piv[k];y^=pv[k];qq^=pq[k];}if(!x){nul++;ker.push_back(qq);if(y){unsep++;if(!p0){p0=p;q0=qq;}}}}collisions+=(1ull<<nul)-1; if(nul){for(U a=1;a<(1ull<<nul);a++){U q=0;for(int z=0;z<nul;z++)if(a>>z&1)q^=ker[z];if(p<q)cout<<"C "<<m<<" "<<p<<" "<<q<<"\n";}}}
cout<<m<<" coll="<<collisions<<" unsep_basis="<<unsep<<" ex "<<p0<<","<<q0<<endl;}}
