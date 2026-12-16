#include <bits/stdc++.h>
using namespace std;using M=uint16_t;using R=array<M,7>;
int ev(M a,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=(a>>(4*i))&15;return z;}
M mmul(M a,M b){M z=0;for(int i=0;i<4;i++)z|=ev(a,(b>>(4*i))&15)<<(4*i);return z;}
M transpose(M a){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)z|=1<<(4*j+i);return z;}
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
M frob(int a,int i){M z=0;for(int p=0;p<4;p++){int x=1<<p;for(int j=0;j<i;j++)x=mul(x,x);z|=mul(a,x)<<(4*p);}return z;}
int rk[65536];M inv[65536];
int pb(M a,M b){return __builtin_parity(unsigned(a&b));}
vector<M> span(const vector<M>&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
R rspan(M a,M b,M c){R r{a,b,c,M(a^b),M(a^c),M(b^c),M(a^b^c)};sort(r.begin(),r.end());return r;}
int main(){for(int a=0;a<65536;a++){int mask=0;for(int p=0;p<16;p++)mask|=1<<ev(a,p);rk[a]=__builtin_ctz(__builtin_popcount(unsigned(mask)));if(rk[a]==4)for(int i=0;i<4;i++)for(int x=0;x<16;x++)if(ev(a,x)==1<<i)inv[a]|=x<<(4*i);}
 vector<M> B0b;for(int i=0;i<4;i++)B0b.push_back(frob(1<<i,0));auto B0=span(B0b);vector<M> D;bool good[65536]{};for(int a=1;a<65536;a++){if(rk[a]!=4)continue;bool ok=true;for(M b:B0b)if(pb(a,b))ok=false;if(ok){D.push_back(a);good[a]=true;}}assert(D.size()==1320);set<R> all;
 for(M a:D)for(M b:D){if(b<=a||b>(a^b)||!good[a^b])continue;for(M c:D){if(c<=b||c>(c^a)||c>(c^b)||c>(c^a^b))continue;if(!good[c^a]||!good[c^b]||!good[c^a^b])continue;all.insert(rspan(a,b,c));}}
 cerr<<"all R "<<all.size()<<"\n";vector<pair<M,M>> group;for(int i=0;i<4;i++)for(int a=1;a<16;a++)for(int b=1;b<16;b++){M A=frob(a,i),B=frob(b,(4-i)%4);M L=transpose(inv[A]),Q=transpose(inv[B]);group.push_back({L,Q});}
 int n=0;long long total=0;while(!all.empty()){R r=*all.begin();int erased=0,stabilizer=0;for(auto [A,B]:group){R q;for(int i=0;i<7;i++)q[i]=mmul(mmul(A,r[i]),B);sort(q.begin(),q.end());for(M z:q)assert(good[z]);if(q==r)stabilizer++;erased+=all.erase(q);}assert(erased*stabilizer==900);cout<<n++<<" "<<erased<<" "<<stabilizer;for(M x:r)cout<<" "<<x;cout<<"\n";total+=erased;}cerr<<"orbits "<<n<<" total "<<total<<"\n";}
