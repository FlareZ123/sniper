// Exact cohort relaxation for the first reverse-containment failure length.
// Site 0 is the high end of the street. All decisions minimize/maximize
// a WHOLE preference row, not individual preference branches.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using V=uint64_t;using I=__uint128_t;
int n=18,t=10,s;U ALL;int pc(U x){return __builtin_popcount(x);}int lsb(U x){return __builtin_ctz(x);}int msb(U x){assert(x);return 31-__builtin_clz(x);}
string dec(I x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}I powi(I a,int k){I r=1;while(k--)r*=a;return r;}int run(U m){U v=ALL^m;return v?lsb(v):n;}int gap(U m,int x){U v=(ALL^m)&~((1u<<(x+1))-1);return (v?lsb(v):n)-x;}
vector<vector<V>> prefix(){vector<vector<V>> w(n,vector<V>(1u<<n));
#pragma omp parallel for schedule(static)
for(int x=0;x<n;x++){auto &f=w[x];f[1u<<x]=1;for(U m=1u<<x;m<=ALL;m++){if(!f[m]||pc(m)>=s)continue;U vac=ALL^m;for(U z=vac;z;z&=z-1){int p=lsb(z),q=(z&(z-1))?lsb(z&(z-1)):n;f[m|(1u<<p)]+=V(q-p)*f[m];}}}return w;}
struct Space{int k,tag,b;U tagmask;vector<U> masks;vector<int> id;vector<vector<U>> subs;struct Trans{uint32_t row;uint16_t keep1,keep2;uint8_t ins,gap;};vector<Trans> tr;int nv;Space(int K,int Y):k(K),tag(Y),b(K-(Y>=0)),tagmask(Y>=0?(1u<<Y):0),id(1u<<n,-1),subs(b+1),nv(n-K){for(U m=0;m<=ALL;m++)if(pc(m)==k&&(m&tagmask)==tagmask){id[m]=masks.size();masks.push_back(m);}for(U o=0;o<(1u<<b);o++)subs[pc(o)].push_back(o);tr.resize(masks.size()*b*nv);for(size_t i=0;i<masks.size();i++){U m=masks[i],old=m^tagmask;int dpos=0;for(U dd=old;dd;dd&=dd-1,dpos++){int d=lsb(dd),zp=0;for(U zz=ALL^m;zz;zz&=zz-1,zp++){int z=lsb(zz);U nm=m^(1u<<d)^(1u<<z);int ins=pc((old^(1u<<d))&((1u<<z)-1));assert(id[nm]>=0);tr[(i*b+dpos)*nv+zp]={uint32_t(id[nm]),uint16_t((1u<<dpos)-1),uint16_t((1u<<ins)-1),uint8_t(ins),uint8_t(gap(m,z))};}}}}
 inline U nextmask(U o,const Trans &a) const {U del=(o&a.keep1)|((o>>1)&~U(a.keep1));return (del&a.keep2)|((del&~U(a.keep2))<<1);}
 template<class F> vector<V> solve(bool upper,F base)const{size_t stride=1u<<b;vector<V> f(masks.size()*stride);for(size_t i=0;i<masks.size();i++)f[i*stride]=base(masks[i]);for(int j=1;j<=b;j++){
#pragma omp parallel for schedule(static)
for(size_t i=0;i<masks.size();i++){const Trans *a=&tr[i*b*nv];V *out=&f[i*stride];for(U o:subs[j]){V best=upper?0:UINT64_MAX;for(U dd=o;dd;dd&=dd-1){int d=lsb(dd);const Trans *v=a+d*nv;V zsum=0;for(int z=0;z<nv;z++){auto &w=v[z];zsum+=V(w.gap)*f[size_t(w.row)*stride+nextmask(o,w)];}best=upper?max(best,zsum):min(best,zsum);}out[o]=best;}}cerr<<"."<<flush;}
 vector<V> out(masks.size());for(size_t i=0;i<out.size();i++)out[i]=f[(i+1)*stride-1];cerr<<"\n";return out;}
};
V base_lower(U m){V best=UINT64_MAX;for(U d=m;d;d&=d-1){int x=lsb(d);V zsum=0;for(U z=ALL^m;z;z&=z-1){int p=lsb(z);zsum+=V(gap(m,p))*(n-run(m^(1u<<x)^(1u<<p)));}best=min(best,zsum);}return best;}
int term(U m,int y,int c){assert(!(m>>y&1));if(run(m|(1u<<y))<=y)return 0;return max(0,min(c,run(m|(1u<<y))-1)-y+1);}
V base_upper(U m,int y,int c){V zsum=0;for(U z=ALL^m;z;z&=z-1){int p=lsb(z);zsum+=V(gap(m,p))*term(m^(1u<<y)^(1u<<p),y,c);}return zsum;}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)t=atoi(argv[2]);assert(n<=20&&t+1<n&&t<=12);s=t+1;ALL=(1u<<n)-1;assert(powi(n,t+2)<UINT64_MAX);auto w=prefix();I pre=0;for(U m=0;m<=ALL;m++)if(pc(m)==s)for(int x=0;x<n;x++)pre+=w[x][m];assert(pre==I(n+1-s)*powi(n+1,s-1));cout<<"prefix "<<dec(pre)<<"\n"<<flush;I fl=0;{
Space a(t,-1);cerr<<"lower "<<a.masks.size()<<"\n";auto f=a.solve(false,base_lower);for(U m=0;m<=ALL;m++)if(pc(m)==s){int r=run(m);for(int x=0;x<r;x++){V v=UINT64_MAX;for(U d=m^(1u<<x);d;d&=d-1)v=min(v,f[a.id[m^(1u<<lsb(d))]]);fl+=I(w[x][m])*(r-x)*v;}}}cout<<"forward lower "<<dec(fl)<<"\n"<<flush;
I ru=0;for(int y=0;y<t;y++){Space a(s,y);cerr<<"upper y="<<y<<" "<<a.masks.size()<<"\n";int c=t-1;auto f=a.solve(true,[&](U m){return base_upper(m,y,c);});I b=0;for(U m=0;m<=ALL;m++)if(pc(m)==s&&!(m>>y&1)){U vac=ALL^m;for(U xx=m&~((1u<<(y+1))-1);xx;xx&=xx-1){int x=lsb(xx);U v=vac&((1u<<x)-1);if(msb(v)!=y)continue;b+=I(w[x][m])*gap(m,x)*f[a.id[m^(1u<<x)^(1u<<y)]];}}ru+=b;cout<<"reverse y "<<y<<" upper "<<dec(b)<<"\n"<<flush;}
cout<<"reverse upper "<<dec(ru)<<"\n";cout<<"gap "<<(fl>ru?"PASS":"INCONCLUSIVE")<<" "<<dec(fl>ru?fl-ru:ru-fl)<<"\n";return 0;
}
