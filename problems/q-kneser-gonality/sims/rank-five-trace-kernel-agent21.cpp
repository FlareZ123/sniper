// Exact rank-five trace kernel and affine-offset normal form, Agent 21.
#include <array>
#include <bitset>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;using W=__uint128_t;
int M[32][32],Tr[32],I[32];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
int ev(U c,int x){int z=0;while(x){int i=__builtin_ctz(x);x&=x-1;z^=(c>>(5*i))&31;}return z;}
int psi(int z){return (z<<1)^Tr[z<<1];}
bool invertible(U x){U span=1;for(int j=0;j<5;j++){int c=(x>>(5*j))&31;if(span>>c&1)continue;U s=span;while(s){int i=__builtin_ctz(s);s&=s-1;span|=1u<<(i^c);}}return __builtin_popcount(span)==32;}
int high(W x){uint64_t h=x>>64;return h?127-__builtin_clzll(h):63-__builtin_clzll(uint64_t(x));}
struct Rank{array<W,128> p{};int r=0;void add(W x){while(x){int j=high(x);if(p[j])x^=p[j];else{p[j]=x;r++;return;}}}};
U localrow(U pi,int t){int w=I[ev(pi,t)],c=I[t];U r=0;for(int j=0;j<5;j++)if(w>>j&1)for(int b=0;b<5;b++)if(Tr[M[c][1<<b]])r|=1u<<(5*j+b);return r;}
vector<U> local(U pi){Rank R;for(int t=1;t<32;t++)R.add(localrow(pi,t));vector<U>B;for(int j=0;j<25;j++)if(!R.p[j]){U v=1u<<j;for(int k=0;k<25;k++)if(__builtin_parity(v&U(R.p[k])))v|=1u<<k;B.push_back(v);}vector<U>K={0};for(U v:B){int n=K.size();for(int i=0;i<n;i++)K.push_back(K[i]^v);}for(U v:K)for(int t=1;t<32;t++)assert(!__builtin_parity(v&localrow(pi,t)));return K;}
U normalized(U pi,int t){U r=0;int z=I[ev(pi,t)];for(int j=0;j<5;j++)r|=M[z][ev(pi,M[t][1<<j])]<<(5*j);return r;}
struct WideRank{array<bitset<801>,801> p{};int r=0;void add(bitset<801> x){for(int j=800;j>=0;j--)if(x[j]){if(p[j].any())x^=p[j];else{p[j]=x;r++;return;}}}};
int main(){
for(int a=0;a<32;a++)for(int b=0;b<32;b++)M[a][b]=mul(a,b);
for(int a=1;a<32;a++){for(int b=1;b<32;b++)if(M[a][b]==1)I[a]=b;assert(I[a]);}
for(int a=0;a<32;a++){int x=a;for(int j=0;j<5;j++){Tr[a]^=x;x=M[x][x];}assert(Tr[a]<2);}
int total=0,reps=0,feas=0;map<int,int> globalhist;
for(U pi=1;pi<(1u<<25);pi+=32){
 if(!invertible(pi))continue;total++;
 bool minrep=true;for(int t=2;t<32;t++)if(normalized(pi,t)<pi){minrep=false;break;}if(!minrep)continue;
 reps++;auto K=local(pi);int n=0;for(U x:K)n+=invertible(x);if(!n)continue;feas++;assert(K.size()==4&&n==2);
 Rank G;for(int w=1;w<32;w++){int t=1;while(ev(pi,t)!=I[w])t++;int c=I[t];for(int a=0;a<32;a++){
 int z=M[ev(pi,a)][w]>>1,v=w+32*z,lam=0;
 for(int b=0;b<5;b++)lam|=Tr[M[c][1<<b]]<<b;
 for(int b=0;b<4;b++)lam|=Tr[M[c][M[a][psi(1<<b)]]]<<(5+b);
 W row=0;for(int j=0;j<9;j++)if(v>>j&1)row|=W(lam)<<(9*j);G.add(row);}}
 globalhist[81-G.r]++;
 for(U x:K){W T=0;for(int j=0;j<5;j++)T|=W((x>>(5*j))&31)<<(9*j);for(W row:G.p)if(row){uint64_t lo=row&T,hi=(row&T)>>64;assert(!(__builtin_parityll(lo)^__builtin_parityll(hi)));}}
 assert(G.r==79);
 WideRank R,Aug;for(int a=0;a<32;a++)for(int b=a+1;b<32;b++){U row=localrow(pi,a^b);bitset<801>x;for(int j=0;j<25;j++)if(row>>j&1)x.set(25*a+j),x.set(25*b+j);R.add(x);x.set(800);Aug.add(x);}assert(R.r==479&&Aug.r==479);
 if(pi==2501601){int expected[6]={321,194,140,121,119,119};for(int r=0;r<=5;r++){int H=1<<r,N=32/H,nvar=25*(N+r);WideRank S,A;for(int a=0;a<32;a++)for(int b=a+1;b<32;b++){U row=localrow(pi,a^b);bitset<801>x;for(int z:{a,b})for(int j=0;j<25;j++)if(row>>j&1){x.flip(25*(z/H)+j);for(int h=0;h<r;h++)if(z>>h&1)x.flip(25*(N+h)+j);}S.add(x);x.set(800);A.add(x);}assert(S.r==A.r&&nvar-S.r==expected[r]);}}
 cout<<pi<<" global_nullity="<<81-G.r<<" deltas=";for(U x:K)if(invertible(x))cout<<x<<",";cout<<"\n";
}
cout<<"normalized="<<total<<" reps="<<reps<<" feasible="<<feas<<"\n";
for(auto [k,v]:globalhist)cout<<"global_nullity "<<k<<" count "<<v<<"\n";
assert(total==322560&&reps==10410&&feas==25);assert(globalhist.size()==1&&globalhist[2]==25);cout<<"PASS\n";
}
