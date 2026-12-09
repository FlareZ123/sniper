#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using U=unsigned;using U64=uint64_t;
struct Field{U n,poly,q,d,order;vector<vector<U>> m;vector<U> sig,trace,inv;
 Field(U q_,U d_,U p,U s):n(1),poly(p),q(q_),d(d_){for(U i=0;i<d;i++)n*=q;m.assign(n,vector<U>(n));for(U a=0;a<n;a++)for(U b=0;b<n;b++){U x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&n)x^=poly;}m[a][b]=z;}sig.resize(n);trace.resize(n);inv.resize(n);for(U a=0;a<n;a++){sig[a]=power(a,s);U z=a;for(U i=0;i<d;i++){trace[a]^=z;z=power(z,q);}if(a){assert(power(a,n-1)==1);inv[a]=power(a,n-2);}}order=1;U z=power(2,s);while(z!=2){z=power(z,s);order++;assert(order<=d);}}
 U power(U a,U k){U b=1;while(k){if(k&1)b=m[b][a];a=m[a][a];k>>=1;}return b;}
 U det(array<U,2>a,array<U,2>b){return m[a[0]][b[1]]^m[a[1]][b[0]];}
 array<U,2> apply(array<U,4>A,array<U,2>v){U x=sig[v[0]],y=sig[v[1]];return {m[A[0]][x]^m[A[1]][y],m[A[2]][x]^m[A[3]][y]};}
 U proj(array<U,2>v){assert(v[0]||v[1]);return v[1]?m[v[0]][inv[v[1]]]:n;}
};
void check(U q,U d,U poly,U s,U stride){Field K(q,d,poly,s);U n=K.n;U64 total=0,free=0,two=0,dual=0,exhaust=0;for(U a=0;a<n;a++)for(U b=0;b<n;b++)for(U c=0;c<n;c++)for(U e=0;e<n;e++){
 if(!(K.m[a][e]^K.m[b][c]))continue;total++;array<U,4>A{a,b,c,e};vector<U> p(n+1);bool fix=false;for(U i=0;i<=n;i++){array<U,2>v=i<n?array<U,2>{i,1}:array<U,2>{1,0};p[i]=K.proj(K.apply(A,v));if(p[i]==i){fix=true;break;}}if(fix)continue;free++;bool cyc=false;for(U i=0;i<=n;i++)if(p[p[i]]==i)cyc=true;two+=cyc;if(K.order%2)assert(!cyc);
 if(free%stride)continue;exhaust++;
 // Testing the additive F2 basis suffices by F2-bilinearity.
 vector<array<U,2>> basis;for(U bit=1;bit<n;bit<<=1){basis.push_back({bit,0});basis.push_back({0,bit});}for(U x=0;x<n;x++)for(U y=0;y<n;y++)if(x||y){array<U,2>v{x,y},w=K.apply(A,v);U da=K.det(v,w);assert(da);for(U r=1;r<n;r++){
 bool ok=true;for(auto z:basis){auto fz=K.apply(A,z);U z0=K.det(v,fz)^K.det(z,w);if(K.trace[K.m[r][z0]]){ok=false;break;}}if(!ok)continue;dual++;assert(K.order%2==0);assert(!K.trace[K.m[r][da]]);auto ww=K.apply(A,w);assert(K.det(v,ww)==0);}}
 }
 cout<<"PASS q="<<q<<" d="<<d<<" sigma_order="<<K.order<<" GL2="<<total<<" fixed_free="<<free<<" with_two_cycle="<<two<<" dual_exhaust_spaces="<<exhaust<<" dual_pairs="<<dual<<endl;
}
int main(){check(2,2,7,2,1);check(2,3,11,2,1);check(2,4,19,2,31);check(2,5,37,2,251);check(4,2,19,4,31);}
