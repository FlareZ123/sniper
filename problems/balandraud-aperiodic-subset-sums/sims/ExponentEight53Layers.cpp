// Reuse exact homogeneous ranks and top states from the rank<=3 checker.
#define main algebra_main
#include "ExponentEight53Algebra.cpp"
#undef main
// Nonzero top product implies full span by Hasse derivatives (see manuscript).
int worst(Poly &p,array<int,8>& n,const array<int,8>& z,int k,int l=1){if(!k)return p.dim(p.key(n,z));if(l>p.N)return p.M;int ans=p.M;for(int x=0;x<=min(k,n[l]);++x){n[l]-=x;ans=min(ans,worst(p,n,z,k-x,l+1));n[l]+=x;}return ans;}
struct LayerTest{
 Poly&p;int a,r,d,m,z,P2,P8,nT,target,c;vector<int> caps;array<int,8> ns{},zs{},ker{};long long np=0,bad=0;int prim;
 LayerTest(Poly&P,int D,Row row):p(P),a(p.a),r(p.r),d(D),m(row.m),z(row.z),P2(row.P2),P8(row.P8),nT(m-z-P2),target(min(1<<(a+r+d),F(m))),c(d-r),prim((1<<a)-1){for(int h=0;h<d;++h)caps.push_back(cap(m,1<<(a+r+h),1<<(d-h)));assert(m-caps.back()>(c-1)*(r+1));assert(c<=2);}
 void check(){++np;int d0=p.dim(p.key(ns,zs)),d1=worst(p,ns,zs,r+1),lb=d0+d1;if(c==2)lb+=d1+worst(p,ns,zs,2*(r+1));if(c==2&&lb<target){
   // If a block exceeds the affine-line cap by >2, two successive pairs
   // can have independent low differences, both inside this same block.
   for(int l=1;l<=p.N;++l)if(ns[l]>caps[2]-z+2){int h0=p.dim(p.key(ns,zs));ns[l]-=2;int h1=p.dim(p.key(ns,zs));ns[l]-=2;int h2=p.dim(p.key(ns,zs));ns[l]+=4;lb=max(lb,h0+2*h1+h2);}
  }if(lb<target){++bad;if(true){printf("BAD %d %d %d %d %d %d %d :",a,r,d,m,z,P2,P8);for(int l=1;l<=p.N;++l)printf(" %d",ns[l]);printf(" ;");for(int l=1;l<=prim;++l)printf(" %d",zs[l]);printf(" lb=%d target=%d\n",lb,target);}}}
 void zd(int l,int rem){if(l>prim){if(!rem)check();return;}for(int x=0;x<=min(rem,1<<r);++x){zs[l]=x;zd(l+1,rem-x);}zs[l]=0;}
 void nd(int l,int rem,int rem8){if(l>p.N){if(!rem&&!rem8)zd(1,z);return;}int mx=min(rem,caps[c+1]-z-nT);if(l&prim)mx=min(mx,rem8);else mx=min(mx,rem-rem8);
  for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))mx=min(mx,caps.back()-z-nT-ker[v]);
  for(int x=0;x<=mx;++x){int R=rem-x,R8=rem8-((l&prim)?x:0);if(R8<0||R<R8)continue;int c8=0,c4=0;for(int u=l+1;u<=p.N;++u)if(u&prim)++c8;else ++c4;int cap=caps[c+1]-z-nT;if(R8>c8*cap||R-R8>c4*cap)continue;
   ns[l]=x;for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))ker[v]+=x;
   bool ok=true;for(int v=1;v<=p.N;++v){int outside=0;for(int u=l+1;u<=p.N;++u)outside+=__builtin_parity((unsigned)(v&u));if(R>caps.back()-z-nT-ker[v]+outside*cap){ok=false;break;}}
   if(ok)nd(l+1,R,R8);for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))ker[v]-=x;
  }ns[l]=0;
 }
 void run(){nd(1,P2,P8);printf("row %d %d %d %d %d %d %d: profiles=%lld bad=%lld\n",a,r,d,m,z,P2,P8,np,bad);fflush(stdout);}
};
int main(){map<array<int,3>,vector<Row>> rows;int m,a,r,d,z,P2,P8;while(scanf("%d%d%d%d%d%d%d",&m,&a,&r,&d,&z,&P2,&P8)==7)if(d==4)rows[{a,r,d}].push_back({m,z,P2,P8});long long np=0,bad=0;for(auto &[ar,rs]:rows){Poly p(ar[0],ar[1],ar[1]);for(auto row:rs){LayerTest t(p,ar[2],row);t.run();np+=t.np;bad+=t.bad;}}printf("TOTAL profiles=%lld bad=%lld\n",np,bad);}
