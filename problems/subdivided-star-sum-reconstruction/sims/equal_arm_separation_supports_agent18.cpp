// Exhaustive mod-2 supports for the separation extension, multiplied pair weights.
// Usage: ./sep-supports 24 27 > /tmp/sep24_27; ./sep-supports 29 29 > /tmp/sep29
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int main(int argc,char**argv){for(int k=atoi(argv[1]);k<=atoi(argv[2]);++k){if(2*k+3>=64)break;U C[32][32]{};for(int a=1;a<=k;++a)for(int b=a+1;b<=k;++b){U x=0;for(int e:{b-a+1,b+2,b+a+1,b+a+2,k-a+2,k+3,k+a+2,k+a+3})x^=U(1)<<e;C[a-1][b-1]=C[b-1][a-1]=x;}
 U cols[32]{},old=0,all=(U(1)<<k)-1,numbad=0,numpartial=0,numsol=0,maxnull=0;vector<pair<U,U>>examples;
 for(U m=1;m<=all;++m){U u=m^(m>>1);int bit=__builtin_ctzll(u^old);old=u;for(int j=0;j<k;++j)cols[j]^=C[bit][j];if(u==all)continue;
 U piv[64]{},vec[64]{},basis[32]{};int d=0;for(U vv=all^u;vv;vv&=vv-1){int j=__builtin_ctzll(vv);U x=cols[j],v=U(1)<<j;while(x){int h=63-__builtin_clzll(x);if(!piv[h]){piv[h]=x;vec[h]=v;break;}x^=piv[h];v^=vec[h];}if(!x)basis[d++]=v;}
 if(d){++numbad;maxnull=max(maxnull,U(d));numsol+=(U(1)<<d)-1;U v=0;for(U a=1;a<(U(1)<<d);++a){v^=basis[__builtin_ctzll(a)];if((u|v)!=all){++numpartial;if(examples.size()<4)examples.push_back({u,v});} if(u<v) cout<<"C "<<k<<" "<<u<<" "<<v<<"\n";}}
 }
 cout<<"S "<<k<<" badmasks="<<numbad<<" solutions="<<numsol<<" partial="<<numpartial<<" maxnull="<<maxnull;for(auto [u,v]:examples)cout<<" ("<<hex<<u<<","<<v<<dec<<")";cout<<endl;
 }}
