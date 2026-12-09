#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>
using namespace std; using M=uint32_t;
struct H {
 int k,d,n,N;M U;vector<M> V;vector<int> idx;mutable vector<uint32_t> seen;mutable uint32_t stamp=0;
 H(int K,int D):k(K),d(D),n(3*K+D),U((1u<<n)-1),idx(1u<<n,-1),seen(1u<<n){for(M a=0;a<=U;++a)if(__builtin_popcount(a)==k){idx[a]=V.size();V.push_back(a);}N=V.size();}
 struct Burn {vector<uint8_t> b;vector<M> s;Burn(int N):b(N){} };void add(Burn &B,M a)const{int i=idx[a];assert(i>=0);if(!B.b[i]){B.b[i]=1;B.s.push_back(a);}}
 void targets(Burn &B,M L)const{if(d==1){for(M z=L;z;z&=z-1)add(B,L^(z&-z));}else for(M a=L;a;a=(a-1)&L)if(__builtin_popcount(a)==k)add(B,a);}
 Burn prop(const Burn &B)const{Burn out=B;++stamp;for(int i=0;i<(int)B.s.size();++i){M a=B.s[i];for(int j=0;j<i;++j){M b=B.s[j];if(a&b)continue;M L=U^a^b;if(seen[L]==stamp)continue;seen[L]=stamp;targets(out,L);}}return out;}
 Burn propWith(const Burn &base,const Burn &prior,M Z)const{Burn out=base;add(out,Z);for(M a:prior.s)if(!(a&Z))targets(out,U^a^Z);return out;}
};
M pref(M a,int k){M b=0;while(k--){M x=a&-a;b|=x;a^=x;}return b;}
vector<M> cells(M U,vector<M> masks){vector<M> out{U};for(M a:masks){vector<M> cur;for(M c:out){if(c&a)cur.push_back(c&a);if(c&~a)cur.push_back(c&~a);}out=move(cur);}return out;}
void reps(const vector<M>&C,int k,const function<bool(M)>&f){function<bool(int,int,M)>g=[&](int i,int rem,M m){if(i==(int)C.size())return rem==0&&f(m);int c=__builtin_popcount(C[i]);for(int x=0;x<=min(c,rem);++x)if(g(i+1,rem-x,m|pref(C[i],x)))return true;return false;};g(0,k,0);}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):6,d=argc>2?atoi(argv[2]):1,t0=argc>3?atoi(argv[3]):0,t1=argc>4?atoi(argv[4]):k-1;assert(k>=2&&d>=1&&3*k+d<=25&&0<=t0&&t0<=t1&&t1<k);H h(k,d);M A=(1u<<k)-1;long long Xs=0,Ys=0,Zs=0;int best=0;bool found=false;cout<<"n="<<h.n<<" V="<<h.N<<"\n";
 for(int t=t0;t<=t1&&!found;++t){M B=((1u<<t)-1)|(((1u<<(k-t))-1)<<k);H::Burn b2(h.N);h.add(b2,A);h.add(b2,B);auto b3base=h.prop(b2);auto C3=cells(h.U,{A,B});long long localX=0,localY=0,localZ=0;int localBest=0;
  reps(C3,k,[&](M X){if(b2.b[h.idx[X]])return false;++Xs;++localX;auto b3=b3base;h.add(b3,X);auto b4base=h.prop(b3);auto C4=cells(h.U,{A,B,X});
   reps(C4,k,[&](M Y){if(b3.b[h.idx[Y]])return false;++Ys;++localY;auto b4=b4base;h.add(b4,Y);auto b5base=h.prop(b4);auto b6base=h.prop(b5base);int burnt=b6base.s.size();localBest=max(localBest,burnt);best=max(best,burnt);
    if(burnt>=h.N-1){found=true;cout<<"FOUND without required Z: "<<A<<","<<B<<","<<X<<","<<Y<<" b6="<<burnt<<"\n";return true;}
    int deg[32]={};vector<M> missing;for(int i=0;i<h.N;++i)if(!b6base.b[i]){M a=h.V[i];missing.push_back(a);for(M z=a;z;z&=z-1)++deg[__builtin_ctz(z)];}M safe=0;for(int i=0;i<h.n;++i)if(deg[i]<=2)safe|=1u<<i;if(__builtin_popcount(safe)<k)return false;
    for(M Z=safe;Z;Z=(Z-1)&safe)if(__builtin_popcount(Z)==k&&!b4.b[h.idx[Z]]){int remain=0;for(M a:missing)if(a!=Z&&(a&Z))if(++remain>1)break;if(remain>1)continue;++Zs;++localZ;auto b6=h.propWith(b6base,b5base,Z);if((int)b6.s.size()>=h.N-1){found=true;cout<<"FOUND "<<A<<","<<B<<","<<X<<","<<Y<<","<<Z<<" b6="<<b6.s.size()<<"\n";return true;}}
    return false;
   });return found;
  });cout<<"t="<<t<<" X="<<localX<<" Y="<<localY<<" Z survivors="<<localZ<<" best="<<localBest<<"/"<<h.N<<"\n"<<flush;
 }
 cout<<"TOTAL X="<<Xs<<" Y="<<Ys<<" Z survivors="<<Zs<<" best="<<best<<" found="<<found<<"\n";
}
