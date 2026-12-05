#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
// Exact q=2,3,4; primitive alpha with alpha^N=encoded reduction coefficient.
int p,m,q,Q,h,N,poly; vector<int> ex,lg,fr,nm,base,addtable,minusv;
int add(int a,int b){return p==2?a^b:addtable[a*Q+b];}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int pw(int a,int n){return n==0?1:a?ex[(uint64_t(lg[a])*n)%(Q-1)]:0;}
int rawadd(int a,int b){int c=0,k=1;for(int i=0;i<N;i++){c+=((a%p+b%p)%p)*k;a/=p;b/=p;k*=p;}return c;}
int shift(int a){if(p==2){a<<=1;return a>=Q?(a^Q)^poly:a;}int lead=a/(Q/p);a=a*p%Q;for(int i=0;i<lead;i++)a=rawadd(a,poly);return a;}
vector<array<int,3>> uvw;
void init(){q=1;for(int i=0;i<m;i++)q*=p;N=6*m;Q=1;for(int i=0;i<N;i++)Q*=p;h=(Q-1)/(q-1);ex.resize(2*(Q-1));lg.assign(Q,-1);int x=1;for(int i=0;i<Q-1;i++){if(x<=0||x>=Q||lg[x]!=-1)abort();lg[x]=i;ex[i]=ex[i+Q-1]=x;x=shift(x);}if(x!=1)abort();if(p!=2){addtable.resize(Q*Q);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)addtable[a*Q+b]=rawadd(a,b);}minusv.resize(Q);fr.resize(Q);nm.resize(Q);for(int a=0;a<Q;a++){minusv[a]=mul(p-1,a);fr[a]=pw(a,q);nm[a]=pw(a,h);}base={0,1};for(int i=1;i<q-1;i++)base.push_back(ex[i*h]);}
void spaces(){vector<vector<int>> B(6,vector<int>(q));for(int c=0;c<6;c++)for(int x=0;x<q;x++)B[c][x]=mul(ex[c],base[x]);for(int i=0;i<4;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<6;k++){int pvt[3]={i,j,k};vector<pair<int,int>> cells;for(int a=0;a<3;a++)for(int b=pvt[a]+1;b<6;b++)if(b!=i&&b!=j&&b!=k)cells.push_back({a,b});int C=1;for(auto _:cells)C*=q;for(int code=0;code<C;code++){int x=code,b[3]={B[i][1],B[j][1],B[k][1]};for(auto [a,c]:cells){b[a]=add(b[a],B[c][x%q]);x/=q;}int P[4]={1,0,0,0};for(int l=0;l<3;l++){int v=b[l],val=0;for(int s=0;s<=l;s++){val=add(val,mul(P[s],v));v=fr[v];}if(!val)abort();int z=pw(val,q-1),T[4]={};for(int s=0;s<=l;s++){T[s+1]=add(T[s+1],fr[P[s]]);T[s]=add(T[s],minusv[mul(z,P[s])]);}copy(T,T+4,P);}uvw.push_back({minusv[P[2]],minusv[P[1]],minusv[P[0]]});}}uint64_t expect=(uint64_t(Q-1)*(Q/q-1)*(Q/q/q-1))/((q*q*q-1)*(q*q-1)*(q-1));if(uvw.size()!=expect)abort();}
vector<int> representatives(int d){int power=1;for(int i=0;i<d;i++)power*=q;int step=(Q-1)/(power-1);vector<int> rep(Q,-1),out={0};for(int a=1;a<Q;a++){int n=pw(a,step);if(rep[n]<0){rep[n]=a;out.push_back(a);}}if(out.size()!=size_t(power))abort();return out;}
int main(int argc,char**argv){if(argc!=4)return 1;p=atoi(argv[1]);m=atoi(argv[2]);poly=strtol(argv[3],nullptr,0);if(!((p==2&&(m==1||m==2))||(p==3&&m==1)))return 2;init();spaces();cout<<"q "<<q<<" spaces "<<uvw.size()<<"\n";mt19937 rng(47);shuffle(uvw.begin(),uvw.end(),rng);long long total=0;
// Chart (1,t,u,v), t nonzero, normalized by norm. Each line marks Q points.
for(int t:representatives(1))if(t){int n=nm[t];vector<uint8_t> seen(size_t(Q)*Q);size_t remain=size_t(Q)*Q-(n!=1);int targetu=mul(t,fr[t]),targetv=mul(targetu,fr[fr[t]]);int count=0;for(auto [U,V,W]:uvw){int b=add(mul(V,t),W);for(int u=0;u<Q;u++){int v=add(mul(U,u),b);auto &s=seen[size_t(u)*Q+v];if(!s){s=1;--remain;}}count++;if(!remain)break;}size_t holes=0;for(int u=0;u<Q;u++)for(int v=0;v<Q;v++){bool expected=(n!=1&&u==targetu&&v==targetv);if(!seen[size_t(u)*Q+v]!=expected)abort();holes+=expected;}total+=holes*h;cout<<"t "<<t<<" norm "<<n<<" holes "<<holes<<" covering_spaces "<<count<<"\n";}
// Chart (1,0,u,v), u nonzero normalized by relative norm E/F_(q^2).
long long H0=0;for(int u:representatives(2)){vector<char> seen(Q);for(auto [U,V,W]:uvw)seen[add(mul(U,u),W)]=1;long long k=0;for(int v=0;v<Q;v++){bool expected=!u&&(!v||nm[v]!=1);if(!seen[v]!=expected)abort();k+=expected;}H0+=k*(u?(Q-1)/(q*q-1):1);}cout<<"t zero holes "<<H0<<"\n";total+=H0;
// Chart (0,1,u,v) and (0,0,1,v), all covered. Final point (0,0,0,1) uncovered.
for(int u:representatives(1)){vector<char> seen(Q);for(auto [U,V,W]:uvw)seen[add(mul(U,u),V)]=1;if(count(seen.begin(),seen.end(),0))abort();}vector<char> seen(Q);for(auto [U,V,W]:uvw)seen[U]=1;if(count(seen.begin(),seen.end(),0))abort();total++;if(total!=2+2LL*(q-2)*h)abort();cout<<"chart2/3 no holes; chart4 one; total "<<total<<" PASS\n";
}
